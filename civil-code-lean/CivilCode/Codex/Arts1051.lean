import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一千零五十一条 · rules/personality_family_succession.rules:102
def art1051 : Array Rule := #[
  ⟨1, (.both (.fact "审查已登记婚姻的效力") (.either (.either (.either (.either (.fact "重婚") (.fact "直系血亲")) (.fact "三代以内旁系血亲")) (.compare "男方周岁" .lt 22)) (.compare "女方周岁" .lt 20))), .invalid, "婚姻无效"⟩
]

-- 第一千零五十二条 · rules/personality_family_succession.rules:103
def art1052 : Array Rule := #[
  ⟨1, (.fact "因胁迫结婚"), .right, "受胁迫方可向人民法院请求撤销婚姻"⟩,
  ⟨2, (.both (.fact "因胁迫结婚") (.neg (.fact "被非法限制人身自由"))), .procedure, "自胁迫终止之日起一年内提出撤销请求"⟩,
  ⟨3, (.both (.fact "因胁迫结婚") (.fact "被非法限制人身自由")), .procedure, "自恢复自由之日起一年内提出撤销请求"⟩
]

-- 第一千零五十三条 · rules/personality_family_succession.rules:106
def art1053 : Array Rule := #[
  ⟨1, (.fact "一方婚前患重大疾病"), .duty, "结婚登记前如实告知另一方"⟩,
  ⟨1, (.both (.fact "一方婚前患重大疾病") (.fact "未在登记前如实告知")), .right, "另一方可请求人民法院撤销婚姻"⟩,
  ⟨2, (.fact "因重大疾病未如实告知请求撤销"), .procedure, "自知道或应当知道撤销事由之日起一年内提出"⟩
]

-- 第一千零五十四条 · rules/personality_family_succession.rules:109
def art1054 : Array Rule := #[
  ⟨1, (.either (.fact "婚姻无效") (.fact "婚姻被撤销")), .status, "自始无约束力，无夫妻间权利义务；所生子女适用父母子女关系规定"⟩,
  ⟨1, (.both (.either (.fact "婚姻无效") (.fact "婚姻被撤销")) (.fact "同居期间所得财产")), .procedure, "由当事人协议处理"⟩,
  ⟨1, (.both (.either (.fact "婚姻无效") (.fact "婚姻被撤销")) (.fact "同居财产处理协议不成")), .procedure, "法院按照顾无过错方原则判决"⟩,
  ⟨1, (.fact "因重婚导致婚姻无效"), .forbid, "财产处理侵害合法婚姻当事人财产权益"⟩,
  ⟨2, (.both (.either (.fact "婚姻无效") (.fact "婚姻被撤销")) (.fact "请求方无过错")), .right, "请求损害赔偿"⟩
]

-- 第一千零五十五条 · rules/personality_family_succession.rules:114
def art1055 : Array Rule := #[
  ⟨1, (.fact "夫妻关系"), .status, "双方在婚姻家庭中地位平等"⟩
]

-- 第一千零五十六条 · rules/personality_family_succession.rules:115
def art1056 : Array Rule := #[
  ⟨1, (.fact "夫妻关系"), .right, "双方各自使用自己的姓名"⟩
]

-- 第一千零五十七条 · rules/personality_family_succession.rules:116
def art1057 : Array Rule := #[
  ⟨1, (.fact "夫妻关系"), .right, "各自参加生产、工作、学习和社会活动；对方不得限制或干涉"⟩
]

-- 第一千零五十八条 · rules/personality_family_succession.rules:117
def art1058 : Array Rule := #[
  ⟨1, (.fact "夫妻有未成年子女"), .duty, "双方共同承担抚养教育保护义务并平等享有相应权利"⟩
]

-- 第一千零五十九条 · rules/personality_family_succession.rules:118
def art1059 : Array Rule := #[
  ⟨1, (.fact "夫妻关系"), .duty, "相互扶养"⟩,
  ⟨2, (.both (.fact "一方需要扶养") (.fact "另一方不履行扶养义务")), .right, "请求给付扶养费"⟩
]

-- 第一千零六十条 · rules/personality_family_succession.rules:120
def art1060 : Array Rule := #[
  ⟨1, (.both (.fact "夫妻一方因家庭日常生活需要实施民事法律行为") (.neg (.fact "该方与相对人另有约定"))), .valid, "行为对夫妻双方发生效力"⟩,
  ⟨2, (.both (.fact "夫妻内部限制一方实施法律行为的范围") (.fact "相对人善意")), .forbid, "以内部限制对抗相对人"⟩
]

-- 第一千零六十一条 · rules/personality_family_succession.rules:122
def art1061 : Array Rule := #[
  ⟨1, (.fact "夫妻关系"), .right, "相互继承遗产"⟩
]

-- 第一千零六十二条 · rules/personality_family_succession.rules:123
def art1062 : Array Rule := #[
  ⟨1, (.both (.both (.fact "婚姻存续期间所得") (.neg (.fact "有效财产约定另行分配"))) (.either (.either (.either (.either (.fact "工资奖金劳务报酬") (.fact "生产经营投资收益")) (.fact "知识产权收益")) (.both (.fact "继承或受赠财产") (.neg (.fact "遗嘱或赠与合同确定只归一方")))) (.fact "其他应归共同所有的财产"))), .status, "属于夫妻共同财产"⟩,
  ⟨2, (.fact "夫妻共同财产"), .right, "夫妻有平等处理权"⟩
]

-- 第一千零六十三条 · rules/personality_family_succession.rules:125
def art1063 : Array Rule := #[
  ⟨1, (.both (.neg (.fact "有效财产约定另行分配")) (.either (.either (.either (.either (.fact "一方婚前财产") (.fact "一方人身损害赔偿或补偿")) (.fact "遗嘱或赠与合同确定只归一方")) (.fact "一方专用生活用品")) (.fact "其他应归一方的财产"))), .status, "该财产为夫妻一方个人财产"⟩
]

-- 第一千零六十四条 · rules/personality_family_succession.rules:126
def art1064 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "夫妻共同签名") (.fact "配偶事后追认")) (.fact "有其他夫妻共同举债意思表示")) (.both (.fact "婚姻存续期间以个人名义举债") (.fact "为家庭日常生活需要"))), .status, "属于夫妻共同债务"⟩,
  ⟨2, (.both (.both (.fact "婚姻存续期间以个人名义举债") (.fact "超出家庭日常生活需要")) (.neg (.either (.either (.fact "债权人证明用于共同生活") (.fact "债权人证明用于共同生产经营")) (.fact "债权人证明基于共同意思表示")))), .status, "不属于夫妻共同债务"⟩,
  ⟨2, (.both (.both (.fact "婚姻存续期间以个人名义举债") (.fact "超出家庭日常生活需要")) (.either (.either (.fact "债权人证明用于共同生活") (.fact "债权人证明用于共同生产经营")) (.fact "债权人证明基于共同意思表示"))), .exception, "适用共同债务例外"⟩
]

-- 第一千零六十五条 · rules/personality_family_succession.rules:129
def art1065 : Array Rule := #[
  ⟨1, (.fact "双方约定婚内所得或婚前财产归属"), .right, "可约定各自所有、共同所有或部分分别所有，须采用书面形式"⟩,
  ⟨1, (.either (.fact "未约定财产归属") (.fact "对财产归属约定不明确")), .procedure, "适用第1062、1063条确定财产归属"⟩,
  ⟨2, (.fact "夫妻依法订立财产约定"), .valid, "对双方有法律约束力"⟩,
  ⟨3, (.both (.both (.fact "已约定婚内所得归各自所有") (.fact "夫妻一方对外负债")) (.fact "相对人知道分别财产约定")), .liability, "由负债一方以个人财产清偿"⟩
]

-- 第一千零六十六条 · rules/personality_family_succession.rules:133
def art1066 : Array Rule := #[
  ⟨1, (.both (.fact "婚姻关系存续") (.either (.fact "一方以隐藏转移变卖毁损挥霍财产或伪造债务等严重损害共同财产利益") (.both (.fact "一方法定扶养对象患重大疾病需医治") (.fact "另一方不同意支付相关医疗费")))), .right, "一方可请求法院分割共同财产"⟩
]

-- 第一千零六十七条 · rules/personality_family_succession.rules:134
def art1067 : Array Rule := #[
  ⟨1, (.both (.fact "父母不履行抚养义务") (.either (.fact "子女未成年") (.fact "成年子女不能独立生活"))), .right, "子女可请求父母给付抚养费"⟩,
  ⟨2, (.both (.fact "成年子女不履行赡养义务") (.either (.fact "父母缺乏劳动能力") (.fact "父母生活困难"))), .right, "父母可请求成年子女给付赡养费"⟩
]

-- 第一千零六十八条 · rules/personality_family_succession.rules:136
def art1068 : Array Rule := #[
  ⟨1, (.fact "父母有未成年子女"), .duty, "教育、保护未成年子女并享有相应权利"⟩,
  ⟨1, (.fact "未成年子女造成他人损害"), .liability, "父母依法承担民事责任"⟩
]

-- 第一千零六十九条 · rules/personality_family_succession.rules:138
def art1069 : Array Rule := #[
  ⟨1, (.fact "子女与父母"), .duty, "尊重父母婚姻权利，不得干涉父母离婚再婚或婚后生活"⟩,
  ⟨1, (.fact "父母婚姻关系变化"), .status, "子女赡养义务继续"⟩
]

-- 第一千零七十条 · rules/personality_family_succession.rules:140
def art1070 : Array Rule := #[
  ⟨1, (.fact "父母与子女"), .right, "相互继承遗产"⟩
]

-- 第一千零七十一条 · rules/personality_family_succession.rules:141
def art1071 : Array Rule := #[
  ⟨1, (.fact "非婚生子女"), .right, "享有与婚生子女同等权利，禁止危害和歧视"⟩,
  ⟨2, (.both (.fact "不直接抚养非婚生子女的生父或生母") (.either (.fact "子女未成年") (.fact "成年子女不能独立生活"))), .duty, "负担抚养费"⟩
]

-- 第一千零七十二条 · rules/personality_family_succession.rules:143
def art1072 : Array Rule := #[
  ⟨1, (.fact "继父母与继子女之间"), .forbid, "虐待或歧视"⟩,
  ⟨2, (.fact "继子女受继父母抚养教育"), .procedure, "双方权利义务适用父母子女关系规定"⟩
]

-- 第一千零七十三条 · rules/personality_family_succession.rules:145
def art1073 : Array Rule := #[
  ⟨1, (.both (.fact "父或母对亲子关系有异议") (.fact "有正当理由")), .right, "起诉请求确认或否认亲子关系"⟩,
  ⟨2, (.both (.fact "成年子女对亲子关系有异议") (.fact "有正当理由")), .right, "起诉请求确认亲子关系"⟩
]

-- 第一千零七十四条 · rules/personality_family_succession.rules:147
def art1074 : Array Rule := #[
  ⟨1, (.both (.both (.fact "祖父母或外祖父母有负担能力") (.fact "孙子女或外孙子女未成年")) (.either (.fact "父母已死亡") (.fact "父母无力抚养"))), .duty, "祖父母或外祖父母负抚养义务"⟩,
  ⟨2, (.both (.fact "孙子女或外孙子女有负担能力") (.either (.fact "祖父母或外祖父母的子女已死亡") (.fact "其子女无力赡养"))), .duty, "孙子女或外孙子女负赡养义务"⟩
]

-- 第一千零七十五条 · rules/personality_family_succession.rules:149
def art1075 : Array Rule := #[
  ⟨1, (.both (.both (.fact "兄姐有负担能力") (.fact "弟妹未成年")) (.either (.fact "父母已死亡") (.fact "父母无力抚养"))), .duty, "兄姐负扶养义务"⟩,
  ⟨2, (.both (.both (.both (.fact "弟妹由兄姐扶养长大") (.fact "弟妹有负担能力")) (.fact "兄姐缺乏劳动能力")) (.fact "兄姐缺乏生活来源")), .duty, "弟妹对兄姐负扶养义务"⟩
]

-- 第一千零七十六条 · rules/personality_family_succession.rules:151
def art1076 : Array Rule := #[
  ⟨1, (.fact "夫妻双方自愿离婚"), .duty, "签订书面离婚协议，亲自到婚姻登记机关申请离婚登记"⟩,
  ⟨2, (.fact "制作离婚协议"), .duty, "载明自愿离婚及对子女抚养、财产和债务处理等协商一致的意见"⟩
]

-- 第一千零七十七条 · rules/personality_family_succession.rules:153
def art1077 : Array Rule := #[
  ⟨1, (.both (.both (.fact "已收到离婚登记申请") (.fact "处于法定首个三十日期间")) (.fact "一方不愿离婚")), .right, "任一方可向婚姻登记机关撤回申请"⟩,
  ⟨2, (.both (.both (.fact "首个三十日届满") (.fact "处于届满后法定三十日期间")) (.fact "继续申请离婚")), .duty, "双方亲自申请发给离婚证"⟩,
  ⟨2, (.both (.fact "届满后的法定三十日期间已届满") (.fact "双方未申请发给离婚证")), .status, "视为撤回离婚登记申请"⟩
]

-- 第一千零七十八条 · rules/personality_family_succession.rules:156
def art1078 : Array Rule := #[
  ⟨1, (.both (.fact "登记机关查明双方确实自愿离婚") (.fact "就子女抚养财产债务等事项已协商一致")), .procedure, "予以登记并发给离婚证"⟩
]

-- 第一千零七十九条 · rules/personality_family_succession.rules:157
def art1079 : Array Rule := #[
  ⟨1, (.fact "夫妻一方要求离婚"), .right, "由有关组织调解或直接向法院提起离婚诉讼"⟩,
  ⟨2, (.fact "法院审理离婚案件"), .duty, "进行调解"⟩,
  ⟨2, (.both (.fact "感情确已破裂") (.fact "调解无效")), .duty, "法院应准予离婚"⟩,
  ⟨3, (.both (.fact "调解无效") (.either (.either (.either (.either (.either (.either (.fact "重婚") (.fact "与他人同居")) (.fact "实施家庭暴力")) (.fact "虐待或遗弃家庭成员")) (.fact "赌博吸毒等恶习屡教不改")) (.both (.fact "因感情不和分居") (.compare "分居已满年数" .ge 2))) (.fact "其他导致感情破裂情形"))), .duty, "法院应准予离婚"⟩,
  ⟨4, (.both (.fact "一方被宣告失踪") (.fact "另一方提起离婚诉讼")), .duty, "法院应准予离婚"⟩,
  ⟨5, (.both (.both (.fact "曾经法院判决不准离婚") (.compare "判后双方分居已满年数" .ge 1)) (.fact "一方再次起诉离婚")), .duty, "法院应准予离婚"⟩
]

-- 第一千零八十条 · rules/personality_family_succession.rules:163
def art1080 : Array Rule := #[
  ⟨1, (.either (.either (.fact "完成离婚登记") (.fact "离婚判决书生效")) (.fact "离婚调解书生效")), .status, "解除婚姻关系"⟩
]

-- 第一千零八十一条 · rules/personality_family_succession.rules:164
def art1081 : Array Rule := #[
  ⟨1, (.both (.fact "现役军人配偶要求离婚") (.neg (.fact "军人一方有重大过错"))), .duty, "征得军人同意"⟩,
  ⟨1, (.both (.fact "现役军人配偶要求离婚") (.fact "军人一方有重大过错")), .exception, "不适用征得军人同意限制"⟩
]

-- 第一千零八十二条 · rules/personality_family_succession.rules:166
def art1082 : Array Rule := #[
  ⟨1, (.both (.both (.fact "男方提出离婚") (.either (.either (.fact "女方怀孕期间") (.fact "女方分娩后一年内")) (.fact "女方终止妊娠后六个月内"))) (.neg (.fact "法院认为确有必要受理"))), .forbid, "男方在保护期内提出离婚"⟩,
  ⟨1, (.either (.fact "女方提出离婚") (.fact "法院认为确有必要受理")), .exception, "不适用第1082条保护期内对男方提起离婚的限制"⟩
]

-- 第一千零八十三条 · rules/personality_family_succession.rules:168
def art1083 : Array Rule := #[
  ⟨1, (.fact "双方离婚后自愿恢复婚姻关系"), .duty, "向婚姻登记机关重新登记结婚"⟩
]

-- 第一千零八十四条 · rules/personality_family_succession.rules:169
def art1084 : Array Rule := #[
  ⟨1, (.fact "父母离婚"), .status, "亲子关系继续，直接抚养归属不改变子女与双方的关系"⟩,
  ⟨2, (.fact "父母离婚"), .duty, "双方仍享有并承担抚养教育保护子女的权利义务"⟩,
  ⟨3, (.both (.fact "父母离婚") (.compare "子女周岁" .lt 2)), .principle, "原则上由母亲直接抚养"⟩,
  ⟨3, (.both (.both (.both (.fact "父母离婚") (.compare "子女周岁" .ge 2)) (.compare "子女周岁" .lt 18)) (.fact "父母就抚养不能达成协议")), .procedure, "法院结合双方具体情况按最有利于未成年子女原则判决"⟩,
  ⟨3, (.both (.both (.fact "父母离婚") (.compare "子女周岁" .ge 8)) (.compare "子女周岁" .lt 18)), .duty, "尊重子女真实意愿"⟩
]

-- 第一千零八十五条 · rules/personality_family_succession.rules:174
def art1085 : Array Rule := #[
  ⟨1, (.fact "离婚后由一方直接抚养"), .duty, "另一方负担部分或全部抚养费，双方协议数额和期限"⟩,
  ⟨1, (.both (.fact "离婚后由一方直接抚养") (.fact "抚养费协议不成")), .procedure, "由法院判决费用数额及负担期限"⟩,
  ⟨2, (.both (.fact "已有抚养费协议或判决") (.fact "子女有必要提出超额的合理要求")), .right, "仍可向父母任何一方提出"⟩
]

-- 第一千零八十六条 · rules/personality_family_succession.rules:177
def art1086 : Array Rule := #[
  ⟨1, (.both (.fact "父母离婚") (.fact "一方不直接抚养子女")), .right, "该方有探望权，直接抚养方应协助"⟩,
  ⟨2, (.fact "离婚后行使探望权"), .procedure, "方式和时间由当事人协议；协议不成由法院判决"⟩,
  ⟨3, (.fact "父母探望不利于子女身心健康"), .procedure, "由法院依法中止探望"⟩,
  ⟨3, (.both (.fact "探望已中止") (.fact "中止事由消失")), .duty, "恢复探望"⟩
]

-- 第一千零八十七条 · rules/personality_family_succession.rules:181
def art1087 : Array Rule := #[
  ⟨1, (.fact "离婚分割夫妻共同财产"), .procedure, "由双方协议处理"⟩,
  ⟨1, (.both (.fact "离婚分割夫妻共同财产") (.fact "分割协议不成")), .procedure, "法院结合财产情况，照顾子女、女方和无过错方权益判决"⟩,
  ⟨2, (.fact "一方在家庭土地承包经营等中享有权益"), .duty, "依法保护其权益"⟩
]

-- 第一千零八十八条 · rules/personality_family_succession.rules:184
def art1088 : Array Rule := #[
  ⟨1, (.both (.fact "离婚") (.fact "一方因育儿照料老人协助对方工作等负担较多义务")), .right, "该方可请求另一方补偿，对方应给付，办法由双方协议"⟩,
  ⟨1, (.both (.both (.fact "离婚") (.fact "一方因育儿照料老人协助对方工作等负担较多义务")) (.fact "补偿办法协议不成")), .procedure, "法院判决补偿办法"⟩
]

-- 第一千零八十九条 · rules/personality_family_succession.rules:186
def art1089 : Array Rule := #[
  ⟨1, (.both (.fact "离婚") (.fact "夫妻共同债务")), .duty, "双方共同偿还"⟩,
  ⟨1, (.both (.both (.fact "离婚") (.fact "夫妻共同债务")) (.either (.fact "共同财产不足清偿") (.fact "财产各自所有"))), .procedure, "双方协议清偿，协议不成由法院判决"⟩
]

-- 第一千零九十条 · rules/personality_family_succession.rules:188
def art1090 : Array Rule := #[
  ⟨1, (.both (.both (.fact "离婚") (.fact "一方生活困难")) (.fact "另一方有负担能力")), .duty, "另一方给予适当帮助，办法由双方协议；协议不成由法院判决"⟩
]

-- 第一千零九十一条 · rules/personality_family_succession.rules:189
def art1091 : Array Rule := #[
  ⟨1, (.both (.both (.fact "导致离婚") (.fact "请求方无过错")) (.either (.either (.either (.either (.fact "对方重婚") (.fact "对方与他人同居")) (.fact "对方实施家庭暴力")) (.fact "对方虐待遗弃家庭成员")) (.fact "对方有其他重大过错"))), .right, "请求损害赔偿"⟩
]

-- 第一千零九十二条 · rules/personality_family_succession.rules:190
def art1092 : Array Rule := #[
  ⟨1, (.both (.fact "离婚分割夫妻共同财产") (.either (.fact "一方隐藏转移变卖毁损或挥霍夫妻共同财产") (.fact "一方伪造夫妻共同债务企图侵占另一方财产"))), .power, "对行为人可以少分或不分"⟩,
  ⟨1, (.fact "离婚后发现对方曾隐藏转移变卖毁损挥霍夫妻共同财产或伪造共同债务企图侵占"), .right, "向法院起诉请求再次分割夫妻共同财产"⟩
]

-- 第一千零九十三条 · rules/personality_family_succession.rules:192
def art1093 : Array Rule := #[
  ⟨1, (.both (.compare "被收养人周岁" .lt 18) (.either (.either (.fact "孤儿") (.fact "查找不到生父母")) (.fact "生父母有特殊困难无力抚养"))), .status, "符合一般被收养人范围"⟩
]

-- 第一千零九十四条 · rules/personality_family_succession.rules:193
def art1094 : Array Rule := #[
  ⟨1, (.either (.either (.fact "孤儿的监护人") (.fact "儿童福利机构")) (.fact "有特殊困难无力抚养子女的生父母")), .status, "可以作送养人"⟩
]

-- 第一千零九十五条 · rules/personality_family_succession.rules:194
def art1095 : Array Rule := #[
  ⟨1, (.both (.both (.fact "孩子未成年") (.fact "父母均不具备完全民事行为能力")) (.fact "可能严重危害该未成年人")), .power, "该未成年人的监护人可以将其送养"⟩
]

-- 第一千零九十六条 · rules/personality_family_succession.rules:195
def art1096 : Array Rule := #[
  ⟨1, (.fact "监护人送养孤儿"), .duty, "征得有抚养义务的人同意"⟩,
  ⟨1, (.both (.both (.fact "监护人送养孤儿") (.fact "有抚养义务的人不同意")) (.fact "监护人不愿继续履职")), .procedure, "依总则编另行确定监护人"⟩
]

-- 第一千零九十七条 · rules/personality_family_succession.rules:197
def art1097 : Array Rule := #[
  ⟨1, (.both (.fact "生父母送养子女") (.neg (.fact "一方不明或查找不到"))), .duty, "双方共同送养"⟩,
  ⟨1, (.both (.fact "生父母送养子女") (.fact "一方不明或查找不到")), .right, "可单方送养"⟩
]

-- 第一千零九十八条 · rules/personality_family_succession.rules:199
def art1098 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.compare "收养人已有子女数" .le 1) (.fact "有抚养教育保护能力")) (.neg (.fact "有医学上不应收养子女的疾病"))) (.neg (.fact "有不利于被收养人健康成长的违法犯罪记录"))) (.compare "收养人周岁" .ge 30)), .status, "符合一般收养人五项要件"⟩
]

-- 第一千零九十九条 · rules/personality_family_succession.rules:200
def art1099 : Array Rule := #[
  ⟨1, (.fact "收养三代以内旁系同辈血亲的子女"), .exception, "可免第1093条第3项、第1094条第3项及第1102条限制"⟩,
  ⟨2, (.both (.fact "收养三代以内旁系同辈血亲的子女") (.fact "收养人为华侨")), .exception, "还可免第1098条第1项子女数限制"⟩
]

-- 第一千一百条 · rules/personality_family_succession.rules:202
def art1100 : Array Rule := #[
  ⟨1, (.both (.both (.compare "收养人已有子女数" .eq 0) (.neg (.fact "收养孤儿残疾未成年人或福利机构抚养的查找不到生父母的未成年人"))) (.neg (.fact "适用继父母收养数量例外"))), .right, "可收养两名子女"⟩,
  ⟨1, (.both (.both (.compare "收养人已有子女数" .gt 0) (.neg (.fact "收养孤儿残疾未成年人或福利机构抚养的查找不到生父母的未成年人"))) (.neg (.fact "适用继父母收养数量例外"))), .status, "一般数量上限为一名"⟩,
  ⟨2, (.fact "收养孤儿残疾未成年人或福利机构抚养的查找不到生父母的未成年人"), .exception, "可免前款收养数量上限及第1098条第1项"⟩
]

def block1051 : Array (Array Rule) := #[art1051, art1052, art1053, art1054, art1055, art1056, art1057, art1058, art1059, art1060, art1061, art1062, art1063, art1064, art1065, art1066, art1067, art1068, art1069, art1070, art1071, art1072, art1073, art1074, art1075, art1076, art1077, art1078, art1079, art1080, art1081, art1082, art1083, art1084, art1085, art1086, art1087, art1088, art1089, art1090, art1091, art1092, art1093, art1094, art1095, art1096, art1097, art1098, art1099, art1100]

end CivilCode.Codex
