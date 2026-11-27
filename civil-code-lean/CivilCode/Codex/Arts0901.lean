import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第九百零一条 · rules/contracts_b_tort.rules:260
def art901 : Array Rule := #[
  ⟨1, (.fact "保管货币"), .right, "可返还同类同量货币"⟩,
  ⟨1, (.both (.fact "保管其他可替代物") (.fact "已约定替代返还")), .right, "可返还同种同质同量物品"⟩
]

-- 第九百零二条 · rules/contracts_b_tort.rules:262
def art902 : Array Rule := #[
  ⟨1, (.both (.fact "有偿保管") (.fact "约定付款期限")), .duty, "寄存人依约定期限付费"⟩,
  ⟨2, (.both (.fact "有偿保管") (.fact "付款期限依约定及第510条仍不能确定")), .duty, "寄存人领取保管物时同时付费"⟩
]

-- 第九百零三条 · rules/contracts_b_tort.rules:264
def art903 : Array Rule := #[
  ⟨1, (.both (.fact "未按约付保管费或其他费用") (.neg (.fact "另有留置约定"))), .right, "保管人可留置保管物"⟩
]

-- 第九百零四条 · rules/contracts_b_tort.rules:265
def art904 : Array Rule := #[
  ⟨1, (.fact "约定储存交付的仓储物并支付仓储费"), .definition, "仓储合同"⟩
]

-- 第九百零五条 · rules/contracts_b_tort.rules:266
def art905 : Array Rule := #[
  ⟨1, (.fact "保管人与存货人就仓储达成合意"), .status, "仓储合同成立"⟩
]

-- 第九百零六条 · rules/contracts_b_tort.rules:267
def art906 : Array Rule := #[
  ⟨1, (.fact "储存危险或易变质物"), .duty, "存货人说明性质并提供资料"⟩,
  ⟨2, (.fact "存货人未依法说明危险易变质物或未提供资料"), .right, "保管人可拒收或采取避损措施，费用由存货人负担"⟩,
  ⟨3, (.fact "储存危险物品"), .duty, "保管人须具备相应保管条件"⟩
]

-- 第九百零七条 · rules/contracts_b_tort.rules:270
def art907 : Array Rule := #[
  ⟨1, (.fact "仓储物入库"), .duty, "保管人按约验收"⟩,
  ⟨1, (.fact "验收入库时发现不符约定"), .duty, "及时通知存货人"⟩,
  ⟨1, (.fact "验收后品种数量或质量与约定不符"), .liability, "保管人赔偿"⟩
]

-- 第九百零八条 · rules/contracts_b_tort.rules:273
def art908 : Array Rule := #[
  ⟨1, (.fact "存货人交付仓储物"), .duty, "保管人出具仓单、入库单等凭证"⟩
]

-- 第九百零九条 · rules/contracts_b_tort.rules:274
def art909 : Array Rule := #[
  ⟨1, (.fact "保管人填发仓单"), .duty, "保管人在仓单上签名或盖章"⟩,
  ⟨1, (.fact "保管人填发仓单"), .duty, "仓单载明存货人姓名或名称和住所"⟩,
  ⟨1, (.fact "保管人填发仓单"), .duty, "仓单载明仓储物品种、数量、质量、包装及其件数和标记"⟩,
  ⟨1, (.fact "保管人填发仓单"), .duty, "仓单载明仓储物损耗标准"⟩,
  ⟨1, (.fact "保管人填发仓单"), .duty, "仓单载明储存场所"⟩,
  ⟨1, (.fact "保管人填发仓单"), .duty, "仓单载明储存期限"⟩,
  ⟨1, (.fact "保管人填发仓单"), .duty, "仓单载明仓储费"⟩,
  ⟨1, (.both (.fact "保管人填发仓单") (.fact "仓储物已投保")), .duty, "仓单载明保险金额、保险期间及保险人名称"⟩,
  ⟨1, (.fact "保管人填发仓单"), .duty, "仓单载明填发人、填发地及填发日期"⟩
]

-- 第九百一十条 · rules/contracts_b_tort.rules:283
def art910 : Array Rule := #[
  ⟨1, (.fact "仓单"), .definition, "提取仓储物的凭证"⟩,
  ⟨1, (.both (.fact "存货人或持有人背书") (.fact "保管人签名或盖章")), .power, "转让提取仓储物的权利"⟩
]

-- 第九百一十一条 · rules/contracts_b_tort.rules:285
def art911 : Array Rule := #[
  ⟨1, (.fact "存货人或持有人要求检查仓储物或提样"), .duty, "保管人同意检查或提样"⟩
]

-- 第九百一十二条 · rules/contracts_b_tort.rules:286
def art912 : Array Rule := #[
  ⟨1, (.fact "发现入库仓储物变质或损坏"), .duty, "及时通知存货人或仓单持有人"⟩
]

-- 第九百一十三条 · rules/contracts_b_tort.rules:287
def art913 : Array Rule := #[
  ⟨1, (.fact "发现仓储物变质损坏危及其他仓储物安全和正常保管"), .duty, "催告存货人或持有人必要处置"⟩,
  ⟨1, (.both (.fact "发现仓储物变质损坏危及其他仓储物安全和正常保管") (.fact "情况紧急")), .right, "保管人可先行必要处置，事后及时通知"⟩
]

-- 第九百一十四条 · rules/contracts_b_tort.rules:289
def art914 : Array Rule := #[
  ⟨1, (.fact "储存期限未明确约定"), .right, "存货人或持有人可随时提取，保管人可随时要求提取，须予必要准备时间"⟩
]

-- 第九百一十五条 · rules/contracts_b_tort.rules:290
def art915 : Array Rule := #[
  ⟨1, (.fact "储存期满"), .duty, "存货人或持有人凭仓单、入库单等提取"⟩,
  ⟨1, (.fact "逾期提取仓储物"), .duty, "加收仓储费"⟩,
  ⟨1, (.fact "提前提取仓储物"), .status, "不减仓储费"⟩
]

-- 第九百一十六条 · rules/contracts_b_tort.rules:293
def art916 : Array Rule := #[
  ⟨1, (.fact "期满未提取仓储物"), .right, "保管人可催告在合理期限内提取"⟩,
  ⟨1, (.both (.fact "期满未提取仓储物") (.fact "催告后逾期仍未提取")), .right, "保管人可提存"⟩
]

-- 第九百一十七条 · rules/contracts_b_tort.rules:295
def art917 : Array Rule := #[
  ⟨1, (.fact "储存期内因保管不善致仓储物毁损灭失"), .liability, "保管人赔偿"⟩,
  ⟨1, (.fact "自然性质或包装不符约定或超过有效储存期致仓储物变质损坏"), .exception, "保管人免赔该原因所致损失"⟩
]

-- 第九百一十八条 · rules/contracts_b_tort.rules:297
def art918 : Array Rule := #[
  ⟨1, (.both (.fact "仓储章无规定") (.fact "仓储合同争议")), .procedure, "适用保管合同有关规定"⟩
]

-- 第九百一十九条 · rules/contracts_b_tort.rules:298
def art919 : Array Rule := #[
  ⟨1, (.fact "双方约定由受托人处理委托人事务"), .definition, "委托合同"⟩
]

-- 第九百二十条 · rules/contracts_b_tort.rules:299
def art920 : Array Rule := #[
  ⟨1, (.fact "委托处理事务"), .right, "可特别委托一项数项或概括委托全部事务"⟩
]

-- 第九百二十一条 · rules/contracts_b_tort.rules:300
def art921 : Array Rule := #[
  ⟨1, (.fact "处理委托事务需费用"), .duty, "委托人预付"⟩,
  ⟨1, (.fact "受托人垫付处理事务的必要费用"), .duty, "委托人偿还费用并付息"⟩
]

-- 第九百二十二条 · rules/contracts_b_tort.rules:302
def art922 : Array Rule := #[
  ⟨1, (.fact "受托处理事务"), .duty, "按委托人指示办理"⟩,
  ⟨1, (.both (.fact "需要变更指示") (.neg (.both (.fact "紧急情况") (.fact "难以联系委托人")))), .duty, "事先取得委托人同意"⟩,
  ⟨1, (.both (.both (.fact "需要变更指示") (.fact "紧急情况")) (.fact "难以联系委托人")), .duty, "受托人妥善处理，事后及时报告"⟩
]

-- 第九百二十三条 · rules/contracts_b_tort.rules:305
def art923 : Array Rule := #[
  ⟨1, (.both (.both (.fact "处理委托事务") (.neg (.fact "委托人同意转委托"))) (.neg (.fact "紧急维护委托人利益需要转委托"))), .duty, "受托人亲自处理"⟩,
  ⟨1, (.fact "委托人同意转委托"), .right, "受托人可转委托"⟩,
  ⟨1, (.fact "转委托获同意或追认"), .right, "委托人可直接指示第三人，受托人只就选任和指示负责"⟩,
  ⟨1, (.both (.fact "转委托未经同意或追认") (.neg (.fact "紧急维护委托人利益需要转委托"))), .liability, "受托人对第三人行为负责"⟩
]

-- 第九百二十四条 · rules/contracts_b_tort.rules:309
def art924 : Array Rule := #[
  ⟨1, (.fact "委托人要求报告进度"), .duty, "受托人按要求报告处理情况"⟩,
  ⟨1, (.fact "委托合同终止"), .duty, "受托人报告事务结果"⟩
]

-- 第九百二十五条 · rules/contracts_b_tort.rules:311
def art925 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "受托人以己名订约") (.fact "在授权范围内")) (.fact "第三人订约时知道代理关系")) (.neg (.fact "确证只约束受托人与第三人"))), .status, "合同直接约束委托人与第三人"⟩
]

-- 第九百二十六条 · rules/contracts_b_tort.rules:312
def art926 : Array Rule := #[
  ⟨1, (.both (.both (.fact "受托人以己名订约") (.fact "第三人不知代理关系")) (.fact "第三人原因致受托人对委托人不履行")), .duty, "受托人向委托人披露第三人"⟩,
  ⟨1, (.both (.both (.both (.both (.fact "受托人以己名订约") (.fact "第三人不知代理关系")) (.fact "第三人原因致受托人对委托人不履行")) (.fact "受托人已披露第三人")) (.neg (.fact "第三人若知该委托人即不订约"))), .right, "委托人可以行使受托人对第三人之权利"⟩,
  ⟨2, (.both (.fact "受托人因委托人原因对第三人不履行") (.fact "第三人原不知其代理关系")), .duty, "向第三人披露委托人，第三人可选定受托人或委托人主张权利，选定后不得变更"⟩,
  ⟨3, (.fact "委托人行使受托人对第三人权利"), .right, "第三人可主张对受托人的抗辩"⟩,
  ⟨3, (.fact "第三人选定委托人为相对人"), .right, "委托人可主张自身对受托人及受托人对第三人的抗辩"⟩
]

-- 第九百二十七条 · rules/contracts_b_tort.rules:317
def art927 : Array Rule := #[
  ⟨1, (.fact "受托人因处理委托事务取得财产"), .duty, "转交委托人"⟩
]

-- 第九百二十八条 · rules/contracts_b_tort.rules:318
def art928 : Array Rule := #[
  ⟨1, (.fact "受托人完成委托事务"), .duty, "委托人按约支付报酬"⟩,
  ⟨2, (.both (.both (.fact "委托解除或事务不能完成") (.fact "不可归责于受托人")) (.neg (.fact "另约报酬"))), .duty, "委托人支付相应报酬"⟩
]

-- 第九百二十九条 · rules/contracts_b_tort.rules:320
def art929 : Array Rule := #[
  ⟨1, (.both (.fact "有偿委托") (.fact "受托人过错致委托人损失")), .right, "委托人可请求赔偿"⟩,
  ⟨1, (.both (.fact "无偿委托") (.fact "受托人故意或重大过失致委托人损失")), .right, "委托人可请求赔偿"⟩,
  ⟨2, (.fact "受托人越权致委托人损失"), .liability, "受托人赔偿"⟩
]

-- 第九百三十条 · rules/contracts_b_tort.rules:323
def art930 : Array Rule := #[
  ⟨1, (.fact "受托人处理事务遭受不可归责于自己的损失"), .right, "受托人可请求委托人赔偿"⟩
]

-- 第九百三十一条 · rules/contracts_b_tort.rules:324
def art931 : Array Rule := #[
  ⟨1, (.fact "受托人同意另行委托第三人"), .right, "委托人可另行委托"⟩,
  ⟨1, (.fact "委托人另委第三人造成受托人损失"), .right, "受托人可请求赔偿"⟩
]

-- 第九百三十二条 · rules/contracts_b_tort.rules:326
def art932 : Array Rule := #[
  ⟨1, (.fact "两个以上受托人共同处理委托事务"), .liability, "对委托人承担连带责任"⟩
]

-- 第九百三十三条 · rules/contracts_b_tort.rules:327
def art933 : Array Rule := #[
  ⟨1, (.fact "委托合同存续"), .power, "任一方可随时解除"⟩,
  ⟨1, (.both (.both (.fact "无偿委托") (.fact "解除时间不当造成直接损失")) (.fact "可归责于解除方")), .liability, "赔偿因解除时间不当产生的直接损失"⟩,
  ⟨1, (.both (.both (.fact "有偿委托") (.fact "解除致对方损失")) (.fact "可归责于解除方")), .liability, "赔偿直接损失及履约可得利益"⟩
]

-- 第九百三十四条 · rules/contracts_b_tort.rules:330
def art934 : Array Rule := #[
  ⟨1, (.both (.both (.either (.fact "委托人死亡或终止") (.fact "受托人死亡丧失民事行为能力或终止")) (.neg (.fact "另约继续委托"))) (.neg (.fact "事务性质不宜终止"))), .status, "委托合同终止"⟩
]

-- 第九百三十五条 · rules/contracts_b_tort.rules:331
def art935 : Array Rule := #[
  ⟨1, (.both (.both (.fact "委托人死亡破产或解散") (.fact "终止委托将损害委托人利益")) (.fact "尚无继承人遗产管理人或清算人承接")), .duty, "受托人继续处理"⟩
]

-- 第九百三十六条 · rules/contracts_b_tort.rules:332
def art936 : Array Rule := #[
  ⟨1, (.fact "因受托人死亡失能破产或解散而终止合同"), .duty, "受托人的继承人、遗产管理人、法定代理人或清算人及时通知委托人"⟩,
  ⟨1, (.both (.both (.fact "因受托人死亡失能破产或解散而终止合同") (.fact "终止将损害委托人利益")) (.fact "委托人尚未善后")), .duty, "上述事务承接者采取必要措施"⟩
]

-- 第九百三十七条 · rules/contracts_b_tort.rules:334
def art937 : Array Rule := #[
  ⟨1, (.both (.fact "物业服务人为业主维修养护建筑附属设施、管理卫生秩序等") (.fact "业主支付物业费")), .definition, "物业服务合同"⟩,
  ⟨2, (.either (.fact "物业服务企业") (.fact "其他物业管理人")), .definition, "物业服务人"⟩
]

-- 第九百三十八条 · rules/contracts_b_tort.rules:336
def art938 : Array Rule := #[
  ⟨1, (.fact "订立物业服务合同"), .principle, "通常载明事项、质量、收费标准办法、维修资金、用房、期限及交接"⟩,
  ⟨2, (.fact "物业服务人公开作出有利业主的服务承诺"), .status, "成为合同组成部分"⟩,
  ⟨3, (.fact "订立物业服务合同"), .duty, "采用书面形式"⟩
]

-- 第九百三十九条 · rules/contracts_b_tort.rules:339
def art939 : Array Rule := #[
  ⟨1, (.either (.fact "建设单位依法订立前期物业合同") (.fact "业委会与业主大会依法选聘者订立物业合同")), .status, "合同约束业主"⟩
]

-- 第九百四十条 · rules/contracts_b_tort.rules:340
def art940 : Array Rule := #[
  ⟨1, (.both (.fact "前期物业服务期未满") (.fact "业主或业委会与新服务人订立的合同已生效")), .status, "前期物业合同终止"⟩
]

-- 第九百四十一条 · rules/contracts_b_tort.rules:341
def art941 : Array Rule := #[
  ⟨1, (.fact "物业服务人将部分专项服务委托专业组织或第三人"), .liability, "物业服务人仍就该部分向业主负责"⟩,
  ⟨2, (.fact "物业服务人提供物业服务"), .forbid, "整体转委托或支解后全部转委托"⟩
]

-- 第九百四十二条 · rules/contracts_b_tort.rules:343
def art942 : Array Rule := #[
  ⟨1, (.fact "物业服务人提供物业服务"), .duty, "按约及使用性质维护养护清洁绿化经营业主共有部分，维护秩序并合理保护业主人身财产"⟩,
  ⟨2, (.fact "物业区域发生违反治安环保消防等法令的行为"), .duty, "物业服务人及时合理制止、报告主管部门并协助处理"⟩
]

-- 第九百四十三条 · rules/contracts_b_tort.rules:345
def art943 : Array Rule := #[
  ⟨1, (.fact "物业服务人提供物业服务"), .duty, "定期公开服务事项人员质量、收费项目标准、履行、维修资金使用、共有部分经营收益，并报告业主大会及业委会"⟩
]

-- 第九百四十四条 · rules/contracts_b_tort.rules:346
def art944 : Array Rule := #[
  ⟨1, (.fact "物业服务合同约定物业费"), .duty, "业主依约支付"⟩,
  ⟨1, (.fact "服务人已按约及规定提供服务"), .forbid, "业主以未接受或无需接受服务拒交物业费"⟩,
  ⟨2, (.fact "业主违约逾期未支付物业费"), .right, "服务人可催告在合理期限内支付"⟩,
  ⟨2, (.fact "物业费催告合理期满仍未支付"), .right, "服务人可起诉或申请仲裁"⟩,
  ⟨3, (.fact "物业服务人催收物业费"), .forbid, "以停电停水停热停气等方式催交"⟩
]

-- 第九百四十五条 · rules/contracts_b_tort.rules:351
def art945 : Array Rule := #[
  ⟨1, (.fact "业主装修房屋"), .duty, "事先告知服务人、遵守合理提示并配合必要现场检查"⟩,
  ⟨2, (.either (.either (.fact "业主转让或出租专有部分") (.fact "业主设立居住权")) (.fact "业主依法改变共有部分用途")), .duty, "及时告知物业服务人"⟩
]

-- 第九百四十六条 · rules/contracts_b_tort.rules:353
def art946 : Array Rule := #[
  ⟨1, (.fact "业主依法定程序共同决定解聘"), .power, "可解除物业服务合同"⟩,
  ⟨1, (.both (.fact "业主依法定程序共同决定解聘") (.neg (.fact "另约通知期限"))), .duty, "提前六十日书面通知物业服务人"⟩,
  ⟨2, (.both (.fact "业主依法共同解聘致服务人损失") (.fact "可归责于业主")), .liability, "业主赔偿"⟩
]

-- 第九百四十七条 · rules/contracts_b_tort.rules:356
def art947 : Array Rule := #[
  ⟨1, (.fact "物业期满前业主依法共同决定续聘"), .duty, "在期满前与原服务人续订合同"⟩,
  ⟨2, (.both (.fact "物业服务人不同意续聘") (.neg (.fact "另约通知期限"))), .duty, "于合同期满前九十日书面通知业主或业委会"⟩
]

-- 第九百四十八条 · rules/contracts_b_tort.rules:358
def art948 : Array Rule := #[
  ⟨1, (.both (.both (.fact "物业服务期满") (.fact "未依法决定续聘或另聘")) (.fact "服务人继续服务")), .status, "原合同继续有效并转为不定期"⟩,
  ⟨2, (.fact "不定期物业合同"), .power, "任一方可随时解除，须提前六十日书面通知对方"⟩
]

-- 第九百四十九条 · rules/contracts_b_tort.rules:360
def art949 : Array Rule := #[
  ⟨1, (.fact "物业合同终止"), .duty, "原服务人在约定或合理期内退出，向业委会、自管业主或指定人返还用房设施资料，配合交接并如实告知使用管理状况"⟩,
  ⟨2, (.fact "原物业服务人违反退出返还或交接义务"), .forbid, "请求业主支付终止后的物业费"⟩,
  ⟨2, (.fact "违反物业退出交接义务造成业主损失"), .liability, "原服务人赔偿"⟩
]

-- 第九百五十条 · rules/contracts_b_tort.rules:363
def art950 : Array Rule := #[
  ⟨1, (.both (.fact "物业合同终止") (.fact "新服务人或自管业主尚未接管")), .duty, "原服务人继续处理物业服务事项"⟩,
  ⟨1, (.both (.both (.both (.fact "物业合同终止") (.fact "新服务人或自管业主尚未接管")) (.fact "原服务人继续服务")) (.neg (.fact "原服务人违反退出返还或交接义务"))), .right, "原服务人可请求过渡期间物业费"⟩
]

def block901 : Array (Array Rule) := #[art901, art902, art903, art904, art905, art906, art907, art908, art909, art910, art911, art912, art913, art914, art915, art916, art917, art918, art919, art920, art921, art922, art923, art924, art925, art926, art927, art928, art929, art930, art931, art932, art933, art934, art935, art936, art937, art938, art939, art940, art941, art942, art943, art944, art945, art946, art947, art948, art949, art950]

end CivilCode.Codex
