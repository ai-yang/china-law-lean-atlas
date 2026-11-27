import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第二百零一条 · rules/books12.rules:417
def art201 : Array Rule := #[
  ⟨1, (.fact "按照年、月、日计算期间"), .procedure, "开始的当日不计入，自下一日开始计算"⟩,
  ⟨2, (.fact "按照小时计算期间"), .procedure, "自法律规定或者当事人约定的时间开始计算"⟩
]

-- 第二百零二条 · rules/books12.rules:419
def art202 : Array Rule := #[
  ⟨1, (.both (.fact "按照年、月计算期间") (.neg (.fact "没有对应日"))), .procedure, "到期月的对应日为期间的最后一日"⟩,
  ⟨1, (.both (.fact "按照年、月计算期间") (.fact "没有对应日")), .procedure, "月末日为期间的最后一日"⟩
]

-- 第二百零三条 · rules/books12.rules:421
def art203 : Array Rule := #[
  ⟨1, (.fact "期间的最后一日是法定休假日"), .procedure, "以法定休假日结束的次日为期间的最后一日"⟩,
  ⟨2, (.both (.fact "计算最后一日截止时间") (.neg (.fact "有业务时间"))), .procedure, "期间的最后一日的截止时间为二十四时"⟩,
  ⟨2, (.fact "有业务时间"), .procedure, "停止业务活动的时间为截止时间"⟩
]

-- 第二百零四条 · rules/books12.rules:424
def art204 : Array Rule := #[
  ⟨1, (.both (.both (.fact "计算期间") (.neg (.fact "法律另有规定"))) (.neg (.fact "当事人另有约定"))), .procedure, "期间的计算方法依照本法的规定"⟩,
  ⟨1, (.both (.fact "计算期间") (.either (.fact "法律另有规定") (.fact "当事人另有约定"))), .priority, "适用特别规定或约定的计算方法"⟩
]

-- 第二百零五条 · rules/books12.rules:426
def art205 : Array Rule := #[
  ⟨1, (.fact "因物的归属或利用产生民事关系"), .status, "适用物权编"⟩
]

-- 第二百零六条 · rules/books12.rules:427
def art206 : Array Rule := #[
  ⟨1, .always, .principle, "国家坚持和完善公有制为主体、多种所有制经济共同发展，按劳分配为主体、多种分配方式并存，社会主义市场经济体制等社会主义基本经济制度"⟩,
  ⟨2, .always, .principle, "国家巩固和发展公有制经济，鼓励、支持和引导非公有制经济的发展"⟩,
  ⟨3, .always, .principle, "国家实行社会主义市场经济，保障一切市场主体的平等法律地位和发展权利"⟩
]

-- 第二百零七条 · rules/books12.rules:430
def art207 : Array Rule := #[
  ⟨1, (.fact "享有物权"), .right, "国家、集体、私人的物权和其他权利人的物权受法律平等保护"⟩,
  ⟨1, (.fact "享有物权"), .forbid, "任何组织或者个人不得侵犯"⟩
]

-- 第二百零八条 · rules/books12.rules:432
def art208 : Array Rule := #[
  ⟨1, (.fact "不动产物权的设立、变更、转让和消灭"), .duty, "应当依照法律规定登记"⟩,
  ⟨1, (.fact "动产物权的设立和转让"), .duty, "应当依照法律规定交付"⟩
]

-- 第二百零九条 · rules/books12.rules:434
def art209 : Array Rule := #[
  ⟨1, (.both (.both (.fact "不动产物权的设立、变更、转让和消灭") (.fact "经依法登记")) (.neg (.fact "法律另有规定"))), .valid, "发生效力"⟩,
  ⟨1, (.both (.both (.fact "不动产物权的设立、变更、转让和消灭") (.fact "未经登记")) (.neg (.fact "法律另有规定"))), .status, "不发生效力"⟩,
  ⟨2, (.fact "依法属于国家所有的自然资源"), .exception, "所有权可以不登记"⟩
]

-- 第二百一十条 · rules/books12.rules:437
def art210 : Array Rule := #[
  ⟨1, (.fact "不动产登记"), .procedure, "由不动产所在地的登记机构办理"⟩,
  ⟨2, (.fact "不动产登记"), .procedure, "国家对不动产实行统一登记制度，统一登记的范围、登记机构和登记办法，由法律、行政法规规定"⟩
]

-- 第二百一十一条 · rules/books12.rules:439
def art211 : Array Rule := #[
  ⟨1, (.fact "当事人申请登记"), .duty, "应当根据不同登记事项提供权属证明和不动产界址、面积等必要材料"⟩
]

-- 第二百一十二条 · rules/books12.rules:440
def art212 : Array Rule := #[
  ⟨1, (.fact "不动产登记机构办理登记"), .duty, "查验申请人提供的权属证明和其他必要材料"⟩,
  ⟨1, (.fact "不动产登记机构办理登记"), .duty, "就有关登记事项询问申请人"⟩,
  ⟨1, (.fact "不动产登记机构办理登记"), .duty, "如实、及时登记有关事项"⟩,
  ⟨1, (.fact "不动产登记机构办理登记"), .duty, "法律、行政法规规定的其他职责"⟩,
  ⟨2, (.fact "申请登记的不动产的有关情况需要进一步证明"), .power, "登记机构可以要求申请人补充材料"⟩,
  ⟨2, (.both (.fact "申请登记的不动产的有关情况需要进一步证明") (.fact "需要实地查看")), .power, "必要时可以实地查看"⟩
]

-- 第二百一十三条 · rules/books12.rules:446
def art213 : Array Rule := #[
  ⟨1, (.fact "不动产登记机构办理登记"), .forbid, "要求对不动产进行评估"⟩,
  ⟨1, (.fact "不动产登记机构办理登记"), .forbid, "以年检等名义进行重复登记"⟩,
  ⟨1, (.fact "不动产登记机构办理登记"), .forbid, "超出登记职责范围的其他行为"⟩
]

-- 第二百一十四条 · rules/books12.rules:449
def art214 : Array Rule := #[
  ⟨1, (.both (.both (.fact "不动产物权的设立、变更、转让和消灭") (.fact "依照法律规定应当登记")) (.fact "已记载于不动产登记簿")), .valid, "自记载于不动产登记簿时发生效力"⟩
]

-- 第二百一十五条 · rules/books12.rules:450
def art215 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "当事人之间订立有关设立、变更、转让和消灭不动产物权的合同") (.fact "合同成立")) (.neg (.fact "法律另有规定"))) (.neg (.fact "当事人另有约定"))), .valid, "自合同成立时生效"⟩,
  ⟨1, (.both (.fact "当事人之间订立有关设立、变更、转让和消灭不动产物权的合同") (.fact "未办理物权登记")), .status, "不影响合同效力"⟩
]

-- 第二百一十六条 · rules/books12.rules:452
def art216 : Array Rule := #[
  ⟨1, (.fact "确认不动产物权归属或内容"), .procedure, "不动产登记簿是物权归属和内容的根据"⟩,
  ⟨2, (.fact "管理不动产登记簿"), .duty, "不动产登记簿由登记机构管理"⟩
]

-- 第二百一十七条 · rules/books12.rules:454
def art217 : Array Rule := #[
  ⟨1, (.fact "持有不动产权属证书"), .status, "不动产权属证书是权利人享有该不动产物权的证明"⟩,
  ⟨1, (.fact "不动产权属证书记载的事项"), .duty, "应当与不动产登记簿一致"⟩,
  ⟨1, (.both (.fact "记载不一致") (.neg (.fact "有证据证明登记簿确有错误"))), .priority, "以不动产登记簿为准"⟩
]

-- 第二百一十八条 · rules/books12.rules:457
def art218 : Array Rule := #[
  ⟨1, (.either (.fact "不动产权利人") (.fact "不动产利害关系人")), .right, "权利人、利害关系人可以申请查询、复制不动产登记资料"⟩,
  ⟨1, (.fact "不动产权利人或利害关系人申请查询复制"), .duty, "登记机构应当提供"⟩
]

-- 第二百一十九条 · rules/books12.rules:459
def art219 : Array Rule := #[
  ⟨1, (.fact "利害关系人取得不动产登记资料"), .forbid, "利害关系人不得公开、非法使用权利人的不动产登记资料"⟩
]

-- 第二百二十条 · rules/books12.rules:460
def art220 : Array Rule := #[
  ⟨1, (.fact "权利人、利害关系人认为不动产登记簿记载的事项错误"), .power, "可以申请更正登记"⟩,
  ⟨1, (.both (.fact "已申请更正登记") (.either (.fact "登记簿记载的权利人书面同意更正") (.fact "有证据证明登记确有错误"))), .duty, "登记机构应当予以更正"⟩,
  ⟨2, (.fact "不动产登记簿记载的权利人不同意更正"), .right, "利害关系人可以申请异议登记"⟩,
  ⟨2, (.both (.fact "登记机构予以异议登记") (.fact "申请人自异议登记之日起十五日内不提起诉讼")), .status, "异议登记失效"⟩,
  ⟨2, (.both (.fact "异议登记不当") (.fact "造成权利人损害")), .right, "权利人可以向申请人请求损害赔偿"⟩
]

-- 第二百二十一条 · rules/books12.rules:465
def art221 : Array Rule := #[
  ⟨1, (.both (.both (.fact "当事人签订买卖房屋的协议或者签订其他不动产物权的协议") (.fact "为保障将来实现物权")) (.fact "当事人约定预告登记")), .power, "按照约定可以向登记机构申请预告登记"⟩,
  ⟨1, (.both (.both (.fact "预告登记后") (.fact "未经预告登记的权利人同意")) (.fact "处分该不动产")), .status, "不发生物权效力"⟩,
  ⟨2, (.both (.fact "预告登记后") (.either (.fact "债权消灭") (.fact "能够进行不动产登记起九十日内未申请登记"))), .status, "预告登记失效"⟩
]

-- 第二百二十二条 · rules/books12.rules:468
def art222 : Array Rule := #[
  ⟨1, (.both (.fact "当事人提供虚假材料申请登记") (.fact "造成他人损害")), .liability, "应当承担赔偿责任"⟩,
  ⟨2, (.both (.fact "因登记错误") (.fact "造成他人损害")), .liability, "登记机构应当承担赔偿责任"⟩,
  ⟨2, (.fact "登记机构赔偿后"), .right, "可以向造成登记错误的人追偿"⟩
]

-- 第二百二十三条 · rules/books12.rules:471
def art223 : Array Rule := #[
  ⟨1, (.fact "收不动产登记费"), .duty, "不动产登记费按件收取"⟩,
  ⟨1, (.fact "收不动产登记费"), .forbid, "不得按照不动产的面积、体积或者价款的比例收取"⟩
]

-- 第二百二十四条 · rules/books12.rules:473
def art224 : Array Rule := #[
  ⟨1, (.both (.both (.fact "动产物权的设立和转让") (.fact "已交付")) (.neg (.fact "法律另有规定"))), .valid, "自交付时发生效力"⟩
]

-- 第二百二十五条 · rules/books12.rules:474
def art225 : Array Rule := #[
  ⟨1, (.both (.both (.fact "船舶、航空器和机动车等的物权的设立、变更、转让和消灭") (.fact "未经登记")) (.fact "第三人善意")), .forbid, "不得对抗善意第三人"⟩
]

-- 第二百二十六条 · rules/books12.rules:475
def art226 : Array Rule := #[
  ⟨1, (.both (.both (.fact "动产物权设立和转让前") (.fact "权利人已经占有该动产")) (.fact "民事法律行为生效")), .valid, "物权自民事法律行为生效时发生效力"⟩
]

-- 第二百二十七条 · rules/books12.rules:476
def art227 : Array Rule := #[
  ⟨1, (.both (.fact "动产物权设立和转让前") (.fact "第三人占有该动产")), .power, "负有交付义务的人可以通过转让请求第三人返还原物的权利代替交付"⟩
]

-- 第二百二十八条 · rules/books12.rules:477
def art228 : Array Rule := #[
  ⟨1, (.both (.both (.fact "动产物权转让时") (.fact "当事人又约定由出让人继续占有该动产")) (.fact "约定生效")), .valid, "物权自该约定生效时发生效力"⟩
]

-- 第二百二十九条 · rules/books12.rules:478
def art229 : Array Rule := #[
  ⟨1, (.both (.both (.fact "因人民法院、仲裁机构的法律文书或者人民政府的征收决定等") (.fact "导致物权设立、变更、转让或者消灭")) (.fact "相应法律文书或征收决定已生效")), .valid, "自法律文书或者征收决定等生效时发生效力"⟩
]

-- 第二百三十条 · rules/books12.rules:479
def art230 : Array Rule := #[
  ⟨1, (.both (.fact "因继承取得物权") (.fact "继承开始")), .valid, "自继承开始时发生效力"⟩
]

-- 第二百三十一条 · rules/books12.rules:480
def art231 : Array Rule := #[
  ⟨1, (.both (.fact "因合法建造、拆除房屋等事实行为设立或者消灭物权") (.fact "事实行为成就")), .valid, "自事实行为成就时发生效力"⟩
]

-- 第二百三十二条 · rules/books12.rules:481
def art232 : Array Rule := #[
  ⟨1, (.both (.both (.fact "处分依照本节规定享有的不动产物权") (.fact "依照法律规定需要办理登记")) (.fact "未经登记")), .status, "不发生物权效力"⟩
]

-- 第二百三十三条 · rules/books12.rules:482
def art233 : Array Rule := #[
  ⟨1, (.fact "物权受到侵害"), .power, "权利人可以通过和解、调解、仲裁、诉讼等途径解决"⟩
]

-- 第二百三十四条 · rules/books12.rules:483
def art234 : Array Rule := #[
  ⟨1, (.fact "因物权的归属、内容发生争议"), .right, "利害关系人可以请求确认权利"⟩
]

-- 第二百三十五条 · rules/books12.rules:484
def art235 : Array Rule := #[
  ⟨1, (.fact "无权占有不动产或者动产"), .right, "权利人可以请求返还原物"⟩
]

-- 第二百三十六条 · rules/books12.rules:485
def art236 : Array Rule := #[
  ⟨1, (.either (.fact "妨害物权") (.fact "可能妨害物权")), .right, "权利人可以请求排除妨害或者消除危险"⟩
]

-- 第二百三十七条 · rules/books12.rules:486
def art237 : Array Rule := #[
  ⟨1, (.fact "造成不动产或者动产毁损"), .right, "权利人可以依法请求修理、重作、更换或者恢复原状"⟩
]

-- 第二百三十八条 · rules/books12.rules:487
def art238 : Array Rule := #[
  ⟨1, (.both (.fact "侵害物权") (.fact "造成权利人损害")), .right, "权利人可以依法请求损害赔偿，也可以依法请求承担其他民事责任"⟩
]

-- 第二百三十九条 · rules/books12.rules:488
def art239 : Array Rule := #[
  ⟨1, (.fact "物权受到侵害"), .power, "保护方式可单独适用或根据侵害情形合并适用"⟩
]

-- 第二百四十条 · rules/books12.rules:489
def art240 : Array Rule := #[
  ⟨1, (.fact "所有权人对自己的不动产或者动产"), .right, "依法享有占有、使用、收益和处分的权利"⟩
]

-- 第二百四十一条 · rules/books12.rules:490
def art241 : Array Rule := #[
  ⟨1, (.fact "所有权人"), .right, "所有权人有权在自己的不动产或者动产上设立用益物权和担保物权"⟩,
  ⟨1, (.fact "用益物权人、担保物权人行使权利"), .forbid, "不得损害所有权人的权益"⟩
]

-- 第二百四十二条 · rules/books12.rules:492
def art242 : Array Rule := #[
  ⟨1, (.fact "法律规定专属于国家所有的不动产和动产"), .forbid, "任何组织或者个人不能取得所有权"⟩
]

-- 第二百四十三条 · rules/books12.rules:493
def art243 : Array Rule := #[
  ⟨1, (.both (.fact "为了公共利益的需要") (.fact "符合法定征收权限和程序")), .power, "可征收集体土地及组织个人房屋等不动产"⟩,
  ⟨2, (.fact "征收集体所有的土地"), .duty, "应当依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并安排被征地农民的社会保障费用，保障被征地农民的生活，维护被征地农民的合法权益"⟩,
  ⟨3, (.fact "征收组织、个人的房屋以及其他不动产"), .duty, "应当依法给予征收补偿，维护被征收人的合法权益"⟩,
  ⟨3, (.fact "征收个人住宅"), .duty, "还应当保障被征收人的居住条件"⟩,
  ⟨4, (.fact "管理或经手征收补偿费等费用"), .forbid, "任何组织或者个人不得贪污、挪用、私分、截留、拖欠征收补偿费等费用"⟩
]

-- 第二百四十四条 · rules/books12.rules:498
def art244 : Array Rule := #[
  ⟨1, (.fact "管理耕地与建设用地"), .duty, "国家对耕地实行特殊保护，严格限制农用地转为建设用地，控制建设用地总量"⟩,
  ⟨1, (.fact "征收集体土地"), .forbid, "不得违反法律规定的权限和程序征收集体所有的土地"⟩
]

-- 第二百四十五条 · rules/books12.rules:500
def art245 : Array Rule := #[
  ⟨1, (.both (.fact "因抢险救灾、疫情防控等紧急需要") (.fact "符合法定征用权限和程序")), .power, "可征用组织或个人的不动产、动产"⟩,
  ⟨1, (.fact "被征用的不动产或者动产使用后"), .duty, "应当返还被征用人"⟩,
  ⟨1, (.fact "组织、个人的不动产或者动产被征用或者征用后毁损、灭失"), .duty, "应当给予补偿"⟩
]

-- 第二百四十六条 · rules/books12.rules:503
def art246 : Array Rule := #[
  ⟨1, (.fact "法律规定属于国家所有的财产"), .status, "属于国家所有即全民所有"⟩,
  ⟨2, (.both (.fact "国有财产") (.neg (.fact "法律另有规定"))), .power, "国有财产由国务院代表国家行使所有权"⟩,
  ⟨2, (.both (.fact "国有财产") (.fact "法律另有规定")), .priority, "依照其规定"⟩
]

-- 第二百四十七条 · rules/books12.rules:506
def art247 : Array Rule := #[
  ⟨1, (.either (.either (.fact "矿藏") (.fact "水流")) (.fact "海域")), .status, "国家所有"⟩
]

-- 第二百四十八条 · rules/books12.rules:507
def art248 : Array Rule := #[
  ⟨1, (.fact "无居民海岛"), .status, "无居民海岛属于国家所有"⟩,
  ⟨1, (.fact "无居民海岛"), .power, "国务院代表国家行使无居民海岛所有权"⟩
]

-- 第二百四十九条 · rules/books12.rules:509
def art249 : Array Rule := #[
  ⟨1, (.either (.fact "城市的土地") (.fact "法律规定属于国家所有的农村和城市郊区的土地")), .status, "属于国家所有"⟩
]

-- 第二百五十条 · rules/books12.rules:510
def art250 : Array Rule := #[
  ⟨1, (.both (.fact "森林、山岭、草原、荒地、滩涂等自然资源") (.neg (.fact "法律规定集体所有"))), .status, "属于国家所有"⟩
]

def block201 : Array (Array Rule) := #[art201, art202, art203, art204, art205, art206, art207, art208, art209, art210, art211, art212, art213, art214, art215, art216, art217, art218, art219, art220, art221, art222, art223, art224, art225, art226, art227, art228, art229, art230, art231, art232, art233, art234, art235, art236, art237, art238, art239, art240, art241, art242, art243, art244, art245, art246, art247, art248, art249, art250]

end CivilCode.Codex
