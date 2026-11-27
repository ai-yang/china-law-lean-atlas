"""通过编译后的 tax 检查每一条条件规则的真、假、未知，以及无条件规则。"""
import argparse
import json
import subprocess
from collections import defaultdict
from pathlib import Path

from build_models import LAWS, ROOT, read_rules


def extend(tree, result, facts):
    """回溯寻找一组一致的事实。没有输入的事实按未知处理。"""
    op = tree[0]
    if op == "always":
        if result:
            yield facts
    elif op == "fact":
        if tree[1] not in facts or facts[tree[1]] == result:
            yield {**facts, tree[1]: result}
    elif op == "neg":
        yield from extend(tree[1], not result, facts)
    elif (op == "both") == result:
        for left in extend(tree[1], result, facts):
            yield from extend(tree[2], result, left)
    else:
        yield from extend(tree[1], result, facts)
        yield from extend(tree[2], result, facts)


def collect(law):
    checks = defaultdict(list)
    for num, rows in read_rules(law).items():
        for i, (tree, _kind, effect) in enumerate(rows):
            expected = [("满足", True)]
            if tree != ("always",):
                expected += [("不满足", False), ("待查", None)]
            for label, value in expected:
                facts = {} if value is None else next(extend(tree, value, {}), None)
                if facts is None:
                    raise ValueError(f"无法构造{law}第{num}条第{i+1}条规则的{label}分支")
                args = tuple(sorted(("+" if v else "-") + k for k, v in facts.items()))
                checks[num, args].append((i, label, effect))
    return checks


def run(exe):
    count = 0
    for law in LAWS:
        for (num, facts), expected in collect(law).items():
            output = subprocess.check_output([exe, "eval-json", law, str(num), *facts], text=True)
            rows = json.loads(output)
            for i, label, effect in expected:
                row = rows[i]
                if (row["result"] != label or row["effect"] != effect or
                        bool(row["missing"]) != (label == "待查")):
                    raise ValueError(f"{law} 第{num}条规则{i+1} 预期{label}，得到 {row}")
                count += 1
    print(f"原生 Lean 通过 {count} 个逐规则断言。")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--exe", type=Path, default=ROOT / ".lake/build/bin/tax")
    run(parser.parse_args().exe.resolve())
