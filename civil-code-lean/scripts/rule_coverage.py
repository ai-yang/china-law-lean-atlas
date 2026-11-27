#!/usr/bin/env python3
"""Bind the implemented Lean rules to the article text against which they were reviewed."""
import argparse
import hashlib
import json
import re
from pathlib import Path
from models import SIZE, read_rules, validate

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"
OUTPUT = DATA / "rule_coverage.json"
CAPACITY = "CivilCode.Capacity"
DEPOSIT = "CivilCode.Deposit"

# Each entry states the legal question that the declarations actually decide.
# A partial model counts once even where several declarations implement the article.
RULES = {
    17: (CAPACITY, "行为时已满十八周岁为成年；年龄身份与劳动收入例外分别判断。",
         "输入为已认定周岁，出生时间及证据另行核实。",
         ["adult", "workingMinor"]),
    18: (CAPACITY, "完全辨认的成年人、年满十六且以自己劳动收入为主要生活来源的未成年人进入完全行为能力分支。",
         "是否以劳动收入为主要生活来源由外部认定；只能部分辨认且满足劳动收入条件的十六、十七岁者返回待审查。",
         ["classify", "assess", "workingMinor", "searchIndependentMinors_result"]),
    19: (CAPACITY, "八周岁以上未成年人限制行为能力的一般分类、纯获利益或相适应的独立行为及同意、追认分支。",
         "结合第18、21条处理特别情形；仅评估本人实施的行为，相适应性是外部事实。",
         ["classify", "assess", "limitedIndependent", "spcGameCardCase"]),
    20: (CAPACITY, "未满八周岁归入无民事行为能力，与第144条组合检查亲自实施的行为。",
         "法定代理人代理的效力不在此规则内。",
         ["classify", "underEight_personalAct"]),
    21: (CAPACITY, "不能辨认自己行为的成年人及八周岁以上未成年人归入无行为能力。",
         "辨认能力为已查明事实；代理实施、法院认定或恢复行为能力的程序另行处理。",
         ["classify", "absentUnderstanding"]),
    22: (CAPACITY, "仅能部分辨认自己行为的成年人归入限制行为能力；结合第145条处理本人实施的行为。",
         "精神状况、与行为相适应性由外部认定；未模拟法定代理人代为实施的行为。",
         ["classify", "assess", "limitedIndependent"]),
    143: (CAPACITY, "逐项检查相应行为能力、真实意思表示、符合强制性规定及公序良俗。",
          "清单取值只表示本条要件是否俱足。例外、其他效力瑕疵和特别法另行审查。",
          ["meetsArt143"]),
    144: (CAPACITY, "无行为能力人亲自实施的民事法律行为进入本条的无效分支。",
          "法定代理人代为实施的行为超出本分支。",
          ["assess", "underEight_personalAct"]),
    145: (CAPACITY, "限制行为能力人的独立行为、需同意或追认的行为，以及催告期届满沉默和善意相对人撤销通知的先后效果。",
          "限本人实施；相适应性、善意、送达和法定三十日期间届满情况均由外部认定。",
          ["assess", "advance", "limitedIndependent", "ratificationOrderMatters", "spcGameCardCase"]),
    586: (DEPOSIT, "以实际给付金额为基数，计算不超过主合同标的额百分之二十的有效定金和超额部分。",
          "定金性质及标的额已确定；按分输入，用五分之一分精确表达，不据此决定超额款项的返还。",
          ["effectiveFifths", "excessFifths", "cap", "withinCap", "noFurtherIncrease", "accountsForAllPaid"]),
    587: (DEPOSIT, "适用定金条款时区分履行、给付方或收受方违约致合同目的落空的效果。",
          "归责、因果关系、合同目的落空及是否适用该罚则均须先认定；双方违约、部分履行、免责及其他损失另审。",
          ["outcome", "doubleReturnAtCap"]),
}


RULES.update({
    278: ("CivilCode.OwnersVote", "按人数与专有面积分别计算双重表决门槛。",
          "参与者、权属和面积在外部认定。", ["decideVote", "passedRequiresQuorum", "passingForRepairsRequiresThreeQuarters"]),
    301: ("CivilCode.OwnersVote", "计算按份共有三分之二、共同共有全体同意的门槛。",
          "另有约定时转用约定。", ["coownerConsent"]),
    510: ("CivilCode.ContractGaps", "区分原约定、补充协议及相关条款或交易习惯的求值顺序。",
          "解释合同内容所得的具体值由外部输入。", ["fill", "agreedFirst", "cannotSkipUnknownSupplement"]),
    511: ("CivilCode.ContractGaps", "计算第2、4、5项在510条穷尽后的价款、期限与方式。",
          "市场价、政府定价、适合合同目的的方式由外部确定。", ["salePrice", "deliveryDeadline", "paymentMethod", "regulatedAtLastStep"]),
    602: ("CivilCode.ContractGaps", "沿510、511条第4项确定买卖交付期限。",
          "必要准备时间的具体长短依事实认定。", ["deliveryDeadline"]),
    626: ("CivilCode.ContractGaps", "分别补全价款和支付方式。",
          "以合同有效及输入事实已查明为前提，强制价格规范对已订合同效力另审。", ["salePrice", "paymentMethod"]),
})


def source_hash(article):
    # The corpus text retains paragraph breaks and item labels.
    return hashlib.sha256(article["text"].encode("utf-8")).hexdigest()


def check_symbols():
    for module in {rule[0] for rule in RULES.values()}:
        path = ROOT / (module.replace(".", "/") + ".lean")
        source = path.read_text(encoding="utf-8")
        if f"namespace {module}\n" not in source:
            raise SystemExit(f"{path}: 缺少命名空间 {module}")
        symbols = set(re.findall(r"^(?:def|theorem)\s+(\w+)", source, re.MULTILINE))
        for number, (owner, _, _, names) in RULES.items():
            if owner == module and (missing := set(names) - symbols):
                raise SystemExit(f"第{number}条需要核对 Lean 声明 {sorted(missing)}")


def read_item_maps(articles, models):
    """Turn paragraph-local rule indices into the one-based indices printed by the CLI."""
    expected = {(a["number"], p["number"]): len(p["items"]) for a in articles
                for p in a["paragraphs"] if p["items"]}
    maps = {}
    for path in sorted((ROOT / "rules").glob("*.map")):
        for line_number, line in enumerate(path.read_text().splitlines(), 1):
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            loc, *groups = line.split("|")
            a, p = map(int, loc.split("."))
            if (a, p) in maps or expected.get((a, p)) != len(groups):
                raise ValueError(f"{path.name}:{line_number} 列项数或定位错误")
            options = [i for i, r in enumerate(models[a], 1) if r.para == p]
            result = []
            for item, group in enumerate(groups, 1):
                ids = list(map(int, group.split(",")))
                if len(ids) != len(set(ids)) or not all(1 <= n <= len(options) for n in ids):
                    raise ValueError(f"列项映射 {a}.{p}.{item} 指向无效规则")
                result.append({"item": item, "rules": [options[n-1] for n in ids]})
            maps[a,p] = result
    if maps.keys() != expected.keys():
        raise ValueError(f"缺少列项映射 {set(expected)-set(maps)}")
    return maps


def compile_coverage(articles):
    if [a["number"] for a in articles] != list(range(1, 1261)):
        raise SystemExit("法典条号或结构版本已变，请核实覆盖范围。")
    models = read_rules()
    validate(articles, models)
    items = read_item_maps(articles, models)
    rows = []
    for article in articles:
        number = article["number"]
        rules = models[number]
        row = {
            "article": number,
            "status": "executable_norms",
            "lean": f"CivilCode.Codex.art{number}",
            "module": f"CivilCode.Codex.Arts{((number-1)//SIZE)*SIZE+1:04}",
            "rules": len(rules),
            "paragraphs": sorted({r.para for r in rules}),
            "rule_source": f"rules/{rules[0].filename}:{rules[0].line}",
            "reviewed_body_sha256": source_hash(article),
        }
        row["item_mapping"] = {
            str(p["number"]): items[number, p["number"]]
            for p in article["paragraphs"] if p["items"]
        }
        if number in RULES:
            module, scope, limits, names = RULES[number]
            row["specialized"] = dict(scope=scope, limits=limits, lean=[f"{module}.{name}" for name in names])
        rows.append(row)
    return {
        "scope": "通用模型以单条规则所列事实和数值为输入，返回法律效果的适用状态。部分条文另有专用计算或时序模型。",
        "hash_definition": "对 articles.json 每条的 text 进行 UTF-8 SHA-256，包括款项换行及项号。",
        "counts": {"executable_articles": len(rows), "executable_rules": sum(map(len, models.values())),
                   "paragraphs": sum(len(r["paragraphs"]) for r in rows), "mapped_items": sum(map(len, items.values())), "specialized_articles": len(RULES)},
        "articles": rows,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="离线比对已提交的规则覆盖表")
    mode.add_argument("--accept-reviewed-text", action="store_true",
                      help="已复核法条与模型后，更新变更条文的指纹")
    args = parser.parse_args()
    articles = json.loads((DATA / "articles.json").read_text(encoding="utf-8"))
    check_symbols()
    result = compile_coverage(articles)
    rendered = json.dumps(result, ensure_ascii=False, indent=2) + "\n"
    if OUTPUT.exists():
        old = json.loads(OUTPUT.read_text(encoding="utf-8"))
        old_hashes = {r["article"]: r["reviewed_body_sha256"] for r in old["articles"]
                      if "reviewed_body_sha256" in r}
        changed = [r["article"] for r in result["articles"]
                   if r["article"] in old_hashes and
                   r.get("reviewed_body_sha256") != old_hashes[r["article"]]]
        if changed and not args.accept_reviewed_text:
            raise SystemExit(f"第 {changed} 条建模文本变化，请复核 Lean 规则后使用 --accept-reviewed-text")
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_bytes() != rendered.encode("utf-8"):
            raise SystemExit("规则覆盖表与当前语料或 Lean 映射不符，请复核 scripts/rule_coverage.py")
    else:
        OUTPUT.write_text(rendered, encoding="utf-8")
    print(f"全部 {len(articles)} 条均已绑定 Lean 声明和正文指纹，{len(RULES)} 条另含专用模型。")


if __name__ == "__main__":
    main()
