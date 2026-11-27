# 条文数据与底本

本目录固定《中华人民共和国民法典》2020 年 5 月 28 日通过、2021 年 1 月 1 日施行的文本。最高检页面转载新华网通稿，HTML 自然段和专门的列项段落给出机器解析所需的边界。黄石市国防动员办公室所附 PDF 标明来源为国家法律法规数据库。两份快照的原始链接、下载日期和 SHA-256 记录在 [来源清单](source/manifest.json)。[最高检全文](https://www.spp.gov.cn/spp/zdgz/202006/t20200602_463886.shtml) · [PDF 发布页](https://rfb.huangshi.gov.cn/ztzl/pfzl/202305/t20230516_1014582.html)

## 如何定位一段原文

`articles.json` 是按条号排序的 UTF-8 JSON 数组。`number` 是数字条号，`label` 保留原文的中文条号。`book`、`division`、`chapter`、`section`、`subsection` 依次给出编、分编、章、节、目标题。缺失的层级取 `null`。本底本共七编、八个分编、八十四章、三十七节，附则单列为 `book="附则"`，全本没有独立的目标题。

`text` 存放本条全文，以换行保留原站内容段边界。中文条号单独存储。每个 `paragraphs[]` 对象包括从 1 开始的 `number`、自然段正文或列项引导句 `text`，以及属于这一段的 `items[]`。各列项保存数字序号 `number`、中文项号 `label` 和不含项号的 `text`。一条只有一个自然段时也设机器定位序号 1。例如第 27 条第二款第二项可用 `articles[26]["paragraphs"][1]["items"][1]` 取出，原文字面为“（二）兄、姐；”。

## 复核

在仓库的 `civil-code-lean/` 目录运行下列命令。第一条根据原始 HTML 重新生成 JSON，第二条只读复核。两条命令都用 Python 标准库。

```sh
python3 scripts/corpus.py
python3 scripts/corpus.py --check
```

校验包括两份原件的哈希、目录与正文标题顺序、从 1 至 1260 的条号、各编条数、逐组的项号，以及从结构化字段还原的全部 2263 个正文内容段（含标题）与 HTML 的一致性。全书提取 1752 个自然段和 374 个列项，自然段数包含单段条文。

如需重做 PDF 与 HTML 的交叉核对，在装有 PyMuPDF 的 Python 环境中运行 `python3 scripts/corpus.py --check --check-pdf`。脚本取两份原件的正文，去除排印空白与 PDF 页码后逐字比较。七编及附则的 105778 个非空白字符完全一致。这项对照包含各级标题，保留标点、所有条号和项号。
