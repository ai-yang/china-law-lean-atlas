import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第八百零一条 · rules/contracts_b_tort.rules:74
def art801 : Array Rule := #[
  ⟨1, (.fact "施工人原因致质量不符约定"), .right, "发包人可要求合理期内无偿修理、返工或改建"⟩,
  ⟨1, (.both (.fact "施工人原因致质量不符约定") (.fact "修理返工或改建致交付逾期")), .liability, "施工人承担违约责任"⟩
]

-- 第八百零二条 · rules/contracts_b_tort.rules:76
def art802 : Array Rule := #[
  ⟨1, (.both (.fact "承包人原因") (.fact "合理使用期限内工程造成人身或财产损害")), .liability, "承包人赔偿"⟩
]

-- 第八百零三条 · rules/contracts_b_tort.rules:77
def art803 : Array Rule := #[
  ⟨1, (.fact "发包人未按约定时间或要求提供原料设备场地资金或技术资料"), .right, "承包人可顺延工程日期并请求赔偿停工窝工等损失"⟩
]

-- 第八百零四条 · rules/contracts_b_tort.rules:78
def art804 : Array Rule := #[
  ⟨1, (.fact "发包人原因致工程中途停建缓建"), .duty, "发包人减损并赔偿停工、窝工、倒运、设备调迁、材料构件积压等损失和实际费用"⟩
]

-- 第八百零五条 · rules/contracts_b_tort.rules:79
def art805 : Array Rule := #[
  ⟨1, (.both (.either (.either (.fact "发包人变更计划") (.fact "资料不准确")) (.fact "未按期提供必要条件")) (.fact "致勘察设计返工停工或修改")), .duty, "发包人按实际消耗工作量增付费用"⟩
]

-- 第八百零六条 · rules/contracts_b_tort.rules:80
def art806 : Array Rule := #[
  ⟨1, (.either (.fact "承包人转包") (.fact "承包人违法分包")), .power, "发包人可解除建设工程合同"⟩,
  ⟨2, (.both (.both (.either (.fact "发包人提供主要材料构配件设备不符强制标准") (.fact "发包人不协助")) (.fact "致无法施工")) (.fact "催告后合理期限内仍未履行")), .power, "承包人可解除建设工程合同"⟩,
  ⟨3, (.both (.fact "合同解除") (.fact "已完工程质量合格")), .duty, "发包人按约支付相应价款"⟩,
  ⟨3, (.both (.fact "合同解除") (.fact "已完工程质量不合格")), .procedure, "参照第793条处理"⟩
]

-- 第八百零七条 · rules/contracts_b_tort.rules:84
def art807 : Array Rule := #[
  ⟨1, (.fact "发包人未按约付款"), .right, "承包人可催告其在合理期限内付款"⟩,
  ⟨1, (.both (.fact "催告后逾期不付工程款") (.fact "工程性质适宜折价或拍卖")), .right, "承包人可协议折价或请求法院依法拍卖"⟩,
  ⟨1, (.fact "建设工程已折价或拍卖"), .priority, "建设工程价款就折价或拍卖所得优先受偿"⟩
]

-- 第八百零八条 · rules/contracts_b_tort.rules:87
def art808 : Array Rule := #[
  ⟨1, (.both (.fact "建设工程合同争议") (.fact "建设工程章无规定")), .procedure, "适用承揽合同有关规定"⟩
]

-- 第八百零九条 · rules/contracts_b_tort.rules:88
def art809 : Array Rule := #[
  ⟨1, (.both (.fact "承运人从起点运送人或货到约定地点") (.fact "旅客托运人或收货人承担运费")), .definition, "运输合同"⟩
]

-- 第八百一十条 · rules/contracts_b_tort.rules:89
def art810 : Array Rule := #[
  ⟨1, (.both (.fact "公共承运人") (.fact "旅客或托运人提出通常合理运输要求")), .forbid, "拒绝运输要求"⟩
]

-- 第八百一十一条 · rules/contracts_b_tort.rules:90
def art811 : Array Rule := #[
  ⟨1, (.fact "承运旅客或货物"), .duty, "在约定或合理期限内安全运至约定地点"⟩
]

-- 第八百一十二条 · rules/contracts_b_tort.rules:91
def art812 : Array Rule := #[
  ⟨1, (.fact "承运旅客或货物"), .duty, "按约定或通常路线运至约定地点"⟩
]

-- 第八百一十三条 · rules/contracts_b_tort.rules:92
def art813 : Array Rule := #[
  ⟨1, (.fact "旅客托运人或收货人负有支付义务"), .duty, "支付票款或运输费用"⟩,
  ⟨1, (.both (.fact "承运人偏离约定或通常路线") (.fact "因此增加运费或票款")), .right, "付款人可拒付增额"⟩
]

-- 第八百一十四条 · rules/contracts_b_tort.rules:94
def art814 : Array Rule := #[
  ⟨1, (.both (.both (.fact "承运人出具客票") (.neg (.fact "另有成立时间约定"))) (.neg (.fact "另有交易习惯"))), .status, "客运合同成立"⟩
]

-- 第八百一十五条 · rules/contracts_b_tort.rules:95
def art815 : Array Rule := #[
  ⟨1, (.fact "旅客持有效客票乘坐"), .duty, "依客票记载时间班次座位乘坐"⟩,
  ⟨1, (.either (.either (.either (.fact "无票乘坐") (.fact "超程乘坐")) (.fact "越级乘坐")) (.fact "不符减价条件而持优惠票")), .duty, "旅客补票，承运人可按规定加收票款"⟩,
  ⟨1, (.fact "旅客不支付应付票款"), .right, "承运人可拒绝运输"⟩,
  ⟨2, (.fact "实名制旅客遗失客票"), .right, "旅客可请求挂失补办，承运人不得再收票款或不合理费用"⟩
]

-- 第八百一十六条 · rules/contracts_b_tort.rules:99
def art816 : Array Rule := #[
  ⟨1, (.fact "旅客因自身原因不能按客票时间乘坐"), .duty, "在约定期限内办理退票或变更"⟩,
  ⟨1, (.both (.fact "旅客因自身原因不能按客票时间乘坐") (.fact "逾期办理退改")), .right, "承运人可不退票款且不再负运输义务"⟩
]

-- 第八百一十七条 · rules/contracts_b_tort.rules:101
def art817 : Array Rule := #[
  ⟨1, (.fact "旅客随身携带行李"), .duty, "符合约定限量和品类要求"⟩,
  ⟨1, (.either (.fact "行李超限量") (.fact "行李违反品类要求")), .duty, "办理托运手续"⟩
]

-- 第八百一十八条 · rules/contracts_b_tort.rules:103
def art818 : Array Rule := #[
  ⟨1, (.fact "旅客随身或在行李中携带危险品或违禁品"), .forbid, "携带易燃易爆有毒腐蚀放射性等危险物或违禁物"⟩,
  ⟨2, (.fact "旅客随身或在行李中携带危险品或违禁品"), .right, "承运人可卸下销毁或移送有关部门"⟩,
  ⟨2, (.fact "旅客坚持携带危险品或违禁品"), .duty, "承运人拒绝运输"⟩
]

-- 第八百一十九条 · rules/contracts_b_tort.rules:106
def art819 : Array Rule := #[
  ⟨1, (.fact "旅客运输"), .duty, "承运人严格履行安全运输义务并及时告知安全注意事项；旅客积极配合合理安全安排"⟩
]

-- 第八百二十条 · rules/contracts_b_tort.rules:107
def art820 : Array Rule := #[
  ⟨1, (.fact "旅客持有效客票"), .duty, "承运人按票载时间班次座位运输"⟩,
  ⟨1, (.either (.fact "迟延运输") (.fact "其他不能正常运输情形")), .duty, "承运人及时提醒告知、必要安置，依旅客要求安排改乘或退票"⟩,
  ⟨1, (.both (.both (.either (.fact "迟延运输") (.fact "其他不能正常运输情形")) (.fact "因此致旅客损失")) (.fact "可归责于承运人")), .liability, "承运人赔偿损失"⟩
]

-- 第八百二十一条 · rules/contracts_b_tort.rules:110
def art821 : Array Rule := #[
  ⟨1, (.both (.fact "承运人擅自降低服务标准") (.fact "旅客请求退票或减价")), .duty, "依旅客请求退票或减收票款"⟩,
  ⟨1, (.fact "承运人提高服务标准"), .forbid, "加收票款"⟩
]

-- 第八百二十二条 · rules/contracts_b_tort.rules:112
def art822 : Array Rule := #[
  ⟨1, (.fact "运输中旅客急病、分娩或遇险"), .duty, "承运人尽力救助"⟩
]

-- 第八百二十三条 · rules/contracts_b_tort.rules:113
def art823 : Array Rule := #[
  ⟨1, (.both (.both (.fact "旅客在运输过程中伤亡") (.neg (.fact "旅客自身健康原因致伤亡"))) (.neg (.fact "承运人证明旅客故意或重大过失致伤亡"))), .liability, "承运人赔偿旅客伤亡"⟩,
  ⟨2, (.either (.either (.fact "依法免票") (.fact "持优待票")) (.fact "无票且获准搭乘")), .status, "适用运输中旅客伤亡的责任及免责规则"⟩
]

-- 第八百二十四条 · rules/contracts_b_tort.rules:115
def art824 : Array Rule := #[
  ⟨1, (.both (.fact "旅客随身物品在运输中毁损灭失") (.fact "承运人有过错")), .liability, "承运人赔偿"⟩,
  ⟨2, (.fact "托运行李毁损灭失"), .procedure, "适用货运规则"⟩
]

-- 第八百二十五条 · rules/contracts_b_tort.rules:117
def art825 : Array Rule := #[
  ⟨1, (.fact "办理托运"), .duty, "托运人准确申报收货人身份或指示收货人、货物名称性质重量数量、收货地点等必要情况"⟩,
  ⟨2, (.both (.either (.fact "申报不实") (.fact "遗漏重要情况")) (.fact "造成承运人损失")), .liability, "托运人赔偿"⟩
]

-- 第八百二十六条 · rules/contracts_b_tort.rules:119
def art826 : Array Rule := #[
  ⟨1, (.fact "货运需审批或检验等手续"), .duty, "托运人提交办妥手续的文件"⟩
]

-- 第八百二十七条 · rules/contracts_b_tort.rules:120
def art827 : Array Rule := #[
  ⟨1, (.fact "约定货物包装方式"), .duty, "托运人按约包装"⟩,
  ⟨1, (.either (.fact "未约定包装方式") (.fact "包装约定不明确")), .procedure, "适用第619条"⟩,
  ⟨2, (.fact "托运人违反适用的包装要求"), .right, "承运人可以拒绝运输"⟩
]

-- 第八百二十八条 · rules/contracts_b_tort.rules:123
def art828 : Array Rule := #[
  ⟨1, (.fact "托运危险物品"), .duty, "托运人依国家规定妥善包装并作标志标签，提交名称性质和防范措施的书面材料"⟩,
  ⟨2, (.fact "托运危险物品违反包装标识或材料提交义务"), .right, "承运人可拒运或采取避损措施，托运人负担所生费用"⟩
]

-- 第八百二十九条 · rules/contracts_b_tort.rules:125
def art829 : Array Rule := #[
  ⟨1, (.fact "货物尚未交付收货人"), .right, "托运人可要求中止、返还、改变到达地或改交收货人"⟩,
  ⟨1, (.both (.fact "托运人在交付前要求变更运输") (.fact "造成承运人损失")), .liability, "托运人赔偿"⟩
]

-- 第八百三十条 · rules/contracts_b_tort.rules:127
def art830 : Array Rule := #[
  ⟨1, (.both (.fact "货物已运抵") (.fact "承运人知道收货人")), .duty, "承运人及时通知收货人"⟩,
  ⟨1, (.fact "货物已运抵"), .duty, "收货人及时提货"⟩,
  ⟨1, (.fact "收货人逾期提货"), .duty, "支付保管费等费用"⟩
]

-- 第八百三十一条 · rules/contracts_b_tort.rules:130
def art831 : Array Rule := #[
  ⟨1, (.both (.fact "收货人提货") (.fact "约定检验期")), .duty, "依约定期限检验"⟩,
  ⟨1, (.both (.fact "收货人提货") (.fact "检验期依约定及第510条仍不能确定")), .duty, "在合理期限内检验"⟩,
  ⟨1, (.both (.fact "适用检验期限届满") (.fact "未对数量毁损等提出异议")), .status, "构成承运人按运输单证交付的初步证据"⟩
]

-- 第八百三十二条 · rules/contracts_b_tort.rules:133
def art832 : Array Rule := #[
  ⟨1, (.both (.fact "运输中货物毁损或灭失") (.neg (.fact "承运人证明不可抗力、自然性质、合理损耗或托收货人过错致损"))), .liability, "承运人赔偿"⟩,
  ⟨1, (.both (.fact "运输中货物毁损或灭失") (.fact "承运人证明不可抗力、自然性质、合理损耗或托收货人过错致损")), .exception, "承运人免赔"⟩
]

-- 第八百三十三条 · rules/contracts_b_tort.rules:135
def art833 : Array Rule := #[
  ⟨1, (.both (.both (.fact "货损赔偿") (.neg (.fact "法律行政法规另定金额办法或限额"))) (.fact "约定赔偿额")), .status, "依约确定赔偿额"⟩,
  ⟨1, (.both (.both (.fact "货损赔偿") (.neg (.fact "法律行政法规另定金额办法或限额"))) (.fact "赔偿额依约定及第510条仍不能确定")), .status, "依交付或应交付时到达地市价计算"⟩,
  ⟨1, (.both (.fact "货损赔偿") (.fact "法律行政法规另定金额办法或限额")), .priority, "依特别规定"⟩
]

-- 第八百三十四条 · rules/contracts_b_tort.rules:138
def art834 : Array Rule := #[
  ⟨1, (.fact "两个以上承运人同一方式联运"), .liability, "缔约承运人对全程负责"⟩,
  ⟨1, (.both (.fact "两个以上承运人同一方式联运") (.fact "能确定发生损失的区段")), .liability, "缔约承运人与该区段承运人承担连带责任"⟩
]

-- 第八百三十五条 · rules/contracts_b_tort.rules:140
def art835 : Array Rule := #[
  ⟨1, (.both (.both (.fact "运输中因不可抗力灭失货物") (.neg (.fact "法律另有规定"))) (.fact "运费未收")), .forbid, "承运人请求运费"⟩,
  ⟨1, (.both (.both (.fact "运输中因不可抗力灭失货物") (.neg (.fact "法律另有规定"))) (.fact "运费已收")), .right, "托运人可请求退费"⟩
]

-- 第八百三十六条 · rules/contracts_b_tort.rules:142
def art836 : Array Rule := #[
  ⟨1, (.both (.fact "欠付运费保管费或其他费用") (.neg (.fact "排除留置的约定"))), .right, "承运人可留置相应货物"⟩
]

-- 第八百三十七条 · rules/contracts_b_tort.rules:143
def art837 : Array Rule := #[
  ⟨1, (.either (.fact "收货人不明") (.fact "收货人无正当理由拒收")), .right, "承运人可依法提存货物"⟩
]

-- 第八百三十八条 · rules/contracts_b_tort.rules:144
def art838 : Array Rule := #[
  ⟨1, (.fact "经营多式联运"), .duty, "履行或组织履行全程合同，对全程享有承运人权利并负承运人义务"⟩
]

-- 第八百三十九条 · rules/contracts_b_tort.rules:145
def art839 : Array Rule := #[
  ⟨1, (.fact "多式联运经营人与区段承运人分配责任"), .right, "可以约定内部责任，经营人的全程义务继续存在"⟩
]

-- 第八百四十条 · rules/contracts_b_tort.rules:146
def art840 : Array Rule := #[
  ⟨1, (.fact "多式联运经营人收货"), .duty, "签发联运单据，依托运人要求采用可转让或不可转让单据"⟩
]

-- 第八百四十一条 · rules/contracts_b_tort.rules:147
def art841 : Array Rule := #[
  ⟨1, (.fact "托运人托运过错致多式联运经营人损失"), .liability, "托运人赔偿，转让联运单据仍须承担责任"⟩
]

-- 第八百四十二条 · rules/contracts_b_tort.rules:148
def art842 : Array Rule := #[
  ⟨1, (.both (.fact "多式联运货损") (.fact "能确定受损区段")), .procedure, "赔偿责任及限额适用该区段运输方式的法律"⟩,
  ⟨1, (.both (.fact "多式联运货损") (.neg (.fact "能确定受损区段"))), .procedure, "依运输合同章承担赔偿责任"⟩
]

-- 第八百四十三条 · rules/contracts_b_tort.rules:150
def art843 : Array Rule := #[
  ⟨1, (.fact "就技术开发、转让、许可、咨询或服务约定双方权利义务"), .definition, "技术合同"⟩
]

-- 第八百四十四条 · rules/contracts_b_tort.rules:151
def art844 : Array Rule := #[
  ⟨1, (.fact "订立技术合同"), .principle, "保护知识产权、促进科技进步与成果研发转化应用推广"⟩
]

-- 第八百四十五条 · rules/contracts_b_tort.rules:152
def art845 : Array Rule := #[
  ⟨1, (.fact "订立技术合同"), .principle, "通常载明项目、标的范围要求、履行计划地点方式、保密、成果归属和收益、验收及术语"⟩,
  ⟨2, (.fact "双方约定纳入有关技术文档"), .status, "背景资料、论证评价、任务计划、标准规范、原始设计工艺等成为合同组成部分"⟩,
  ⟨3, (.fact "技术合同涉及专利"), .duty, "注明发明名称、申请人及权利人、申请日期与申请号、专利号及有效期"⟩
]

-- 第八百四十六条 · rules/contracts_b_tort.rules:155
def art846 : Array Rule := #[
  ⟨1, (.fact "订立技术合同"), .right, "可约定一次总付、分期、提成或提成加预付入门费"⟩,
  ⟨2, (.fact "约定提成支付"), .right, "可按产品价格、新增产值、利润、销售额或其他约定方式计提，比例可固定、递增或递减"⟩,
  ⟨3, (.fact "约定提成支付"), .right, "可约定会计账目查阅办法"⟩
]

-- 第八百四十七条 · rules/contracts_b_tort.rules:158
def art847 : Array Rule := #[
  ⟨1, (.fact "组织享有职务技术成果使用权转让权"), .right, "组织可就成果订立技术合同"⟩,
  ⟨1, (.both (.fact "组织订约转让职务技术成果") (.fact "完成人受让条件相同")), .priority, "完成人优先受让"⟩,
  ⟨2, (.either (.fact "执行组织工作任务完成成果") (.fact "主要利用组织物质技术条件完成成果")), .definition, "职务技术成果"⟩
]

-- 第八百四十八条 · rules/contracts_b_tort.rules:161
def art848 : Array Rule := #[
  ⟨1, (.fact "非职务技术成果"), .right, "完成人享有使用权转让权并可订立技术合同"⟩
]

-- 第八百四十九条 · rules/contracts_b_tort.rules:162
def art849 : Array Rule := #[
  ⟨1, (.fact "个人完成技术成果"), .right, "可在文件中署名为完成人并取得荣誉证书和奖励"⟩
]

-- 第八百五十条 · rules/contracts_b_tort.rules:163
def art850 : Array Rule := #[
  ⟨1, (.either (.fact "技术合同非法垄断技术") (.fact "技术合同侵害他人技术成果")), .invalid, "技术合同无效"⟩
]

def block801 : Array (Array Rule) := #[art801, art802, art803, art804, art805, art806, art807, art808, art809, art810, art811, art812, art813, art814, art815, art816, art817, art818, art819, art820, art821, art822, art823, art824, art825, art826, art827, art828, art829, art830, art831, art832, art833, art834, art835, art836, art837, art838, art839, art840, art841, art842, art843, art844, art845, art846, art847, art848, art849, art850]

end CivilCode.Codex
