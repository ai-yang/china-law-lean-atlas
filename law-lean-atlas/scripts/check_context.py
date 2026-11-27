"""Check every reviewed same-axis candidate and test its explicit case guard in native Lean."""
import itertools
import json
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
DIST = ROOT / "web/dist"


def load(path):
    return json.loads(path.read_text(encoding="utf-8"))


def expr_keys(expr):
    if expr[0] in ("f", "cmp"):
        yield expr[0], expr[1]
    for child in expr[1:]:
        if isinstance(child, list):
            yield from expr_keys(child)


def require(ok, explanation):
    if not ok:
        raise ValueError(explanation)


def main():
    corpus = load(DIST / "relations.json")
    all_rules = {f"{a['id']}#{r['n']}": r for a in corpus["articles"] for r in a["rules"]}
    nodes = {n["id"]: n for n in load(DIST / "atlas.json")["nodes"] if n["type"] == "article"}
    annotated = [k for k, rule in all_rules.items() if rule.get("outcome")]
    tested, raw_candidates, guarded_pairs = [], set(), set()
    queries, corpus_rows = [], []

    def comparison(case_type, pair, p, q):
        # Give each query a separate synthetic article to preserve the exact predicate keys.
        key = f"case-{len(queries) + 1}"
        corpus_rows.append({"id": key, "rules": [{"n": 1, "p": p}, {"n": 2, "p": q}]})
        queries.append([key, 1, key, 2])
        tested.append((case_type, pair))

    for a, b in itertools.combinations(sorted(annotated), 2):
        left, right = all_rules[a], all_rules[b]
        lout, rout = left["outcome"], right["outcome"]
        if lout["axis"] == rout["axis"] and lout["value"] != rout["value"]:
            comparison("raw", (a, b), left["p"], right["p"])

    context = load(DIST / "case-context.json")
    require(context["version"] == 1, "未知上下文版本")
    for entry in context["items"]:
        a, b, guard = entry["a"], entry["b"], entry["guard"]
        pair = tuple(sorted((a, b)))
        require(pair not in guarded_pairs, f"重复复核同一规则对 {pair}")
        guarded_pairs.add(pair)
        left, right = all_rules[a], all_rules[b]
        allowed = set(expr_keys(left["p"])) | set(expr_keys(right["p"]))
        require(set(expr_keys(guard)) <= allowed, f"补充约束使用了两端均未出现的条件 {pair}")
        require(entry["context"].strip() and entry["reason"].strip(), f"缺少口径说明 {pair}")
        require({a.split("#")[0], b.split("#")[0]} == {s["article"] for s in entry["sources"]},
                f"引文端点不匹配 {pair}")
        for s in entry["sources"]:
            node = nodes[s["article"]]
            require(s["quote"] and s["quote"] in node["text"] and
                    s["url"] == corpus["sources"][node["law"]], f"引文或法源未核对 {s}")

        comparison("guard", pair, ["and", left["p"], guard], ["and", right["p"], guard])

    with tempfile.TemporaryDirectory() as tmp:
        data, batch = Path(tmp) / "corpus.json", Path(tmp) / "queries.json"
        data.write_text(json.dumps({"articles": corpus_rows}, ensure_ascii=False), encoding="utf-8")
        batch.write_text(json.dumps(queries, ensure_ascii=False), encoding="utf-8")
        output = subprocess.check_output([str(ROOT / "relations/run.sh"), str(data),
                                          "--batch", str(batch)], text=True)
    rows = [json.loads(line) for line in output.splitlines()]
    require(len(rows) == len(tested), "Lean 返回数量不符")
    for (case_type, pair), row in zip(tested, rows):
        both, lo, ro = (row[k]["status"] for k in ("both", "leftOnly", "rightOnly"))
        require("unknown" not in (both, lo, ro), f"预算不足 {pair}")
        if case_type == "raw":
            if both == "sat":
                raw_candidates.add(pair)
        else:
            require((both, lo, ro) == ("unsat", "sat", "sat"),
                    f"{pair} 在补充口径下仍有重叠，或单边不能独立成立：{row}")
    require(raw_candidates == guarded_pairs,
            f"原始同真候选集合变化。新增 {raw_candidates - guarded_pairs}，失效 {guarded_pairs - raw_candidates}")
    print(f"Lean 已复算 {len(tested) - len(guarded_pairs)} 组不同效果的原始前提；"
          f"{len(guarded_pairs)} 组同真候选在明示的同一事实口径下分别可成立、同时成立不可满足。")


if __name__ == "__main__":
    main()
