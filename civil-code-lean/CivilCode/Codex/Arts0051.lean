import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第五十一条 · rules/books12.rules:105
def art51 : Array Rule := #[
  ⟨1, (.fact "婚姻一方被宣告死亡"), .status, "婚姻关系自死亡宣告之日起消除"⟩,
  ⟨1, (.both (.both (.fact "死亡宣告被撤销") (.neg (.fact "配偶再婚"))) (.neg (.fact "配偶书面声明不愿恢复"))), .status, "婚姻关系自撤销死亡宣告之日起自行恢复"⟩
]

-- 第五十二条 · rules/books12.rules:107
def art52 : Array Rule := #[
  ⟨1, (.both (.both (.fact "被宣告死亡的人在被宣告死亡期间") (.fact "其子女被他人依法收养")) (.fact "在死亡宣告被撤销后")), .forbid, "不得以未经本人同意为由主张收养行为无效"⟩
]

-- 第五十三条 · rules/books12.rules:108
def art53 : Array Rule := #[
  ⟨1, (.both (.fact "死亡宣告撤销") (.fact "他人依继承编取得其财产")), .right, "被撤销死亡宣告的人有权请求依照本法第六编取得其财产的民事主体返还财产"⟩,
  ⟨1, (.both (.both (.fact "死亡宣告撤销") (.fact "他人依继承编取得其财产")) (.fact "无法返还")), .duty, "应当给予适当补偿"⟩,
  ⟨2, (.both (.fact "利害关系人隐瞒真实情况") (.fact "致使他人被宣告死亡而取得其财产")), .liability, "除应当返还财产外，还应当对由此造成的损失承担赔偿责任"⟩
]

-- 第五十四条 · rules/books12.rules:111
def art54 : Array Rule := #[
  ⟨1, (.both (.fact "自然人从事工商业经营") (.fact "经依法登记")), .status, "为个体工商户"⟩,
  ⟨1, (.fact "个体工商户"), .right, "个体工商户可以起字号"⟩
]

-- 第五十五条 · rules/books12.rules:113
def art55 : Array Rule := #[
  ⟨1, (.both (.both (.fact "农村集体经济组织的成员") (.fact "依法取得农村土地承包经营权")) (.fact "从事家庭承包经营")), .status, "为农村承包经营户"⟩
]

-- 第五十六条 · rules/books12.rules:114
def art56 : Array Rule := #[
  ⟨1, (.both (.fact "个体工商户的债务") (.fact "个人经营")), .liability, "以个人财产承担"⟩,
  ⟨1, (.both (.fact "个体工商户的债务") (.either (.fact "家庭经营") (.fact "无法区分"))), .liability, "以家庭财产承担"⟩,
  ⟨2, (.both (.fact "农村承包经营户的债务") (.neg (.fact "事实上由农户部分成员经营"))), .liability, "以从事农村土地承包经营的农户财产承担"⟩,
  ⟨2, (.both (.fact "农村承包经营户的债务") (.fact "事实上由农户部分成员经营")), .liability, "以该部分成员的财产承担"⟩
]

-- 第五十七条 · rules/books12.rules:118
def art57 : Array Rule := #[
  ⟨1, (.fact "认定法人的组织属性"), .definition, "法人是具有民事权利能力和民事行为能力，依法独立享有民事权利和承担民事义务的组织"⟩
]

-- 第五十八条 · rules/books12.rules:119
def art58 : Array Rule := #[
  ⟨1, (.fact "设立法人"), .duty, "法人应当依法成立"⟩,
  ⟨2, (.fact "设立法人"), .duty, "法人应当有自己的名称、组织机构、住所、财产或者经费"⟩,
  ⟨2, (.fact "设立法人"), .procedure, "法人成立的具体条件和程序，依照法律、行政法规的规定"⟩,
  ⟨3, (.both (.fact "设立法人") (.fact "法律、行政法规规定须经有关机关批准")), .duty, "依法取得有关机关批准"⟩
]

-- 第五十九条 · rules/books12.rules:123
def art59 : Array Rule := #[
  ⟨1, (.fact "法人成立"), .status, "法人取得民事权利能力和民事行为能力"⟩,
  ⟨1, (.fact "法人终止"), .status, "法人民事权利能力和民事行为能力消灭"⟩
]

-- 第六十条 · rules/books12.rules:125
def art60 : Array Rule := #[
  ⟨1, (.fact "法人承担民事责任"), .liability, "法人以其全部财产独立承担民事责任"⟩
]

-- 第六十一条 · rules/books12.rules:126
def art61 : Array Rule := #[
  ⟨1, (.both (.fact "依照法律或者法人章程的规定") (.fact "代表法人从事民事活动的负责人")), .status, "为法人的法定代表人"⟩,
  ⟨2, (.fact "法定代表人以法人名义从事的民事活动"), .liability, "其法律后果由法人承受"⟩,
  ⟨3, (.both (.fact "法人章程或者法人权力机构对法定代表人代表权的限制") (.fact "相对人善意")), .forbid, "不得对抗善意相对人"⟩
]

-- 第六十二条 · rules/books12.rules:129
def art62 : Array Rule := #[
  ⟨1, (.fact "法定代表人因执行职务造成他人损害"), .liability, "由法人承担民事责任"⟩,
  ⟨2, (.both (.both (.fact "法人承担民事责任后") (.fact "法律或章程允许追偿")) (.fact "法定代表人有过错")), .right, "可以向有过错的法定代表人追偿"⟩
]

-- 第六十三条 · rules/books12.rules:131
def art63 : Array Rule := #[
  ⟨1, (.fact "法人"), .definition, "法人以其主要办事机构所在地为住所"⟩,
  ⟨1, (.fact "依法需要办理法人登记"), .duty, "应当将主要办事机构所在地登记为住所"⟩
]

-- 第六十四条 · rules/books12.rules:133
def art64 : Array Rule := #[
  ⟨1, (.fact "法人存续期间登记事项发生变化"), .duty, "应当依法向登记机关申请变更登记"⟩
]

-- 第六十五条 · rules/books12.rules:134
def art65 : Array Rule := #[
  ⟨1, (.both (.fact "法人的实际情况与登记的事项不一致") (.fact "相对人善意")), .forbid, "不得对抗善意相对人"⟩
]

-- 第六十六条 · rules/books12.rules:135
def art66 : Array Rule := #[
  ⟨1, (.fact "已办理法人登记"), .duty, "登记机关应当依法及时公示法人登记的有关信息"⟩
]

-- 第六十七条 · rules/books12.rules:136
def art67 : Array Rule := #[
  ⟨1, (.fact "法人合并"), .status, "其权利和义务由合并后的法人享有和承担"⟩,
  ⟨2, (.both (.fact "法人分立") (.neg (.fact "债权人债务人另有约定"))), .liability, "其权利和义务由分立后的法人享有连带债权，承担连带债务"⟩,
  ⟨2, (.both (.fact "法人分立") (.fact "债权人债务人另有约定")), .priority, "依债权人债务人约定"⟩
]

-- 第六十八条 · rules/books12.rules:139
def art68 : Array Rule := #[
  ⟨1, (.both (.both (.either (.either (.fact "法人解散") (.fact "法人被宣告破产")) (.fact "法律规定的其他原因")) (.fact "依法完成清算")) (.fact "依法完成所需注销登记")), .status, "法人终止"⟩,
  ⟨2, (.both (.fact "法人拟终止") (.fact "法律、行政法规规定须经有关机关批准")), .duty, "依法取得有关机关批准"⟩
]

-- 第六十九条 · rules/books12.rules:141
def art69 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.fact "法人章程规定的存续期间届满或者法人章程规定的其他解散事由出现") (.fact "法人的权力机构决议解散")) (.fact "因法人合并或者分立需要解散")) (.fact "法人依法被吊销营业执照、登记证书，被责令关闭或者被撤销")) (.fact "法律规定的其他情形")), .status, "法人解散"⟩
]

-- 第七十条 · rules/books12.rules:142
def art70 : Array Rule := #[
  ⟨1, (.both (.both (.fact "法人解散") (.neg (.fact "因合并解散"))) (.neg (.fact "因分立解散"))), .duty, "清算义务人应当及时组成清算组进行清算"⟩,
  ⟨2, (.both (.fact "法人解散需清算") (.neg (.fact "法律、行政法规另有规定"))), .status, "法人的董事、理事等执行机构或者决策机构的成员为清算义务人"⟩,
  ⟨2, (.both (.fact "法人解散需清算") (.fact "法律、行政法规另有规定")), .priority, "依照其规定"⟩,
  ⟨3, (.both (.fact "清算义务人未及时履行清算义务") (.fact "造成损害")), .liability, "应当承担民事责任"⟩,
  ⟨3, (.fact "清算义务人未及时履行清算义务"), .power, "主管机关或者利害关系人可以申请人民法院指定有关人员组成清算组进行清算"⟩
]

-- 第七十一条 · rules/books12.rules:147
def art71 : Array Rule := #[
  ⟨1, (.both (.fact "法人的清算程序和清算组职权") (.fact "有法律规定")), .procedure, "依照有关法律的规定"⟩,
  ⟨1, (.both (.fact "法人的清算程序和清算组职权") (.neg (.fact "有法律规定"))), .procedure, "参照适用公司法律的有关规定"⟩
]

-- 第七十二条 · rules/books12.rules:149
def art72 : Array Rule := #[
  ⟨1, (.fact "法人清算期间"), .status, "清算期间法人存续"⟩,
  ⟨1, (.fact "法人清算期间"), .forbid, "从事与清算无关的活动"⟩,
  ⟨2, (.both (.fact "法人清算后的剩余财产") (.neg (.fact "法律另有规定"))), .procedure, "按照法人章程的规定或者法人权力机构的决议处理"⟩,
  ⟨2, (.both (.fact "法人清算后的剩余财产") (.fact "法律另有规定")), .priority, "依照其规定"⟩,
  ⟨3, (.both (.fact "清算结束") (.either (.fact "已完成注销登记") (.fact "依法不需要办理法人登记"))), .status, "法人终止"⟩
]

-- 第七十三条 · rules/books12.rules:154
def art73 : Array Rule := #[
  ⟨1, (.both (.fact "法人被宣告破产") (.fact "依法进行破产清算并完成法人注销登记时")), .status, "法人终止"⟩
]

-- 第七十四条 · rules/books12.rules:155
def art74 : Array Rule := #[
  ⟨1, (.fact "法人"), .power, "法人可以依法设立分支机构"⟩,
  ⟨1, (.fact "法律、行政法规规定分支机构应当登记"), .duty, "依法登记分支机构"⟩,
  ⟨2, (.fact "分支机构以自己的名义从事民事活动"), .liability, "产生的民事责任由法人承担"⟩,
  ⟨2, (.fact "分支机构以自己的名义从事民事活动"), .power, "也可以先以该分支机构管理的财产承担"⟩,
  ⟨2, (.both (.both (.fact "分支机构以自己的名义从事民事活动") (.fact "先用分支机构财产清偿")) (.fact "不足以承担")), .liability, "由法人承担"⟩
]

-- 第七十五条 · rules/books12.rules:160
def art75 : Array Rule := #[
  ⟨1, (.both (.fact "设立人为设立法人从事的民事活动") (.neg (.fact "法人未成立"))), .status, "其法律后果由法人承受"⟩,
  ⟨1, (.both (.fact "设立人为设立法人从事的民事活动") (.fact "法人未成立")), .status, "其法律后果由设立人承受"⟩,
  ⟨1, (.both (.both (.fact "设立人为设立法人从事的民事活动") (.fact "法人未成立")) (.compare "设立人人数" .ge 2)), .liability, "享有连带债权，承担连带债务"⟩,
  ⟨2, (.both (.fact "设立人为设立法人以自己的名义从事民事活动产生的民事责任") (.fact "法人成立")), .right, "第三人有权选择请求法人或者设立人承担"⟩
]

-- 第七十六条 · rules/books12.rules:164
def art76 : Array Rule := #[
  ⟨1, (.fact "以取得利润并分配给股东等出资人为目的成立的法人"), .definition, "为营利法人"⟩,
  ⟨2, (.either (.either (.fact "有限责任公司") (.fact "股份有限公司")) (.fact "其他企业法人")), .definition, "属于营利法人"⟩
]

-- 第七十七条 · rules/books12.rules:166
def art77 : Array Rule := #[
  ⟨1, (.fact "营利法人完成法定登记"), .status, "营利法人成立"⟩
]

-- 第七十八条 · rules/books12.rules:167
def art78 : Array Rule := #[
  ⟨1, (.fact "依法设立的营利法人"), .duty, "由登记机关发给营利法人营业执照"⟩,
  ⟨1, (.both (.fact "依法设立的营利法人") (.fact "营业执照已签发")), .definition, "营业执照签发日期为营利法人的成立日期"⟩
]

-- 第七十九条 · rules/books12.rules:169
def art79 : Array Rule := #[
  ⟨1, (.fact "设立营利法人"), .duty, "依法制定法人章程"⟩
]

-- 第八十条 · rules/books12.rules:170
def art80 : Array Rule := #[
  ⟨1, (.fact "营利法人"), .duty, "营利法人应当设权力机构"⟩,
  ⟨2, (.fact "营利法人权力机构"), .power, "权力机构行使修改法人章程，选举或者更换执行机构、监督机构成员，以及法人章程规定的其他职权"⟩
]

-- 第八十一条 · rules/books12.rules:172
def art81 : Array Rule := #[
  ⟨1, (.fact "营利法人"), .duty, "营利法人应当设执行机构"⟩,
  ⟨2, (.fact "营利法人执行机构"), .power, "执行机构行使召集权力机构会议，决定法人的经营计划和投资方案，决定法人内部管理机构的设置，以及法人章程规定的其他职权"⟩,
  ⟨3, (.fact "执行机构为董事会或者执行董事"), .status, "董事长、执行董事或者经理按照法人章程的规定担任法定代表人"⟩,
  ⟨3, (.fact "未设董事会或者执行董事"), .status, "法人章程规定的主要负责人为其执行机构和法定代表人"⟩
]

-- 第八十二条 · rules/books12.rules:176
def art82 : Array Rule := #[
  ⟨1, (.fact "营利法人设监事会或者监事等监督机构"), .power, "监督机构依法行使检查法人财务，监督执行机构成员、高级管理人员执行法人职务的行为，以及法人章程规定的其他职权"⟩
]

-- 第八十三条 · rules/books12.rules:177
def art83 : Array Rule := #[
  ⟨1, (.fact "营利法人出资人"), .forbid, "营利法人的出资人不得滥用出资人权利损害法人或者其他出资人的利益"⟩,
  ⟨1, (.fact "滥用出资人权利造成法人或者其他出资人损失"), .liability, "应当依法承担民事责任"⟩,
  ⟨2, (.fact "营利法人出资人"), .forbid, "营利法人的出资人不得滥用法人独立地位和出资人有限责任损害法人债权人的利益"⟩,
  ⟨2, (.both (.both (.fact "滥用法人独立地位和出资人有限责任") (.fact "逃避债务")) (.fact "严重损害法人债权人的利益")), .liability, "应当对法人债务承担连带责任"⟩
]

-- 第八十四条 · rules/books12.rules:181
def art84 : Array Rule := #[
  ⟨1, (.fact "控股出资人或实际控制人或董监高"), .forbid, "营利法人的控股出资人、实际控制人、董事、监事、高级管理人员不得利用其关联关系损害法人的利益"⟩,
  ⟨1, (.both (.fact "控股出资人或实际控制人或董监高") (.fact "利用关联关系造成法人损失")), .liability, "应当承担赔偿责任"⟩
]

-- 第八十五条 · rules/books12.rules:183
def art85 : Array Rule := #[
  ⟨1, (.either (.fact "营利法人的权力机构、执行机构作出决议的会议召集程序、表决方式违反法律、行政法规、法人章程") (.fact "决议内容违反法人章程")), .right, "营利法人的出资人可以请求人民法院撤销该决议"⟩,
  ⟨1, (.both (.fact "决议被撤销") (.fact "依据决议已与善意相对人形成民事法律关系")), .valid, "营利法人依据该决议与善意相对人形成的民事法律关系不受影响"⟩
]

-- 第八十六条 · rules/books12.rules:185
def art86 : Array Rule := #[
  ⟨1, (.fact "营利法人从事经营活动"), .duty, "应当遵守商业道德，维护交易安全，接受政府和社会的监督，承担社会责任"⟩
]

-- 第八十七条 · rules/books12.rules:186
def art87 : Array Rule := #[
  ⟨1, (.both (.fact "为公益目的或者其他非营利目的成立") (.fact "不向出资人、设立人或者会员分配所取得利润的法人")), .definition, "为非营利法人"⟩,
  ⟨2, (.either (.either (.either (.fact "事业单位法人") (.fact "社会团体法人")) (.fact "基金会法人")) (.fact "社会服务机构法人")), .definition, "属于非营利法人"⟩
]

-- 第八十八条 · rules/books12.rules:188
def art88 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "具备法人条件") (.fact "为适应经济社会发展需要")) (.fact "提供公益服务设立的事业单位")) (.either (.fact "经依法登记成立") (.both (.fact "依法不需要办理法人登记") (.fact "已成立")))), .status, "取得事业单位法人资格"⟩
]

-- 第八十九条 · rules/books12.rules:189
def art89 : Array Rule := #[
  ⟨1, (.both (.fact "事业单位法人设理事会") (.neg (.fact "法律另有规定"))), .status, "理事会为其决策机构"⟩,
  ⟨1, (.fact "事业单位法人"), .procedure, "事业单位法人的法定代表人依照法律、行政法规或者法人章程的规定产生"⟩
]

-- 第九十条 · rules/books12.rules:191
def art90 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "具备法人条件") (.fact "基于会员共同意愿")) (.fact "为公益目的或者会员共同利益等非营利目的设立的社会团体")) (.either (.fact "经依法登记成立") (.both (.fact "依法不需要办理法人登记") (.fact "已成立")))), .status, "取得社会团体法人资格"⟩
]

-- 第九十一条 · rules/books12.rules:192
def art91 : Array Rule := #[
  ⟨1, (.fact "设立社会团体法人"), .duty, "设立社会团体法人应当依法制定法人章程"⟩,
  ⟨2, (.fact "社会团体法人"), .duty, "社会团体法人应当设会员大会或者会员代表大会等权力机构"⟩,
  ⟨3, (.fact "社会团体法人"), .duty, "社会团体法人应当设理事会等执行机构"⟩,
  ⟨3, (.fact "社会团体法人"), .status, "理事长或者会长等负责人按照法人章程的规定担任法定代表人"⟩
]

-- 第九十二条 · rules/books12.rules:196
def art92 : Array Rule := #[
  ⟨1, (.both (.both (.fact "具备法人条件") (.fact "为公益目的以捐助财产设立的基金会、社会服务机构等")) (.fact "经依法登记成立")), .status, "取得捐助法人资格"⟩,
  ⟨2, (.both (.both (.fact "依法设立的宗教活动场所") (.fact "具备法人条件")) (.neg (.fact "法律、行政法规对宗教活动场所有规定"))), .power, "可以申请法人登记"⟩,
  ⟨2, (.both (.both (.both (.fact "依法设立的宗教活动场所") (.fact "具备法人条件")) (.fact "获准登记")) (.neg (.fact "法律、行政法规对宗教活动场所有规定"))), .status, "取得捐助法人资格"⟩,
  ⟨2, (.fact "法律、行政法规对宗教活动场所有规定"), .priority, "依照其规定"⟩
]

-- 第九十三条 · rules/books12.rules:200
def art93 : Array Rule := #[
  ⟨1, (.fact "设立捐助法人"), .duty, "设立捐助法人应当依法制定法人章程"⟩,
  ⟨2, (.fact "捐助法人"), .duty, "捐助法人应当设理事会、民主管理组织等决策机构，并设执行机构"⟩,
  ⟨2, (.fact "捐助法人"), .status, "理事长等负责人按照法人章程的规定担任法定代表人"⟩,
  ⟨3, (.fact "捐助法人"), .duty, "捐助法人应当设监事会等监督机构"⟩
]

-- 第九十四条 · rules/books12.rules:204
def art94 : Array Rule := #[
  ⟨1, (.fact "捐助人"), .right, "捐助人有权向捐助法人查询捐助财产的使用、管理情况，并提出意见和建议"⟩,
  ⟨1, (.fact "捐助人向捐助法人查询捐助财产使用管理情况"), .duty, "捐助法人应当及时、如实答复"⟩,
  ⟨2, (.either (.fact "捐助法人的决策机构、执行机构或者法定代表人作出决定的程序违反法律、行政法规、法人章程") (.fact "决定内容违反法人章程")), .power, "捐助人等利害关系人或者主管机关可以请求人民法院撤销该决定"⟩,
  ⟨2, (.both (.fact "决定被撤销") (.fact "依据决定已与善意相对人形成民事法律关系")), .valid, "捐助法人依据该决定与善意相对人形成的民事法律关系不受影响"⟩
]

-- 第九十五条 · rules/books12.rules:208
def art95 : Array Rule := #[
  ⟨1, (.fact "为公益目的成立的非营利法人终止时"), .forbid, "不得向出资人、设立人或者会员分配剩余财产"⟩,
  ⟨1, (.both (.fact "为公益目的成立的非营利法人终止时") (.neg (.fact "无法按照法人章程的规定或者权力机构的决议处理"))), .duty, "剩余财产应当按照法人章程的规定或者权力机构的决议用于公益目的"⟩,
  ⟨1, (.both (.fact "为公益目的成立的非营利法人终止时") (.fact "无法按照法人章程的规定或者权力机构的决议处理")), .duty, "由主管机关主持转给宗旨相同或者相近的法人，并向社会公告"⟩
]

-- 第九十六条 · rules/books12.rules:211
def art96 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "机关法人") (.fact "农村集体经济组织法人")) (.fact "城镇农村合作经济组织法人")) (.fact "基层群众性自治组织法人")), .definition, "为特别法人"⟩
]

-- 第九十七条 · rules/books12.rules:212
def art97 : Array Rule := #[
  ⟨1, (.both (.either (.fact "独立经费机关") (.fact "承担行政职能的法定机构")) (.fact "已成立")), .status, "具有机关法人资格"⟩,
  ⟨1, (.fact "机关法人"), .power, "可以从事为履行职能所需要的民事活动"⟩
]

-- 第九十八条 · rules/books12.rules:214
def art98 : Array Rule := #[
  ⟨1, (.fact "机关法人被撤销"), .status, "法人终止"⟩,
  ⟨1, (.both (.fact "机关法人被撤销") (.neg (.fact "没有继任的机关法人"))), .status, "其民事权利和义务由继任的机关法人享有和承担"⟩,
  ⟨1, (.both (.fact "机关法人被撤销") (.fact "没有继任的机关法人")), .status, "由作出撤销决定的机关法人享有和承担"⟩
]

-- 第九十九条 · rules/books12.rules:217
def art99 : Array Rule := #[
  ⟨1, (.fact "农村集体经济组织"), .status, "农村集体经济组织依法取得法人资格"⟩,
  ⟨2, (.fact "法律、行政法规对农村集体经济组织有规定"), .priority, "适用该法律或行政法规规定"⟩
]

-- 第一百条 · rules/books12.rules:219
def art100 : Array Rule := #[
  ⟨1, (.fact "城镇农村合作经济组织"), .status, "城镇农村的合作经济组织依法取得法人资格"⟩,
  ⟨2, (.fact "法律、行政法规对城镇农村的合作经济组织有规定"), .priority, "适用该法律或行政法规规定"⟩
]

def block51 : Array (Array Rule) := #[art51, art52, art53, art54, art55, art56, art57, art58, art59, art60, art61, art62, art63, art64, art65, art66, art67, art68, art69, art70, art71, art72, art73, art74, art75, art76, art77, art78, art79, art80, art81, art82, art83, art84, art85, art86, art87, art88, art89, art90, art91, art92, art93, art94, art95, art96, art97, art98, art99, art100]

end CivilCode.Codex
