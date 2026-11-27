"""Rebuild all articles from the archived State Taxation Administration HTML."""
import argparse
import hashlib
import json
import re
import unicodedata
from html.parser import HTMLParser
from pathlib import Path

BASE = Path(__file__).resolve().parent
DIGITS = "〇一二三四五六七八九"


class Paragraphs(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.parts = []

    def handle_data(self, data):
        self.parts.append(data.replace("\r", "").replace("\n", ""))

    def handle_starttag(self, tag, attrs):
        if tag == "br":
            self.parts.append("\n")

    def handle_endtag(self, tag):
        if tag == "p":
            self.parts.append("\n")


def number(word):
    if "十" in word:
        tens, ones = word.split("十")
        return (DIGITS.index(tens) if tens else 1) * 10 + (DIGITS.index(ones) if ones else 0)
    return DIGITS.index(word)


def parse(source, start, end):
    content = source.split(start, 1)[1].split(end, 1)[0]
    parser = Paragraphs()
    parser.feed(content)
    articles = []
    chapter = ""
    for paragraph in "".join(parser.parts).splitlines():
        line = paragraph.strip()
        if not line:
            continue
        if re.match(r"^第[一二三四五六七八]+章", line):
            chapter = line
            continue
        found = re.match(r"^(第([一二三四五六七八九十]+)条)\s*(.*)", line)
        if found:
            n = number(found[2])
            if n != len(articles) + 1:
                raise ValueError(f"条号不连续 {n}")
            articles.append(dict(number=n, label=found[1], chapter=chapter, text=found[3]))
        elif articles:
            articles[-1]["text"] += "\n" + line
    if len(articles) != 60 or len({a["chapter"] for a in articles}) != 8:
        raise ValueError("期望八章，六十条")
    return articles


def normalized(text):
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", text))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    options = parser.parse_args()
    manifest = json.loads((BASE / "provenance.json").read_text())
    originals = []
    for source in manifest["sources"]:
        raw = (BASE / source["file"]).read_bytes()
        if hashlib.sha256(raw).hexdigest() != source["sha256"]:
            raise ValueError(f'{source["file"]} SHA-256 校验失败')
        originals.append(raw.decode("utf-8"))
    articles = parse(originals[0], '<div class="arc_cont">', '<div class="bot-btns-box">')
    check = parse(originals[1], '<!--tjsatB-->', '<!--tjsatE-->')
    for first, second in zip(articles, check):
        for field in ("text", "label", "chapter"):
            if normalized(first[field]) != normalized(second[field]):
                raise ValueError(f'两份发布文本在第{first["number"]}条的{field}不一致')
    encoded = json.dumps(articles, ensure_ascii=False, indent=2) + "\n"
    output = BASE / "articles.json"
    if options.check:
        if output.read_text(encoding="utf-8") != encoded:
            raise SystemExit("articles.json 已与原始快照不一致")
    else:
        output.write_text(encoded, encoding="utf-8")
    print("企业所得税法：八章、六十条，两份官方文本逐条校验通过")


if __name__ == "__main__":
    main()
