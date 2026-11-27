"""从固定官方快照重建正文与附表。--check 进行离线字节哈希及派生文件核对。"""
import argparse
import hashlib
import json
import re
from html import unescape
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SOURCES = [
    ("raw/law.html", "国家税务总局政策法规库", "https://fgk.chinatax.gov.cn/zcfgk/c100009/c5193028/content.html"),
    ("raw/tables.html", "北京市通州区人大常委会", "https://renda.bjtzh.gov.cn/renda/zlk/flfg/2026052914082770955/index.shtml"),
]
DIGITS = "零一二三四五六七八九"


def chinese(i):
    if i < 10:
        return DIGITS[i]
    return (DIGITS[i // 10] if i >= 20 else "") + "十" + (DIGITS[i % 10] if i % 10 else "")


def plain(fragment):
    return unescape(re.sub(r"<[^>]*>", "", fragment)).strip()


def paragraphs(fragment):
    return [plain(p) for p in re.findall(r"<p\b[^>]*>(.*?)</p>", fragment, re.S | re.I)]


def articles():
    page = (ROOT / SOURCES[0][0]).read_text(encoding="utf-8")
    body = page.split('class="arc_cont"', 1)[1].split('class="tinymce-material"', 1)[0]
    results = []
    for paragraph in paragraphs(body):
        if re.match("^第[一二三四五六七八九十]+条", paragraph):
            number = len(results) + 1
            label = f"第{chinese(number)}条"
            assert paragraph.startswith(label)
            results.append({"number": number, "text": paragraph})
        elif paragraph and results:
            results[-1]["text"] += "\n" + paragraph
    assert len(results) == 22
    second_source = (ROOT / SOURCES[1][0]).read_text(encoding="utf-8")
    other = paragraphs(second_source)
    start = next(i for i, line in enumerate(other) if re.match("^第一条", line))
    end = next(i for i, line in enumerate(other[start:], start) if "第二十二条" in line)
    reference = re.sub(r"\s", "", "".join(other[start:end + 1]))
    reconstructed = re.sub(r"\s", "", "".join(a["text"] for a in results))
    assert reconstructed == reference, "两个官方载本的正文有差异。"
    return results


def tables():
    page = (ROOT / SOURCES[1][0]).read_text(encoding="utf-8")
    result = []
    for i, levels in [(1, 7), (2, 5)]:
        title = "个人所得税税率表" + chinese(i)
        section = page.split(title, 1)[1]
        table = re.search(r"<table\b[^>]*>(.*?)</table>", section, re.S)
        rows = [
            [plain(cell) for cell in re.findall(r"<td\b[^>]*>(.*?)</td>", row, re.S)]
            for row in re.findall(r"<tr\b[^>]*>(.*?)</tr>", table[1], re.S)
        ]
        assert len(rows) == levels + 1 and len(rows[0]) == 3
        notes = [p for p in paragraphs(section[table.end():]) if p][:2 if i == 1 else 1]
        assert all("注" in note for note in notes)
        caption = re.search("（([^）]+适用)）", plain(section[:table.start()]))[1]
        bands = []
        previous = 0
        for j, (rank, wording, rate) in enumerate(rows[1:], start=1):
            bounds = list(map(int, re.findall(r"\d+", wording)))
            assert int(rank) == j
            if j > 1:
                assert bounds[0] == previous
            upper = bounds[-1] if j < levels else None
            if upper is not None:
                assert upper > previous
            bands.append(dict(level=j, text=wording, lower_yuan=previous, upper_yuan=upper, rate_percent=int(rate)))
            previous = upper
        result.append(dict(title=title, applies_to=caption, columns=rows[0], bands=bands, notes=notes))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    meta = dict(law="中华人民共和国个人所得税法", latest_amendment="2018-08-31",
                revision_effective="2019-01-01", snapshot_date="2026-11-26",
                amendment_decision="https://guangxi.chinatax.gov.cn/xwdt/ztzl/lszt/gsgg/zcwj/202206/t20220607_368114.html",
                version_note="2018年修法决定自2019年1月1日起施行。部分计税规则于2018年第四季度先行。此模型对应修法全面施行后的正文。",
                sources=[dict(file=f, publisher=p, url=u, sha256=hashlib.sha256((ROOT / f).read_bytes()).hexdigest())
                         for f, p, u in SOURCES])
    for name, payload in [("articles.json", articles()), ("tables.json", tables()), ("provenance.json", meta)]:
        encoded = json.dumps(payload, ensure_ascii=False, indent=2) + "\n"
        if args.check:
            if (ROOT / name).read_text(encoding="utf-8") != encoded:
                raise SystemExit(f"快照或派生结构发生变化：{name}")
        else:
            (ROOT / name).write_text(encoded, encoding="utf-8")
    print("个税法原文 22 条、两张税率表共 12 档及表注已核对")


if __name__ == "__main__":
    main()
