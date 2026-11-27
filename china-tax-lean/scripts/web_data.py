"""从已校验的法条底本及 Lean 规则表生成静态网页数据。"""
import argparse
import json

from build_models import LAWS, ROOT, read_rules


def build():
    laws = {}
    for key, (_, count) in LAWS.items():
        base = ROOT / "data" / key
        articles = json.loads((base / "articles.json").read_text())
        provenance = json.loads((base / "provenance.json").read_text())
        source = provenance["url"] if "url" in provenance else provenance["sources"][0]["url"]
        rules = read_rules(key)
        if [a["number"] for a in articles] != list(range(1, count + 1)) or len(rules) != count:
            raise ValueError(f"{key} 法条和条件规则不匹配")
        for a in articles:
            a["rules"] = [dict(tree=tree, kind=kind, effect=effect)
                          for tree, kind, effect in rules[a["number"]]]
        title = provenance.get("title", provenance.get("law"))
        laws[key] = dict(title=title.removeprefix("中华人民共和国"), source=source, articles=articles)
    tables = json.loads((ROOT / "data/pit/tables.json").read_text())
    return {"laws": laws, "tables": tables}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    payload = build()
    text = json.dumps(payload, ensure_ascii=False, separators=(",", ":")) + "\n"
    target = ROOT / "web/dist/data.json"
    if args.check:
        if not target.exists() or target.read_text() != text:
            raise SystemExit("网页数据与原文或规则表不一致。请运行 python3 scripts/web_data.py。")
    else:
        target.write_text(text)
    print("网页数据已核对：" + "；".join(
        f"{law['title']} {len(law['articles'])} 条 / {sum(len(a['rules']) for a in law['articles'])} 项规则"
        for law in payload["laws"].values()))


if __name__ == "__main__":
    main()
