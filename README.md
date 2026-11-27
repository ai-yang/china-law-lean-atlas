# 中国法律 Lean 图谱

在同一个三维图谱中阅读《民法典》《个人所得税法》《增值税法》和《企业所得税法》，沿连线查看引用与出处，或选择任意两条，用 Lean 4 检查各自的适用条件能否同时成立。仓库包含官方原文快照、逐条规则、证明源码、验收脚本和可在本机运行的网站。

## 打开图谱

安装 Python 3 后，在终端运行以下命令。网站使用 Python 标准库，启动后会在浏览器中打开。按 Ctrl+C 可结束服务。

```sh
git clone https://github.com/ai-yang/china-law-lean-atlas.git
cd china-law-lean-atlas
python3 law-lean-atlas/start.py
```

第一次使用可以选择「财产租赁」主题，点开民法典第 703 条与个人所得税法第 2 条之间的连线，查看两端原文和关联理由。进入「法条比对」可自行选择两条法律条文，查看条件蕴含、互斥或可同时满足的事实组合。

## 收录范围

底本固定于 2026 年 11 月 26 日。每条都有可按条号检索的原文和规则，规则按适用条件拆分。

| 法律 | 条文数 | 规则分支数 | 原文来源与校验值 |
| --- | ---: | ---: | --- |
| 民法典 | 1,260 | 2,491 | [下载清单](civil-code-lean/data/source/manifest.json) |
| 个人所得税法 | 22 | 81 | [底本及复核来源](china-tax-lean/data/pit/provenance.json) |
| 增值税法 | 38 | 97 | [底本及复核来源](china-tax-lean/data/vat/provenance.json) |
| 企业所得税法 | 60 | 91 | [底本及复核来源](china-tax-lean/data/cit/provenance.json) |
| **合计** | **1,380** | **2,760** | |

原生 Lean 校验覆盖全部 **951,510 对不同条文**，共 **3,804,786 对跨条规则**。这些数字衡量的是已编码前提的组合覆盖。要判断两个法律效果是否冲突，还需确认主体、事项、时点及法律效果。项目收录了 30 条附原文依据的规则关系，其中 23 条可以在明确附加前提后传递事实，另有 17 条规则带有可比较的效果标注。具体算例可查看[四法审查报告](law-lean-atlas/review/README.md)。

## 用 Lean 复核

完整验收需要 Python 3.9 或更高版本、Bash 和 Lean 4.20.0。用 [elan](https://github.com/leanprover/elan) 安装对应版本并确认 `lake` 可从终端调用后，在仓库根目录运行以下命令。

```sh
elan toolchain install leanprover/lean4:v4.20.0
./verify.sh
```

要核对网页计算与原生 Lean 是否一致，完成上面的构建后，使用 Node.js 22.7 或更高版本运行以下两项检查。

```sh
python3 civil-code-lean/scripts/web_data.py --check --verify
node china-tax-lean/scripts/check_web.mjs
```

如只想查看一次比较，下面的命令会构建关系引擎，输出民法典第 54 条与增值税法第 5 条各规则的配对结果。输出为 JSON，其中包含可以重放的事实赋值。

```sh
./law-lean-atlas/relations/run.sh law-lean-atlas/web/dist/relations.json --articles civil:54 vat:5
```

## 项目入口

- [统一图谱](law-lean-atlas/README.md)包含网站、图谱数据、原文引句和数据生成脚本。
- [关系引擎](law-lean-atlas/relations/README.md)说明如何解释输出、回放事实和独立校验全量索引。
- [民法典工作台](civil-code-lean/README.md)提供逐条规则、案例和行为能力、表决、定金等专用模型。
- [三税工作台](china-tax-lean/README.md)提供税法逐条规则、税率表、金额测算和边界算例。
