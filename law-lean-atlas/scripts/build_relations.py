"""Export source-aligned rule predicates and documented links for pairwise examination."""
import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path
import subprocess
import sys

from build_atlas import EXPECTED_ARTICLES, LAW_NAMES, load

ROOT = Path(__file__).resolve().parents[1]
DIST = ROOT / "web/dist"
CIVIL_KINDS = dict(duty="义务", right="权利", forbid="禁止", valid="生效或有效", invalid="无效",
                   power="权限", liability="责任", definition="定义", principle="原则",
                   procedure="程序", status="状态", priority="顺位", exception="例外")
EXPECTED_RULES = {"civil": 2491, "pit": 81, "vat": 97, "cit": 91}
OPERATORS = {"always": "t", "fact": "f", "compare": "cmp", "neg": "not", "both": "and", "either": "or"}
ARITIES = {"always": 1, "fact": 2, "compare": 4, "neg": 2, "both": 3, "either": 3}


def require(ok, explanation):
    if not ok:
        raise ValueError(explanation)


def verify_sources(civil, tax):
    # These original project commands compare generated Lean definitions with the same
    # authored rules and conditions that produced the two browser corpora.
    for project, script in [(civil, "web_data.py"), (tax, "build_models.py"), (tax, "web_data.py")]:
        subprocess.run([sys.executable, str(project / "scripts" / script), "--check"],
                       cwd=project, check=True)
    for original, copy in [(civil / "web/dist/corpus.json", DIST / "civil/corpus.json"),
                           (tax / "web/dist/data.json", DIST / "tax/data.json")]:
        require(original.read_bytes() == copy.read_bytes(), f"站内规则未同步原模型：{copy.name}")


def encode(tree, article, groups, used):
    op = tree[0]
    require(op in OPERATORS and len(tree) == ARITIES[op], f"{article} 未识别的条件 {tree}")
    tag = OPERATORS[op]
    if op == "always":
        return [tag]
    if op in ("fact", "compare"):
        name = tree[1]
        require(isinstance(name, str) and name.strip() and "|" not in name, f"{article} 无效事实名")
        scope = groups.get((article, name), article)
        key = scope + "|" + name
        used[key].add(article)
        if op == "fact":
            return [tag, key]
        comparator, threshold = tree[2:]
        require(comparator in ("lt", "le", "eq", "ge", "gt") and type(threshold) is int
                and 0 <= threshold < 2**53 - 1, f"{article} 无法精确保留数值阈值")
        return [tag, key, comparator, threshold]
    return [tag, *(encode(child, article, groups, used) for child in tree[1:])]


def fact_keys(predicate):
    if predicate[0] == "f":
        yield predicate[1]
    else:
        for child in predicate[1:]:
            if isinstance(child, list):
                yield from fact_keys(child)


def read_scopes(config, nodes):
    groups, contexts = {}, {}
    for entry in config["shared"]:
        scope = entry["scope"]
        require(scope not in contexts and scope not in nodes and "|" not in scope,
                f"事实范围标识重复：{scope}")
        contexts[scope] = entry["context"]
        for aid in entry["articles"]:
            require(aid in nodes and nodes[aid]["type"] == "article", f"未知法条 {aid}")
            for name in entry["facts"]:
                require((aid, name) not in groups, f"{aid} {name} 重复共享定义")
                groups[aid, name] = scope
    return groups, contexts


def rule_at(ref, articles):
    aid, raw = ref.split("#")
    require(aid in articles and raw.isdecimal() and 1 <= int(raw) <= len(articles[aid]["rules"]),
            f"规则不存在：{ref}")
    return aid, articles[aid]["rules"][int(raw) - 1]


def build_bridges(config, articles, nodes):
    bridges = []
    for row in config["bridges"]:
        left, source_rule = rule_at(row["source"], articles)
        right, target_rule = rule_at(row["target"], articles)
        mode = row["mode"]
        require(left != right and row["guard"] and mode in ("input", "exception", "sequence", "scope"),
                f"关系类型或附加前提缺失：{row}")
        quotes = []
        for aid, field in [(left, "sourceQuote"), (right, "targetQuote")]:
            node = nodes[aid]
            snippet = row[field]
            require(snippet and snippet in node["text"], f"{aid} 语义关系引句无法回查：{snippet}")
            quotes.append({"node": aid, "quote": snippet,
                           "location": LAW_NAMES[node["law"]] + node["label"]})
        bridge = dict(source=left, target=right, sourceRule=source_rule["n"], targetRule=target_rule["n"],
                      type="bridge", mode=mode, label=row["label"], reason=row["reason"],
                      guard=row["guard"], quotes=quotes, id=f'bridge:{len(bridges) + 1}')
        if mode in ("input", "exception"):
            name = row["targetFact"]
            keys = {k for k in fact_keys(target_rule["p"]) if k.rsplit("|", 1)[1] == name}
            require(len(keys) == 1, f"{row['target']} 目标条件未包含 {name}")
            bridge["factKey"] = keys.pop()
            # For an exception, the proved identity is still a positive fact. The
            # negation in the target predicate determines how that fact affects it.
            bridge["supply"] = {"key": bridge["factKey"], "value": True}
        bridges.append(bridge)
    return bridges


def build():
    atlas = load(DIST / "atlas.json")
    config = load(ROOT / "scripts/relation_links.json")
    civil = load(DIST / "civil/corpus.json")
    tax = load(DIST / "tax/data.json")["laws"]
    nodes = {n["id"]: n for n in atlas["nodes"]}
    groups, contexts = read_scopes(config, nodes)
    articles = {}
    used = defaultdict(set)
    counts = Counter()
    for law, count in EXPECTED_ARTICLES.items():
        records = civil["articles"] if law == "civil" else tax[law]["articles"]
        require([a["number"] for a in records] == list(range(1, count + 1)), f"{law} 条号中断")
        for a in records:
            n = a["number"]
            aid = f"{law}:{n}"
            node = nodes[aid]
            rules = civil["rules"][str(n)] if law == "civil" else a["rules"]
            require(node["ruleCount"] == len(rules) > 0, f"{aid} 图谱规则数不同")
            result = []
            for i, r in enumerate(rules, 1):
                tree = r["condition"] if law == "civil" else r["tree"]
                item = {"n": i, "p": encode(tree, aid, groups, used),
                        "kind": CIVIL_KINDS[r["kind"]] if law == "civil" else r["kind"],
                        "effect": r["effect"]}
                if law == "civil":
                    item["paragraph"] = r["paragraph"]
                result.append(item)
            articles[aid] = dict(id=aid, law=law, number=n, title=node["title"], rules=result)
            counts[law] += len(result)
    require(dict(counts) == EXPECTED_RULES, f"原模型规则数出现变化：{counts}")
    for entry in config["shared"]:
        for name in entry["facts"]:
            key = entry["scope"] + "|" + name
            require(len(used.get(key, set())) >= 2, f"共享键未在两个条文中出现：{key}")
    for annotation in config["outcomes"]:
        _, r = rule_at(annotation["rule"], articles)
        require("outcome" not in r and annotation["effectAnchor"] in r["effect"],
                f"已登记效果与第 {annotation['rule']} 条规则不匹配")
        r["outcome"] = {k: annotation[k] for k in ("axis", "value", "context")}
    links = [e for e in atlas["edges"] if e["type"] in ("topic", "citation")]
    links += build_bridges(config, articles, nodes)
    total = len(articles)
    stats = dict(articles=total, rules=sum(counts.values()), articlesByLaw=EXPECTED_ARTICLES,
                 rulesByLaw=dict(counts), unorderedArticlePairs=total * (total - 1) // 2,
                 linksByType=dict(Counter(x["type"] for x in links)),
                 sharedFactKeys=sum(len(refs) > 1 for refs in used.values()),
                 reviewedOutcomes=len(config["outcomes"]))
    return dict(version=1, snapshotDate=atlas["snapshotDate"], sources=atlas["sources"], lawNames=LAW_NAMES,
                articles=list(articles.values()), links=links, scopes=contexts, stats=stats)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="比较生成结果与已保存文件")
    args = parser.parse_args()
    verify_sources(ROOT.parent / "civil-code-lean", ROOT.parent / "china-tax-lean")
    data = build()
    output = DIST / "relations.json"
    payload = json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n"
    if args.check:
        require(output.is_file() and output.read_text(encoding="utf-8") == payload, "关系语料需要重新生成")
    else:
        output.write_text(payload, encoding="utf-8")
    print(json.dumps(data["stats"], ensure_ascii=False))


if __name__ == "__main__":
    main()
