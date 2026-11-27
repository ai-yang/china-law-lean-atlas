import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一千一百零一条 · rules/personality_family_succession.rules:205
def art1101 : Array Rule := #[
  ⟨1, (.fact "收养人有配偶"), .duty, "夫妻共同收养"⟩
]

-- 第一千一百零二条 · rules/personality_family_succession.rules:206
def art1102 : Array Rule := #[
  ⟨1, (.both (.fact "无配偶者收养异性子女") (.neg (.fact "收养三代以内旁系同辈血亲的子女"))), .duty, "收养人与被收养人应相差四十周岁以上"⟩
]

-- 第一千一百零三条 · rules/personality_family_succession.rules:207
def art1103 : Array Rule := #[
  ⟨1, (.both (.fact "继父或继母收养继子女") (.fact "生父母同意")), .right, "可收养并可免第1093条第3项、第1094条第3项、第1098条及第1100条第1款限制"⟩
]

-- 第一千一百零四条 · rules/personality_family_succession.rules:208
def art1104 : Array Rule := #[
  ⟨1, (.fact "收养送养"), .duty, "收养人和送养人双方自愿"⟩,
  ⟨1, (.both (.both (.fact "收养送养") (.compare "被收养人周岁" .ge 8)) (.compare "被收养人周岁" .lt 18)), .duty, "还应征得被收养人同意"⟩
]

-- 第一千一百零五条 · rules/personality_family_succession.rules:210
def art1105 : Array Rule := #[
  ⟨1, (.fact "收养送养"), .duty, "向县级以上民政部门登记"⟩,
  ⟨1, (.fact "收养登记完成"), .status, "自登记之日起成立收养关系"⟩,
  ⟨2, (.fact "收养查找不到生父母的未成年人"), .duty, "民政部门在登记前公告"⟩,
  ⟨3, (.fact "当事人愿意签订收养协议"), .right, "可以签订收养协议"⟩,
  ⟨4, (.fact "任一方要求办理收养公证"), .duty, "办理收养公证"⟩,
  ⟨5, (.fact "县级以上人民政府民政部门办理收养"), .duty, "依法开展收养评估"⟩
]

-- 第一千一百零六条 · rules/personality_family_succession.rules:216
def art1106 : Array Rule := #[
  ⟨1, (.fact "收养关系成立"), .duty, "公安机关按国家规定为被收养人办理户口登记"⟩
]

-- 第一千一百零七条 · rules/personality_family_succession.rules:217
def art1107 : Array Rule := #[
  ⟨1, (.either (.fact "孤儿") (.fact "生父母无力抚养的子女")), .right, "生父母的亲属或朋友可以抚养，双方关系不适用收养章"⟩
]

-- 第一千一百零八条 · rules/personality_family_succession.rules:218
def art1108 : Array Rule := #[
  ⟨1, (.both (.fact "配偶一方死亡") (.fact "另一方送养未成年子女")), .priority, "死亡一方的父母有优先抚养权"⟩
]

-- 第一千一百零九条 · rules/personality_family_succession.rules:219
def art1109 : Array Rule := #[
  ⟨1, (.fact "外国人在中国收养子女"), .right, "可依法在中国收养子女"⟩,
  ⟨2, (.fact "外国人在中国收养子女"), .duty, "所在国主管机关依该国法审查同意，提供该国机构出具的年龄婚姻职业财产健康刑事处罚等证明，与送养人签订书面协议并亲自向省级民政部门登记"⟩,
  ⟨3, (.both (.fact "外国人在中国收养子女") (.neg (.fact "国家另有认证规定"))), .duty, "证明材料经所在国外交机关或其授权机构认证并经中国驻该国使领馆认证"⟩
]

-- 第一千一百一十条 · rules/personality_family_succession.rules:222
def art1110 : Array Rule := #[
  ⟨1, (.fact "收养人或送养人要求保守收养秘密"), .duty, "其他人尊重意愿并保密"⟩
]

-- 第一千一百一十一条 · rules/personality_family_succession.rules:223
def art1111 : Array Rule := #[
  ⟨1, (.fact "收养关系成立"), .status, "养父母子女间适用父母子女关系，养子女与养父母近亲属间适用子女与父母近亲属关系"⟩,
  ⟨2, (.fact "收养关系成立"), .status, "养子女与生父母及其他近亲属原权利义务关系消除"⟩
]

-- 第一千一百一十二条 · rules/personality_family_succession.rules:225
def art1112 : Array Rule := #[
  ⟨1, (.fact "养子女"), .right, "可随养父或养母的姓氏"⟩,
  ⟨1, (.both (.fact "养子女") (.fact "当事人协商一致保留原姓")), .right, "可保留原姓"⟩
]

-- 第一千一百一十三条 · rules/personality_family_succession.rules:227
def art1113 : Array Rule := #[
  ⟨1, (.either (.fact "收养有总则编民事法律行为无效事由") (.fact "收养违反婚姻家庭编规定")), .invalid, "收养行为无效"⟩,
  ⟨2, (.fact "收养行为无效"), .status, "自始没有法律约束力"⟩
]

-- 第一千一百一十四条 · rules/personality_family_succession.rules:229
def art1114 : Array Rule := #[
  ⟨1, (.both (.compare "被收养人周岁" .lt 18) (.neg (.fact "双方协议解除"))), .forbid, "收养人解除收养关系"⟩,
  ⟨1, (.both (.both (.compare "被收养人周岁" .lt 18) (.fact "双方协议解除")) (.compare "被收养人周岁" .ge 8)), .duty, "征得养子女本人同意"⟩,
  ⟨2, (.both (.fact "收养人不履行抚养义务") (.fact "有虐待遗弃等侵害未成年养子女合法权益的行为")), .right, "送养人可要求解除收养关系"⟩,
  ⟨2, (.both (.both (.fact "收养人不履行抚养义务") (.fact "有虐待遗弃等侵害未成年养子女合法权益的行为")) (.fact "解除协议不成")), .right, "可向人民法院提起诉讼"⟩
]

-- 第一千一百一十五条 · rules/personality_family_succession.rules:233
def art1115 : Array Rule := #[
  ⟨1, (.both (.both (.fact "养子女成年") (.fact "关系恶化")) (.fact "无法共同生活")), .right, "养父母与养子女可协议解除收养关系，不能达成协议可以起诉"⟩
]

-- 第一千一百一十六条 · rules/personality_family_succession.rules:234
def art1116 : Array Rule := #[
  ⟨1, (.fact "当事人协议解除收养关系"), .duty, "向民政部门办理解除登记"⟩
]

-- 第一千一百一十七条 · rules/personality_family_succession.rules:235
def art1117 : Array Rule := #[
  ⟨1, (.fact "收养关系解除"), .status, "养子女与养父母及其近亲属间权利义务消除"⟩,
  ⟨1, (.both (.fact "收养关系解除") (.fact "养子女未成年")), .status, "与生父母及其近亲属间权利义务自行恢复"⟩,
  ⟨1, (.both (.fact "收养关系解除") (.fact "养子女成年")), .right, "可协商是否恢复与生父母及其近亲属间权利义务"⟩
]

-- 第一千一百一十八条 · rules/personality_family_succession.rules:238
def art1118 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "收养关系解除") (.fact "成年养子女经养父母抚养")) (.fact "养父母缺乏劳动能力")) (.fact "养父母缺乏生活来源")), .duty, "成年养子女给付生活费"⟩,
  ⟨1, (.fact "因养子女成年后虐待或遗弃养父母而解除收养关系"), .right, "养父母可请求养子女补偿收养期间支出的抚养费"⟩,
  ⟨2, (.both (.fact "生父母要求解除收养关系") (.neg (.fact "因养父母虐待或遗弃养子女而解除"))), .right, "养父母可要求生父母适当补偿收养期间支出的抚养费"⟩
]

-- 第一千一百一十九条 · rules/personality_family_succession.rules:241
def art1119 : Array Rule := #[
  ⟨1, (.fact "因继承产生民事关系"), .definition, "属于继承编调整范围"⟩
]

-- 第一千一百二十条 · rules/personality_family_succession.rules:242
def art1120 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "国家保护其继承权"⟩
]

-- 第一千一百二十一条 · rules/personality_family_succession.rules:243
def art1121 : Array Rule := #[
  ⟨1, (.fact "被继承人死亡"), .status, "继承开始"⟩,
  ⟨2, (.both (.both (.fact "有相互继承关系数人同一事件死亡") (.fact "死亡时间难以确定")) (.fact "一方无其他继承人")), .priority, "推定无其他继承人者先死亡"⟩,
  ⟨2, (.both (.both (.both (.fact "有相互继承关系数人同一事件死亡") (.fact "死亡时间难以确定")) (.fact "都有其他继承人")) (.fact "辈分不同")), .priority, "推定长辈先死亡"⟩,
  ⟨2, (.both (.both (.both (.fact "有相互继承关系数人同一事件死亡") (.fact "死亡时间难以确定")) (.fact "都有其他继承人")) (.fact "辈分相同")), .status, "推定同时死亡，彼此不继承"⟩
]

-- 第一千一百二十二条 · rules/personality_family_succession.rules:247
def art1122 : Array Rule := #[
  ⟨1, (.fact "自然人死亡时遗留的个人合法财产"), .definition, "属于遗产"⟩,
  ⟨2, (.either (.fact "财产依法不得继承") (.fact "依性质不得继承")), .forbid, "继承该遗产"⟩
]

-- 第一千一百二十三条 · rules/personality_family_succession.rules:249
def art1123 : Array Rule := #[
  ⟨1, (.both (.fact "继承开始") (.fact "就该财产有有效遗赠扶养协议")), .priority, "按遗赠扶养协议办理"⟩,
  ⟨1, (.both (.both (.fact "继承开始") (.neg (.fact "就该财产有有效遗赠扶养协议"))) (.fact "就该财产有有效遗嘱处分")), .priority, "按遗嘱继承或遗赠办理"⟩,
  ⟨1, (.both (.both (.fact "继承开始") (.neg (.fact "就该财产有有效遗赠扶养协议"))) (.neg (.fact "就该财产有有效遗嘱处分"))), .procedure, "按法定继承办理"⟩
]

-- 第一千一百二十四条 · rules/personality_family_succession.rules:252
def art1124 : Array Rule := #[
  ⟨1, (.both (.fact "继承开始") (.fact "继承人决定放弃")), .duty, "在遗产处理前作出书面放弃表示"⟩,
  ⟨1, (.both (.fact "继承开始") (.fact "继承人未作放弃表示")), .status, "视为接受继承"⟩,
  ⟨2, (.fact "受遗赠人知道受遗赠"), .duty, "在知道后六十日内表示接受或放弃"⟩,
  ⟨2, (.both (.fact "受遗赠六十日法定期间届满") (.fact "受遗赠人未作表示")), .status, "视为放弃受遗赠"⟩
]

-- 第一千一百二十五条 · rules/personality_family_succession.rules:256
def art1125 : Array Rule := #[
  ⟨1, (.either (.fact "继承人故意杀害被继承人") (.fact "继承人为争夺遗产而杀害其他继承人")), .status, "丧失继承权"⟩,
  ⟨1, (.both (.both (.fact "继承人") (.either (.either (.either (.fact "遗弃被继承人") (.fact "严重虐待被继承人")) (.fact "严重伪造篡改隐匿销毁遗嘱")) (.fact "严重以欺诈胁迫迫使或妨碍立变撤遗嘱"))) (.neg (.both (.fact "确有悔改表现") (.either (.fact "被继承人宽恕") (.fact "事后遗嘱列为继承人"))))), .status, "丧失继承权"⟩,
  ⟨2, (.both (.both (.both (.fact "继承人") (.either (.either (.either (.fact "遗弃被继承人") (.fact "严重虐待被继承人")) (.fact "严重伪造篡改隐匿销毁遗嘱")) (.fact "严重以欺诈胁迫迫使或妨碍立变撤遗嘱"))) (.fact "确有悔改表现")) (.either (.fact "被继承人宽恕") (.fact "事后遗嘱列为继承人"))), .exception, "不因上述第三至五项行为丧失继承权"⟩,
  ⟨3, (.both (.fact "受遗赠人") (.either (.either (.either (.either (.either (.fact "故意杀害被继承人") (.fact "为争夺遗产杀害其他继承人")) (.fact "遗弃被继承人")) (.fact "严重虐待被继承人")) (.fact "严重伪造篡改隐匿销毁遗嘱")) (.fact "严重以欺诈胁迫迫使或妨碍立变撤遗嘱"))), .status, "丧失受遗赠权"⟩
]

-- 第一千一百二十六条 · rules/personality_family_succession.rules:260
def art1126 : Array Rule := #[
  ⟨1, .always, .principle, "继承权男女平等"⟩
]

-- 第一千一百二十七条 · rules/personality_family_succession.rules:261
def art1127 : Array Rule := #[
  ⟨1, (.either (.either (.fact "配偶") (.fact "子女")) (.fact "父母")), .priority, "法定继承第一顺序"⟩,
  ⟨1, (.either (.either (.fact "兄弟姐妹") (.fact "祖父母")) (.fact "外祖父母")), .priority, "法定继承第二顺序"⟩,
  ⟨2, (.both (.fact "法定继承开始") (.fact "有第一顺序继承人继承")), .priority, "第一顺序继承，第二顺序不继承"⟩,
  ⟨2, (.both (.both (.fact "法定继承开始") (.neg (.fact "有第一顺序继承人继承"))) (.fact "有第二顺序继承人继承")), .priority, "由第二顺序继承人继承"⟩,
  ⟨3, (.either (.either (.either (.fact "婚生子女") (.fact "非婚生子女")) (.fact "养子女")) (.fact "有扶养关系的继子女")), .definition, "属于继承编所称子女"⟩,
  ⟨4, (.either (.either (.fact "生父母") (.fact "养父母")) (.fact "有扶养关系的继父母")), .definition, "属于继承编所称父母"⟩,
  ⟨5, (.either (.either (.either (.fact "同父母兄弟姐妹") (.fact "同父异母或同母异父兄弟姐妹")) (.fact "养兄弟姐妹")) (.fact "有扶养关系的继兄弟姐妹")), .definition, "属于继承编所称兄弟姐妹"⟩
]

-- 第一千一百二十八条 · rules/personality_family_succession.rules:268
def art1128 : Array Rule := #[
  ⟨1, (.both (.fact "该遗产份额适用法定继承") (.fact "被继承人的子女先于其死亡")), .right, "该子女的直系晚辈血亲代位继承"⟩,
  ⟨2, (.both (.both (.fact "该遗产份额适用法定继承") (.neg (.fact "有第一顺序继承人继承"))) (.fact "被继承人的兄弟姐妹先于其死亡")), .right, "该兄弟姐妹的子女代位继承"⟩,
  ⟨3, (.fact "发生代位继承"), .principle, "一般以被代位人有权继承的份额为限"⟩
]

-- 第一千一百二十九条 · rules/personality_family_succession.rules:271
def art1129 : Array Rule := #[
  ⟨1, (.both (.either (.fact "丧偶儿媳对公婆") (.fact "丧偶女婿对岳父母")) (.fact "尽主要赡养义务")), .priority, "作为第一顺序继承人"⟩
]

-- 第一千一百三十条 · rules/personality_family_succession.rules:272
def art1130 : Array Rule := #[
  ⟨1, (.fact "同一顺序继承人分配遗产"), .principle, "一般应当均等"⟩,
  ⟨2, (.both (.both (.fact "分配遗产") (.fact "继承人生活有特殊困难")) (.fact "继承人缺乏劳动能力")), .duty, "予以照顾"⟩,
  ⟨3, (.both (.fact "分配遗产") (.either (.fact "对被继承人尽主要扶养义务") (.fact "与被继承人共同生活"))), .power, "可以多分"⟩,
  ⟨4, (.both (.both (.both (.fact "分配遗产") (.fact "有扶养能力")) (.fact "有扶养条件")) (.fact "不尽扶养义务")), .duty, "不分或少分"⟩,
  ⟨5, (.fact "继承人协商同意不均等分配"), .right, "可以不均等"⟩
]

-- 第一千一百三十一条 · rules/personality_family_succession.rules:277
def art1131 : Array Rule := #[
  ⟨1, (.both (.fact "继承人以外的人") (.either (.fact "依靠被继承人扶养") (.fact "对被继承人扶养较多"))), .power, "可以分给适当遗产"⟩
]

-- 第一千一百三十二条 · rules/personality_family_succession.rules:278
def art1132 : Array Rule := #[
  ⟨1, (.fact "继承人处理继承问题"), .duty, "互谅互让、和睦团结，协商确定分割时间办法份额"⟩,
  ⟨1, (.fact "遗产分割协商不成"), .right, "可由人民调解委员会调解或向法院起诉"⟩
]

-- 第一千一百三十三条 · rules/personality_family_succession.rules:280
def art1133 : Array Rule := #[
  ⟨1, (.fact "自然人处分个人财产"), .right, "可依法立遗嘱并指定遗嘱执行人"⟩,
  ⟨2, (.fact "立遗嘱指定法定继承人中的一人或数人"), .right, "可将个人财产由所指定者继承"⟩,
  ⟨3, (.fact "立遗嘱指定国家集体或法定继承人以外的组织个人"), .right, "可将个人财产遗赠给所指定者"⟩,
  ⟨4, (.fact "自然人"), .right, "可依法设立遗嘱信托"⟩
]

-- 第一千一百三十四条 · rules/personality_family_succession.rules:284
def art1134 : Array Rule := #[
  ⟨1, (.fact "自书遗嘱"), .duty, "遗嘱人亲笔书写、签名并注明年月日"⟩
]

-- 第一千一百三十五条 · rules/personality_family_succession.rules:285
def art1135 : Array Rule := #[
  ⟨1, (.fact "代书遗嘱"), .duty, "至少两名见证人在场，其中一人代书，遗嘱人、代书人和其他见证人签名并注明年月日"⟩
]

-- 第一千一百三十六条 · rules/personality_family_succession.rules:286
def art1136 : Array Rule := #[
  ⟨1, (.fact "打印遗嘱"), .duty, "至少两名见证人在场，遗嘱人和见证人在每一页签名并注明年月日"⟩
]

-- 第一千一百三十七条 · rules/personality_family_succession.rules:287
def art1137 : Array Rule := #[
  ⟨1, (.fact "录音录像遗嘱"), .duty, "至少两名见证人在场，录制遗嘱人和见证人的姓名或肖像及年月日"⟩
]

-- 第一千一百三十八条 · rules/personality_family_succession.rules:288
def art1138 : Array Rule := #[
  ⟨1, (.fact "处于危急情况"), .right, "可以立口头遗嘱，须至少两名见证人在场"⟩,
  ⟨1, (.both (.both (.fact "曾立口头遗嘱") (.fact "危急情况消除")) (.fact "能够以书面或录音录像立遗嘱")), .invalid, "所立口头遗嘱无效"⟩
]

-- 第一千一百三十九条 · rules/personality_family_succession.rules:290
def art1139 : Array Rule := #[
  ⟨1, (.fact "公证遗嘱"), .procedure, "遗嘱人经公证机构办理"⟩
]

-- 第一千一百四十条 · rules/personality_family_succession.rules:291
def art1140 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.either (.fact "无民事行为能力") (.fact "限制民事行为能力")) (.fact "其他无见证能力")) (.fact "继承人")) (.fact "受遗赠人")) (.fact "与继承人或受遗赠人有利害关系")), .forbid, "担任遗嘱见证人"⟩
]

-- 第一千一百四十一条 · rules/personality_family_succession.rules:292
def art1141 : Array Rule := #[
  ⟨1, (.both (.fact "继承人缺乏劳动能力") (.fact "继承人没有生活来源")), .duty, "遗嘱为其保留必要遗产份额"⟩
]

-- 第一千一百四十二条 · rules/personality_family_succession.rules:293
def art1142 : Array Rule := #[
  ⟨1, (.fact "遗嘱人已立遗嘱"), .right, "可撤回或变更自己所立遗嘱"⟩,
  ⟨2, (.fact "立遗嘱后实施与遗嘱内容相反的民事法律行为"), .status, "视为撤回遗嘱相关内容"⟩,
  ⟨3, (.fact "数份遗嘱内容抵触"), .priority, "抵触部分以最后的遗嘱为准"⟩
]

-- 第一千一百四十三条 · rules/personality_family_succession.rules:296
def art1143 : Array Rule := #[
  ⟨1, (.either (.fact "立遗嘱时无民事行为能力") (.fact "立遗嘱时限制民事行为能力")), .invalid, "遗嘱无效"⟩,
  ⟨2, (.fact "立遗嘱"), .duty, "须表示遗嘱人真实意思"⟩,
  ⟨2, (.either (.fact "受欺诈立遗嘱") (.fact "受胁迫立遗嘱")), .invalid, "遗嘱无效"⟩,
  ⟨3, (.fact "遗嘱系伪造"), .invalid, "遗嘱无效"⟩,
  ⟨4, (.fact "遗嘱被篡改"), .invalid, "篡改的内容无效"⟩
]

-- 第一千一百四十四条 · rules/personality_family_succession.rules:301
def art1144 : Array Rule := #[
  ⟨1, (.fact "遗嘱继承或遗赠附有义务"), .duty, "继承人或受遗赠人履行所附义务"⟩,
  ⟨1, (.both (.both (.fact "遗嘱继承或遗赠附有义务") (.fact "无正当理由不履行")) (.fact "利害关系人或有关组织请求")), .power, "法院可取消其接受附义务部分遗产的权利"⟩
]

-- 第一千一百四十五条 · rules/personality_family_succession.rules:303
def art1145 : Array Rule := #[
  ⟨1, (.both (.fact "继承开始") (.fact "有遗嘱执行人")), .status, "遗嘱执行人为遗产管理人"⟩,
  ⟨1, (.both (.both (.fact "继承开始") (.neg (.fact "有遗嘱执行人"))) (.fact "有继承人且非全部放弃")), .duty, "继承人及时推选遗产管理人"⟩,
  ⟨1, (.both (.both (.both (.fact "继承开始") (.neg (.fact "有遗嘱执行人"))) (.fact "有继承人且非全部放弃")) (.fact "继承人未推选管理人")), .status, "继承人共同担任遗产管理人"⟩,
  ⟨1, (.both (.both (.fact "继承开始") (.neg (.fact "有遗嘱执行人"))) (.either (.fact "没有继承人") (.fact "继承人均放弃继承"))), .status, "由死者生前住所地民政部门或村委会管理遗产"⟩
]

-- 第一千一百四十六条 · rules/personality_family_succession.rules:307
def art1146 : Array Rule := #[
  ⟨1, (.fact "对确定遗产管理人有争议"), .right, "利害关系人可申请法院指定"⟩
]

-- 第一千一百四十七条 · rules/personality_family_succession.rules:308
def art1147 : Array Rule := #[
  ⟨1, (.fact "担任遗产管理人"), .duty, "清理遗产并制作清单"⟩,
  ⟨1, (.fact "担任遗产管理人"), .duty, "向继承人报告遗产情况"⟩,
  ⟨1, (.fact "担任遗产管理人"), .duty, "采取必要措施防止遗产毁损灭失"⟩,
  ⟨1, (.fact "担任遗产管理人"), .duty, "处理被继承人债权债务"⟩,
  ⟨1, (.fact "担任遗产管理人"), .duty, "依遗嘱或法律规定分割遗产"⟩,
  ⟨1, (.fact "担任遗产管理人"), .duty, "实施与遗产管理有关的其他必要行为"⟩
]

-- 第一千一百四十八条 · rules/personality_family_succession.rules:314
def art1148 : Array Rule := #[
  ⟨1, (.fact "担任遗产管理人"), .duty, "依法履职"⟩,
  ⟨1, (.both (.both (.fact "担任遗产管理人") (.either (.fact "故意") (.fact "重大过失"))) (.fact "因此损害继承人受遗赠人或债权人")), .liability, "承担民事责任"⟩
]

-- 第一千一百四十九条 · rules/personality_family_succession.rules:316
def art1149 : Array Rule := #[
  ⟨1, (.both (.fact "担任遗产管理人") (.either (.fact "法律规定可获报酬") (.fact "有报酬约定"))), .right, "取得相应报酬"⟩
]

-- 第一千一百五十条 · rules/personality_family_succession.rules:317
def art1150 : Array Rule := #[
  ⟨1, (.both (.both (.fact "继承开始") (.fact "继承人知道被继承人死亡")) (.fact "能够通知")), .duty, "及时通知其他继承人及遗嘱执行人"⟩,
  ⟨1, (.both (.fact "继承开始") (.either (.fact "继承人无人知道被继承人死亡") (.fact "知道但无法通知"))), .duty, "被继承人生前单位或住所地居委会、村委会通知"⟩
]

def block1101 : Array (Array Rule) := #[art1101, art1102, art1103, art1104, art1105, art1106, art1107, art1108, art1109, art1110, art1111, art1112, art1113, art1114, art1115, art1116, art1117, art1118, art1119, art1120, art1121, art1122, art1123, art1124, art1125, art1126, art1127, art1128, art1129, art1130, art1131, art1132, art1133, art1134, art1135, art1136, art1137, art1138, art1139, art1140, art1141, art1142, art1143, art1144, art1145, art1146, art1147, art1148, art1149, art1150]

end CivilCode.Codex
