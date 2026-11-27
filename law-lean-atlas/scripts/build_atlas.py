"""Build a traceable graph from the two versioned Lean research projects."""
import argparse
import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LAW_NAMES = {"civil": "民法典", "pit": "个人所得税法", "vat": "增值税法", "cit": "企业所得税法"}
EXPECTED_ARTICLES = {"civil": 1260, "pit": 22, "vat": 38, "cit": 60}
DIGITS = "零一二三四五六七八九"
NUM = r"[零〇一二三四五六七八九十百千0-9]+"
ARTICLE_PREFIX = re.compile(rf"^第({NUM})条[\s　]*")
REF_UNIT = rf"第({NUM})条(?:第({NUM})款)?"
TAX_REFERENCE = re.compile("本法" + REF_UNIT + "(?:、" + REF_UNIT + ")*")
TAX_LOCAL_REFERENCE = re.compile(
    rf"(前两款|前款|本条)(?:第({NUM})款)?((?:第{NUM}项(?:[至、]第{NUM}项)*)?)"
)
# Short editorial search labels for commonly linked articles. Other titles are
# excerpts from their own text, avoiding unsourced statutory article headings.
TITLES = {
    "civil": {1:"立法目的与依据", 54:"个体工商户", 102:"非法人组织", 209:"不动产物权登记",
              243:"不动产征收与补偿", 510:"合同约定的补充", 595:"买卖合同", 657:"赠与合同",
              658:"赠与撤销与公益例外", 667:"借款合同", 703:"租赁合同", 862:"技术转让与许可",
              1067:"抚养费与赡养费", 1176:"自甘风险", 1260:"施行与旧法废止"},
    "pit": {1:"居民个人与纳税年度",2:"应税所得项目",3:"所得税率",6:"所得额与扣除",
            7:"境外税额抵免",8:"纳税调整",9:"扣缴义务",15:"涉税信息与登记",19:"法律责任",20:"征收管理"},
    "vat": {3:"纳税人与应税交易",4:"境内应税交易",5:"视同应税交易",6:"非应税交易",
            10:"法定税率",15:"境外交易扣缴",19:"市场价格",20:"销售额核定",21:"留抵处理",
            36:"征收管理",37:"法律责任",38:"施行与旧条例废止"},
    "cit": {1:"纳税主体与除外",3:"应税所得范围",4:"企业所得税率",6:"收入总额",9:"公益性捐赠扣除",
            10:"不得扣除的支出",19:"非居民企业所得额",23:"境外税额抵免",24:"间接抵免",
            27:"减免税所得",37:"非居民企业源泉扣缴",39:"扣缴与追缴",41:"关联交易调整",
            45:"受控外国企业",49:"征收管理",51:"非居民企业纳税地点",53:"纳税年度",60:"施行与旧规废止"},
}


def load(path):
    return json.loads(path.read_text(encoding="utf-8"))


def number(s):
    if s.isdigit():
        return int(s)
    total = digit = 0
    for c in s.replace("〇", "零"):
        if c in DIGITS:
            digit = DIGITS.index(c)
        else:
            total += (digit or 1) * {"十": 10, "百": 100, "千": 1000}[c]
            digit = 0
    return total + digit


def loc_name(loc):
    return "".join(f"第{loc[k]}{name}" for k, name in [
        ("article", "条"), ("paragraph", "款"), ("item", "项")] if loc.get(k))


def civil_unit(article, loc):
    if not loc.get("paragraph"):
        if loc.get("item"):
            return next(i["text"] for p in article["paragraphs"]
                        for i in p["items"] if i["number"] == loc["item"])
        return article["text"]
    p = article["paragraphs"][loc["paragraph"] - 1]
    return p["items"][loc["item"] - 1]["text"] if loc["item"] else p["text"]


def quote(node, text, location):
    return dict(node=node, quote=text, location=location)


def clause(text, start, end):
    left = max(text.rfind(mark, 0, start) for mark in "。；\n") + 1
    tail = re.search("[。；\n]", text[end:])
    return text[left:end + tail.start() + 1 if tail else len(text)].strip()


def ref_edge(source, target, label, quotation, reason, **extra):
    return dict(source=source, target=target, type="citation", label=label,
                reason=reason, evidence=f"{quotation['location']}  「{quotation['quote']}」",
                quotes=[quotation], **extra)


def add_civil_refs(civil, indexed, edges):
    for record in civil["references"]:
        s, t = record["source"], record["target"]
        source, target = f"civil:{s['article']}", f"civil:{t['article']}"
        unit = civil_unit(civil["articles"][s["article"]-1], s)
        if unit[record["start"]:record["end"]] != record["quote"]:
            raise ValueError(f"民法引文已改变 {s}")
        text = clause(unit, record["start"], record["end"])
        cite = quote(source, text, "民法典" + loc_name(s))
        label = "条内指引" if source == target else "条文明引"
        target_label = "民法典" + loc_name(t)
        edge = ref_edge(source, target, label, cite, "原文指向" + target_label + "。",
                        fragment=record["quote"], sourceLocator=s, targetLocator=t)
        edge["evidence"] += "\n所指位置  " + target_label
        edges.append(edge)
    for record in civil["hierarchy"]:
        s = record["source"]
        node = indexed[f"civil:{s['article']}"]
        unit = civil_unit(civil["articles"][s["article"]-1], s)
        assert unit[record["start"]:record["end"]] == record["quote"]
        node.setdefault("hierarchyRefs", []).append({
            "location": loc_name(s), "quote": record["quote"], "target": record["target"],
            "context": clause(unit, record["start"], record["end"])})
        

def tax_units(node):
    paragraph = item = 0
    for line in node["text"].splitlines():
        if not line.strip():
            continue
        marker = re.match(rf"^（({NUM})）", line)
        if marker:
            item = number(marker[1])
        elif not re.match(r"^\d+[.．]", line):
            paragraph += 1
            item = 0
        yield dict(article=node["number"], paragraph=paragraph, item=item), line


def tax_citation(node, line, match, source_loc, targets):
    law = node["law"]
    target = f"{law}:{targets[0]['article']}"
    label = "条内指引" if target == node["id"] else "条文明引"
    description = "、".join(loc_name(loc) for loc in targets)
    cite = quote(node["id"], clause(line, *match.span()), LAW_NAMES[law] + loc_name(source_loc))
    edge = ref_edge(node["id"], target, label, cite, "原文指向" + description + "。",
                    fragment=match[0], sourceLocator=source_loc, targetLocators=targets)
    if len(targets) == 1:
        edge["targetLocator"] = targets[0]
    edge["evidence"] += "\n所指位置  " + LAW_NAMES[law] + description
    return edge


def add_tax_refs(node, edges):
    for source_loc, line in tax_units(node):
        for chain in TAX_REFERENCE.finditer(line):
            for part in re.finditer(REF_UNIT, chain[0]):
                loc = dict(article=number(part[1]), paragraph=number(part[2]) if part[2] else 0, item=0)
                edges.append(tax_citation(node, line, chain, source_loc, [loc]))
        for match in TAX_LOCAL_REFERENCE.finditer(line):
            paragraph = source_loc["paragraph"]
            if match[1] == "前两款":
                paragraphs = [paragraph - 2, paragraph - 1]
            elif match[1] == "前款":
                paragraphs = [paragraph - 1]
            else:
                paragraphs = [number(match[2]) if match[2] else paragraph]
            items = [number(i) for i in re.findall(rf"第({NUM})项", match[3])] or [0]
            if "至" in match[3]:
                items = range(items[0], items[-1] + 1)
            targets = [dict(article=node["number"], paragraph=p, item=i) for p in paragraphs for i in items]
            edges.append(tax_citation(node, line, match, source_loc, targets))


def add_named_refs(node, indexed, edges):
    # Only explicit document titles (plus the Civil Code's unbracketed 宪法).
    # A repeal cites a historical instrument, not an operative legal basis.
    for m in re.finditer(r"《([^《》]+)》|宪法", node["text"]):
        name = (m[1] or m[0]).removeprefix("中华人民共和国")
        if name in LAW_NAMES.values():
            target = "law:" + next(code for code, title in LAW_NAMES.items() if title == name)
        else:
            target = "external:" + name
            indexed.setdefault(target, dict(id=target, label=name, law="external", type="external", title=name))
        text = clause(node["text"], *m.span())
        repeal = "同时废止" in text
        kind = "明文废止" if repeal else "具名法源"
        if repeal:
            indexed[target]["status"] = "原文列为同时废止"
        cite = quote(node["id"], text, LAW_NAMES[node["law"]] + node["label"])
        edges.append(ref_edge(node["id"], target, kind, cite, f"条文明确{'列为同时废止' if repeal else '提及'}《{name}》。",
                              fragment=m[0]))


def add_topics(indexed, edges):
    seen = set()
    for row in load(ROOT/"scripts/topics.json"):
        source, target = indexed[row["source"]], indexed[row["target"]]
        if source["law"] == target["law"]:
            raise ValueError("跨法主题的两个端点属于同法")
        key = (row["label"], frozenset((source["id"], target["id"])))
        if key in seen or not row["reason"].strip():
            raise ValueError(f"主题重复或缺少编辑依据 {row['label']}")
        seen.add(key)
        quotes = []
        for node, field in [(source, "sourceQuote"), (target, "targetQuote")]:
            snippet = row[field]
            if not snippet or snippet not in node["text"]:
                raise ValueError(f"{node['id']} 原文未找到「{snippet}」")
            quotes.append(quote(node["id"], snippet, LAW_NAMES[node["law"]] + node["label"]))
        evidence = row["reason"] + "\n" + "\n".join(f"{q['location']}  「{q['quote']}」" for q in quotes)
        edges.append(dict(source=source["id"], target=target["id"], type="topic", label=row["label"],
                          evidence=evidence, quotes=quotes, reason=row["reason"]))


def build(civil_root, tax_root):
    civil = load(civil_root/"web/dist/corpus.json")
    taxes = load(tax_root/"web/dist/data.json")["laws"]
    civil_meta = load(civil_root/"data/source/manifest.json")
    articles = {"civil": civil["articles"], **{k: v["articles"] for k, v in taxes.items()}}
    urls = {"civil": civil_meta["sources"][0]["url"], **{k: v["source"] for k,v in taxes.items()}}
    indexed, edges = {}, []
    for code, name in LAW_NAMES.items():
        items = articles[code]
        if [a["number"] for a in items] != list(range(1,EXPECTED_ARTICLES[code]+1)):
            raise ValueError(f"底本条号不连续或数量变动：{code}")
        root_id = "law:" + code
        indexed[root_id] = dict(id=root_id, type="law", law=code, label=name, title=name,
                                sourceUrl=urls[code], articleCount=len(items))
        for a in items:
            n = a["number"]
            key = f"{code}:{n}"
            text = a["text"]
            if code in {"pit", "vat"}:
                heading = ARTICLE_PREFIX.match(text)
                if not heading or number(heading[1]) != n:
                    raise ValueError(f"{key} 正文与数据库条号不符")
                text = text[heading.end():]
            title = TITLES[code].get(n) or re.split(r"[，。：；\n]",text)[0][:24]
            rules = civil["rules"][str(n)] if code == "civil" else a["rules"]
            node = dict(id=key, number=n, label=f"第{n}条", law=code, type="article",
                        title=title, text=text, ruleCount=len(rules))
            if code == "civil":
                node["paragraphs"] = a["paragraphs"]
            for field in ["book","division","chapter","section","subsection"]:
                if a.get(field):
                    node[field] = a[field]
            indexed[key] = node
            edges.append(dict(source=root_id, target=key, type="contains", label="法条归属",
                              evidence=f"《{name}》第{n}条。", quotes=[]))
            if code != "civil":
                add_tax_refs(node, edges)
            add_named_refs(node, indexed, edges)
    add_civil_refs(civil, indexed, edges)
    add_topics(indexed, edges)
    for i, edge in enumerate(edges):
        edge["id"] = f"edge:{i}"
        if edge["source"] not in indexed or edge["target"] not in indexed:
            raise ValueError(f"未解析端点 {edge}")
        if edge.get("targetLocators"):
            units = [loc for loc, _ in tax_units(indexed[edge["target"]])]
            for t in edge["targetLocators"]:
                if not any(all(not t[k] or t[k] == loc[k] for k in t) for loc in units):
                    raise ValueError(f"税法引文的目标款项未找到 {edge['target']} {t}")
        for q in edge["quotes"]:
            if q["quote"] not in indexed[q["node"]]["text"]:
                raise ValueError(f"引句不在本条正文内 {q}")
    stats = dict(articles=sum(EXPECTED_ARTICLES.values()), edgeTypes=dict(Counter(e["type"] for e in edges)),
                 nodeTypes=dict(Counter(n["type"] for n in indexed.values())),
                 citationKinds=dict(Counter(e["label"] for e in edges if e["type"]=="citation")),
                 civilHierarchyReferences=len(civil["hierarchy"]))
    return dict(nodes=list(indexed.values()), edges=edges, stats=stats, lawNames=LAW_NAMES, sources=urls,
                snapshotDate=civil_meta["snapshot_date"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--civil-project", type=Path, default=ROOT.parent/"civil-code-lean")
    parser.add_argument("--tax-project", type=Path, default=ROOT.parent/"china-tax-lean")
    args = parser.parse_args()
    data = build(args.civil_project, args.tax_project)
    payload = json.dumps(data, ensure_ascii=False, separators=(",", ":"))+"\n"
    out = ROOT/"web/dist/atlas.json"
    if args.check:
        if not out.is_file() or out.read_text(encoding="utf-8") != payload:
            raise SystemExit("atlas.json 需要重新生成")
    else:
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(payload, encoding="utf-8")
    print(json.dumps(data["stats"], ensure_ascii=False))
