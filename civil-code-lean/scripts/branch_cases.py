"""Exercise the compiled Lean guard of every rule with consistent witness facts."""
import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from models import ROOT, read_rules


def leaves(tree):
    if tree[0] in ("always", "fact", "compare"):
        yield tree
    elif tree[0] == "neg":
        yield from leaves(tree[1])
    else:
        yield from leaves(tree[1])
        yield from leaves(tree[2])


def witnesses(tree, desired, flags, numbers, candidates):
    op = tree[0]
    if op == "always":
        if desired:
            yield flags, numbers
    elif op == "fact":
        key = tree[1]
        if key not in flags or flags[key] == desired:
            yield {**flags, key: desired}, numbers
    elif op == "compare":
        _, key, cmp, limit = tree
        for val in ([numbers[key]] if key in numbers else candidates[key]):
            matches = {"eq": val == limit, "le": val <= limit, "lt": val < limit,
                       "ge": val >= limit, "gt": val > limit}
            if matches[cmp] == desired:
                yield flags, {**numbers, key: val}
    elif op == "neg":
        yield from witnesses(tree[1], not desired, flags, numbers, candidates)
    elif (op == "both") == desired:
        for f, n in witnesses(tree[1], desired, flags, numbers, candidates):
            yield from witnesses(tree[2], desired, f, n, candidates)
    else:
        for child in tree[1:]:
            yield from witnesses(child, desired, flags, numbers, candidates)


def cases():
    generated = []
    for article, rules in sorted(read_rules().items()):
        for index, rule in enumerate(rules):
            origin = f"{article}.{rule.para} #{index + 1}"
            candidates = {}
            for leaf in leaves(rule.tree):
                if leaf[0] == "compare":
                    candidates.setdefault(leaf[1], set()).update([0, max(0, leaf[3]-1), leaf[3], leaf[3]+1])
            checks = [True] if rule.tree == ("always",) else [True, False]
            for desired in checks:
                first = next(witnesses(rule.tree, desired, {}, {}, candidates), None)
                if first is None:
                    raise ValueError(f"{origin}: 无法取得期望为 {desired} 的一致事实")
                flags, numbers = first
                generated.append(dict(article=article, index=index,
                                      asserted=[k for k,v in flags.items() if v],
                                      denied=[k for k,v in flags.items() if not v],
                                      quantities=sorted(numbers.items()), expected="yes" if desired else "no"))
            if len(checks) == 2:
                generated.append(dict(article=article, index=index, asserted=[], denied=[],
                                      quantities=[], expected="unknown"))
    return generated


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--exe", type=Path, default=ROOT / ".lake/build/bin/civil-audit")
    args = p.parse_args()
    with tempfile.TemporaryDirectory() as work:
        out = Path(work) / "cases.json"
        out.write_text(json.dumps(cases(), ensure_ascii=False))
        subprocess.run([str(args.exe.resolve()), "check-cases", str(out)], cwd=ROOT, check=True)


if __name__ == "__main__":
    main()
