"""Rebuild the 38 articles of the VAT Law from the archived STA publication."""
import argparse
from hashlib import sha256
from html.parser import HTMLParser
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "raw" / "vat-law.html"
SOURCE_URL = "https://fgk.chinatax.gov.cn/zcfgk/c100009/c5237365/content.html"
SECOND_SOURCE = ROOT / "raw" / "vat-mof.html"


class Paragraphs(HTMLParser):
    def __init__(self):
        super().__init__()
        self.rows = []
        self.fragments = None

    def handle_starttag(self, tag, attrs):
        if tag == "p":
            self.fragments = []

    def handle_data(self, data):
        if self.fragments is not None:
            self.fragments.append(data)

    def handle_endtag(self, tag):
        if tag == "p" and self.fragments is not None:
            value = "".join(self.fragments).strip()
            if value:
                self.rows.append(value)
            self.fragments = None


def cn(number):
    digits = "零一二三四五六七八九"
    tens, ones = divmod(number, 10)
    if tens == 0:
        return digits[ones]
    return (digits[tens] if tens > 1 else "") + "十" + (digits[ones] if ones else "")


def extract(raw):
    parser = Paragraphs()
    parser.feed(raw.decode("utf-8"))
    articles = []
    chapter = None
    for row in parser.rows:
        if re.fullmatch(r"第[一二三四五六]章\s+.+", row):
            chapter = row
            continue
        if re.match(r"^第[一二三四五六七八九十]+条\s", row):
            number = len(articles) + 1
            if not row.startswith(f"第{cn(number)}条"):
                raise ValueError(f"nonconsecutive VAT article: {row[:10]}")
            articles.append({"number": number, "chapter": chapter, "text": row})
        elif articles:
            articles[-1]["text"] += "\n" + row
        if len(articles) == 38:
            break
    assert len(articles) == 38 and articles[-1]["text"].endswith("同时废止。")
    assert len(set(item["chapter"] for item in articles)) == 6
    return articles


def serialize(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    raw = SOURCE.read_bytes()
    articles = extract(raw)
    mirror = SECOND_SOURCE.read_bytes()
    for sta, mof in zip(articles, extract(mirror)):
        for field in ("chapter", "text"):
            if "".join(sta[field].split()) != "".join(mof[field].split()):
                raise ValueError(f"VAT source mismatch in article {sta['number']}, {field}")
    outputs = {
        ROOT / "articles.json": articles,
        ROOT / "provenance.json": {
            "title": "中华人民共和国增值税法",
            "publisher": "国家税务总局政策法规库",
            "url": SOURCE_URL,
            "raw": "raw/vat-law.html",
            "sha256": sha256(raw).hexdigest(),
            "retrieved": "2026-11-26",
            "adopted": "2024-12-25",
            "effective": "2026-01-01",
            "status": "全文有效",
            "articles": 38,
            "chapters": 6,
            "companion_regulation": "https://xzfg.moj.gov.cn/front/law/detail?LawID=1791",
            "cross_check": {
                "publisher": "财政部云南监管局（来源：中国人大网）",
                "url": "https://yn.mof.gov.cn/caizhengjiancha/202504/t20250415_3962046.htm",
                "raw": "raw/vat-mof.html",
                "sha256": sha256(mirror).hexdigest(),
                "method": "按条比较编章和全文，仅忽略排印空白",
            },
        },
    }
    for path, value in outputs.items():
        expected = serialize(value)
        if args.check:
            if path.read_bytes() != expected:
                raise SystemExit(f"VAT source comparison failed: {path.name}")
        else:
            path.write_bytes(expected)


if __name__ == "__main__":
    main()
