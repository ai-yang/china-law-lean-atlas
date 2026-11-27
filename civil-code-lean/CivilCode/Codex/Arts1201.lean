import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一千二百零一条 · rules/contracts_b_tort.rules:542
def art1201 : Array Rule := #[
  ⟨1, (.both (.both (.either (.fact "无民事行为能力") (.fact "限制民事行为能力")) (.fact "教育机构学习生活期间")) (.fact "外部第三人致人身损害")), .liability, "外部第三人承担侵权责任"⟩,
  ⟨1, (.both (.both (.both (.either (.fact "无民事行为能力") (.fact "限制民事行为能力")) (.fact "教育机构学习生活期间")) (.fact "外部第三人致人身损害")) (.fact "机构未尽管理职责")), .liability, "机构负相应补充责任"⟩,
  ⟨1, (.fact "教育机构已为外部第三人致害承担补充责任"), .right, "机构可向第三人追偿"⟩
]

-- 第一千二百零二条 · rules/contracts_b_tort.rules:545
def art1202 : Array Rule := #[
  ⟨1, (.fact "因产品缺陷造成他人损害"), .liability, "生产者承担侵权责任"⟩
]

-- 第一千二百零三条 · rules/contracts_b_tort.rules:546
def art1203 : Array Rule := #[
  ⟨1, (.fact "因产品缺陷造成他人损害"), .right, "被侵权人可向生产者或销售者请求赔偿"⟩,
  ⟨2, (.both (.fact "生产者造成产品缺陷") (.fact "销售者已赔偿")), .right, "销售者可向生产者追偿"⟩,
  ⟨2, (.both (.fact "销售者过错造成产品缺陷") (.fact "生产者已赔偿")), .right, "生产者可向销售者追偿"⟩
]

-- 第一千二百零四条 · rules/contracts_b_tort.rules:549
def art1204 : Array Rule := #[
  ⟨1, (.both (.fact "第三人如运输者仓储者过错致产品有缺陷并致害") (.fact "生产者或销售者已赔偿")), .right, "赔偿人可向该第三人追偿"⟩
]

-- 第一千二百零五条 · rules/contracts_b_tort.rules:550
def art1205 : Array Rule := #[
  ⟨1, (.fact "产品缺陷危及他人人身或财产安全"), .right, "可请求生产者销售者停止侵害、排除妨碍或消除危险等"⟩
]

-- 第一千二百零六条 · rules/contracts_b_tort.rules:551
def art1206 : Array Rule := #[
  ⟨1, (.fact "产品流通后发现缺陷"), .duty, "生产者销售者及时采取停售警示召回等补救措施"⟩,
  ⟨1, (.fact "补救不及时或不力致损害扩大"), .liability, "生产者销售者对扩大部分也承担侵权责任"⟩,
  ⟨2, (.both (.fact "因产品缺陷召回") (.fact "被侵权人因召回支出必要费用")), .duty, "生产者销售者负担该必要费用"⟩
]

-- 第一千二百零七条 · rules/contracts_b_tort.rules:554
def art1207 : Array Rule := #[
  ⟨1, (.both (.either (.fact "明知产品缺陷仍生产销售") (.fact "未依法采取有效补救措施")) (.fact "因此致死亡或严重健康损害")), .right, "被侵权人可请求相应惩罚性赔偿"⟩
]

-- 第一千二百零八条 · rules/contracts_b_tort.rules:555
def art1208 : Array Rule := #[
  ⟨1, (.fact "机动车交通事故致损"), .procedure, "按道路交通安全法律及民法典有关规定担责"⟩
]

-- 第一千二百零九条 · rules/contracts_b_tort.rules:556
def art1209 : Array Rule := #[
  ⟨1, (.both (.fact "机动车因租赁借用等与所有人管理人分离使用") (.fact "事故致损属该机动车方责任")), .liability, "使用人承担赔偿责任"⟩,
  ⟨1, (.both (.both (.fact "机动车因租赁借用等与所有人管理人分离使用") (.fact "事故致损属该机动车方责任")) (.fact "所有人或管理人对致损有过错")), .liability, "有过错的所有人或管理人相应赔偿"⟩
]

-- 第一千二百一十条 · rules/contracts_b_tort.rules:558
def art1210 : Array Rule := #[
  ⟨1, (.both (.fact "机动车已转让交付未登记") (.fact "事故致损属该机动车方责任")), .liability, "受让人承担赔偿责任"⟩
]

-- 第一千二百一十一条 · rules/contracts_b_tort.rules:559
def art1211 : Array Rule := #[
  ⟨1, (.both (.fact "挂靠经营道路运输") (.fact "事故致损属该机动车方责任")), .liability, "挂靠人与被挂靠人连带负责"⟩
]

-- 第一千二百一十二条 · rules/contracts_b_tort.rules:560
def art1212 : Array Rule := #[
  ⟨1, (.both (.both (.fact "未经允许驾驶他人机动车") (.fact "事故致损属该机动车方责任")) (.neg (.fact "机动车事故章另有规定"))), .liability, "机动车使用人赔偿"⟩,
  ⟨1, (.both (.both (.both (.fact "未经允许驾驶他人机动车") (.fact "事故致损属该机动车方责任")) (.fact "所有人或管理人对致损有过错")) (.neg (.fact "机动车事故章另有规定"))), .liability, "有过错的所有人管理人相应赔偿"⟩
]

-- 第一千二百一十三条 · rules/contracts_b_tort.rules:562
def art1213 : Array Rule := #[
  ⟨1, (.fact "事故致损属该机动车方责任"), .priority, "交强险保险人先在强制保险责任限额内赔付"⟩,
  ⟨1, (.both (.both (.fact "事故致损属该机动车方责任") (.fact "交强险不足")) (.fact "已投商业险")), .priority, "商业保险人按保险合同赔偿不足部分"⟩,
  ⟨1, (.both (.both (.fact "事故致损属该机动车方责任") (.fact "交强险不足")) (.either (.fact "商业险仍不足") (.fact "未投商业险"))), .liability, "侵权人赔偿剩余部分"⟩
]

-- 第一千二百一十四条 · rules/contracts_b_tort.rules:565
def art1214 : Array Rule := #[
  ⟨1, (.both (.fact "转让拼装或达报废标准机动车") (.fact "该车发生交通事故造成损害")), .liability, "转让人与受让人连带负责"⟩
]

-- 第一千二百一十五条 · rules/contracts_b_tort.rules:566
def art1215 : Array Rule := #[
  ⟨1, (.fact "盗窃抢劫抢夺机动车发生事故致害"), .liability, "盗窃人抢劫人或抢夺人承担赔偿责任"⟩,
  ⟨1, (.both (.both (.fact "盗窃抢劫抢夺机动车发生事故致害") (.fact "使用人与盗抢者不同")) (.fact "属该机动车方责任")), .liability, "盗抢者与使用人连带负责"⟩,
  ⟨2, (.fact "交强险保险人在限额内垫付抢救费"), .right, "保险人可向事故责任人追偿"⟩
]

-- 第一千二百一十六条 · rules/contracts_b_tort.rules:569
def art1216 : Array Rule := #[
  ⟨1, (.both (.fact "驾驶人事故后逃逸") (.fact "已投交强险")), .liability, "保险人在强制保险限额内赔偿"⟩,
  ⟨1, (.both (.either (.either (.fact "机动车不明") (.fact "未投交强险")) (.fact "抢救费超过交强险限额")) (.fact "需要支付伤亡人员抢救丧葬等费用")), .duty, "道路交通事故社会救助基金垫付"⟩,
  ⟨1, (.fact "事故社会救助基金已垫付"), .right, "管理机构可向事故责任人追偿"⟩
]

-- 第一千二百一十七条 · rules/contracts_b_tort.rules:572
def art1217 : Array Rule := #[
  ⟨1, (.both (.both (.fact "非营运机动车事故伤及无偿搭乘人") (.fact "属该机动车方责任")) (.neg (.fact "使用人故意或重大过失"))), .duty, "应减轻该机动车方赔偿责任"⟩
]

-- 第一千二百一十八条 · rules/contracts_b_tort.rules:573
def art1218 : Array Rule := #[
  ⟨1, (.both (.fact "患者诊疗中受损") (.either (.fact "医疗机构有过错") (.fact "医务人员有过错"))), .liability, "由医疗机构赔偿"⟩
]

-- 第一千二百一十九条 · rules/contracts_b_tort.rules:574
def art1219 : Array Rule := #[
  ⟨1, (.fact "开展诊疗活动"), .duty, "医务人员向患者说明病情及医疗措施"⟩,
  ⟨1, (.both (.both (.fact "需手术特殊检查或特殊治疗") (.fact "能够且适宜向患者说明")) (.neg (.both (.both (.fact "抢救垂危患者等紧急情形") (.fact "不能取得患者或近亲属意见")) (.fact "医疗机构负责人或授权负责人已批准")))), .duty, "及时具体说明风险及替代方案等，取得患者明确同意"⟩,
  ⟨1, (.both (.both (.fact "需手术特殊检查或特殊治疗") (.fact "不能或不宜向患者说明")) (.neg (.both (.both (.fact "抢救垂危患者等紧急情形") (.fact "不能取得患者或近亲属意见")) (.fact "医疗机构负责人或授权负责人已批准")))), .duty, "向近亲属说明并取得明确同意"⟩,
  ⟨2, (.both (.fact "医务人员未尽说明或取得明确同意义务") (.fact "因此造成患者损害")), .liability, "医疗机构赔偿"⟩
]

-- 第一千二百二十条 · rules/contracts_b_tort.rules:578
def art1220 : Array Rule := #[
  ⟨1, (.both (.both (.fact "抢救垂危患者等紧急情形") (.fact "不能取得患者或近亲属意见")) (.fact "医疗机构负责人或授权负责人已批准")), .right, "可立即实施相应医疗措施"⟩
]

-- 第一千二百二十一条 · rules/contracts_b_tort.rules:579
def art1221 : Array Rule := #[
  ⟨1, (.both (.fact "诊疗未达当时医疗水平相应义务") (.fact "造成患者损害")), .liability, "医疗机构赔偿"⟩
]

-- 第一千二百二十二条 · rules/contracts_b_tort.rules:580
def art1222 : Array Rule := #[
  ⟨1, (.both (.fact "患者在诊疗中受损") (.either (.either (.either (.either (.either (.either (.fact "违反诊疗法律法规规章规范") (.fact "隐匿纠纷相关病历资料")) (.fact "拒绝提供纠纷相关病历资料")) (.fact "遗失病历资料")) (.fact "伪造病历资料")) (.fact "篡改病历资料")) (.fact "违法销毁病历资料"))), .status, "推定医疗机构有过错"⟩
]

-- 第一千二百二十三条 · rules/contracts_b_tort.rules:581
def art1223 : Array Rule := #[
  ⟨1, (.both (.either (.fact "药品消毒产品器械存在缺陷") (.fact "输入不合格血液")) (.fact "因此患者受损")), .right, "患者可向相应药品上市许可持有人、生产者或供血机构请求赔偿，也可请求医疗机构赔偿"⟩,
  ⟨1, (.fact "医疗机构因缺陷医疗产品或不合格血液已赔偿"), .right, "可向负有责任的上市许可持有人、生产者或供血机构追偿"⟩
]

-- 第一千二百二十四条 · rules/contracts_b_tort.rules:583
def art1224 : Array Rule := #[
  ⟨1, (.both (.both (.fact "诊疗中患者受损") (.fact "患者或近亲属不配合合规范诊疗")) (.neg (.fact "医疗机构或医务人员也有过错"))), .exception, "医疗机构免赔"⟩,
  ⟨1, (.both (.fact "诊疗中患者受损") (.either (.fact "紧急抢救已尽合理诊疗义务") (.fact "受当时医疗水平限制难以诊疗"))), .exception, "医疗机构免赔"⟩,
  ⟨2, (.both (.both (.fact "诊疗中患者受损") (.fact "患者或近亲属不配合合规范诊疗")) (.fact "医疗机构或医务人员也有过错")), .liability, "医疗机构承担相应赔偿"⟩
]

-- 第一千二百二十五条 · rules/contracts_b_tort.rules:586
def art1225 : Array Rule := #[
  ⟨1, (.fact "医疗机构和医务人员制作保管病历"), .duty, "按规定填写并妥善保管住院志、医嘱、检验、手术麻醉、病理、护理等记录"⟩,
  ⟨2, (.fact "患者要求查阅或复制病历"), .duty, "医疗机构及时提供"⟩
]

-- 第一千二百二十六条 · rules/contracts_b_tort.rules:588
def art1226 : Array Rule := #[
  ⟨1, (.fact "医疗机构或医务人员掌握患者隐私个人信息"), .duty, "保密"⟩,
  ⟨1, (.either (.fact "泄露患者隐私和个人信息") (.fact "未经患者同意公开其病历")), .liability, "承担侵权责任"⟩
]

-- 第一千二百二十七条 · rules/contracts_b_tort.rules:590
def art1227 : Array Rule := #[
  ⟨1, (.fact "医疗机构或医务人员实施诊疗"), .forbid, "违反诊疗规范进行不必要检查"⟩
]

-- 第一千二百二十八条 · rules/contracts_b_tort.rules:591
def art1228 : Array Rule := #[
  ⟨1, (.fact "医疗机构或医务人员享有合法权益"), .status, "合法权益受保护"⟩,
  ⟨2, (.fact "干扰医疗秩序、妨碍医务人员工作生活并侵害其权益"), .liability, "依法承担法律责任"⟩
]

-- 第一千二百二十九条 · rules/contracts_b_tort.rules:593
def art1229 : Array Rule := #[
  ⟨1, (.fact "因污染环境或破坏生态造成他人损害"), .liability, "侵权人承担侵权责任"⟩
]

-- 第一千二百三十条 · rules/contracts_b_tort.rules:594
def art1230 : Array Rule := #[
  ⟨1, (.fact "污染环境或破坏生态发生纠纷"), .procedure, "行为人就法定免责减责事由及不存在行为与损害间因果关系举证"⟩
]

-- 第一千二百三十一条 · rules/contracts_b_tort.rules:595
def art1231 : Array Rule := #[
  ⟨1, (.compare "环境污染或生态破坏侵权人数" .ge 2), .status, "依污染物种类浓度排放量、破坏方式范围程度、对损害作用等确定各人责任大小"⟩
]

-- 第一千二百三十二条 · rules/contracts_b_tort.rules:596
def art1232 : Array Rule := #[
  ⟨1, (.both (.both (.fact "违法") (.fact "故意污染环境或破坏生态")) (.fact "造成严重后果")), .right, "受害人可请求相应惩罚性赔偿"⟩
]

-- 第一千二百三十三条 · rules/contracts_b_tort.rules:597
def art1233 : Array Rule := #[
  ⟨1, (.both (.fact "第三人过错造成环境污染或生态破坏") (.fact "因此致他人损害")), .right, "受害人可向侵权人或第三人请求赔偿"⟩,
  ⟨1, (.both (.fact "第三人过错造成环境污染或生态破坏") (.fact "侵权人已赔偿")), .right, "侵权人可向第三人追偿"⟩
]

-- 第一千二百三十四条 · rules/contracts_b_tort.rules:599
def art1234 : Array Rule := #[
  ⟨1, (.both (.both (.fact "违反国家规定致生态环境损害") (.fact "能够修复")) (.fact "请求人为国家规定机关或法定组织")), .right, "可请求侵权人于合理期内修复"⟩,
  ⟨1, (.both (.both (.both (.fact "违反国家规定致生态环境损害") (.fact "能够修复")) (.fact "请求人为国家规定机关或法定组织")) (.fact "侵权人逾期未修复")), .right, "指定机关或法定组织可自行或委托修复，由侵权人负担费用"⟩
]

-- 第一千二百三十五条 · rules/contracts_b_tort.rules:601
def art1235 : Array Rule := #[
  ⟨1, (.both (.both (.fact "违反国家规定致生态环境损害") (.fact "请求人为国家规定机关或法定组织")) (.fact "至修复完成期间生态环境服务功能丧失造成损失")), .right, "请求侵权人赔偿服务功能暂时丧失的损失"⟩,
  ⟨1, (.both (.both (.fact "违反国家规定致生态环境损害") (.fact "请求人为国家规定机关或法定组织")) (.fact "生态环境功能永久损害造成损失")), .right, "请求侵权人赔偿永久性功能损失"⟩,
  ⟨1, (.both (.both (.fact "违反国家规定致生态环境损害") (.fact "请求人为国家规定机关或法定组织")) (.fact "已支出生态环境损害调查鉴定评估等费用")), .right, "请求侵权人赔偿生态环境损害调查鉴定评估等费用"⟩,
  ⟨1, (.both (.both (.fact "违反国家规定致生态环境损害") (.fact "请求人为国家规定机关或法定组织")) (.fact "已发生清除污染或修复生态环境费用")), .right, "请求侵权人赔偿污染清除及生态修复费用"⟩,
  ⟨1, (.both (.both (.fact "违反国家规定致生态环境损害") (.fact "请求人为国家规定机关或法定组织")) (.fact "为防止损害发生或扩大支出合理费用")), .right, "请求侵权人赔偿防止损害发生或扩大所支出的合理费用"⟩
]

-- 第一千二百三十六条 · rules/contracts_b_tort.rules:606
def art1236 : Array Rule := #[
  ⟨1, (.fact "高度危险作业造成他人损害"), .liability, "依法承担高度危险侵权责任"⟩
]

-- 第一千二百三十七条 · rules/contracts_b_tort.rules:607
def art1237 : Array Rule := #[
  ⟨1, (.both (.fact "民用核设施或进出核材料发生核事故致他人损害") (.neg (.fact "能够证明战争武装冲突暴乱等或受害人故意致损"))), .liability, "设施营运单位承担侵权责任"⟩,
  ⟨1, (.both (.fact "民用核设施或进出核材料发生核事故致他人损害") (.fact "能够证明战争武装冲突暴乱等或受害人故意致损")), .exception, "设施营运单位不担责"⟩
]

-- 第一千二百三十八条 · rules/contracts_b_tort.rules:609
def art1238 : Array Rule := #[
  ⟨1, (.both (.fact "民用航空器致他人损害") (.neg (.fact "能证明受害人故意致损"))), .liability, "航空器经营者承担侵权责任"⟩,
  ⟨1, (.both (.fact "民用航空器致他人损害") (.fact "能证明受害人故意致损")), .exception, "航空器经营者免责"⟩
]

-- 第一千二百三十九条 · rules/contracts_b_tort.rules:611
def art1239 : Array Rule := #[
  ⟨1, (.both (.fact "占有或使用高度危险物致他人损害") (.neg (.fact "能证明受害人故意或不可抗力致损"))), .liability, "占有人或使用人承担侵权责任"⟩,
  ⟨1, (.both (.fact "占有或使用高度危险物致他人损害") (.fact "能证明受害人故意或不可抗力致损")), .exception, "占有人或使用人免责"⟩,
  ⟨1, (.both (.both (.fact "占有或使用高度危险物致他人损害") (.neg (.fact "能证明受害人故意或不可抗力致损"))) (.fact "受害人对损害发生有重大过失")), .power, "可以减轻占有人或使用人责任"⟩
]

-- 第一千二百四十条 · rules/contracts_b_tort.rules:614
def art1240 : Array Rule := #[
  ⟨1, (.both (.fact "高空高压地下挖掘活动或高速轨道运输致他人损害") (.neg (.fact "能证明受害人故意或不可抗力致损"))), .liability, "经营者承担侵权责任"⟩,
  ⟨1, (.both (.fact "高空高压地下挖掘活动或高速轨道运输致他人损害") (.fact "能证明受害人故意或不可抗力致损")), .exception, "经营者免责"⟩,
  ⟨1, (.both (.both (.fact "高空高压地下挖掘活动或高速轨道运输致他人损害") (.neg (.fact "能证明受害人故意或不可抗力致损"))) (.fact "受害人对损害发生有重大过失")), .power, "可以减轻经营者责任"⟩
]

-- 第一千二百四十一条 · rules/contracts_b_tort.rules:617
def art1241 : Array Rule := #[
  ⟨1, (.both (.fact "遗失抛弃高度危险物致害") (.fact "未交他人管理")), .liability, "所有人承担侵权责任"⟩,
  ⟨1, (.both (.fact "遗失抛弃高度危险物致害") (.fact "已交他人管理")), .liability, "管理人承担侵权责任"⟩,
  ⟨1, (.both (.both (.fact "遗失抛弃高度危险物致害") (.fact "已交他人管理")) (.fact "所有人有过错")), .liability, "所有人与管理人连带负责"⟩
]

-- 第一千二百四十二条 · rules/contracts_b_tort.rules:620
def art1242 : Array Rule := #[
  ⟨1, (.fact "非法占有高度危险物致害"), .liability, "非法占有人承担侵权责任"⟩,
  ⟨1, (.both (.fact "非法占有高度危险物致害") (.neg (.fact "所有人或管理人证明防止非法占有已尽高度注意"))), .liability, "该所有人或管理人与非法占有人连带负责"⟩
]

-- 第一千二百四十三条 · rules/contracts_b_tort.rules:622
def art1243 : Array Rule := #[
  ⟨1, (.both (.fact "未经许可进入高度危险活动区或物品存放区受损") (.fact "管理人证明安全措施足够且警示充分")), .power, "管理人责任可减轻或免除"⟩
]

-- 第一千二百四十四条 · rules/contracts_b_tort.rules:623
def art1244 : Array Rule := #[
  ⟨1, (.both (.both (.fact "承担高度危险责任") (.fact "法定赔偿限额")) (.neg (.fact "行为人故意或重大过失"))), .priority, "依法定赔偿限额处理"⟩,
  ⟨1, (.both (.both (.fact "承担高度危险责任") (.fact "法定赔偿限额")) (.fact "行为人故意或重大过失")), .exception, "不适用赔偿限额"⟩
]

-- 第一千二百四十五条 · rules/contracts_b_tort.rules:625
def art1245 : Array Rule := #[
  ⟨1, (.both (.both (.fact "饲养动物致害") (.neg (.either (.either (.fact "违反管理规定未采取动物安全措施") (.fact "属于禁止饲养的危险动物")) (.fact "属于动物园动物")))) (.neg (.fact "证明被侵权人故意或重大过失致损"))), .liability, "饲养人或管理人承担侵权责任"⟩,
  ⟨1, (.both (.both (.fact "饲养动物致害") (.neg (.either (.either (.fact "违反管理规定未采取动物安全措施") (.fact "属于禁止饲养的危险动物")) (.fact "属于动物园动物")))) (.fact "证明被侵权人故意或重大过失致损")), .power, "可减轻或免除饲养人或管理人责任"⟩
]

-- 第一千二百四十六条 · rules/contracts_b_tort.rules:627
def art1246 : Array Rule := #[
  ⟨1, (.both (.both (.fact "饲养动物致害") (.fact "违反管理规定未采取动物安全措施")) (.neg (.fact "属于禁止饲养的危险动物"))), .liability, "饲养人或管理人承担侵权责任"⟩,
  ⟨1, (.both (.both (.both (.fact "饲养动物致害") (.fact "违反管理规定未采取动物安全措施")) (.neg (.fact "属于禁止饲养的危险动物"))) (.fact "能证明被侵权人故意致损")), .power, "可减轻饲养人或管理人责任"⟩
]

-- 第一千二百四十七条 · rules/contracts_b_tort.rules:629
def art1247 : Array Rule := #[
  ⟨1, (.both (.fact "饲养动物致害") (.fact "属于禁止饲养的危险动物")), .liability, "饲养人或管理人承担侵权责任"⟩
]

-- 第一千二百四十八条 · rules/contracts_b_tort.rules:630
def art1248 : Array Rule := #[
  ⟨1, (.both (.fact "动物园动物致害") (.neg (.fact "动物园证明已尽管理职责"))), .liability, "动物园承担侵权责任"⟩,
  ⟨1, (.both (.fact "动物园动物致害") (.fact "动物园证明已尽管理职责")), .exception, "动物园免担侵权责任"⟩
]

-- 第一千二百四十九条 · rules/contracts_b_tort.rules:632
def art1249 : Array Rule := #[
  ⟨1, (.fact "遗弃或逃逸动物在遗弃逃逸期间致损"), .liability, "原饲养人或管理人承担侵权责任"⟩
]

-- 第一千二百五十条 · rules/contracts_b_tort.rules:633
def art1250 : Array Rule := #[
  ⟨1, (.fact "第三人过错致动物损害他人"), .right, "被侵权人可向饲养人、管理人或第三人请求赔偿"⟩,
  ⟨1, (.both (.fact "第三人过错致动物损害他人") (.fact "饲养人或管理人已赔偿")), .right, "赔偿者可向第三人追偿"⟩
]

def block1201 : Array (Array Rule) := #[art1201, art1202, art1203, art1204, art1205, art1206, art1207, art1208, art1209, art1210, art1211, art1212, art1213, art1214, art1215, art1216, art1217, art1218, art1219, art1220, art1221, art1222, art1223, art1224, art1225, art1226, art1227, art1228, art1229, art1230, art1231, art1232, art1233, art1234, art1235, art1236, art1237, art1238, art1239, art1240, art1241, art1242, art1243, art1244, art1245, art1246, art1247, art1248, art1249, art1250]

end CivilCode.Codex
