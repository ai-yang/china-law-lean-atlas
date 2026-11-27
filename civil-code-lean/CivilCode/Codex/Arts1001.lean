import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一千零一条 · rules/contracts_b_tort.rules:454
def art1001 : Array Rule := #[
  ⟨1, (.both (.fact "保护婚姻家庭等身份权利") (.fact "总则婚姻家庭编或其他法律有规定")), .procedure, "适用总则、婚姻家庭编及其他法律的相应规定"⟩,
  ⟨1, (.both (.both (.fact "保护婚姻家庭等身份权利") (.fact "上述法律无规定")) (.fact "性质适宜参照人格权保护")), .procedure, "可参照人格权编保护规则"⟩
]

-- 第一千零二条 · rules/contracts_b_tort.rules:456
def art1002 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "享有生命权，生命安全与生命尊严受保护，任何人不得侵害"⟩
]

-- 第一千零三条 · rules/contracts_b_tort.rules:457
def art1003 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "享有身体权，身体完整和行动自由受保护，任何人不得侵害"⟩
]

-- 第一千零四条 · rules/contracts_b_tort.rules:458
def art1004 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "享有健康权，身心健康受保护，任何人不得侵害"⟩
]

-- 第一千零五条 · rules/contracts_b_tort.rules:459
def art1005 : Array Rule := #[
  ⟨1, (.both (.either (.fact "自然人生命身体健康受侵害") (.fact "自然人处于其他危难")) (.fact "组织或个人负法定救助义务")), .duty, "负义务者及时施救"⟩
]

-- 第一千零六条 · rules/contracts_b_tort.rules:460
def art1006 : Array Rule := #[
  ⟨1, (.fact "具有完全民事行为能力"), .right, "可依法自主决定无偿捐献自身细胞、组织、器官或遗体"⟩,
  ⟨1, (.fact "涉及人体捐献"), .forbid, "强迫、欺骗或利诱他人捐献"⟩,
  ⟨2, (.fact "完全民事行为能力人同意无偿捐献"), .duty, "采取书面形式，也可订立遗嘱"⟩,
  ⟨3, (.both (.fact "自然人死亡") (.fact "生前未表示不同意捐献")), .right, "配偶、成年子女、父母可共同书面决定捐献"⟩
]

-- 第一千零七条 · rules/contracts_b_tort.rules:464
def art1007 : Array Rule := #[
  ⟨1, (.fact "交易标的是人体细胞、组织、器官或遗体"), .forbid, "以任何形式买卖"⟩,
  ⟨2, (.fact "买卖人体细胞、组织、器官或遗体"), .invalid, "买卖行为无效"⟩
]

-- 第一千零八条 · rules/contracts_b_tort.rules:466
def art1008 : Array Rule := #[
  ⟨1, (.fact "为研制新药器械或发展预防治疗方法需临床试验"), .duty, "依法取得主管机关批准和伦理委员会同意，向受试者或监护人详告目的用途风险等并取得书面同意"⟩,
  ⟨2, (.fact "进行临床试验"), .forbid, "向受试者收取试验费用"⟩
]

-- 第一千零九条 · rules/contracts_b_tort.rules:468
def art1009 : Array Rule := #[
  ⟨1, (.fact "从事人体基因或人体胚胎等医学科研活动"), .duty, "遵守法律行政法规和国家规定，保障人体健康、伦理道德与公共利益"⟩
]

-- 第一千零一十条 · rules/personality_family_succession.rules:1
def art1010 : Array Rule := #[
  ⟨1, (.both (.fact "违背他人意愿") (.fact "以言语文字图像肢体或其他方式实施性骚扰")), .right, "受害人可请求行为人承担民事责任"⟩,
  ⟨2, (.fact "主体为机关企业学校等单位"), .duty, "采取合理预防、受理投诉、调查处置等措施防止和制止利用职权或从属关系的性骚扰"⟩
]

-- 第一千零一十一条 · rules/personality_family_succession.rules:3
def art1011 : Array Rule := #[
  ⟨1, (.either (.fact "非法剥夺或限制他人行动自由") (.fact "非法搜查他人身体")), .right, "受害人可请求行为人承担民事责任"⟩
]

-- 第一千零一十二条 · rules/personality_family_succession.rules:4
def art1012 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "享有姓名权，可以依法决定、使用、变更或许可他人使用自己的姓名"⟩,
  ⟨1, (.fact "行使姓名权"), .forbid, "违背公序良俗"⟩
]

-- 第一千零一十三条 · rules/personality_family_succession.rules:6
def art1013 : Array Rule := #[
  ⟨1, (.either (.fact "法人") (.fact "非法人组织")), .right, "享有名称权，可以依法决定、使用、变更、转让或许可使用自己名称"⟩
]

-- 第一千零一十四条 · rules/personality_family_succession.rules:7
def art1014 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "干涉他人姓名或名称") (.fact "盗用他人姓名或名称")) (.fact "假冒他人姓名或名称")) (.fact "以其他方式侵害姓名权或名称权")), .forbid, "组织或个人侵害他人姓名权、名称权"⟩
]

-- 第一千零一十五条 · rules/personality_family_succession.rules:8
def art1015 : Array Rule := #[
  ⟨1, (.both (.fact "自然人") (.neg (.either (.either (.either (.fact "选其他直系长辈血亲姓氏") (.fact "由法定扶养人以外的人扶养并选其姓氏")) (.fact "有不违背公序良俗的其他正当理由")) (.fact "少数民族依本民族文化传统风俗习惯取姓")))), .duty, "随父姓或者母姓"⟩,
  ⟨1, (.either (.either (.fact "选其他直系长辈血亲姓氏") (.fact "由法定扶养人以外的人扶养并选其姓氏")) (.fact "有不违背公序良俗的其他正当理由")), .right, "可以选取父姓和母姓以外的姓氏"⟩,
  ⟨2, (.fact "少数民族自然人"), .right, "可以依本民族文化传统和风俗习惯取姓"⟩
]

-- 第一千零一十六条 · rules/personality_family_succession.rules:11
def art1016 : Array Rule := #[
  ⟨1, (.both (.either (.fact "自然人决定或变更姓名") (.fact "法人或非法人组织决定变更或转让名称")) (.neg (.fact "法律另有登记规定"))), .duty, "依法向有关机关办理登记"⟩,
  ⟨2, (.both (.fact "民事主体变更姓名或名称") (.fact "行为在变更前实施")), .status, "原民事法律行为对该主体仍有约束力"⟩
]

-- 第一千零一十七条 · rules/personality_family_succession.rules:13
def art1017 : Array Rule := #[
  ⟨1, (.both (.both (.fact "使用笔名艺名网名译名字号姓名或名称简称等") (.fact "有一定社会知名度")) (.fact "他人使用足以造成公众混淆")), .procedure, "参照适用姓名权和名称权保护规定"⟩
]

-- 第一千零一十八条 · rules/personality_family_succession.rules:14
def art1018 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "依法制作、使用、公开或许可他人使用自己的肖像"⟩,
  ⟨2, (.both (.fact "一定载体通过影像雕塑绘画等反映外部形象") (.fact "特定自然人可被识别")), .definition, "属于该自然人的肖像"⟩
]

-- 第一千零一十九条 · rules/personality_family_succession.rules:16
def art1019 : Array Rule := #[
  ⟨1, (.either (.either (.fact "丑化污损他人肖像") (.fact "利用信息技术伪造他人肖像")) (.fact "其他方式侵害他人肖像权")), .forbid, "组织和个人实施该侵害"⟩,
  ⟨1, (.both (.neg (.fact "肖像权人同意")) (.neg (.fact "法律另有允许使用肖像的规定"))), .forbid, "制作、使用、公开他人肖像"⟩,
  ⟨2, (.both (.both (.fact "肖像作品权利人") (.neg (.fact "肖像权人同意"))) (.neg (.fact "依法可不经同意使用肖像"))), .forbid, "发表、复制、发行、出租、展览等使用或公开他人肖像"⟩
]

-- 第一千零二十条 · rules/personality_family_succession.rules:19
def art1020 : Array Rule := #[
  ⟨1, (.both (.both (.fact "合理实施肖像使用") (.fact "为个人学习或艺术欣赏或课堂教学或科研")) (.fact "必要范围内使用已公开肖像")), .exception, "可不经肖像权人同意"⟩,
  ⟨1, (.both (.both (.fact "合理实施肖像使用") (.fact "为新闻报道")) (.fact "不可避免地制作使用公开肖像")), .exception, "可不经肖像权人同意"⟩,
  ⟨1, (.both (.both (.fact "合理实施肖像使用") (.fact "国家机关依法履职")) (.fact "使用限于必要范围")), .exception, "可不经肖像权人同意"⟩,
  ⟨1, (.both (.both (.fact "合理实施肖像使用") (.fact "展示特定公共环境")) (.fact "不可避免地制作使用公开肖像")), .exception, "可不经肖像权人同意"⟩,
  ⟨1, (.both (.fact "合理实施肖像使用") (.fact "为维护公共利益或肖像权人合法权益而制作使用公开肖像")), .exception, "可不经肖像权人同意"⟩
]

-- 第一千零二十一条 · rules/personality_family_succession.rules:24
def art1021 : Array Rule := #[
  ⟨1, (.fact "肖像许可使用合同的肖像使用条款理解有争议"), .duty, "作有利于肖像权人的解释"⟩
]

-- 第一千零二十二条 · rules/personality_family_succession.rules:25
def art1022 : Array Rule := #[
  ⟨1, (.fact "肖像许可使用期限未约定或不明确"), .right, "任一方可随时解除合同，并须在合理期限之前通知对方"⟩,
  ⟨2, (.both (.fact "肖像许可使用期限有明确约定") (.fact "肖像权人有正当理由")), .right, "肖像权人可解除合同，须在合理期限之前通知对方"⟩,
  ⟨2, (.both (.both (.both (.fact "肖像许可使用期限有明确约定") (.fact "肖像权人有正当理由")) (.fact "因解除造成对方损失")) (.neg (.fact "损失事由不可归责于肖像权人"))), .liability, "肖像权人赔偿解除合同造成的损失"⟩
]

-- 第一千零二十三条 · rules/personality_family_succession.rules:28
def art1023 : Array Rule := #[
  ⟨1, (.fact "姓名等的许可使用"), .procedure, "参照适用肖像许可使用规定"⟩,
  ⟨2, (.fact "保护自然人的声音"), .procedure, "参照适用肖像权保护规定"⟩
]

-- 第一千零二十四条 · rules/personality_family_succession.rules:30
def art1024 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "享有名誉权"⟩,
  ⟨1, (.fact "侮辱诽谤等侵害他人名誉"), .forbid, "组织和个人实施名誉侵害"⟩,
  ⟨2, (.fact "对民事主体品德声望才能信用等的社会评价"), .definition, "属于名誉"⟩
]

-- 第一千零二十五条 · rules/personality_family_succession.rules:33
def art1025 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "为公共利益实施新闻报道舆论监督等") (.fact "影响他人名誉")) (.neg (.fact "捏造歪曲事实"))) (.neg (.both (.fact "他人提供内容严重失实") (.fact "未尽合理核实义务")))) (.neg (.fact "以侮辱性言辞等贬损名誉"))), .exception, "不承担本条所指民事责任"⟩,
  ⟨1, (.both (.both (.fact "为公共利益实施新闻报道舆论监督等") (.fact "影响他人名誉")) (.either (.either (.fact "捏造歪曲事实") (.both (.fact "他人提供内容严重失实") (.fact "未尽合理核实义务"))) (.fact "以侮辱性言辞等贬损名誉"))), .status, "不能援用本条新闻报道免责"⟩
]

-- 第一千零二十六条 · rules/personality_family_succession.rules:35
def art1026 : Array Rule := #[
  ⟨1, (.fact "审查严重失实内容的合理核实义务"), .procedure, "考虑内容来源的可信度"⟩,
  ⟨1, (.fact "审查严重失实内容的合理核实义务"), .procedure, "考虑对显然可能引发争议的内容是否必要调查"⟩,
  ⟨1, (.fact "审查严重失实内容的合理核实义务"), .procedure, "考虑内容的时限性"⟩,
  ⟨1, (.fact "审查严重失实内容的合理核实义务"), .procedure, "考虑内容与公序良俗的关联性"⟩,
  ⟨1, (.fact "审查严重失实内容的合理核实义务"), .procedure, "考虑受害人名誉受贬损的可能性"⟩,
  ⟨1, (.fact "审查严重失实内容的合理核实义务"), .procedure, "考虑核实能力和核实成本"⟩
]

-- 第一千零二十七条 · rules/personality_family_succession.rules:41
def art1027 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "发表文学艺术作品") (.fact "以真人真事或特定人为对象")) (.fact "含侮辱诽谤内容")) (.fact "侵害对象名誉")), .right, "受害人可请求行为人承担民事责任"⟩,
  ⟨2, (.both (.both (.fact "发表文学艺术作品") (.neg (.fact "以特定人为描述对象"))) (.fact "仅情节与特定人情况相似")), .exception, "不因该情节相似承担民事责任"⟩
]

-- 第一千零二十八条 · rules/personality_family_succession.rules:43
def art1028 : Array Rule := #[
  ⟨1, (.both (.fact "有证据证明媒体报道失实") (.fact "侵害本人名誉权")), .right, "请求该媒体及时更正或删除等必要措施"⟩
]

-- 第一千零二十九条 · rules/personality_family_succession.rules:44
def art1029 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "依法查询自己的信用评价"⟩,
  ⟨1, (.fact "发现自身信用评价不当"), .right, "提出异议并请求更正删除等必要措施"⟩,
  ⟨1, (.fact "信用评价人收到异议"), .duty, "及时核查"⟩,
  ⟨1, (.fact "信用评价异议经核查属实"), .duty, "及时采取必要措施"⟩
]

-- 第一千零三十条 · rules/personality_family_succession.rules:48
def art1030 : Array Rule := #[
  ⟨1, (.fact "民事主体与征信机构等信用信息处理者之间的关系"), .procedure, "适用人格权编个人信息保护规定以及其他有关法律行政法规"⟩
]

-- 第一千零三十一条 · rules/personality_family_succession.rules:49
def art1031 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "享有荣誉权"⟩,
  ⟨1, (.either (.fact "非法剥夺他人荣誉称号") (.fact "诋毁贬损他人荣誉")), .forbid, "组织个人实施荣誉侵害"⟩,
  ⟨2, (.fact "荣誉称号应记载而未记载"), .right, "请求记载"⟩,
  ⟨2, (.fact "荣誉称号记载错误"), .right, "请求更正"⟩
]

-- 第一千零三十二条 · rules/personality_family_succession.rules:53
def art1032 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "享有隐私权"⟩,
  ⟨1, (.fact "刺探侵扰泄露公开等侵害他人隐私"), .forbid, "组织个人实施隐私侵害"⟩,
  ⟨2, (.either (.fact "私人生活安宁") (.fact "不愿为他人知晓的私密空间活动或信息")), .definition, "属于自然人的隐私"⟩
]

-- 第一千零三十三条 · rules/personality_family_succession.rules:56
def art1033 : Array Rule := #[
  ⟨1, (.both (.neg (.fact "法律另有隐私处理规定")) (.neg (.fact "权利人明确同意"))), .forbid, "以电话、短信、即时通讯、电子邮件、传单等侵扰他人私人生活安宁"⟩,
  ⟨1, (.both (.neg (.fact "法律另有隐私处理规定")) (.neg (.fact "权利人明确同意"))), .forbid, "进入、拍摄、窥视他人住宅、宾馆房间等私密空间"⟩,
  ⟨1, (.both (.neg (.fact "法律另有隐私处理规定")) (.neg (.fact "权利人明确同意"))), .forbid, "拍摄、窥视、窃听、公开他人私密活动"⟩,
  ⟨1, (.both (.neg (.fact "法律另有隐私处理规定")) (.neg (.fact "权利人明确同意"))), .forbid, "拍摄、窥视他人身体私密部位"⟩,
  ⟨1, (.both (.neg (.fact "法律另有隐私处理规定")) (.neg (.fact "权利人明确同意"))), .forbid, "处理他人的私密信息"⟩,
  ⟨1, (.both (.neg (.fact "法律另有隐私处理规定")) (.neg (.fact "权利人明确同意"))), .forbid, "以其他方式侵害他人隐私权"⟩
]

-- 第一千零三十四条 · rules/personality_family_succession.rules:62
def art1034 : Array Rule := #[
  ⟨1, (.fact "自然人个人信息"), .status, "受法律保护"⟩,
  ⟨2, (.both (.fact "以电子等方式记录") (.fact "能单独或结合其他信息识别特定自然人")), .definition, "属于个人信息，包括姓名、证件、生物识别、联系、健康和行踪等信息"⟩,
  ⟨3, (.both (.fact "个人信息属私密信息") (.fact "有隐私权有关规定")), .priority, "适用隐私权规定"⟩,
  ⟨3, (.both (.fact "个人信息属私密信息") (.neg (.fact "有隐私权有关规定"))), .procedure, "适用个人信息保护规定"⟩
]

-- 第一千零三十五条 · rules/personality_family_succession.rules:66
def art1035 : Array Rule := #[
  ⟨1, (.fact "处理个人信息"), .duty, "遵循合法正当必要原则，公开处理规则，明示目的方式范围，遵守法律行政法规和双方约定，不得过度处理"⟩,
  ⟨1, (.both (.fact "处理个人信息") (.neg (.fact "法律行政法规另有同意规定"))), .duty, "征得自然人或其监护人同意"⟩,
  ⟨2, (.fact "个人信息收集存储使用加工传输提供公开等"), .definition, "个人信息处理"⟩
]

-- 第一千零三十六条 · rules/personality_family_succession.rules:69
def art1036 : Array Rule := #[
  ⟨1, (.both (.fact "处理个人信息") (.either (.either (.fact "在本人或监护人同意范围内合理处理") (.both (.both (.fact "合理处理本人自行公开或其他已合法公开信息") (.neg (.fact "本人明确拒绝"))) (.neg (.fact "处理侵害本人重大利益")))) (.fact "为维护公共利益或本人合法权益合理实施其他行为"))), .exception, "行为人不承担本条所指民事责任"⟩
]

-- 第一千零三十七条 · rules/personality_family_succession.rules:70
def art1037 : Array Rule := #[
  ⟨1, (.fact "自然人查询自己个人信息"), .right, "依法向信息处理者查阅或复制"⟩,
  ⟨1, (.fact "本人发现个人信息错误"), .right, "提出异议并请求及时更正等必要措施"⟩,
  ⟨2, (.fact "发现处理者违反法律行政法规或双方约定处理本人信息"), .right, "请求信息处理者及时删除"⟩
]

-- 第一千零三十八条 · rules/personality_family_succession.rules:73
def art1038 : Array Rule := #[
  ⟨1, (.fact "信息处理者收集存储个人信息"), .forbid, "泄露或篡改所收集存储的个人信息"⟩,
  ⟨1, (.both (.neg (.fact "自然人同意")) (.neg (.both (.fact "加工后不能识别特定个人") (.fact "不能复原")))), .forbid, "信息处理者向他人非法提供个人信息"⟩,
  ⟨2, (.fact "信息处理者收集存储个人信息"), .duty, "采取技术和必要措施确保安全，防止泄露篡改丢失"⟩,
  ⟨2, (.fact "发生或可能发生个人信息泄露篡改丢失"), .duty, "及时补救、按规定告知自然人并报告主管部门"⟩
]

-- 第一千零三十九条 · rules/personality_family_succession.rules:77
def art1039 : Array Rule := #[
  ⟨1, (.both (.fact "国家机关或承担行政职能的法定机构或其工作人员") (.fact "履职中知悉自然人隐私或个人信息")), .duty, "保密，不得泄露或向他人非法提供"⟩
]

-- 第一千零四十条 · rules/personality_family_succession.rules:78
def art1040 : Array Rule := #[
  ⟨1, (.fact "关系因婚姻家庭产生"), .definition, "属于婚姻家庭编调整范围"⟩
]

-- 第一千零四十一条 · rules/personality_family_succession.rules:79
def art1041 : Array Rule := #[
  ⟨1, .always, .principle, "国家保护婚姻家庭"⟩,
  ⟨2, .always, .principle, "实行婚姻自由、一夫一妻、男女平等"⟩,
  ⟨3, .always, .principle, "保护妇女、未成年人、老年人和残疾人的合法权益"⟩
]

-- 第一千零四十二条 · rules/personality_family_succession.rules:82
def art1042 : Array Rule := #[
  ⟨1, .always, .forbid, "包办、买卖婚姻，其他干涉婚姻自由的行为以及借婚姻索取财物"⟩,
  ⟨2, .always, .forbid, "重婚及有配偶者与他人同居"⟩,
  ⟨3, .always, .forbid, "家庭暴力及家庭成员间的虐待、遗弃"⟩
]

-- 第一千零四十三条 · rules/personality_family_succession.rules:85
def art1043 : Array Rule := #[
  ⟨1, (.fact "家庭"), .principle, "树立优良家风、弘扬家庭美德、重视家庭文明建设"⟩,
  ⟨2, (.fact "夫妻关系"), .duty, "相互忠实尊重关爱"⟩,
  ⟨2, (.fact "家庭成员关系"), .duty, "敬老爱幼互相帮助，维护平等和睦文明的婚姻家庭关系"⟩
]

-- 第一千零四十四条 · rules/personality_family_succession.rules:88
def art1044 : Array Rule := #[
  ⟨1, (.fact "收养"), .principle, "遵循最有利于被收养人原则，保障收养人与被收养人的合法权益"⟩,
  ⟨2, .always, .forbid, "借收养名义买卖未成年人"⟩
]

-- 第一千零四十五条 · rules/personality_family_succession.rules:90
def art1045 : Array Rule := #[
  ⟨1, (.either (.either (.fact "配偶") (.fact "血亲")) (.fact "姻亲")), .definition, "亲属"⟩,
  ⟨2, (.either (.either (.either (.either (.either (.either (.either (.fact "配偶") (.fact "父母")) (.fact "子女")) (.fact "兄弟姐妹")) (.fact "祖父母")) (.fact "外祖父母")) (.fact "孙子女")) (.fact "外孙子女")), .definition, "近亲属"⟩,
  ⟨3, (.either (.either (.either (.fact "配偶") (.fact "父母")) (.fact "子女")) (.both (.fact "其他近亲属") (.fact "共同生活"))), .definition, "家庭成员"⟩
]

-- 第一千零四十六条 · rules/personality_family_succession.rules:93
def art1046 : Array Rule := #[
  ⟨1, (.fact "双方要求结婚"), .duty, "男女双方完全自愿，禁止强迫和组织或个人干涉"⟩
]

-- 第一千零四十七条 · rules/personality_family_succession.rules:94
def art1047 : Array Rule := #[
  ⟨1, (.either (.compare "男方周岁" .lt 22) (.compare "女方周岁" .lt 20)), .forbid, "未达法定婚龄者结婚"⟩,
  ⟨1, (.both (.compare "男方周岁" .ge 22) (.compare "女方周岁" .ge 20)), .status, "双方达到一般法定婚龄"⟩
]

-- 第一千零四十八条 · rules/personality_family_succession.rules:96
def art1048 : Array Rule := #[
  ⟨1, (.either (.fact "直系血亲") (.fact "三代以内旁系血亲")), .forbid, "双方结婚"⟩
]

-- 第一千零四十九条 · rules/personality_family_succession.rules:97
def art1049 : Array Rule := #[
  ⟨1, (.fact "双方要求结婚"), .duty, "亲自向婚姻登记机关申请结婚登记"⟩,
  ⟨1, (.both (.both (.both (.both (.both (.both (.fact "男女双方完全自愿") (.compare "男方周岁" .ge 22)) (.compare "女方周岁" .ge 20)) (.neg (.fact "重婚"))) (.neg (.fact "直系血亲"))) (.neg (.fact "三代以内旁系血亲"))) (.fact "双方亲自依法申请登记")), .procedure, "予以结婚登记并发给结婚证"⟩,
  ⟨1, (.fact "完成结婚登记"), .status, "确立婚姻关系"⟩,
  ⟨1, (.fact "未办理应办结婚登记"), .duty, "补办登记"⟩
]

-- 第一千零五十条 · rules/personality_family_succession.rules:101
def art1050 : Array Rule := #[
  ⟨1, (.both (.fact "登记结婚") (.fact "男女双方约定加入对方家庭")), .right, "女方可成为男方家庭成员，男方也可成为女方家庭成员"⟩
]

def block1001 : Array (Array Rule) := #[art1001, art1002, art1003, art1004, art1005, art1006, art1007, art1008, art1009, art1010, art1011, art1012, art1013, art1014, art1015, art1016, art1017, art1018, art1019, art1020, art1021, art1022, art1023, art1024, art1025, art1026, art1027, art1028, art1029, art1030, art1031, art1032, art1033, art1034, art1035, art1036, art1037, art1038, art1039, art1040, art1041, art1042, art1043, art1044, art1045, art1046, art1047, art1048, art1049, art1050]

end CivilCode.Codex
