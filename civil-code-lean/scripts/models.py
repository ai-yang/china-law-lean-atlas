"""Compile the reviewed Chinese rule tables to native Lean definitions."""
import argparse
import json
import re
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
KINDS = set("duty right forbid valid invalid power liability definition principle procedure status priority exception".split())
OPS = {"<": "lt", "<=": "le", "=": "eq", ">=": "ge", ">": "gt"}
TYPES = {"!": "neg", "&": "both", "/": "either"}
SIZE = 50


def lex(expr):
    return [s.strip() for s in re.split(r'([!&/()])', expr) if s.strip()]


class Parser:
    """Recursive descent: ! binds most tightly, followed by &, then /."""
    def __init__(self, expr):
        self.tokens = lex(expr)
        self.pos = 0

    def pop(self, token):
        if self.tokens[self.pos:self.pos + 1] == [token]:
            self.pos += 1
            return True
        return False

    def atom(self):
        if self.pop("!"):
            return ("neg", self.atom())
        if self.pop("("):
            expr = self.disjunction()
            if not self.pop(")"):
                raise ValueError("缺右括号")
            return expr
        if self.pos == len(self.tokens) or self.tokens[self.pos] in ")&/":
            raise ValueError("条件缺少操作数")
        token = self.tokens[self.pos]
        self.pos += 1
        if token == "*":
            return ("always",)
        match = re.fullmatch(r"([^<>=]+?)(<=|>=|=|<|>)([0-9]+)", token)
        if match:
            return ("compare", match[1].strip(), OPS[match[2]], int(match[3]))
        if any(x in token for x in "<>=*"):
            raise ValueError("数值比较须为名称、运算符和非负整数：" + token)
        return ("fact", token)

    def conjunction(self):
        result = self.atom()
        while self.pop("&"):
            result = ("both", result, self.atom())
        return result

    def disjunction(self):
        result = self.conjunction()
        while self.pop("/"):
            result = ("either", result, self.conjunction())
        return result

    def parse(self):
        result = self.disjunction()
        if self.pos != len(self.tokens):
            raise ValueError("多余的表达式：" + str(self.tokens[self.pos:]))
        return result


@dataclass(frozen=True)
class Rule:
    article: int
    para: int
    tree: tuple
    kind: str
    effect: str
    filename: str
    line: int


def read_rules():
    by_article = defaultdict(list)
    for f in sorted(ROOT.glob("rules/*.rules")):
        for n, line in enumerate(f.read_text().splitlines(), 1):
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            try:
                loc, expr, kind, effect = map(str.strip, line.split("|"))
                a, p = map(int, loc.split("."))
                if not effect or kind not in KINDS:
                    raise ValueError("效果缺失或类别错误")
                tree = Parser(expr).parse()
            except ValueError as e:
                raise ValueError(f"{f.name}:{n} {e}") from e
            by_article[a].append(Rule(a, p, tree, kind, effect, f.name, n))
    return dict(by_article)


def validate(articles, models):
    if set(models) != {a['number'] for a in articles}:
        missing = sorted(set(range(1, 1261)) - models.keys())
        raise ValueError(f"全典规则条号不符，缺失 {missing}")
    for a in articles:
        rules = models[a['number']]
        if len({(r.tree, r.kind, r.effect, r.para) for r in rules}) != len(rules):
            raise ValueError(f"第{a['number']}条规则重复")
        if {r.para for r in rules} != {p['number'] for p in a['paragraphs']}:
            raise ValueError(f"第{a['number']}条的款未全部覆盖或出现多余款号")
        if len({r.filename for r in rules}) != 1:
            raise ValueError(f"第{a['number']}条跨规则表重复登记")


def quote(text):
    return json.dumps(text, ensure_ascii=False)


def lean(t):
    op = t[0]
    if op == "always": return ".always"
    if op == "fact": return f"(.fact {quote(t[1])})"
    if op == "compare": return f"(.compare {quote(t[1])} .{t[2]} {t[3]})"
    if op == "neg": return f"(.neg {lean(t[1])})"
    return f"(.{op} {lean(t[1])} {lean(t[2])})"


def outputs(articles, models):
    # Small independent modules keep incremental rebuilds and editor navigation practical.
    modules, blocks = [], []
    for start in range(1, len(articles) + 1, SIZE):
        ids = list(range(start, min(start + SIZE, len(articles) + 1)))
        module = f"Arts{start:04}"
        modules.append("CivilCode.Codex." + module)
        lines = ["import CivilCode.Norm", "", "namespace CivilCode.Codex", "open CivilCode.Norm", ""]
        for i in ids:
            rules = models[i]
            lines.append(f"-- {articles[i-1]['label']} · rules/{rules[0].filename}:{rules[0].line}")
            lines.append(f"def art{i} : Array Rule := #[")
            lines.append(",\n".join(f"  ⟨{r.para}, {lean(r.tree)}, .{r.kind}, {quote(r.effect)}⟩" for r in rules))
            lines += ["]", ""]
        block = f"block{start}"
        lines += [f"def {block} : Array (Array Rule) := #[" + ", ".join(f"art{i}" for i in ids) + "]",
                  "", "end CivilCode.Codex"]
        blocks.append(block)
        yield ROOT / "CivilCode/Codex" / (module + ".lean"), "\n".join(lines) + "\n"
    index = [*("import " + m for m in modules), "", "namespace CivilCode.Codex", "open CivilCode.Norm", "",
             "def articles : Array (Array Rule) :=", "  " + " ++ ".join(blocks), "",
             "def forArticle (n : Nat) : Option (Array Rule) :=",
             "  if n = 0 then none else articles[n - 1]?", "", "end CivilCode.Codex"]
    yield ROOT / "CivilCode/Codex.lean", "\n".join(index) + "\n"


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--check", action="store_true")
    args = cli.parse_args()
    articles = json.loads((ROOT / "data/articles.json").read_text())
    models = read_rules()
    validate(articles, models)
    for path, content in outputs(articles, models):
        prev = path.read_text() if path.exists() else None
        if content != prev:
            if args.check: raise SystemExit(f"过期的 Lean 模型：{path}")
            path.parent.mkdir(exist_ok=True, parents=True)
            path.write_text(content)
    print(f"{len(models)} 条，{sum(map(len,models.values()))} 条规则均可追溯至来源段。")


if __name__ == "__main__":
    main()
