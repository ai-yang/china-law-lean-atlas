"""从已固定的法条和手写规则生成 Lean 源码。仅需 Python 标准库。"""
import argparse
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LAWS = {"pit": ("Pit", 22), "vat": ("Vat", 38), "cit": ("Cit", 60)}


class Parser:
    """条件的优先级从高到低为 !、&、|。"""

    def __init__(self, expression):
        self.tokens = [s.strip() for s in re.split(r"([!&|()])", expression) if s.strip()]
        self.pos = 0

    def take(self, token):
        if self.tokens[self.pos:self.pos + 1] == [token]:
            self.pos += 1
            return True
        return False

    def atom(self):
        if self.take("!"):
            return ("neg", self.atom())
        if self.take("("):
            tree = self.disjunction()
            if not self.take(")"):
                raise ValueError("条件未闭合")
            return tree
        if self.pos == len(self.tokens) or self.tokens[self.pos] in ("&", "|", ")"):
            raise ValueError("条件缺少操作数")
        token = self.tokens[self.pos]
        self.pos += 1
        if token == "*":
            return ("always",)
        if "*" in token:
            raise ValueError("通配条件须单独使用")
        return ("fact", token)

    def conjunction(self):
        tree = self.atom()
        while self.take("&"):
            tree = ("both", tree, self.atom())
        return tree

    def disjunction(self):
        tree = self.conjunction()
        while self.take("|"):
            tree = ("either", tree, self.conjunction())
        return tree

    def parse(self):
        tree = self.disjunction()
        if self.pos != len(self.tokens):
            raise ValueError("条件包含多余字符")
        return tree


def read_rules(law):
    path = ROOT / "rules" / (law + ".tsv")
    by_number = {}
    for index, line in enumerate(path.read_text().splitlines(), 1):
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        try:
            number, condition, kind, effect = map(str.strip, line.split("\t"))
            if not all((kind, effect, condition)):
                raise ValueError("条件、类别或效果为空")
            rule = (Parser(condition).parse(), kind, effect)
            rows = by_number.setdefault(int(number), [])
            if rule in rows:
                raise ValueError("同条重复规则")
            rows.append(rule)
        except ValueError as err:
            raise ValueError(f"{path.name}:{index}: {err}") from err
    return by_number


def literal(s):
    # Lean/Python share the escapes used by the corpus (quotes, newlines and tabs).
    return json.dumps(s, ensure_ascii=False)


def lean_condition(tree):
    op = tree[0]
    if op == "always":
        return ".always"
    if op == "fact":
        return f"(.fact {literal(tree[1])})"
    return "(." + op + " " + " ".join(map(lean_condition, tree[1:])) + ")"


def compile_law(law, module, count):
    articles = json.loads((ROOT / "data" / law / "articles.json").read_text())
    rules = read_rules(law)
    numbers = list(range(1, count + 1))
    if [a["number"] for a in articles] != numbers or set(rules) != set(numbers):
        raise ValueError(f"{law} 原文或规则条号与 1 至 {count} 不一致")
    lines = ["-- 由 scripts/build_models.py 生成。请编辑 rules/*.tsv。",
             "import ChinaTax.Norm", "", f"namespace ChinaTax.Codex.{module}", ""]
    for article in articles:
        num = article["number"]
        if not article["text"].strip():
            raise ValueError(f"{law} 第{num}条没有正文")
        lines += [f"def art{num} : Article :=", f"  ⟨{num}, {literal(article['text'])}, #["]
        lines += [",\n".join(f"    ⟨{lean_condition(t)}, {literal(k)}, {literal(e)}⟩"
                             for t, k, e in rules[num])]
        lines += ["  ]⟩", ""]
    lines += ["def articles : Array Article := #[",
              "  " + ", ".join(f"art{n}" for n in numbers), "]",
              "", f"end ChinaTax.Codex.{module}", ""]
    return "\n".join(lines), sum(map(len, rules.values()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="只核验现有 Lean 源码")
    args = parser.parse_args()
    for law, (module, count) in LAWS.items():
        text, n_rules = compile_law(law, module, count)
        out = ROOT / "ChinaTax" / "Codex" / (module + ".lean")
        if args.check:
            if not out.is_file() or out.read_text() != text:
                raise SystemExit(f"请重新生成 {out.relative_to(ROOT)}")
        elif not out.is_file() or out.read_text() != text:
            out.write_text(text)
        print(f"{law}：{count} 条原文、{n_rules} 条规则")


if __name__ == "__main__":
    main()
