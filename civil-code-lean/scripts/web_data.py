"""Build the browser's article, citation and rule bundle from the verified project sources."""
import argparse
import json
import subprocess
import tempfile
from pathlib import Path

from models import ROOT, outputs, read_rules, validate

DIST = ROOT / "web" / "dist"
BUNDLE = DIST / "corpus.json"
JS_SAFE_MAX = 2**53 - 1


def read_data(name):
    return json.loads((ROOT / "data" / name).read_text(encoding="utf-8"))


def portable_condition(tree):
    """Keep integers exact even for future Lean thresholds larger than JS Number permits."""
    if tree[0] == "compare" and tree[3] > JS_SAFE_MAX:
        return [*tree[:3], str(tree[3])]
    return [portable_condition(part) if isinstance(part, tuple) else part for part in tree]


def bundle():
    articles = read_data("articles.json")
    models = read_rules()
    validate(articles, models)
    for path, expected in outputs(articles, models):
        if path.read_text(encoding="utf-8") != expected:
            raise SystemExit(f"请先更新项目的 Lean 模型：{path}")
    return {
        "articles": articles,
        "references": read_data("references.json"),
        "hierarchy": read_data("hierarchy_references.json"),
        "rules": {
            str(a["number"]): [
                {"paragraph": rule.para, "condition": portable_condition(rule.tree),
                 "kind": rule.kind, "effect": rule.effect}
                for rule in models[a["number"]]
            ]
            for a in articles
        },
    }


def verify_evaluation():
    from branch_cases import cases
    generated = cases()
    authored = read_data("contract_tort_cases.json")
    with tempfile.TemporaryDirectory() as tmp:
        file = Path(tmp) / "cases.json"
        rows = generated + authored
        file.write_text(json.dumps(rows, ensure_ascii=False), encoding="utf-8")
        subprocess.run([str(ROOT / ".lake/build/bin/civil-audit"), "check-cases", str(file)],
                       cwd=ROOT, check=True)
        # Import via a data URL so this check also works in a project without package.json.
        subprocess.run(["node", "--input-type=module", "-", str(file), str(BUNDLE),
                        str(DIST / "evaluator.js")], check=True, text=True, input="""
import fs from 'node:fs';
const [file, corpus, moduleFile] = process.argv.slice(2);
const program = fs.readFileSync(moduleFile).toString('base64');
const {evaluateCondition} = await import('data:text/javascript;base64,' + program);
const {rules} = JSON.parse(fs.readFileSync(corpus));
const cases = JSON.parse(fs.readFileSync(file));
for (const row of cases) {
  const rule = rules[row.article][row.index];
  const result = evaluateCondition(rule.condition, {
    asserted: row.asserted, denied: row.denied, quantities: Object.fromEntries(row.quantities),
  });
  if (result.status !== row.expected || (row.expectedEffect && rule.effect !== row.expectedEffect)) {
    throw Error('网页分支或效果不匹配：' + row.article + '/' + row.index);
  }
}
const n = '900719925474099312345678901234567890';
if (evaluateCondition(['compare','数','lt',n],{quantities:{数:(BigInt(n)-1n).toString()}}).status !== 'yes'
  || evaluateCondition(['compare','数','gt',n],{quantities:{数:n}}).status !== 'no')
  throw Error('大整数比较出错');
console.log('浏览器和原生 Lean 通过相同的 ' + cases.length + ' 个断言，大整数边界通过。');
""")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--check", action="store_true", help="检查已生成的网页数据是否与项目一致")
    cli.add_argument("--verify", action="store_true", help="使用 Node 和已编译的 Lean 核对求值")
    args = cli.parse_args()
    data = bundle()
    content = json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n"
    if args.check:
        if not BUNDLE.exists() or content != BUNDLE.read_text(encoding="utf-8"):
            raise SystemExit("网页数据需要重新生成")
    else:
        DIST.mkdir(parents=True, exist_ok=True)
        BUNDLE.write_text(content, encoding="utf-8")
    print(f"{len(data['articles'])} 条，{sum(map(len, data['rules'].values()))} 个规则分支")
    if args.verify:
        verify_evaluation()


if __name__ == "__main__":
    main()
