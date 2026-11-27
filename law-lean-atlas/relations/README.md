# 在本机用 Lean 分析任意两条

在仓库的 `law-lean-atlas/` 目录运行以下命令。先安装 elan 并确认终端能运行 `lake`。启动脚本构建程序时，elan 会依据项目文件选用 Lean 4.20.0。模型仅使用 Lean 标准库。构建记录写入标准错误，JSON 结果写入标准输出。[工具链版本](lean-toolchain)

以下命令比较企业所得税法第 1 条与民法典第 102 条，逐一显示两条法律内部各项规则的配对结论。第二条命令只比较两条法律的第 2 项模型规则，模型规则编号从 1 开始。

~~~sh
relations/run.sh web/dist/relations.json --articles cit:1 civil:102
relations/run.sh web/dist/relations.json cit:1 2 civil:102 2
~~~

一次对照分别搜索「两项前提都满足」(`both`)、「只有左项满足」(`leftOnly`) 与「只有右项满足」(`rightOnly`)。当左项有解且找不到仅左项满足的赋值时，`leftImpliesRight` 为 `holds`。如果左项本身无解则为 `vacuous`。所得结论针对规则表列出的适用前提。解释法律效果，还需要核对同一当事人、时间、法律事项与相应效果。

`sat` 结果附一个见证。`witness.bools` 记录布尔事实，`witness.numbers` 记录非负整数。没有赋值的事实可以继续补充；Lean 证明任意与此见证保持一致的补充都保留该项结果。将 witness 对象原样保存到 facts.json 后，可以运行下列命令复核一项规则。输出 true、false 或 null。最后一种表示输入事实尚不足以求得确定结果。

~~~sh
relations/run.sh web/dist/relations.json --replay cit:1 2 facts.json
~~~

单次规则对照的可选最后参数指定每个搜索目标最多访问的状态数，默认 20000。预算耗尽时输出 `unknown`。批量输入为 JSON 数组，各项格式为 `["cit:1",2,"civil:102",2]`，可加第五项访问预算。程序逐行输出每项查询的 JSON 结果。

~~~sh
relations/run.sh web/dist/relations.json --batch queries.json
relations/run.sh web/dist/relations.json --check
relations/run.sh web/dist/relations.json --verify-index web/dist/condition-index.json
~~~

`--check` 解析整个语料、求解每条规则并统计可满足、无解与超预算的数量。`--verify-index` 独立核对各规则能否为真或假，再检查所有无序规则组合（包括同条和自身）。对有共同变量的规则及对角线，它求解四种真值组合；对其余规则，使用彼此独立的取值组合。它核验所有偏离独立组合的索引项、条文与规则组合的数量、跨条真值分布，遇到搜索超限或不匹配会以非零状态退出。

原生引擎对任意大的自然数都适用。每个数值字段只需要核验 0 和该字段每个阈值 k、k+1。下列文件包含搜索、阈值代表点以及一般性证明，包括 `unsat_sound`、`sat_sound`、`no_counterexample_entails` 与 `independent_product`。[搜索算法](Relations.lean) · [正确性证明](Soundness.lean) · [索引核验](IndexCheck.lean)

## 重放同一案件中的规则衔接

网页“用同一组事实试算规则衔接”可保存情景 JSON。将保存的文件放在 `law-lean-atlas/`，在该目录运行以下命令，也可以将示例文件名替换为实际路径。原生 Lean 会分别计算前条的条件，以及后条在代入事实之前、之后的状态。只有前条满足、附加前提已确认、已有输入也没有抵触时，才传递一个事实。保存文件中的 `bridge` 指向附原句的编辑说明，`hypothesis` 表示使用者自己设定的假设。

~~~sh
python3 relations/chain.py 法条比对情景.json
~~~
