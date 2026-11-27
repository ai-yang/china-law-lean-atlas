"""Build or check a lossless article index from the pinned SPP HTML (Python 3)."""
import argparse
import hashlib
import json
import re
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data/source/spp-20200602.html"
HTML_SHA256 = "baf60cd0e4f3e3ffc2ca6533731fc8faa246db0b47b694ef00fa0053cf56b462"
PDF = ROOT / "data/source/civil-code-2020.pdf"
PDF_SHA256 = "1996a6f1a208d69f3f1664c23d55c56c2e331c9f5d399aca425b29fbf5891afb"
NUM = r"[零一二三四五六七八九十百千]+"
ARTICLE = re.compile(rf"^(第({NUM})条)　(.+)$")
HEADING = re.compile(rf"^第{NUM}(分编|编|章|节|目)　.+$")
ITEM = re.compile(rf"^(（({NUM})）)(.+)$")
LEVEL = {"编": "book", "分编": "division", "章": "chapter", "节": "section", "目": "subsection"}
BOOK_START = "第一编　总则"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def numeral(value):
    total = digit = 0
    for c in value:
        if c in "十百千":
            total += (digit or 1) * {"十": 10, "百": 100, "千": 1000}[c]
            digit = 0
        else:
            digit = "零一二三四五六七八九".index(c)
    return total + digit


class Paragraphs(HTMLParser):
    def __init__(self):
        super().__init__()
        self.current = None
        self.rows = []

    def handle_starttag(self, tag, attrs):
        if tag == "p":
            self.current = []

    def handle_data(self, data):
        if self.current is not None:
            self.current.append(data)

    def handle_endtag(self, tag):
        if tag == "p" and self.current is not None:
            self.rows.append("".join(self.current).strip())
            self.current = None


def statute_rows(raw):
    parser = Paragraphs()
    parser.feed(raw.decode("utf-8"))
    parser.close()
    rows = parser.rows
    start = rows.index(BOOK_START, rows.index(BOOK_START) + 1)
    end = next(i for i in range(start, len(rows)) if rows[i].startswith("第一千二百六十条　"))
    body = rows[start:end + 1]
    toc = rows[rows.index("目录") + 1:start]
    require(toc == [r for r in body if HEADING.fullmatch(r) or r == "附则"],
            "目录与正文标题序列不一致")
    return body


def article_lines(article):
    for paragraph in article["paragraphs"]:
        yield paragraph["text"]
        for item in paragraph["items"]:
            yield item["label"] + item["text"]


def render(articles):
    """Reconstruct every heading and source paragraph, including printed labels."""
    former = {}
    for a in articles:
        for level in LEVEL.values():
            if former.get(level) != a[level] and a[level] is not None:
                yield a[level]
        lines = iter(article_lines(a))
        yield a["label"] + "　" + next(lines)
        yield from lines
        former = a


def build(rows):
    path = dict.fromkeys(LEVEL.values())
    articles = []
    for row in rows:
        heading = HEADING.fullmatch(row)
        if heading or row == "附则":
            level = LEVEL[heading[1]] if heading else "book"
            keys = list(path)
            for deeper in keys[keys.index(level) + 1:]:
                path[deeper] = None
            path[level] = row
            continue

        start = ARTICLE.fullmatch(row)
        if start:
            n = numeral(start[2])
            require(n == len(articles) + 1, f"条号不连续 {row}")
            articles.append(dict(number=n, label=start[1], **path, paragraphs=[]))
            row = start[3]

        require(articles and row, "正文结构异常")
        paragraphs = articles[-1]["paragraphs"]
        item = ITEM.fullmatch(row)
        if item:
            require(paragraphs, "列项缺少引导段")
            items = paragraphs[-1]["items"]
            n = numeral(item[2])
            require(n == len(items) + 1, f"列项不连续 {row}")
            items.append(dict(number=n, label=item[1], text=item[3]))
        else:
            paragraphs.append(dict(number=len(paragraphs) + 1, text=row, items=[]))

    require(len(articles) == 1260, "条文总数错误")
    require(list(render(articles)) == rows, "结构化后无法逐段还原原始正文")
    for article in articles:
        article["text"] = "\n".join(article_lines(article))
    return articles


def cross_check_pdf(rows):
    # The government PDF and the SPP HTML have different line breaks.
    try:
        import fitz  # PyMuPDF
    except ImportError as e:
        raise SystemExit("--check-pdf 需要安装 PyMuPDF 的 Python 环境") from e
    with fitz.open(PDF) as document:
        pages = []
        for i, page in enumerate(document, 1):
            lines = [line.strip() for line in page.get_text().splitlines()]
            footer = f"－{i}－"
            require(lines.count(footer) == 1, f"PDF 第 {i} 页页码异常")
            pages.extend(line for line in lines if line != footer)
    full_text = re.sub(r"\s+", "", "".join(pages))
    body_start = "第一编总则第一章基本规定第一条"
    require(full_text.count(body_start) == 1, "PDF 正文起点异常")
    pdf_body = full_text[full_text.index(body_start):]
    html_body = re.sub(r"\s+", "", "".join(rows))
    require(pdf_body == html_body, "PDF 与 HTML 的标题或条文存在差异")
    print(f"两份快照的正文（含标题）共 {len(html_body)} 个非空白字符，逐字相同。")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--check", action="store_true", help="check existing JSON without writing")
    cli.add_argument("--check-pdf", action="store_true",
                     help="add an independent text comparison (requires PyMuPDF)")
    args = cli.parse_args()
    raw = RAW.read_bytes()
    require(hashlib.sha256(raw).hexdigest() == HTML_SHA256, "来源快照摘要不匹配")
    require(hashlib.sha256(PDF.read_bytes()).hexdigest() == PDF_SHA256, "PDF 来源快照摘要不匹配")
    rows = statute_rows(raw)
    if args.check_pdf:
        cross_check_pdf(rows)
    articles = build(rows)
    books = Counter(a["book"] for a in articles)
    require(list(books.values()) == [204, 258, 526, 51, 79, 45, 95, 2], "分编条数错误")
    paragraphs = [p for a in articles for p in a["paragraphs"]]
    output = (json.dumps(articles, ensure_ascii=False, indent=2) + "\n").encode()
    target = ROOT / "data/articles.json"
    if args.check:
        require(target.read_bytes() == output, "已有 JSON 与再生内容不一致")
    else:
        target.write_bytes(output)
    print(f"{len(articles)} 条，{len(paragraphs)} 个自然段（含单段条文），"
          f"{sum(len(p['items']) for p in paragraphs)} 个列项。原文 {len(rows)} 行逐行还原。")


if __name__ == "__main__":
    main()
