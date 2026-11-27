"""Replay a one-step rule link exported by the comparison page, using native Lean."""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile


HERE = Path(__file__).resolve().parent


def inputs(p):
    if p[0] in ("f", "cmp"):
        return {p[1]: "bools" if p[0] == "f" else "numbers"}
    result = {}
    for child in p[1:]:
        result.update(inputs(child))
    return result


def run(corpus_file, scenario):
    corpus = json.loads(corpus_file.read_text(encoding="utf-8"))
    articles = {x["id"]: x for x in corpus["articles"]}
    def rule(ref):
        aid, n = ref
        if aid not in articles or type(n) is not int or not 1 <= n <= len(articles[aid]["rules"]):
            raise ValueError(f"未知条文或规则 {ref}")
        return articles[aid]["rules"][n-1]
    left, right = scenario["left"], scenario["right"]
    a, b = rule(left), rule(right)
    facts = scenario["facts"]
    confirmed = scenario["confirmed"]
    if type(confirmed) is not bool:
        raise ValueError("confirmed 须为布尔值")
    allowed = {**inputs(a["p"]), **inputs(b["p"])}
    if set(facts) != {"bools", "numbers"}:
        raise ValueError("facts 须含 bools 与 numbers")
    for group, values in facts.items():
        for key, value in values.items():
            if allowed.get(key) != group or (type(value) is not bool if group == "bools"
                        else type(value) is not int or value < 0):
                raise ValueError(f"事实的名称、类型或取值有误 {key}")
    if "bridge" in scenario:
        link = next((x for x in corpus["links"] if x.get("type") == "bridge"
                     and x.get("id") == scenario["bridge"]
                     and [x["source"], x.get("sourceRule")] == left
                     and [x["target"], x.get("targetRule")] == right), None)
        if not link or "supply" not in link:
            raise ValueError("此条文方向和规则没有该衔接依据")
        supply = link["supply"]
    else:
        supply = scenario["hypothesis"]
    key, value = supply["key"], supply["value"]
    group = inputs(b["p"]).get(key)
    if (group == "bools" and type(value) is not bool or
        group == "numbers" and (type(value) is not int or value < 0) or group is None):
        raise ValueError("拟传递的值须符合目标规则的实际输入")
    with tempfile.TemporaryDirectory() as temp:
        snapshot = Path(temp) / "facts.json"
        def evaluate(ref, assignment):
            snapshot.write_text(json.dumps(assignment, ensure_ascii=False), encoding="utf-8")
            result = subprocess.run([str(HERE/"run.sh"), str(corpus_file), "--replay",
                ref[0], str(ref[1]), str(snapshot)], check=True, text=True, stdout=subprocess.PIPE)
            return json.loads(result.stdout)
        source = evaluate(left, facts)
        before = evaluate(right, facts)
        after, status = before, "withheld"
        if source is True and confirmed:
            if key in facts[group] and facts[group][key] != value:
                status = "contradiction"
            else:
                next_facts = {**facts, group: {**facts[group], key: value}}
                after, status = evaluate(right, next_facts), "supplied"
    return {"source": source, "before": before, "after": after, "status": status}


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("scenario", type=Path)
    cli.add_argument("--data", type=Path, default=HERE.parent/"web/dist/relations.json")
    opts = cli.parse_args()
    try:
        print(json.dumps(run(opts.data.resolve(), json.loads(opts.scenario.read_text(encoding="utf-8")))))
    except (IndexError, KeyError, TypeError, ValueError, OSError, subprocess.CalledProcessError) as error:
        cli.exit(1, f"情景无法复核：{error}\n")
