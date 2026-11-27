import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第七百五十一条 · rules/contracts_a.rules:538
def art751 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "融资租赁承租人占有期间") (.fact "物毁损灭失")) (.neg (.fact "法律另定租金负担"))) (.neg (.fact "另约租金负担"))), .right, "出租人可请求继续付租"⟩
]

-- 第七百五十二条 · rules/contracts_a.rules:539
def art752 : Array Rule := #[
  ⟨1, (.fact "融资租赁"), .duty, "承租人依约支付租金"⟩,
  ⟨1, (.both (.fact "融资租赁") (.fact "催告后合理期内仍未付租")), .right, "出租人可请求支付全部租金或解除合同收回租赁物"⟩
]

-- 第七百五十三条 · rules/contracts_a.rules:541
def art753 : Array Rule := #[
  ⟨1, (.both (.both (.fact "融资租赁") (.fact "未经出租人同意")) (.either (.either (.either (.either (.fact "转让租赁物") (.fact "抵押租赁物")) (.fact "质押租赁物")) (.fact "以租赁物投资入股")) (.fact "其他处分"))), .right, "出租人可解除融资租赁合同"⟩
]

-- 第七百五十四条 · rules/contracts_a.rules:542
def art754 : Array Rule := #[
  ⟨1, (.either (.either (.both (.either (.either (.fact "买卖合同解除") (.fact "买卖合同无效")) (.fact "买卖合同被撤销")) (.fact "未能重订买卖合同")) (.both (.fact "不可归责双方的原因致租赁物毁损灭失") (.fact "无法修复或确定替代物"))) (.fact "出卖人原因致融资租赁目的落空")), .right, "出租人或承租人均可解除融资租赁合同"⟩
]

-- 第七百五十五条 · rules/contracts_a.rules:543
def art755 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "融资租赁因买卖合同解除无效或撤销而解除") (.fact "承租人选择出卖人和租赁物")) (.neg (.fact "出租人造成买卖合同解除无效或撤销"))) (.fact "出租人尚有未获赔损失")), .right, "出租人可请求承租人赔偿相应损失"⟩,
  ⟨2, (.both (.fact "融资租赁因买卖合同解除无效或撤销而解除") (.fact "对应损失已获赔偿")), .exception, "承租人不再赔偿该部分"⟩
]

-- 第七百五十六条 · rules/contracts_a.rules:545
def art756 : Array Rule := #[
  ⟨1, (.fact "交付融资租赁物后因意外毁损灭失等不可归责事由解除"), .right, "出租人可按折旧情况请求承租人补偿"⟩
]

-- 第七百五十七条 · rules/contracts_a.rules:546
def art757 : Array Rule := #[
  ⟨1, (.fact "融资租赁当事人约定期满归属"), .priority, "依约确定租赁物归属"⟩,
  ⟨1, (.both (.fact "融资租赁期满归属欠缺或不明") (.fact "依510条仍不能确定")), .status, "所有权归出租人"⟩
]

-- 第七百五十八条 · rules/contracts_a.rules:548
def art758 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "约定期满归承租人") (.fact "已付大部分租金")) (.fact "无力支付剩余租金")) (.fact "出租人因此解除并收回租赁物")) (.fact "收回价值超过欠租及其他费用")), .right, "承租人可请求返还超出部分"⟩,
  ⟨2, (.both (.fact "约定期满归出租人") (.fact "因毁损灭失或附合混合致不能返还")), .right, "出租人可请求合理补偿"⟩
]

-- 第七百五十九条 · rules/contracts_a.rules:550
def art759 : Array Rule := #[
  ⟨1, (.fact "约定融资租期满仅须支付象征性价款"), .status, "视为租金义务履行完毕后所有权归承租人"⟩
]

-- 第七百六十条 · rules/contracts_a.rules:551
def art760 : Array Rule := #[
  ⟨1, (.both (.fact "融资租赁合同无效") (.fact "已约定无效时归属")), .priority, "依约确定租赁物归属"⟩,
  ⟨1, (.both (.both (.fact "融资租赁合同无效") (.fact "无约定无效时归属或约定不明")) (.neg (.both (.fact "承租人原因致无效") (.either (.fact "出租人不请求返还") (.fact "返还将显著降低效用"))))), .duty, "向出租人返还租赁物"⟩,
  ⟨1, (.both (.both (.both (.fact "融资租赁合同无效") (.fact "无约定无效时归属或约定不明")) (.fact "承租人原因致无效")) (.either (.fact "出租人不请求返还") (.fact "返还将显著降低效用"))), .status, "所有权归承租人，承租人合理补偿出租人"⟩
]

-- 第七百六十一条 · rules/contracts_a.rules:554
def art761 : Array Rule := #[
  ⟨1, (.both (.fact "现有或将有应收账款转让给保理人") (.either (.either (.either (.fact "资金融通") (.fact "应收账款管理")) (.fact "催收")) (.fact "债务人付款担保等保理服务"))), .definition, "属于保理合同"⟩
]

-- 第七百六十二条 · rules/contracts_b_tort.rules:1
def art762 : Array Rule := #[
  ⟨1, (.fact "订立保理合同"), .principle, "通常载明业务类型、服务范围和期限、基础交易、应收账款、融资款或报酬及支付方式"⟩,
  ⟨2, (.fact "订立保理合同"), .duty, "采用书面形式"⟩
]

-- 第七百六十三条 · rules/contracts_b_tort.rules:3
def art763 : Array Rule := #[
  ⟨1, (.both (.fact "债权人与债务人虚构应收账款订立保理合同") (.neg (.fact "保理人明知虚构"))), .forbid, "债务人以该账款不存在对抗保理人"⟩
]

-- 第七百六十四条 · rules/contracts_b_tort.rules:4
def art764 : Array Rule := #[
  ⟨1, (.fact "保理人向债务人通知应收账款转让"), .duty, "表明保理人身份并附必要凭证"⟩
]

-- 第七百六十五条 · rules/contracts_b_tort.rules:5
def art765 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "债务人已收到应收账款转让通知") (.fact "双方变更或终止基础合同")) (.neg (.fact "有正当理由"))) (.fact "对保理人不利")), .invalid, "基础合同的变更或终止对保理人不生效"⟩
]

-- 第七百六十六条 · rules/contracts_b_tort.rules:6
def art766 : Array Rule := #[
  ⟨1, (.fact "约定有追索权保理"), .right, "保理人可向债权人主张返还融资本息或回购债权，也可向债务人主张应收账款"⟩,
  ⟨1, (.both (.both (.fact "约定有追索权保理") (.fact "向债务人收款")) (.fact "扣除融资本息及相关费用后有余额")), .duty, "向应收账款债权人退还余额"⟩
]

-- 第七百六十七条 · rules/contracts_b_tort.rules:8
def art767 : Array Rule := #[
  ⟨1, (.fact "约定无追索权保理"), .duty, "保理人向应收账款债务人主张债权"⟩,
  ⟨1, (.both (.fact "约定无追索权保理") (.fact "回款超过融资本息和相关费用")), .right, "保理人可保留超出部分"⟩
]

-- 第七百六十八条 · rules/contracts_b_tort.rules:10
def art768 : Array Rule := #[
  ⟨1, (.both (.fact "多个保理人争同一应收账款") (.fact "部分登记")), .priority, "已登记者优先于未登记者"⟩,
  ⟨1, (.both (.fact "多个保理人争同一应收账款") (.fact "均已登记")), .priority, "依登记时间先后取得"⟩,
  ⟨1, (.both (.both (.fact "多个保理人争同一应收账款") (.fact "均未登记")) (.fact "已有通知到达")), .priority, "首个到达债务人的转让通知所载保理人取得"⟩,
  ⟨1, (.both (.both (.fact "多个保理人争同一应收账款") (.fact "均未登记")) (.fact "均未通知")), .priority, "按融资款或服务报酬比例取得"⟩
]

-- 第七百六十九条 · rules/contracts_b_tort.rules:14
def art769 : Array Rule := #[
  ⟨1, (.both (.fact "保理争议") (.fact "保理章无规定")), .procedure, "适用合同编第六章债权转让规则"⟩
]

-- 第七百七十条 · rules/contracts_b_tort.rules:15
def art770 : Array Rule := #[
  ⟨1, (.both (.fact "受托按要求完成工作并交付成果") (.fact "定作人支付报酬")), .definition, "承揽合同"⟩,
  ⟨2, (.fact "工作属于加工、定作、修理、复制、测试或检验"), .definition, "属于承揽工作类型"⟩
]

-- 第七百七十一条 · rules/contracts_b_tort.rules:17
def art771 : Array Rule := #[
  ⟨1, (.fact "订立承揽合同"), .principle, "一般约定标的、数量、质量、报酬、方式、供料、期限及验收标准方法"⟩
]

-- 第七百七十二条 · rules/contracts_b_tort.rules:18
def art772 : Array Rule := #[
  ⟨1, (.both (.fact "承揽主要工作") (.neg (.fact "另约主要工作完成方式"))), .duty, "承揽人以自己的设备、技术、劳力完成"⟩,
  ⟨2, (.fact "主要工作交第三人"), .liability, "承揽人向定作人对第三人工作成果负责"⟩,
  ⟨2, (.both (.fact "主要工作交第三人") (.neg (.fact "定作人同意"))), .power, "定作人可以解除承揽合同"⟩
]

-- 第七百七十三条 · rules/contracts_b_tort.rules:21
def art773 : Array Rule := #[
  ⟨1, (.fact "属于承揽辅助工作"), .right, "承揽人可以交第三人完成"⟩,
  ⟨1, (.fact "辅助工作交第三人"), .liability, "承揽人对第三人完成的成果向定作人负责"⟩
]

-- 第七百七十四条 · rules/contracts_b_tort.rules:23
def art774 : Array Rule := #[
  ⟨1, (.fact "承揽人提供材料"), .duty, "按约选材并接受定作人检验"⟩
]

-- 第七百七十五条 · rules/contracts_b_tort.rules:24
def art775 : Array Rule := #[
  ⟨1, (.fact "定作人提供材料"), .duty, "定作人按约供材，承揽人及时检验"⟩,
  ⟨1, (.both (.fact "定作人提供材料") (.fact "发现材料不符约定")), .duty, "承揽人及时通知定作人更换、补齐或采取其他补救措施"⟩,
  ⟨2, (.fact "定作人提供材料"), .forbid, "承揽人擅自更换材料"⟩,
  ⟨2, (.fact "零部件无需修理"), .forbid, "承揽人更换零部件"⟩
]

-- 第七百七十六条 · rules/contracts_b_tort.rules:28
def art776 : Array Rule := #[
  ⟨1, (.fact "承揽人发现图纸或技术要求不合理"), .duty, "及时通知定作人"⟩,
  ⟨1, (.fact "定作人怠于答复等原因致承揽人损失"), .liability, "定作人赔偿损失"⟩
]

-- 第七百七十七条 · rules/contracts_b_tort.rules:30
def art777 : Array Rule := #[
  ⟨1, (.both (.fact "定作人中途变更要求") (.fact "因此致承揽人损失")), .liability, "定作人赔偿损失"⟩
]

-- 第七百七十八条 · rules/contracts_b_tort.rules:31
def art778 : Array Rule := #[
  ⟨1, (.fact "承揽需要定作人协助"), .duty, "定作人提供协助"⟩,
  ⟨1, (.fact "定作人不协助致工作不能完成"), .right, "承揽人可催告在合理期限内协助并顺延履行期限"⟩,
  ⟨1, (.both (.fact "定作人不协助致工作不能完成") (.fact "催告后逾期仍未协助")), .power, "承揽人可以解除合同"⟩
]

-- 第七百七十九条 · rules/contracts_b_tort.rules:34
def art779 : Array Rule := #[
  ⟨1, (.fact "承揽工作期间"), .duty, "承揽人接受必要监督检验，定作人不得妨碍正常工作"⟩
]

-- 第七百八十条 · rules/contracts_b_tort.rules:35
def art780 : Array Rule := #[
  ⟨1, (.fact "承揽工作完成"), .duty, "承揽人交付成果和必要技术资料、质量证明，定作人验收成果"⟩
]

-- 第七百八十一条 · rules/contracts_b_tort.rules:36
def art781 : Array Rule := #[
  ⟨1, (.fact "交付的承揽成果不符质量要求"), .right, "定作人可合理选择请求修理、重作、减少报酬、赔偿损失等"⟩
]

-- 第七百八十二条 · rules/contracts_b_tort.rules:37
def art782 : Array Rule := #[
  ⟨1, (.fact "约定承揽报酬支付期限"), .duty, "定作人依约定期限支付"⟩,
  ⟨1, (.both (.fact "报酬期限依约定及第510条仍不能确定") (.fact "工作成果已全部或部分交付")), .duty, "定作人在交付时按交付部分相应支付报酬"⟩
]

-- 第七百八十三条 · rules/contracts_b_tort.rules:39
def art783 : Array Rule := #[
  ⟨1, (.both (.fact "定作人欠付报酬或材料费等") (.neg (.fact "当事人另有约定"))), .right, "承揽人可留置已完成成果或拒绝交付"⟩
]

-- 第七百八十四条 · rules/contracts_b_tort.rules:40
def art784 : Array Rule := #[
  ⟨1, (.fact "承揽人占有定作人材料或完成的成果"), .duty, "承揽人妥善保管材料和成果"⟩,
  ⟨1, (.fact "保管不善致材料或成果毁损灭失"), .liability, "承揽人赔偿"⟩
]

-- 第七百八十五条 · rules/contracts_b_tort.rules:42
def art785 : Array Rule := #[
  ⟨1, (.fact "定作人要求保密"), .duty, "承揽人按要求保密"⟩,
  ⟨1, (.neg (.fact "定作人许可留存")), .forbid, "承揽人留存复制品或技术资料"⟩
]

-- 第七百八十六条 · rules/contracts_b_tort.rules:44
def art786 : Array Rule := #[
  ⟨1, (.both (.fact "共同承揽") (.neg (.fact "另约责任方式"))), .liability, "共同承揽人向定作人承担连带责任"⟩
]

-- 第七百八十七条 · rules/contracts_b_tort.rules:45
def art787 : Array Rule := #[
  ⟨1, (.fact "承揽工作未完成"), .power, "定作人可随时解除合同"⟩,
  ⟨1, (.both (.fact "定作人在完工前解除合同") (.fact "致承揽人损失")), .liability, "定作人赔偿损失"⟩
]

-- 第七百八十八条 · rules/contracts_b_tort.rules:47
def art788 : Array Rule := #[
  ⟨1, (.both (.fact "承包人进行工程建设") (.fact "发包人支付价款")), .definition, "建设工程合同"⟩,
  ⟨2, (.either (.either (.fact "工程勘察合同") (.fact "工程设计合同")) (.fact "工程施工合同")), .definition, "属于建设工程合同"⟩
]

-- 第七百八十九条 · rules/contracts_b_tort.rules:49
def art789 : Array Rule := #[
  ⟨1, (.fact "订立建设工程合同"), .duty, "采用书面形式"⟩
]

-- 第七百九十条 · rules/contracts_b_tort.rules:50
def art790 : Array Rule := #[
  ⟨1, (.fact "建设工程招投标"), .duty, "依法公开、公平、公正进行"⟩
]

-- 第七百九十一条 · rules/contracts_b_tort.rules:51
def art791 : Array Rule := #[
  ⟨1, (.fact "发包建设工程"), .right, "可以总承包或分别与勘察、设计、施工人订约"⟩,
  ⟨1, (.fact "工程应由一个承包人完成"), .forbid, "发包人支解发包"⟩,
  ⟨2, (.both (.both (.both (.both (.fact "发包人同意") (.fact "仅分包部分工作")) (.fact "第三人具备相应资质")) (.fact "非主体结构施工")) (.fact "非再分包")), .right, "承包人可以将该部分交第三人完成"⟩,
  ⟨2, (.fact "第三人完成分包工作"), .liability, "第三人与承包人就成果对发包人连带负责"⟩,
  ⟨2, (.fact "承包建设工程"), .forbid, "将全部工程转包或支解后以分包名义转包"⟩,
  ⟨3, (.either (.fact "第三人不具相应资质") (.fact "拟由分包单位再分包")), .forbid, "将工程分包给该第三人或再分包"⟩,
  ⟨3, (.fact "建设工程主体结构施工"), .duty, "承包人自行完成"⟩
]

-- 第七百九十二条 · rules/contracts_b_tort.rules:58
def art792 : Array Rule := #[
  ⟨1, (.fact "国家重大建设工程订约"), .duty, "遵守国家规定程序以及经批准的投资计划、可研报告等"⟩
]

-- 第七百九十三条 · rules/contracts_b_tort.rules:59
def art793 : Array Rule := #[
  ⟨1, (.both (.fact "施工合同无效") (.fact "工程验收合格")), .right, "可参照约定工程价款折价补偿承包人"⟩,
  ⟨2, (.both (.both (.fact "施工合同无效") (.fact "初验不合格")) (.fact "修复后验收合格")), .right, "发包人可请求承包人承担修复费用"⟩,
  ⟨2, (.both (.both (.fact "施工合同无效") (.fact "初验不合格")) (.fact "修复后验收不合格")), .status, "承包人无权请求参照约定价款折价补偿"⟩,
  ⟨3, (.fact "发包人对工程不合格造成的损失有过错"), .liability, "发包人承担相应责任"⟩
]

-- 第七百九十四条 · rules/contracts_b_tort.rules:63
def art794 : Array Rule := #[
  ⟨1, (.fact "勘察或设计合同"), .principle, "一般载明提交基础资料、概预算等的期限、质量、费用、协作条件"⟩
]

-- 第七百九十五条 · rules/contracts_b_tort.rules:64
def art795 : Array Rule := #[
  ⟨1, (.fact "工程施工合同"), .principle, "一般载明范围、工期、中间交工日期、质量、造价、技术资料时间、材料设备供应、拨款结算、验收、保修范围和期间及协作"⟩
]

-- 第七百九十六条 · rules/contracts_b_tort.rules:65
def art796 : Array Rule := #[
  ⟨1, (.fact "建设工程实行监理"), .duty, "发包人与监理人签书面委托监理合同，权利义务与责任依委托合同及其他法律行政法规"⟩
]

-- 第七百九十七条 · rules/contracts_b_tort.rules:66
def art797 : Array Rule := #[
  ⟨1, (.both (.fact "发包人检查工程进度质量") (.neg (.fact "妨碍正常作业"))), .right, "发包人可随时检查"⟩
]

-- 第七百九十八条 · rules/contracts_b_tort.rules:67
def art798 : Array Rule := #[
  ⟨1, (.fact "隐蔽工程即将隐蔽"), .duty, "承包人先通知发包人检查"⟩,
  ⟨1, (.fact "发包人未及时检查隐蔽工程"), .right, "承包人可顺延工期并请求赔偿停工窝工等损失"⟩
]

-- 第七百九十九条 · rules/contracts_b_tort.rules:69
def art799 : Array Rule := #[
  ⟨1, (.fact "建设工程竣工"), .duty, "发包人依施工图说明、国家验收规范和质量检验标准及时验收"⟩,
  ⟨1, (.both (.fact "建设工程竣工") (.fact "工程验收合格")), .duty, "发包人依约付款并接收工程"⟩,
  ⟨2, (.both (.fact "工程竣工") (.fact "工程验收合格")), .right, "可以交付使用"⟩,
  ⟨2, (.either (.fact "工程未验收") (.fact "工程验收不合格")), .forbid, "交付使用工程"⟩
]

-- 第八百条 · rules/contracts_b_tort.rules:73
def art800 : Array Rule := #[
  ⟨1, (.both (.either (.fact "勘察设计质量不合要求") (.fact "未按期提交文件而拖延工期")) (.fact "造成发包人损失")), .liability, "勘察设计人继续完善、减收或免收费用并赔偿损失"⟩
]

def block751 : Array (Array Rule) := #[art751, art752, art753, art754, art755, art756, art757, art758, art759, art760, art761, art762, art763, art764, art765, art766, art767, art768, art769, art770, art771, art772, art773, art774, art775, art776, art777, art778, art779, art780, art781, art782, art783, art784, art785, art786, art787, art788, art789, art790, art791, art792, art793, art794, art795, art796, art797, art798, art799, art800]

end CivilCode.Codex
