"""Compute exact condition truth combinations across the four-law corpus."""
import argparse
from collections import Counter, defaultdict
from functools import lru_cache
import hashlib
import json
import operator
from pathlib import Path


DIST = Path(__file__).resolve().parents[1] / "web/dist"
COMPARE = {"lt": operator.lt, "le": operator.le, "eq": operator.eq,
           "ge": operator.ge, "gt": operator.gt}


def variables(expr, bounds):
    tag, *args = expr
    if tag == "f":
        return {("f", args[0])}
    if tag == "cmp":
        key, op, limit = args
        if op not in COMPARE or type(limit) is not int or limit < 0:
            raise ValueError(expr)
        # With integer cutoffs, membership in every comparison is constant
        # from each of these representatives through the next one minus one.
        bounds[key].update((0, limit, limit + 1))
        return {("cmp", key)}
    if tag == "t":
        return set()
    if tag not in ("and", "or", "not"):
        raise ValueError(expr)
    return set().union(*(variables(x, bounds) for x in args))


class Diagram:
    """Reduced ordered decision diagram for named Bool and Nat variables."""

    def __init__(self, keys, domains):
        self.rank = {key: i for i, key in enumerate(keys)}
        self.domains = domains
        self.nodes = [None, None]  # zero and one are the terminal nodes
        self.unique = {}

    def node(self, rank, children):
        children = tuple(children)
        if all(c == children[0] for c in children):
            return children[0]
        marker = (rank, children)
        if marker not in self.unique:
            self.unique[marker] = len(self.nodes)
            self.nodes.append(marker)
        return self.unique[marker]

    def split(self, a, b):
        ranks = [self.nodes[n][0] for n in (a, b) if n > 1]
        rank = min(ranks)
        def branches(n):
            if n > 1 and self.nodes[n][0] == rank:
                return self.nodes[n][1]
            return (n,) * len(self.domains[rank])
        return rank, zip(branches(a), branches(b))

    @lru_cache(None)
    def negate(self, a):
        if a < 2:
            return 1 - a
        rank, children = self.nodes[a]
        return self.node(rank, (self.negate(c) for c in children))

    @lru_cache(None)
    def combine(self, op, a, b):
        if a == b:
            return a
        if a < 2:
            return (b if a else 0) if op == "and" else (1 if a else b)
        if b < 2:
            return self.combine(op, b, a)
        rank, children = self.split(a, b)
        return self.node(rank, (self.combine(op, x, y) for x, y in children))

    def compile(self, expr):
        tag, *args = expr
        if tag == "t":
            return 1
        if tag == "f":
            return self.node(self.rank[(tag, args[0])], [0, 1])
        if tag == "cmp":
            key, op, limit = args
            rank = self.rank[(tag, key)]
            return self.node(rank, (int(COMPARE[op](x, limit)) for x in self.domains[rank]))
        if tag == "not":
            return self.negate(self.compile(args[0]))
        return self.combine(tag, self.compile(args[0]), self.compile(args[1]))

    @lru_cache(None)
    def combinations(self, a, b):
        if a < 2 and b < 2:
            return 1 << (2 * a + b)
        _, branches = self.split(a, b)
        mask = 0
        for x, y in branches:
            mask |= self.combinations(x, y)
            if mask == 15:
                break
        return mask


def cartesian(left, right):
    return sum(1 << (a * 2 + b) for a in (0, 1) for b in (0, 1)
               if (left & (1 << a)) and (right & (1 << b)))


def audit(raw, batch_path=None):
    data = json.loads(raw)
    bounds = defaultdict(set)
    clauses, frequency, articles = {}, Counter(), {}
    for a in data["articles"]:
        if not a["rules"] or a["id"] in articles:
            raise ValueError(a["id"])
        articles[a["id"]] = []
        for n, r in enumerate(a["rules"], 1):
            if n != r["n"]:
                raise ValueError((a["id"], n))
            key = f'{a["id"]}#{n}'
            atoms = variables(r["p"], bounds)
            frequency.update(atoms)
            clauses[key] = (a["id"], r, atoms)
            articles[a["id"]].append(key)

    keys = sorted(frequency, key=lambda x: (-frequency[x], x))
    domains = [sorted(bounds[k]) if t == "cmp" else [0, 1] for t, k in keys]
    dd = Diagram(keys, domains)
    nodes = {k: dd.compile(r["p"]) for k, (_, r, _) in clauses.items()}
    # Reduction guarantees both terminals are reachable from a nonterminal.
    single = {k: (1 << n if n < 2 else 3) for k, n in nodes.items()}
    products = {(a, b): cartesian(a, b) for a in (1, 2, 3) for b in (1, 2, 3)}
    correlations, masks, self_masks = {}, Counter(), Counter()
    shared_articles, correlated_articles = set(), set()
    effect_checked, effect_candidates = set(), set()
    requests = [] if batch_path is not None else None
    rule_keys = sorted(clauses)
    for i, ka in enumerate(rule_keys):
        a, ra, facts_a = clauses[ka]
        oa = ra.get("outcome")
        for kb in rule_keys[i:]:
            b, rb, facts_b = clauses[kb]
            product = products[single[ka], single[kb]]
            mask = product
            shared = not facts_a.isdisjoint(facts_b)
            if shared or ka == kb:
                mask = dd.combinations(nodes[ka], nodes[kb])
                if requests is not None:
                    requests.append([a, ra["n"], b, rb["n"]])
            if a == b:
                self_masks[mask] += 1
            else:
                masks[mask] += 1
                if shared:
                    shared_articles.add(tuple(sorted((a, b))))
            if mask != product:
                correlations[f"{ka}~{kb}"] = mask
                if a != b:
                    correlated_articles.add(tuple(sorted((a, b))))
            ob = rb.get("outcome")
            if oa and ob and oa["axis"] == ob["axis"] and oa["value"] != ob["value"]:
                pair = (ka, kb)
                effect_checked.add(pair)
                if mask & 8:
                    effect_candidates.add(pair)

    # Visit all article combinations independently of graph connectivity.
    # This invariant catches omitted articles or dropped rule comparisons.
    ordered_articles = list(articles)
    pair_count = cross_rule_pairs = 0
    for i, a in enumerate(ordered_articles):
        for b in ordered_articles[i + 1:]:
            pair_count += 1
            cross_rule_pairs += len(articles[a]) * len(articles[b])
    if sum(masks.values()) != cross_rule_pairs:
        raise AssertionError("条文对和规则对的计数不一致")
    if requests is not None:
        batch_path.write_text(json.dumps(requests, separators=(",", ":")), encoding="utf-8")
    return {
        "version": 1, "corpusSha256": hashlib.sha256(raw).hexdigest(),
        "stats": {"articles": len(articles), "rules": len(clauses), "pairs": pair_count,
                  "rulePairsAcrossArticles": cross_rule_pairs,
                  "rulePairsWithinArticlesIncludingDiagonal": sum(self_masks.values()),
                  "sharedFactArticlePairs": len(shared_articles),
                  "correlatedArticlePairs": len(correlated_articles),
                  "rulesWithTypedOutcome": sum(bool(r.get("outcome")) for _, r, _ in clauses.values()),
                  "differentTypedValuePairs": len(effect_checked),
                  "coApplicableDifferentTypedValuePairs": len(effect_candidates),
                  "conditionMaskCountsAcrossArticles": dict(sorted(masks.items()))},
        "possible": {a: [single[k] for k in ks] for a, ks in articles.items()},
        "correlations": correlations,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--lean-batch", type=Path, help="输出共享变量的规则对及所有规则自身，用于原生 Lean 交叉复核")
    args = parser.parse_args()
    result = audit((DIST / "relations.json").read_bytes(), args.lean_batch)
    output = json.dumps(result, ensure_ascii=False, separators=(",", ":")) + "\n"
    target = DIST / "condition-index.json"
    if args.check and (not target.exists() or target.read_text(encoding="utf-8") != output):
        raise SystemExit("条件索引与语料不同步。")
    if not args.check:
        target.write_text(output, encoding="utf-8")
    print(json.dumps(result["stats"], ensure_ascii=False))
