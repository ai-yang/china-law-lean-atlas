import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第九百五十一条 · rules/contracts_b_tort.rules:365
def art951 : Array Rule := #[
  ⟨1, (.both (.fact "行纪人以己名为委托人贸易") (.fact "委托人付酬")), .definition, "行纪合同"⟩
]

-- 第九百五十二条 · rules/contracts_b_tort.rules:366
def art952 : Array Rule := #[
  ⟨1, (.both (.fact "行纪人为处理事务支出费用") (.neg (.fact "另约费用负担"))), .status, "行纪人负担"⟩
]

-- 第九百五十三条 · rules/contracts_b_tort.rules:367
def art953 : Array Rule := #[
  ⟨1, (.fact "行纪人占有委托物"), .duty, "妥善保管"⟩
]

-- 第九百五十四条 · rules/contracts_b_tort.rules:368
def art954 : Array Rule := #[
  ⟨1, (.both (.fact "交付时委托物有瑕疵或易腐变质") (.fact "委托人同意")), .right, "行纪人可处分该物"⟩,
  ⟨1, (.both (.fact "交付时委托物有瑕疵或易腐变质") (.fact "无法及时联系委托人")), .right, "行纪人可合理处分"⟩
]

-- 第九百五十五条 · rules/contracts_b_tort.rules:370
def art955 : Array Rule := #[
  ⟨1, (.fact "低于指定价卖出或高于指定价买入"), .duty, "应经委托人同意"⟩,
  ⟨1, (.both (.both (.fact "低于指定价卖出或高于指定价买入") (.fact "未获委托人同意")) (.fact "行纪人补足差额")), .valid, "买卖对委托人发生效力"⟩,
  ⟨2, (.both (.fact "高于指定价卖出或低于指定价买入") (.fact "有增加报酬约定")), .right, "可依约增酬"⟩,
  ⟨2, (.both (.fact "高于指定价卖出或低于指定价买入") (.fact "报酬分配依约及第510条仍不能确定")), .status, "所得利益归委托人"⟩,
  ⟨3, (.fact "委托人有特别价格指示"), .forbid, "行纪人违反指示买卖"⟩
]

-- 第九百五十六条 · rules/contracts_b_tort.rules:375
def art956 : Array Rule := #[
  ⟨1, (.both (.fact "商品有市场定价") (.neg (.fact "委托人作相反表示"))), .right, "行纪人可自己作为买受人或出卖人"⟩,
  ⟨2, (.fact "行纪人合法自行买卖有市场定价的委托商品"), .right, "仍可请求报酬"⟩
]

-- 第九百五十七条 · rules/contracts_b_tort.rules:377
def art957 : Array Rule := #[
  ⟨1, (.fact "行纪人依约买入委托物"), .duty, "委托人及时受领"⟩,
  ⟨1, (.both (.fact "行纪人依约买入委托物") (.fact "经催告无正当理由拒绝受领")), .right, "行纪人可依法提存"⟩,
  ⟨2, (.both (.either (.fact "委托物不能卖出") (.fact "委托人撤回出卖")) (.fact "经催告仍不取回或处分")), .right, "行纪人可依法提存"⟩
]

-- 第九百五十八条 · rules/contracts_b_tort.rules:380
def art958 : Array Rule := #[
  ⟨1, (.fact "行纪人与第三人订合同"), .status, "行纪人直接享有合同权利承担义务"⟩,
  ⟨2, (.both (.fact "第三人不履行义务致委托人受损") (.neg (.fact "另约责任分担"))), .liability, "行纪人赔偿"⟩
]

-- 第九百五十九条 · rules/contracts_b_tort.rules:382
def art959 : Array Rule := #[
  ⟨1, (.fact "行纪人全部或部分完成事务"), .duty, "委托人支付相应报酬"⟩,
  ⟨1, (.both (.fact "委托人逾期不付行纪报酬") (.neg (.fact "另有留置约定"))), .right, "行纪人可留置委托物"⟩
]

-- 第九百六十条 · rules/contracts_b_tort.rules:384
def art960 : Array Rule := #[
  ⟨1, (.both (.fact "行纪争议") (.fact "行纪章无规定")), .procedure, "参照委托合同有关规定"⟩
]

-- 第九百六十一条 · rules/contracts_b_tort.rules:385
def art961 : Array Rule := #[
  ⟨1, (.both (.fact "中介人报告订约机会或提供媒介服务") (.fact "委托人支付报酬")), .definition, "中介合同"⟩
]

-- 第九百六十二条 · rules/contracts_b_tort.rules:386
def art962 : Array Rule := #[
  ⟨1, (.fact "中介人提供订约服务"), .duty, "如实向委托人报告订约事项"⟩,
  ⟨2, (.both (.either (.fact "中介故意隐瞒订约重要事实") (.fact "提供虚假情况")) (.fact "损害委托人利益")), .liability, "丧失报酬请求权并承担赔偿责任"⟩
]

-- 第九百六十三条 · rules/contracts_b_tort.rules:388
def art963 : Array Rule := #[
  ⟨1, (.both (.both (.fact "中介促成合同成立") (.fact "有酬金约定")) (.neg (.fact "中介因损害委托人利益丧失报酬请求权"))), .duty, "委托人按约支付报酬"⟩,
  ⟨1, (.both (.both (.fact "中介促成合同成立") (.fact "酬金依约定及第510条仍不能确定")) (.neg (.fact "中介因损害委托人利益丧失报酬请求权"))), .status, "据中介付出的劳务合理定酬"⟩,
  ⟨1, (.fact "中介提供媒介服务促成订约"), .status, "该合同当事人平均负担中介报酬"⟩,
  ⟨2, (.fact "中介促成合同成立"), .status, "中介活动费用由中介人负担"⟩
]

-- 第九百六十四条 · rules/contracts_b_tort.rules:392
def art964 : Array Rule := #[
  ⟨1, (.fact "中介未促成合同成立"), .forbid, "中介人请求支付报酬"⟩,
  ⟨1, (.both (.fact "中介未促成合同成立") (.fact "约定支付中介活动必要支出")), .right, "中介可依约请求必要费用"⟩
]

-- 第九百六十五条 · rules/contracts_b_tort.rules:394
def art965 : Array Rule := #[
  ⟨1, (.both (.fact "委托人接受中介服务") (.fact "利用中介提供的机会或服务绕开中介直接订约")), .duty, "向中介人支付报酬"⟩
]

-- 第九百六十六条 · rules/contracts_b_tort.rules:395
def art966 : Array Rule := #[
  ⟨1, (.both (.fact "中介争议") (.fact "中介章无规定")), .procedure, "参照委托合同规定"⟩
]

-- 第九百六十七条 · rules/contracts_b_tort.rules:396
def art967 : Array Rule := #[
  ⟨1, (.both (.both (.both (.compare "合伙人人数" .ge 2) (.fact "共同事业目的")) (.fact "共享利益")) (.fact "共担风险")), .definition, "合伙合同"⟩
]

-- 第九百六十八条 · rules/contracts_b_tort.rules:397
def art968 : Array Rule := #[
  ⟨1, (.fact "合伙人承诺出资"), .duty, "按约定方式数额期限缴纳"⟩
]

-- 第九百六十九条 · rules/contracts_b_tort.rules:398
def art969 : Array Rule := #[
  ⟨1, (.either (.fact "合伙出资") (.fact "合伙事务依法取得的收益或其他财产")), .status, "属于合伙财产"⟩,
  ⟨2, (.fact "合伙合同尚未终止"), .forbid, "合伙人请求分割合伙财产"⟩
]

-- 第九百七十条 · rules/contracts_b_tort.rules:400
def art970 : Array Rule := #[
  ⟨1, (.both (.fact "合伙事务决策") (.neg (.fact "合伙合同另定表决方式"))), .duty, "须全体合伙人一致同意"⟩,
  ⟨2, (.neg (.fact "依约或全体决定委托执行合伙事务")), .duty, "全体合伙人共同执行合伙事务"⟩,
  ⟨2, (.fact "依约或全体决定委托执行合伙事务"), .right, "可委托一个或数个合伙人执行，其他合伙人不执行但有监督权"⟩,
  ⟨3, (.fact "合伙人分别执行事务"), .right, "执行事务合伙人可对他人执行提出异议"⟩,
  ⟨3, (.both (.fact "合伙人分别执行事务") (.fact "执行事务合伙人已提异议")), .duty, "其他合伙人暂停该项事务执行"⟩
]

-- 第九百七十一条 · rules/contracts_b_tort.rules:405
def art971 : Array Rule := #[
  ⟨1, (.both (.fact "执行合伙事务") (.neg (.fact "约定执行报酬"))), .forbid, "合伙人请求支付执行报酬"⟩
]

-- 第九百七十二条 · rules/contracts_b_tort.rules:406
def art972 : Array Rule := #[
  ⟨1, (.fact "合伙利润亏损分配有明确约定"), .status, "依约分配利润分担亏损"⟩,
  ⟨1, (.fact "合伙利润亏损分配无明确约定"), .procedure, "先由合伙人协商"⟩,
  ⟨1, (.both (.both (.fact "合伙利润亏损分配无明确约定") (.fact "协商不成")) (.fact "可确定实缴出资比例")), .status, "按实缴出资比例分配分担"⟩,
  ⟨1, (.both (.both (.fact "合伙利润亏损分配无明确约定") (.fact "协商不成")) (.neg (.fact "可确定实缴出资比例"))), .status, "平均分配分担"⟩
]

-- 第九百七十三条 · rules/contracts_b_tort.rules:410
def art973 : Array Rule := #[
  ⟨1, (.fact "合伙债务"), .liability, "合伙人承担连带责任"⟩,
  ⟨1, (.fact "合伙人清偿超过本人应负份额"), .right, "可向其他合伙人追偿"⟩
]

-- 第九百七十四条 · rules/contracts_b_tort.rules:412
def art974 : Array Rule := #[
  ⟨1, (.both (.fact "合伙人对外转让全部或部分份额") (.neg (.fact "合伙合同另定转让条件"))), .duty, "须经其他合伙人一致同意"⟩
]

-- 第九百七十五条 · rules/contracts_b_tort.rules:413
def art975 : Array Rule := #[
  ⟨1, (.both (.fact "合伙人债权人拟代位行使合伙权利") (.neg (.fact "属于利益分配请求权"))), .forbid, "债权人代位行使该权利"⟩
]

-- 第九百七十六条 · rules/contracts_b_tort.rules:414
def art976 : Array Rule := #[
  ⟨1, (.fact "合伙期限依约定及第510条仍不能确定"), .status, "视为不定期合伙"⟩,
  ⟨2, (.both (.both (.fact "合伙期满") (.fact "合伙人继续执行")) (.fact "其他合伙人未提异议")), .status, "原合同继续有效并转为不定期"⟩,
  ⟨3, (.fact "不定期合伙"), .power, "合伙人可随时解除，须提前合理期限通知其他合伙人"⟩
]

-- 第九百七十七条 · rules/contracts_b_tort.rules:417
def art977 : Array Rule := #[
  ⟨1, (.both (.both (.either (.either (.fact "合伙人死亡") (.fact "合伙人丧失民事行为能力")) (.fact "合伙人终止")) (.neg (.fact "另约继续合伙"))) (.neg (.fact "合伙性质不宜终止"))), .status, "合伙合同终止"⟩
]

-- 第九百七十八条 · rules/contracts_b_tort.rules:418
def art978 : Array Rule := #[
  ⟨1, (.both (.fact "合伙合同终止") (.fact "支付终止费用清偿债务后有剩余")), .procedure, "按第972条分配剩余合伙财产"⟩
]

-- 第九百七十九条 · rules/contracts_b_tort.rules:419
def art979 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "无法定或约定管理义务") (.fact "为免他人利益受损管理其事务")) (.either (.neg (.fact "违背受益人真实意思")) (.fact "真实意思违法或悖俗"))) (.fact "支出必要费用")), .right, "可请求受益人偿还必要费用"⟩,
  ⟨1, (.both (.both (.both (.fact "无法定或约定管理义务") (.fact "为免他人利益受损管理其事务")) (.either (.neg (.fact "违背受益人真实意思")) (.fact "真实意思违法或悖俗"))) (.fact "管理人因管理受到损失")), .right, "可请求受益人适当补偿"⟩,
  ⟨2, (.both (.fact "管理事务违背受益人真实意思") (.neg (.fact "真实意思违法或悖俗"))), .exception, "管理人不享有第979条第一款的费用偿还和损失补偿请求权"⟩
]

-- 第九百八十条 · rules/contracts_b_tort.rules:422
def art980 : Array Rule := #[
  ⟨1, (.both (.fact "管理不属于第979条有偿还补偿权的情形") (.fact "受益人实际享有管理利益")), .duty, "受益人以实际获益为限偿还必要费用及适当补偿管理人损失"⟩
]

-- 第九百八十一条 · rules/contracts_b_tort.rules:423
def art981 : Array Rule := #[
  ⟨1, (.fact "管理他人事务"), .duty, "采取有利于受益人的方法"⟩,
  ⟨1, (.both (.fact "中断管理对受益人不利") (.neg (.fact "有正当理由"))), .forbid, "中断管理"⟩
]

-- 第九百八十二条 · rules/contracts_b_tort.rules:425
def art982 : Array Rule := #[
  ⟨1, (.both (.fact "管理他人事务") (.fact "能够通知受益人")), .duty, "及时通知"⟩,
  ⟨1, (.both (.fact "管理他人事务") (.fact "无需紧急处理")), .duty, "等待受益人指示"⟩
]

-- 第九百八十三条 · rules/contracts_b_tort.rules:427
def art983 : Array Rule := #[
  ⟨1, (.fact "管理事务结束"), .duty, "管理人报告管理情况"⟩,
  ⟨1, (.fact "因管理事务取得财产"), .duty, "及时转交受益人"⟩
]

-- 第九百八十四条 · rules/contracts_b_tort.rules:429
def art984 : Array Rule := #[
  ⟨1, (.both (.fact "受益人事后追认管理") (.neg (.fact "管理人另有意思表示"))), .procedure, "自管理开始适用委托合同有关规定"⟩
]

-- 第九百八十五条 · rules/contracts_b_tort.rules:430
def art985 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "无法律根据得利致他人受损") (.neg (.fact "履行道德义务给付"))) (.neg (.fact "提前清偿到期前债务"))) (.neg (.fact "明知无给付义务而清偿"))) (.neg (.both (.fact "得利人不知且不应知无依据") (.fact "利益已不存在")))), .right, "受损人可请求返还所获利益"⟩,
  ⟨1, (.fact "履行道德义务给付"), .exception, "受损人不得依不当得利规则请求返还该项给付"⟩,
  ⟨1, (.fact "提前清偿到期前债务"), .exception, "受损人不得依不当得利规则请求返还该项给付"⟩,
  ⟨1, (.fact "明知无给付义务而清偿"), .exception, "受损人不得依不当得利规则请求返还该项给付"⟩
]

-- 第九百八十六条 · rules/contracts_b_tort.rules:434
def art986 : Array Rule := #[
  ⟨1, (.both (.fact "得利人不知且不应知无依据") (.fact "利益已不存在")), .exception, "得利人不负返还该利益的义务"⟩
]

-- 第九百八十七条 · rules/contracts_b_tort.rules:435
def art987 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "无法律根据得利致他人受损") (.fact "得利人知道或应知无依据")) (.neg (.fact "履行道德义务给付"))) (.neg (.fact "提前清偿到期前债务"))) (.neg (.fact "明知无给付义务而清偿"))), .right, "受损人可请求返还利益并依法赔偿损失"⟩
]

-- 第九百八十八条 · rules/contracts_b_tort.rules:436
def art988 : Array Rule := #[
  ⟨1, (.fact "得利人已将不当利益无偿转让第三人"), .right, "受损人可要求第三人于相应范围返还"⟩
]

-- 第九百八十九条 · rules/contracts_b_tort.rules:437
def art989 : Array Rule := #[
  ⟨1, (.fact "因人格权享有和保护发生民事关系"), .status, "适用人格权编"⟩
]

-- 第九百九十条 · rules/contracts_b_tort.rules:438
def art990 : Array Rule := #[
  ⟨1, (.fact "生命身体健康姓名名称肖像名誉荣誉隐私等人格利益上的权利"), .definition, "属于人格权"⟩,
  ⟨2, (.fact "自然人享有基于人身自由和人格尊严产生的其他人格利益"), .right, "自然人享有该人格权益"⟩
]

-- 第九百九十一条 · rules/contracts_b_tort.rules:440
def art991 : Array Rule := #[
  ⟨1, (.fact "民事主体享有人格权"), .forbid, "任何组织或个人侵害其人格权"⟩
]

-- 第九百九十二条 · rules/contracts_b_tort.rules:441
def art992 : Array Rule := #[
  ⟨1, (.fact "标的是人格权本身"), .forbid, "放弃、转让或继承人格权"⟩
]

-- 第九百九十三条 · rules/contracts_b_tort.rules:442
def art993 : Array Rule := #[
  ⟨1, (.both (.both (.fact "本人姓名、名称、肖像等拟许可使用") (.neg (.fact "法律禁止许可"))) (.neg (.fact "性质上不得许可"))), .right, "民事主体可以许可他人使用"⟩
]

-- 第九百九十四条 · rules/contracts_b_tort.rules:443
def art994 : Array Rule := #[
  ⟨1, (.both (.fact "死者姓名肖像名誉荣誉隐私遗体等受侵害") (.fact "请求人为配偶子女或父母")), .right, "请求行为人依法承担民事责任"⟩,
  ⟨1, (.both (.both (.fact "死者姓名肖像名誉荣誉隐私遗体等受侵害") (.fact "死者无配偶无子女且父母均已死亡")) (.fact "请求人为其他近亲属")), .right, "请求行为人依法承担民事责任"⟩
]

-- 第九百九十五条 · rules/contracts_b_tort.rules:445
def art995 : Array Rule := #[
  ⟨1, (.fact "人格权受到侵害"), .right, "受害人可依民法典及其他法律请求行为人承担民事责任"⟩,
  ⟨1, (.fact "人格权受害人请求停止侵害、排除妨碍、消除危险、消除影响、恢复名誉或赔礼道歉"), .exception, "该项请求不适用诉讼时效"⟩
]

-- 第九百九十六条 · rules/contracts_b_tort.rules:447
def art996 : Array Rule := #[
  ⟨1, (.both (.both (.fact "违约损害对方人格权") (.fact "造成严重精神损害")) (.fact "受害方选择违约责任")), .right, "可同时请求精神损害赔偿"⟩
]

-- 第九百九十七条 · rules/contracts_b_tort.rules:448
def art997 : Array Rule := #[
  ⟨1, (.both (.fact "有证据证明人格权侵害正在或即将违法实施") (.fact "不及时制止将使权益遭难以弥补的损害")), .right, "可向法院申请责令停止有关行为"⟩
]

-- 第九百九十八条 · rules/contracts_b_tort.rules:449
def art998 : Array Rule := #[
  ⟨1, (.both (.fact "认定人格权侵权责任") (.neg (.fact "所涉权利为生命身体健康权"))), .duty, "考量双方职业、影响范围、过错、行为目的方式和后果等"⟩
]

-- 第九百九十九条 · rules/contracts_b_tort.rules:450
def art999 : Array Rule := #[
  ⟨1, (.both (.fact "为公共利益实施新闻报道舆论监督等") (.fact "使用合理")), .right, "可合理使用姓名名称肖像个人信息等"⟩,
  ⟨1, (.fact "新闻报道舆论监督等使用不合理而侵害人格权"), .liability, "依法承担民事责任"⟩
]

-- 第一千条 · rules/contracts_b_tort.rules:452
def art1000 : Array Rule := #[
  ⟨1, (.fact "因人格权受侵承担消除影响、恢复名誉或赔礼道歉等责任"), .duty, "方式和范围应与侵害具体方式及影响范围相当"⟩,
  ⟨2, (.fact "行为人拒绝承担消除影响恢复名誉赔礼道歉等责任"), .power, "法院可发布公告或公布生效裁判等执行，行为人负担费用"⟩
]

def block951 : Array (Array Rule) := #[art951, art952, art953, art954, art955, art956, art957, art958, art959, art960, art961, art962, art963, art964, art965, art966, art967, art968, art969, art970, art971, art972, art973, art974, art975, art976, art977, art978, art979, art980, art981, art982, art983, art984, art985, art986, art987, art988, art989, art990, art991, art992, art993, art994, art995, art996, art997, art998, art999, art1000]

end CivilCode.Codex
