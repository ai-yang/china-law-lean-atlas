#!/usr/bin/env python3
"""Index explicit article, paragraph and item references in the Civil Code."""
import argparse
import json
import re
from pathlib import Path

DATA = Path(__file__).resolve().parents[1] / 'data'
DIGITS = '零一二三四五六七八九'
NUM = r'(?:[〇零一二两三四五六七八九十百千]+|[0-9]+)'
ARTICLE = rf'(?:本法)?第{NUM}条|本条|前条'
PARAGRAPH = rf'第{NUM}款|本款|前(?:{NUM})?款'
ITEM = rf'第{NUM}项'
UNIT = re.compile(
    rf'(?P<article>{ARTICLE})?(?P<paragraph>{PARAGRAPH})?(?P<item>{ITEM})?'
)
START = re.compile(rf'{ARTICLE}|{PARAGRAPH}|{ITEM}')
# Article 402 continues an item list across the noun modified by items 1–3.
CONNECTOR = re.compile(rf'规定的[^，。、；：]{{1,12}}?或者(?=第{NUM}项)|或者|以及|和|及|、|至|到')
LEVELS = ('book', 'division', 'chapter', 'section')
LEVEL_NAMES = {'编': 0, '分编': 1, '章': 2, '节': 3}
HIGHER_TOKEN = rf'(?:本法)?第{NUM}(?:分编|[编章节])|本(?:分编|[编章节])'
HIGHER = re.compile(rf'(?:{HIGHER_TOKEN})+')
CANDIDATE = re.compile(rf'前(?:{NUM})?[条款项]|本[条款项]|第[（(]?{NUM}[）)]?[条款项]')
GENERAL = re.compile(
    r'《[^《》]+》|宪法|本法|其他法律|法律(?:、行政法规)?(?:另有规定|有规定|规定)|'
    r'(?:参照适用|适用)[^，。；]{1,14}的有关规定'
)
TOPIC = re.compile(r'(?:(?:有关|关于)?(?!(?:有关|关于|所称|或者|和|以及|规定|没有|调整))'
                   r'[^，。；、的]{2,15})(?:的(?:有关)?规定|规定情形)')


def number(value):
    value = value.replace('两', '二').replace('〇', '零')
    if value.isascii():
        return int(value)
    total = 0
    digit = 0
    for char in value:
        if char in DIGITS:
            digit = DIGITS.index(char)
        else:
            total += (digit or 1) * {'十': 10, '百': 100, '千': 1000}[char]
            digit = 0
    return total + digit


def ordinal(token):
    return number(token[1:-1])


def location(article, paragraph=0, item=0):
    return {'article': article, 'paragraph': paragraph, 'item': item}


def parse_unit(match, source, previous):
    """Resolve one locator. An omitted item parent is kept as 0 if unspecified."""
    article, paragraph, item = match.groups()
    if article:
        if article == '本条':
            a = source['article']
        elif article == '前条':
            a = source['article'] - 1
        else:
            a = ordinal(article.removeprefix('本法'))
        p = 0
    elif previous:
        a = previous['article']
        p = previous['paragraph']
    elif paragraph and paragraph.startswith(('本', '前')):
        a, p = source['article'], 0
    else:
        raise ValueError('未明示条号或可继承的列举上文')
    paragraphs = [p]
    if paragraph:
        if paragraph == '本款':
            paragraphs = [source['paragraph']]
        elif paragraph.startswith('前'):
            n = number(paragraph[1:-1]) if len(paragraph) > 2 else 1
            paragraphs = list(range(source['paragraph'] - n, source['paragraph']))
            if not paragraphs or paragraphs[0] < 1:
                raise ValueError('前款超出本条范围')
        else:
            paragraphs = [ordinal(paragraph)]
    return [location(a, p, ordinal(item) if item else 0) for p in paragraphs]


def expand_range(first, last):
    fields = list(first)
    depth = max(i for i, field in enumerate(fields) if first[field])
    tail = max(i for i, field in enumerate(fields) if last[field])
    if depth != tail or any(first[k] != last[k] for k in fields[:depth]):
        raise ValueError('范围两端的层级或父定位不一致')
    key = fields[depth]
    if last[key] < first[key]:
        raise ValueError('范围倒置')
    return [dict(first, **{key: n}) for n in range(first[key], last[key] + 1)]


def read_expression(text, start, source):
    """Enumerate every target. Commas, semicolons and sentences reset scope."""
    targets = []
    end = start
    separator = None
    while True:
        match = UNIT.match(text, end)
        new = parse_unit(match, source, targets[-1] if targets else None)
        if separator in ('至', '到'):
            if len(new) != 1:
                raise ValueError('范围终点有多个指向')
            targets.extend(expand_range(targets[-1], new[0])[1:])
        else:
            targets.extend(new)
        end = match.end()
        join = CONNECTOR.match(text, end)
        if not join or not START.match(text, join.end()):
            return end, targets
        separator = join.group()
        end = join.end()


def occurrences(text, source):
    references, review = [], []
    covered = set()

    def row(start, end):
        return dict(source=source, start=start, end=end, quote=text[start:end])

    def flag(match, kind):
        start, end = match.span()
        if all(i not in covered for i in range(start, end)):
            review.append(dict(row(start, end), kind=kind))
            covered.update(range(start, end))

    # Separately collect hierarchy labels so a reference to a book or section is
    # never mistaken for a reference to every numbered article inside it.
    for match in HIGHER.finditer(text):
        flag(match, 'higher_level')

    pos = 0
    while match := START.search(text, pos):
        start = match.start()
        try:
            end, targets = read_expression(text, start, source)
        except ValueError:
            flag(match, 'unresolved_locator')
            pos = match.end()
            continue
        references.extend(dict(row(start, end), target=target) for target in targets)
        covered.update(range(start, end))
        pos = end

    for match in CANDIDATE.finditer(text):
        flag(match, 'unresolved_locator')
    for match in GENERAL.finditer(text):
        flag(match, 'general_or_external')
    return references, review


def hierarchy_catalog(articles):
    nodes = set()
    for article in articles:
        path = tuple(article[k] for k in LEVELS)
        for depth, value in enumerate(path):
            if value:
                nodes.add(path[:depth + 1] + (None,) * (3 - depth))
    return nodes


def hierarchy_target(quote, tail, article, nodes):
    """Match a hierarchy path, including an omitted division when uniquely determined."""
    parts = re.findall(HIGHER_TOKEN, quote)
    candidates = nodes
    depth = -1
    for part in parts:
        token = part.removeprefix('本法')
        suffix = '分编' if token.endswith('分编') else token[-1]
        next_depth = LEVEL_NAMES[suffix]
        if next_depth <= depth:
            return None, ''
        if token.startswith('本'):
            prefix = tuple(article[k] for k in LEVELS[:next_depth + 1])
            candidates = {p for p in candidates if p[:next_depth + 1] == prefix}
        else:
            candidates = {p for p in candidates
                          if p[next_depth] and p[next_depth].split()[0] == token}
        depth = next_depth
    paths = [p for p in candidates if p[depth] and not any(p[depth + 1:])]
    if len(paths) != 1:
        return None, ''
    path = paths[0]
    # 本编通则、本法第三编有关物业服务合同 etc. qualify a numbered ancestor
    # with an actual heading. Match only a unique full descendant title.
    named = []
    for child in candidates:
        if child == path:
            continue
        title = next(name for name in reversed(child) if name).split(maxsplit=1)
        if len(title) != 2:
            continue
        match = re.match(rf'(?:有关|关于)?{re.escape(title[1])}(?=的|有关|以及)', tail)
        if match:
            named.append((child, match[0]))
    if len(named) == 1:
        path, qualifier = named[0]
    else:
        qualifier = ''
    return dict(zip(LEVELS, path)), qualifier


def compile_index(articles):
    refs, hierarchy, review = [], [], []
    nodes = hierarchy_catalog(articles)
    for article in articles:
        for p in article['paragraphs']:
            units = [(0, p['text'])] + [(i['number'], i['text']) for i in p['items']]
            for item, text in units:
                found, pending = occurrences(text, location(article['number'], p['number'], item))
                refs.extend(found)
                for row in pending:
                    if row['kind'] == 'higher_level':
                        target, qualifier = hierarchy_target(
                            row['quote'], text[row['end']:], article, nodes)
                        if target:
                            del row['kind']
                            row.update(end=row['end'] + len(qualifier),
                                       quote=row['quote'] + qualifier, target=target)
                            hierarchy.append(row)
                            topic = TOPIC.match(text, row['end'])
                            if not qualifier and topic:
                                review.append(dict(source=row['source'], start=row['start'],
                                                   end=topic.end(), quote=text[row['start']:topic.end()],
                                                   kind='topic_within_node'))
                            continue
                    review.append(row)
    return refs, hierarchy, {
        'scope': {
            'higher_level': '编、分编、章、节指针未能唯一匹配目录节点。能唯一匹配的见 hierarchy_references.json，定位节点仅限原文明示范围，不展开为其下各条，也不据此判断所有条款均适用。',
            'general_or_external': '命中书名号、宪法、本法及部分法律规定或有关规定等模式，含用语说明。泛指、外法与主题引用仅作抽样式索引。',
            'topic_within_node': '章编可以定位，随后限定的主题须结合具体条款审阅。',
            'unresolved_locator': '条款项指针疑似省略父定位或不属于已实现语法，需对照原文核查。',
            'offsets': 'start/end 为 source 指向的款或项 text 中从 0 起的 Unicode 字符半开区间。',
            'limits': '未按语义识别全部指代、转致、例外或外部法律；目标存在性与效力、适用性分别核查。'
        },
        'occurrences': review,
    }


def check_regressions(refs, hierarchy):
    """Hand-read expectations from the pinned enactment, independent of the parser."""
    expected = {
        278: [(278, 1, 6), (278, 1, 7), (278, 1, 8), (278, 1, 0)],
        311: [(311, 1, 0), (311, 1, 0), (311, 2, 0)],
        402: [(395, 1, 1), (395, 1, 2), (395, 1, 3), (395, 1, 5)],
        602: [(510, 0, 0), (511, 0, 4)],
        617: [(582, 0, 0), (583, 0, 0), (584, 0, 0)],
        626: [(510, 0, 0), (511, 0, 2), (511, 0, 5)],
        1026: [(1025, 0, 2)],
        1103: [(1093, 0, 3), (1094, 0, 3), (1098, 0, 0), (1100, 1, 0)],
        1125: [(1125, 1, 3), (1125, 1, 4), (1125, 1, 5), (1125, 1, 0)],
        1176: [(1198, 0, 0), (1199, 0, 0), (1200, 0, 0), (1201, 0, 0)],
    }
    for source, targets in expected.items():
        actual = [tuple(row['target'][k] for k in ('article', 'paragraph', 'item'))
                  for row in refs if row['source']['article'] == source]
        if actual != targets:
            raise SystemExit(f'第{source}条指向与已核验样例不一致: {actual}')
    expected_headings = {
        108: ['第四章　非法人组织', '第一节　一般规定'],
        285: ['第二十四章　物业服务合同'],
        439: ['第一节　动产质权', '第二节　最高额抵押权'],
        467: ['第一分编　通则', '第三编　合同'],
        1001: ['第一编　总则', '第五编　婚姻家庭', '第四编　人格权'],
    }
    for source, headings in expected_headings.items():
        rows = (row for row in hierarchy if row['source']['article'] == source)
        actual = [next(row['target'][k] for k in reversed(LEVELS) if row['target'][k])
                  for row in rows]
        if actual != headings:
            raise SystemExit(f'第{source}条目录指向与已核验样例不一致: {actual}')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='offline byte comparison')
    args = parser.parse_args()
    articles = json.loads((DATA / 'articles.json').read_text(encoding='utf-8'))
    refs, hierarchy, review = compile_index(articles)
    check_regressions(refs, hierarchy)
    for filename, obj in [('references.json', refs), ('hierarchy_references.json', hierarchy),
                          ('reference_review.json', review)]:
        path = DATA / filename
        encoded = (json.dumps(obj, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
        if args.check:
            if not path.is_file() or path.read_bytes() != encoded:
                raise SystemExit(f'out of date: {path}; rebuild with python3 scripts/references.py')
        else:
            path.write_bytes(encoded)
    print(f'{len(refs)} references, {len(hierarchy)} hierarchy references, '
          f'{len(review["occurrences"])} review occurrences')


if __name__ == '__main__':
    main()
