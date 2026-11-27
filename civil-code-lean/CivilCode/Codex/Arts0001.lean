import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一条 · rules/books12.rules:1
def art1 : Array Rule := #[
  ⟨1, .always, .principle, "为了保护民事主体的合法权益，调整民事关系，维护社会和经济秩序，适应中国特色社会主义发展要求，弘扬社会主义核心价值观，根据宪法，制定本法"⟩
]

-- 第二条 · rules/books12.rules:2
def art2 : Array Rule := #[
  ⟨1, (.either (.fact "平等主体间人身关系") (.fact "平等主体间财产关系")), .definition, "属于民法调整范围，主体包括自然人、法人和非法人组织"⟩
]

-- 第三条 · rules/books12.rules:3
def art3 : Array Rule := #[
  ⟨1, (.fact "系民事主体合法权益"), .right, "民事主体的人身权利、财产权利以及其他合法权益受法律保护"⟩,
  ⟨1, (.fact "系民事主体合法权益"), .forbid, "任何组织或者个人不得侵犯"⟩
]

-- 第四条 · rules/books12.rules:5
def art4 : Array Rule := #[
  ⟨1, (.fact "民事主体参加民事活动"), .principle, "民事主体在民事活动中的法律地位一律平等"⟩
]

-- 第五条 · rules/books12.rules:6
def art5 : Array Rule := #[
  ⟨1, (.fact "民事主体从事民事活动"), .principle, "应当遵循自愿原则，按照自己的意思设立、变更、终止民事法律关系"⟩
]

-- 第六条 · rules/books12.rules:7
def art6 : Array Rule := #[
  ⟨1, (.fact "民事主体从事民事活动"), .principle, "应当遵循公平原则，合理确定各方的权利和义务"⟩
]

-- 第七条 · rules/books12.rules:8
def art7 : Array Rule := #[
  ⟨1, (.fact "民事主体从事民事活动"), .principle, "应当遵循诚信原则，秉持诚实，恪守承诺"⟩
]

-- 第八条 · rules/books12.rules:9
def art8 : Array Rule := #[
  ⟨1, (.fact "民事主体从事民事活动"), .forbid, "不得违反法律，不得违背公序良俗"⟩
]

-- 第九条 · rules/books12.rules:10
def art9 : Array Rule := #[
  ⟨1, (.fact "民事主体从事民事活动"), .principle, "应当有利于节约资源、保护生态环境"⟩
]

-- 第十条 · rules/books12.rules:11
def art10 : Array Rule := #[
  ⟨1, (.both (.fact "处理民事纠纷") (.fact "法律有规定")), .duty, "应当依照法律"⟩,
  ⟨1, (.both (.both (.fact "处理民事纠纷") (.neg (.fact "法律有规定"))) (.fact "习惯不违背公序良俗")), .power, "可以适用习惯"⟩
]

-- 第十一条 · rules/books12.rules:13
def art11 : Array Rule := #[
  ⟨1, (.fact "其他法律对民事关系有特别规定"), .priority, "优先适用其他法律特别规定"⟩
]

-- 第十二条 · rules/books12.rules:14
def art12 : Array Rule := #[
  ⟨1, (.both (.fact "中华人民共和国领域内的民事活动") (.neg (.fact "法律另有规定"))), .status, "适用中华人民共和国法律"⟩,
  ⟨1, (.both (.fact "中华人民共和国领域内的民事活动") (.fact "法律另有规定")), .priority, "适用特别规定"⟩
]

-- 第十三条 · rules/books12.rules:16
def art13 : Array Rule := #[
  ⟨1, (.both (.fact "自然人已出生") (.fact "自然人尚生存")), .status, "具有民事权利能力，依法享有民事权利，承担民事义务"⟩
]

-- 第十四条 · rules/books12.rules:17
def art14 : Array Rule := #[
  ⟨1, (.fact "自然人"), .principle, "自然人的民事权利能力一律平等"⟩
]

-- 第十五条 · rules/books12.rules:18
def art15 : Array Rule := #[
  ⟨1, (.both (.fact "有出生或死亡证明") (.neg (.fact "有其他证据足以推翻以上记载时间"))), .priority, "以出生证明、死亡证明记载的时间为准"⟩,
  ⟨1, (.both (.fact "没有出生证明、死亡证明") (.neg (.fact "有其他证据足以推翻以上记载时间"))), .priority, "以户籍登记或者其他有效身份登记记载的时间为准"⟩,
  ⟨1, (.fact "有其他证据足以推翻以上记载时间"), .priority, "以该证据证明的时间为准"⟩
]

-- 第十六条 · rules/books12.rules:21
def art16 : Array Rule := #[
  ⟨1, (.both (.fact "涉及胎儿利益保护") (.neg (.fact "娩出时为死体"))), .status, "胎儿视为具有民事权利能力"⟩,
  ⟨1, (.both (.fact "涉及胎儿利益保护") (.fact "娩出时为死体")), .status, "其民事权利能力自始不存在"⟩,
  ⟨1, (.both (.fact "胎儿尚未娩出") (.fact "涉及胎儿利益保护")), .status, "为保护胎儿利益视为具有民事权利能力，待娩出结果确定"⟩
]

-- 第十七条 · rules/books12.rules:24
def art17 : Array Rule := #[
  ⟨1, (.compare "年龄" .ge 18), .status, "成年人"⟩,
  ⟨1, (.compare "年龄" .lt 18), .status, "未成年人"⟩
]

-- 第十八条 · rules/books12.rules:26
def art18 : Array Rule := #[
  ⟨1, (.both (.compare "年龄" .ge 18) (.fact "能完全辨认自己行为")), .status, "具有完全民事行为能力，可以独立实施民事法律行为"⟩,
  ⟨2, (.both (.both (.both (.compare "年龄" .ge 16) (.compare "年龄" .lt 18)) (.fact "以自己的劳动收入为主要生活来源")) (.fact "能完全辨认自己行为")), .status, "视为完全民事行为能力人"⟩,
  ⟨2, (.both (.both (.both (.compare "年龄" .ge 16) (.compare "年龄" .lt 18)) (.fact "以自己的劳动收入为主要生活来源")) (.fact "仅能部分辨认自己行为")), .procedure, "劳动收入例外与辨认能力情形交叉，需认定实际行为能力"⟩
]

-- 第十九条 · rules/books12.rules:29
def art19 : Array Rule := #[
  ⟨1, (.both (.both (.both (.compare "年龄" .ge 8) (.compare "年龄" .lt 18)) (.fact "能辨认自己行为")) (.neg (.fact "依法视为完全民事行为能力人"))), .status, "限制民事行为能力人"⟩,
  ⟨1, (.both (.fact "未成年限制民事行为能力人") (.either (.fact "纯获利益") (.fact "与年龄智力相适应"))), .right, "可独立实施该行为"⟩,
  ⟨1, (.both (.both (.fact "未成年限制民事行为能力人") (.neg (.fact "纯获利益"))) (.neg (.fact "与年龄智力相适应"))), .procedure, "实施民事法律行为由其法定代理人代理或者经其法定代理人同意、追认"⟩
]

-- 第二十条 · rules/books12.rules:32
def art20 : Array Rule := #[
  ⟨1, (.compare "年龄" .lt 8), .status, "无民事行为能力人，由法定代理人代理实施民事法律行为"⟩
]

-- 第二十一条 · rules/books12.rules:33
def art21 : Array Rule := #[
  ⟨1, (.both (.compare "年龄" .ge 18) (.fact "不能辨认自己行为")), .status, "无民事行为能力人，由法定代理人代理实施民事法律行为"⟩,
  ⟨2, (.both (.both (.compare "年龄" .ge 8) (.compare "年龄" .lt 18)) (.fact "不能辨认自己行为")), .status, "无民事行为能力人，由法定代理人代理实施民事法律行为"⟩
]

-- 第二十二条 · rules/books12.rules:35
def art22 : Array Rule := #[
  ⟨1, (.both (.compare "年龄" .ge 18) (.fact "仅能部分辨认自己行为")), .status, "限制民事行为能力人"⟩,
  ⟨1, (.both (.fact "成年限制民事行为能力人") (.either (.fact "纯获利益") (.fact "与智力精神健康状况相适应"))), .right, "可独立实施该行为"⟩,
  ⟨1, (.both (.both (.fact "成年限制民事行为能力人") (.neg (.fact "纯获利益"))) (.neg (.fact "与智力精神健康状况相适应"))), .procedure, "实施民事法律行为由其法定代理人代理或者经其法定代理人同意、追认"⟩
]

-- 第二十三条 · rules/books12.rules:38
def art23 : Array Rule := #[
  ⟨1, (.either (.fact "担任无民事行为能力人监护人") (.fact "担任限制民事行为能力人监护人")), .status, "为被监护人的法定代理人"⟩
]

-- 第二十四条 · rules/books12.rules:39
def art24 : Array Rule := #[
  ⟨1, (.both (.both (.compare "年龄" .ge 18) (.either (.fact "不能辨认自己行为") (.fact "仅能部分辨认自己行为"))) (.either (.fact "利害关系人") (.fact "有关组织"))), .power, "可以向人民法院申请认定该成年人为无民事行为能力人或者限制民事行为能力人"⟩,
  ⟨2, (.both (.both (.fact "被人民法院认定为无民事行为能力人或者限制民事行为能力人") (.fact "经本人、利害关系人或者有关组织申请")) (.fact "恢复状况已评估")), .power, "人民法院可以根据其智力、精神健康恢复的状况，认定该成年人恢复为限制民事行为能力人或者完全民事行为能力人"⟩,
  ⟨3, (.fact "申请能力认定涉及有关组织"), .definition, "本条规定的有关组织包括：居民委员会、村民委员会、学校、医疗机构、妇女联合会、残疾人联合会、依法设立的老年人组织、民政部门等"⟩
]

-- 第二十五条 · rules/books12.rules:42
def art25 : Array Rule := #[
  ⟨1, (.both (.fact "自然人") (.neg (.fact "经常居所与住所不一致"))), .definition, "自然人以户籍登记或者其他有效身份登记记载的居所为住所"⟩,
  ⟨1, (.fact "经常居所与住所不一致"), .definition, "经常居所视为住所"⟩
]

-- 第二十六条 · rules/books12.rules:44
def art26 : Array Rule := #[
  ⟨1, (.fact "为未成年子女的父母"), .duty, "父母对未成年子女负有抚养、教育和保护的义务"⟩,
  ⟨2, (.fact "为父母的成年子女"), .duty, "成年子女对父母负有赡养、扶助和保护的义务"⟩
]

-- 第二十七条 · rules/books12.rules:46
def art27 : Array Rule := #[
  ⟨1, (.both (.fact "父母健在并有监护能力") (.fact "子女未成年")), .status, "父母是未成年子女的监护人"⟩,
  ⟨2, (.both (.fact "未成年人的父母已经死亡或者没有监护能力") (.fact "有监护能力的祖父母或外祖父母")), .priority, "祖父母或外祖父母担任监护人"⟩,
  ⟨2, (.both (.both (.fact "未成年人的父母已经死亡或者没有监护能力") (.neg (.fact "有监护能力的祖父母或外祖父母"))) (.fact "有监护能力的兄姐")), .priority, "兄姐担任监护人"⟩,
  ⟨2, (.both (.both (.both (.both (.fact "未成年人的父母已经死亡或者没有监护能力") (.neg (.fact "有监护能力的祖父母或外祖父母"))) (.neg (.fact "有监护能力的兄姐"))) (.fact "其他个人或组织有能力且愿意")) (.fact "住所地居委会村委会或民政部门同意")), .priority, "该个人或组织担任监护人"⟩
]

-- 第二十八条 · rules/books12.rules:50
def art28 : Array Rule := #[
  ⟨1, (.both (.fact "无民事行为能力或者限制民事行为能力的成年人") (.fact "配偶有监护能力")), .priority, "由配偶担任监护人"⟩,
  ⟨1, (.both (.both (.fact "无民事行为能力或者限制民事行为能力的成年人") (.neg (.fact "配偶有监护能力"))) (.fact "父母或子女有监护能力")), .priority, "由父母或子女担任监护人"⟩,
  ⟨1, (.both (.both (.both (.fact "无民事行为能力或者限制民事行为能力的成年人") (.neg (.fact "配偶有监护能力"))) (.neg (.fact "父母或子女有监护能力"))) (.fact "其他近亲属有监护能力")), .priority, "由该近亲属担任监护人"⟩,
  ⟨1, (.both (.both (.both (.both (.both (.fact "无民事行为能力或者限制民事行为能力的成年人") (.neg (.fact "配偶有监护能力"))) (.neg (.fact "父母或子女有监护能力"))) (.neg (.fact "其他近亲属有监护能力"))) (.fact "其他个人或组织有能力且愿意")) (.fact "住所地居委会村委会或民政部门同意")), .priority, "由该个人或组织担任监护人"⟩
]

-- 第二十九条 · rules/books12.rules:54
def art29 : Array Rule := #[
  ⟨1, (.fact "被监护人的父母担任监护人"), .power, "可以通过遗嘱指定监护人"⟩
]

-- 第三十条 · rules/books12.rules:55
def art30 : Array Rule := #[
  ⟨1, (.fact "依法具有监护资格的人协商"), .power, "可以协议确定监护人"⟩,
  ⟨1, (.fact "协议确定监护人"), .duty, "尊重被监护人的真实意愿"⟩
]

-- 第三十一条 · rules/books12.rules:57
def art31 : Array Rule := #[
  ⟨1, (.fact "对监护人的确定有争议"), .procedure, "由被监护人住所地的居民委员会、村民委员会或者民政部门指定监护人"⟩,
  ⟨1, (.both (.fact "对监护人的确定有争议") (.fact "有关当事人对指定不服")), .power, "可以向人民法院申请指定监护人"⟩,
  ⟨1, (.fact "对监护人的确定有争议"), .power, "有关当事人也可以直接向人民法院申请指定监护人"⟩,
  ⟨2, (.fact "依法指定监护人"), .duty, "居民委员会、村民委员会、民政部门或者人民法院应当尊重被监护人的真实意愿，按照最有利于被监护人的原则在依法具有监护资格的人中指定监护人"⟩,
  ⟨3, (.both (.fact "依据本条第一款规定指定监护人前") (.fact "被监护人的人身权利、财产权利以及其他合法权益处于无人保护状态")), .status, "由被监护人住所地的居民委员会、村民委员会、法律规定的有关组织或者民政部门担任临时监护人"⟩,
  ⟨4, (.fact "监护人被指定后"), .forbid, "不得擅自变更"⟩,
  ⟨4, (.both (.fact "监护人被指定后") (.fact "擅自变更")), .liability, "不免除被指定的监护人的责任"⟩
]

-- 第三十二条 · rules/books12.rules:64
def art32 : Array Rule := #[
  ⟨1, (.fact "没有依法具有监护资格的人"), .status, "监护人由民政部门担任"⟩,
  ⟨1, (.both (.fact "没有依法具有监护资格的人") (.fact "住所地居委会或村委会具备履职条件")), .power, "也可以由具备履行监护职责条件的被监护人住所地的居民委员会、村民委员会担任"⟩
]

-- 第三十三条 · rules/books12.rules:66
def art33 : Array Rule := #[
  ⟨1, (.fact "具有完全民事行为能力的成年人"), .power, "可以与其近亲属、其他愿意担任监护人的个人或者组织事先协商，以书面形式确定自己的监护人"⟩,
  ⟨1, (.both (.fact "已书面确定意定监护人") (.fact "在自己丧失或者部分丧失民事行为能力时")), .duty, "由该监护人履行监护职责"⟩
]

-- 第三十四条 · rules/books12.rules:68
def art34 : Array Rule := #[
  ⟨1, (.fact "担任监护人"), .duty, "监护人的职责是代理被监护人实施民事法律行为，保护被监护人的人身权利、财产权利以及其他合法权益等"⟩,
  ⟨2, (.fact "监护人依法履行监护职责产生的权利"), .right, "受法律保护"⟩,
  ⟨3, (.either (.fact "监护人不履职") (.fact "监护人侵害被监护人合法权益")), .liability, "应当承担法律责任"⟩,
  ⟨4, (.both (.both (.fact "因发生突发事件等紧急情况") (.fact "监护人暂时无法履行监护职责")) (.fact "被监护人的生活处于无人照料状态")), .duty, "被监护人住所地的居民委员会、村民委员会或者民政部门应当为被监护人安排必要的临时生活照料措施"⟩
]

-- 第三十五条 · rules/books12.rules:72
def art35 : Array Rule := #[
  ⟨1, (.fact "担任监护人"), .duty, "监护人应当按照最有利于被监护人的原则履行监护职责"⟩,
  ⟨1, (.both (.fact "监护人拟处分被监护人财产") (.neg (.fact "维护被监护人利益"))), .forbid, "不得处分被监护人的财产"⟩,
  ⟨2, (.both (.fact "未成年人的监护人履行监护职责") (.fact "在作出与被监护人利益有关的决定时")), .duty, "应当根据被监护人的年龄和智力状况，尊重被监护人的真实意愿"⟩,
  ⟨3, (.fact "成年人的监护人履行监护职责"), .duty, "应当最大程度地尊重被监护人的真实意愿，保障并协助被监护人实施与其智力、精神健康状况相适应的民事法律行为"⟩,
  ⟨3, (.both (.fact "成年人的监护人履行监护职责") (.fact "对被监护人有能力独立处理的事务")), .forbid, "监护人不得干涉"⟩
]

-- 第三十六条 · rules/books12.rules:77
def art36 : Array Rule := #[
  ⟨1, (.both (.either (.either (.fact "实施严重损害被监护人身心健康的行为") (.both (.either (.fact "怠于履行监护职责") (.both (.fact "无法履行监护职责") (.fact "拒绝全部或部分委托他人"))) (.fact "致被监护人处于危困状态"))) (.fact "实施严重侵害被监护人合法权益的其他行为")) (.fact "有关个人或组织申请")), .procedure, "撤销其监护人资格，安排必要的临时监护措施，并按照最有利于被监护人的原则依法指定监护人"⟩,
  ⟨2, (.fact "申请撤销监护人资格"), .definition, "本条规定的有关个人、组织包括：其他依法具有监护资格的人，居民委员会、村民委员会、学校、医疗机构、妇女联合会、残疾人联合会、未成年人保护组织、依法设立的老年人组织、民政部门等"⟩,
  ⟨3, (.both (.fact "存在应撤销监护人资格的情形") (.fact "前款规定的个人和民政部门以外的组织未及时向人民法院申请撤销监护人资格")), .duty, "民政部门应当向人民法院申请"⟩
]

-- 第三十七条 · rules/books12.rules:80
def art37 : Array Rule := #[
  ⟨1, (.both (.fact "依法负担被监护人抚养费、赡养费、扶养费的父母、子女、配偶等") (.fact "被人民法院撤销监护人资格后")), .duty, "应当继续履行负担的义务"⟩
]

-- 第三十八条 · rules/books12.rules:81
def art38 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "被监护人的父母或者子女被人民法院撤销监护人资格后") (.neg (.fact "对被监护人实施故意犯罪"))) (.fact "确有悔改表现")) (.fact "经其申请")) (.fact "尊重被监护人真实意愿")), .power, "视情况恢复其监护人资格"⟩,
  ⟨1, (.fact "法院恢复原监护人资格"), .status, "人民法院指定的监护人与被监护人的监护关系同时终止"⟩
]

-- 第三十九条 · rules/books12.rules:83
def art39 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "被监护人取得或者恢复完全民事行为能力") (.fact "监护人丧失监护能力")) (.fact "被监护人或者监护人死亡")) (.fact "人民法院认定监护关系终止的其他情形")), .status, "监护关系终止"⟩,
  ⟨2, (.both (.fact "监护关系终止后") (.fact "被监护人仍然需要监护")), .duty, "应当依法另行确定监护人"⟩
]

-- 第四十条 · rules/books12.rules:85
def art40 : Array Rule := #[
  ⟨1, (.compare "下落不明年数" .ge 2), .power, "利害关系人可以向人民法院申请宣告该自然人为失踪人"⟩
]

-- 第四十一条 · rules/books12.rules:86
def art41 : Array Rule := #[
  ⟨1, (.both (.fact "自然人下落不明") (.neg (.fact "战争期间下落不明"))), .procedure, "自然人下落不明的时间自其失去音讯之日起计算"⟩,
  ⟨1, (.fact "战争期间下落不明"), .procedure, "下落不明的时间自战争结束之日或者有关机关确定的下落不明之日起计算"⟩
]

-- 第四十二条 · rules/books12.rules:88
def art42 : Array Rule := #[
  ⟨1, (.both (.both (.fact "已宣告失踪") (.neg (.fact "代管有争议"))) (.fact "有适格且有能力的代管人")), .status, "失踪人的财产由其配偶、成年子女、父母或者其他愿意担任财产代管人的人代管"⟩,
  ⟨2, (.either (.either (.fact "代管有争议") (.fact "没有适格代管人")) (.fact "适格代管人无代管能力")), .procedure, "由人民法院指定的人代管"⟩
]

-- 第四十三条 · rules/books12.rules:90
def art43 : Array Rule := #[
  ⟨1, (.fact "财产代管人管理失踪人财产"), .duty, "财产代管人应当妥善管理失踪人的财产，维护其财产权益"⟩,
  ⟨2, (.fact "失踪人所欠税款、债务和应付的其他费用"), .duty, "由财产代管人从失踪人的财产中支付"⟩,
  ⟨3, (.both (.either (.fact "代管人故意") (.fact "代管人重大过失")) (.fact "因此造成失踪人财产损失")), .liability, "应当承担赔偿责任"⟩
]

-- 第四十四条 · rules/books12.rules:93
def art44 : Array Rule := #[
  ⟨1, (.either (.either (.fact "代管人不履职") (.fact "侵害失踪人财产权益")) (.fact "丧失代管能力")), .power, "失踪人的利害关系人可以向人民法院申请变更财产代管人"⟩,
  ⟨2, (.fact "财产代管人有正当理由"), .power, "可以向人民法院申请变更财产代管人"⟩,
  ⟨3, (.fact "人民法院变更财产代管人"), .right, "变更后的财产代管人有权请求原财产代管人及时移交有关财产并报告财产代管情况"⟩
]

-- 第四十五条 · rules/books12.rules:96
def art45 : Array Rule := #[
  ⟨1, (.both (.fact "失踪人重新出现") (.fact "经本人或者利害关系人申请")), .duty, "人民法院应当撤销失踪宣告"⟩,
  ⟨2, (.fact "失踪人重新出现"), .right, "有权请求财产代管人及时移交有关财产并报告财产代管情况"⟩
]

-- 第四十六条 · rules/books12.rules:98
def art46 : Array Rule := #[
  ⟨1, (.either (.compare "下落不明年数" .ge 4) (.both (.fact "因意外事件下落不明") (.compare "下落不明年数" .ge 2))), .power, "利害关系人可以向人民法院申请宣告该自然人死亡"⟩,
  ⟨2, (.both (.fact "因意外事件下落不明") (.fact "经有关机关证明该自然人不可能生存")), .exception, "利害关系人可申请宣告死亡，毋须等待二年"⟩
]

-- 第四十七条 · rules/books12.rules:100
def art47 : Array Rule := #[
  ⟨1, (.both (.fact "同一自然人被分别申请宣告死亡与失踪") (.fact "满足宣告死亡的失踪期限或不能生存证明条件")), .duty, "人民法院应当宣告死亡"⟩
]

-- 第四十八条 · rules/books12.rules:101
def art48 : Array Rule := #[
  ⟨1, (.both (.fact "被宣告死亡的人") (.neg (.fact "因意外事件下落不明宣告死亡"))), .status, "人民法院宣告死亡的判决作出之日视为其死亡的日期"⟩,
  ⟨1, (.fact "因意外事件下落不明宣告死亡"), .status, "意外事件发生之日视为其死亡的日期"⟩
]

-- 第四十九条 · rules/books12.rules:103
def art49 : Array Rule := #[
  ⟨1, (.fact "自然人被宣告死亡但是并未死亡"), .valid, "不影响该自然人在被宣告死亡期间实施的民事法律行为的效力"⟩
]

-- 第五十条 · rules/books12.rules:104
def art50 : Array Rule := #[
  ⟨1, (.both (.fact "被宣告死亡的人重新出现") (.fact "经本人或者利害关系人申请")), .duty, "人民法院应当撤销死亡宣告"⟩
]

def block1 : Array (Array Rule) := #[art1, art2, art3, art4, art5, art6, art7, art8, art9, art10, art11, art12, art13, art14, art15, art16, art17, art18, art19, art20, art21, art22, art23, art24, art25, art26, art27, art28, art29, art30, art31, art32, art33, art34, art35, art36, art37, art38, art39, art40, art41, art42, art43, art44, art45, art46, art47, art48, art49, art50]

end CivilCode.Codex
