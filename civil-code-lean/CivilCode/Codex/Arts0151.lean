import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一百五十一条 · rules/books12.rules:298
def art151 : Array Rule := #[
  ⟨1, (.both (.fact "一方利用对方处于危困状态、缺乏判断能力等情形") (.fact "致使民事法律行为成立时显失公平")), .right, "受损害方有权请求人民法院或者仲裁机构予以撤销"⟩
]

-- 第一百五十二条 · rules/books12.rules:299
def art152 : Array Rule := #[
  ⟨1, (.either (.either (.either (.both (.both (.neg (.fact "重大误解")) (.neg (.fact "受胁迫"))) (.fact "知道或应知撤销事由起一年内未行权")) (.both (.fact "重大误解") (.fact "知道或应知撤销事由起九十日内未行权"))) (.both (.fact "受胁迫") (.fact "胁迫终止起一年内未行权"))) (.both (.fact "已经知道撤销事由") (.either (.fact "明确表示放弃撤销权") (.fact "以行为表明放弃撤销权")))), .status, "撤销权消灭"⟩,
  ⟨2, (.fact "当事人自民事法律行为发生之日起五年内没有行使撤销权"), .status, "撤销权消灭"⟩
]

-- 第一百五十三条 · rules/books12.rules:301
def art153 : Array Rule := #[
  ⟨1, (.both (.fact "违反法律或行政法规强制性规定") (.fact "该强制性规定导致行为无效")), .invalid, "民事法律行为无效"⟩,
  ⟨2, (.fact "违背公序良俗"), .invalid, "民事法律行为无效"⟩
]

-- 第一百五十四条 · rules/books12.rules:303
def art154 : Array Rule := #[
  ⟨1, (.both (.fact "行为人与相对人恶意串通") (.fact "损害他人合法权益")), .invalid, "民事法律行为无效"⟩
]

-- 第一百五十五条 · rules/books12.rules:304
def art155 : Array Rule := #[
  ⟨1, (.either (.fact "民事法律行为无效") (.fact "民事法律行为被撤销")), .invalid, "自始没有法律约束力"⟩
]

-- 第一百五十六条 · rules/books12.rules:305
def art156 : Array Rule := #[
  ⟨1, (.both (.fact "民事法律行为部分无效") (.fact "不影响其他部分效力")), .valid, "其他部分仍然有效"⟩
]

-- 第一百五十七条 · rules/books12.rules:306
def art157 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "民事法律行为无效、被撤销或者确定不发生效力后") (.fact "因该行为取得财产")) (.neg (.fact "不能返还或者没有必要返还"))) (.neg (.fact "法律另有规定"))), .duty, "应当予以返还"⟩,
  ⟨1, (.both (.both (.both (.fact "民事法律行为无效、被撤销或者确定不发生效力后") (.fact "因该行为取得财产")) (.fact "不能返还或者没有必要返还")) (.neg (.fact "法律另有规定"))), .duty, "应当折价补偿"⟩,
  ⟨1, (.both (.both (.both (.fact "民事法律行为无效、被撤销或者确定不发生效力后") (.fact "因过错致对方损失")) (.neg (.fact "各方都有过错"))) (.neg (.fact "法律另有规定"))), .liability, "有过错的一方应当赔偿对方由此所受到的损失"⟩,
  ⟨1, (.both (.both (.fact "民事法律行为无效、被撤销或者确定不发生效力后") (.fact "各方都有过错")) (.neg (.fact "法律另有规定"))), .liability, "应当各自承担相应的责任"⟩,
  ⟨1, (.both (.fact "民事法律行为无效、被撤销或者确定不发生效力后") (.fact "法律另有规定")), .priority, "依照其规定"⟩
]

-- 第一百五十八条 · rules/books12.rules:311
def art158 : Array Rule := #[
  ⟨1, (.both (.fact "民事法律行为") (.neg (.fact "性质禁止附条件"))), .power, "民事法律行为可以附条件"⟩,
  ⟨1, (.both (.both (.fact "附生效条件的民事法律行为") (.fact "条件成就")) (.neg (.fact "性质禁止附条件"))), .valid, "自条件成就时生效"⟩,
  ⟨1, (.both (.both (.fact "附解除条件的民事法律行为") (.fact "条件成就")) (.neg (.fact "性质禁止附条件"))), .status, "自条件成就时失效"⟩
]

-- 第一百五十九条 · rules/books12.rules:314
def art159 : Array Rule := #[
  ⟨1, (.both (.fact "附条件的民事法律行为") (.fact "当事人为自己的利益不正当地阻止条件成就")), .status, "视为条件已经成就"⟩,
  ⟨1, (.both (.fact "附条件的民事法律行为") (.fact "当事人为自己利益不正当促成条件成就")), .status, "视为条件不成就"⟩
]

-- 第一百六十条 · rules/books12.rules:316
def art160 : Array Rule := #[
  ⟨1, (.both (.fact "民事法律行为") (.neg (.fact "性质禁止附期限"))), .power, "民事法律行为可以附期限"⟩,
  ⟨1, (.both (.both (.fact "附生效期限的民事法律行为") (.fact "期限届至")) (.neg (.fact "性质禁止附期限"))), .valid, "自期限届至时生效"⟩,
  ⟨1, (.both (.both (.fact "附终止期限的民事法律行为") (.fact "期限届满")) (.neg (.fact "性质禁止附期限"))), .status, "自期限届满时失效"⟩
]

-- 第一百六十一条 · rules/books12.rules:319
def art161 : Array Rule := #[
  ⟨1, (.both (.fact "民事主体实施法律行为") (.neg (.fact "应由本人亲自实施"))), .power, "民事主体可以通过代理人实施民事法律行为"⟩,
  ⟨2, (.either (.either (.fact "法律规定本人实施") (.fact "当事人约定本人实施")) (.fact "行为性质要求本人实施")), .forbid, "不得代理"⟩
]

-- 第一百六十二条 · rules/books12.rules:321
def art162 : Array Rule := #[
  ⟨1, (.both (.fact "代理人在代理权限内") (.fact "以被代理人名义实施的民事法律行为")), .valid, "对被代理人发生效力"⟩
]

-- 第一百六十三条 · rules/books12.rules:322
def art163 : Array Rule := #[
  ⟨1, (.fact "代理"), .definition, "代理包括委托代理和法定代理"⟩,
  ⟨2, (.fact "委托代理人"), .power, "委托代理人按照被代理人的委托行使代理权"⟩,
  ⟨2, (.fact "法定代理人"), .power, "法定代理人依照法律的规定行使代理权"⟩
]

-- 第一百六十四条 · rules/books12.rules:325
def art164 : Array Rule := #[
  ⟨1, (.both (.fact "代理人不履行或者不完全履行职责") (.fact "造成被代理人损害")), .liability, "应当承担民事责任"⟩,
  ⟨2, (.both (.fact "代理人和相对人恶意串通") (.fact "损害被代理人合法权益")), .liability, "代理人和相对人应当承担连带责任"⟩
]

-- 第一百六十五条 · rules/books12.rules:327
def art165 : Array Rule := #[
  ⟨1, (.fact "委托代理授权采用书面形式"), .duty, "授权委托书应当载明代理人的姓名或者名称、代理事项、权限和期限，并由被代理人签名或者盖章"⟩
]

-- 第一百六十六条 · rules/books12.rules:328
def art166 : Array Rule := #[
  ⟨1, (.both (.fact "数人为同一代理事项的代理人") (.neg (.fact "当事人另有约定"))), .duty, "应当共同行使代理权"⟩
]

-- 第一百六十七条 · rules/books12.rules:329
def art167 : Array Rule := #[
  ⟨1, (.either (.fact "代理人知道或者应当知道代理事项违法仍然实施代理行为") (.fact "被代理人知或应知代理行为违法仍未反对")), .liability, "被代理人和代理人应当承担连带责任"⟩
]

-- 第一百六十八条 · rules/books12.rules:330
def art168 : Array Rule := #[
  ⟨1, (.both (.both (.fact "代理人欲以被代理人名义同自己交易") (.neg (.fact "被代理人同意"))) (.neg (.fact "被代理人追认"))), .forbid, "代理人不得以被代理人的名义与自己实施民事法律行为"⟩,
  ⟨2, (.both (.fact "同一代理人代理双方交易") (.neg (.fact "被代理双方同意或追认"))), .forbid, "代理人不得以被代理人的名义与自己同时代理的其他人实施民事法律行为"⟩
]

-- 第一百六十九条 · rules/books12.rules:332
def art169 : Array Rule := #[
  ⟨1, (.both (.fact "代理人需要转委托第三人代理") (.neg (.fact "紧急维护被代理人利益确需转委托"))), .duty, "应当取得被代理人的同意或者追认"⟩,
  ⟨2, (.fact "转委托代理经被代理人同意或者追认"), .power, "被代理人可以就代理事务直接指示转委托的第三人"⟩,
  ⟨2, (.fact "转委托代理经被代理人同意或者追认"), .liability, "代理人仅就第三人的选任以及对第三人的指示承担责任"⟩,
  ⟨3, (.both (.fact "转委托代理未经被代理人同意或者追认") (.neg (.fact "紧急维护被代理人利益确需转委托"))), .liability, "代理人应当对转委托的第三人的行为承担责任"⟩
]

-- 第一百七十条 · rules/books12.rules:336
def art170 : Array Rule := #[
  ⟨1, (.both (.both (.fact "执行法人或者非法人组织工作任务的人员") (.fact "就其职权范围内的事项")) (.fact "以法人或者非法人组织的名义实施的民事法律行为")), .valid, "对法人或者非法人组织发生效力"⟩,
  ⟨2, (.both (.fact "法人或者非法人组织对执行其工作任务的人员职权范围的限制") (.fact "相对人善意")), .forbid, "不得对抗善意相对人"⟩
]

-- 第一百七十一条 · rules/books12.rules:338
def art171 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "行为人没有代理权、超越代理权或者代理权终止后") (.fact "仍然实施代理行为")) (.fact "未经被代理人追认")) (.neg (.fact "相对人有理由相信行为人有代理权"))), .status, "对被代理人不发生效力"⟩,
  ⟨2, (.fact "无权代理待追认"), .power, "相对人可以催告被代理人自收到通知之日起三十日内予以追认"⟩,
  ⟨2, (.both (.both (.fact "无权代理待追认") (.fact "收到催告满三十日")) (.fact "被代理人未作表示")), .status, "视为拒绝追认"⟩,
  ⟨2, (.both (.fact "无权代理待追认") (.fact "相对人善意")), .right, "善意相对人有撤销的权利，撤销应当以通知的方式作出"⟩,
  ⟨3, (.both (.both (.fact "无权代理") (.fact "行为人实施的行为未被追认")) (.fact "相对人善意")), .right, "善意相对人有权请求行为人履行债务或者就其受到的损害请求行为人赔偿，赔偿的范围不得超过被代理人追认时相对人所能获得的利益"⟩,
  ⟨4, (.fact "相对人知道或者应当知道行为人无权代理"), .liability, "相对人和行为人按照各自的过错承担责任"⟩
]

-- 第一百七十二条 · rules/books12.rules:344
def art172 : Array Rule := #[
  ⟨1, (.both (.both (.fact "行为人没有代理权、超越代理权或者代理权终止后") (.fact "仍然实施代理行为")) (.fact "相对人有理由相信行为人有代理权")), .valid, "代理行为有效"⟩
]

-- 第一百七十三条 · rules/books12.rules:345
def art173 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.fact "代理期限届满或者代理事务完成") (.fact "被代理人取消委托或者代理人辞去委托")) (.fact "代理人丧失民事行为能力")) (.fact "代理人或者被代理人死亡")) (.fact "作为代理人或者被代理人的法人、非法人组织终止")), .status, "委托代理终止"⟩
]

-- 第一百七十四条 · rules/books12.rules:346
def art174 : Array Rule := #[
  ⟨1, (.both (.fact "被代理人死亡后") (.either (.either (.either (.fact "代理人不知道且不应当知道被代理人死亡") (.fact "被代理人的继承人予以承认")) (.fact "授权中明确代理权在代理事务完成时终止")) (.fact "被代理人死亡前已经实施，为了被代理人的继承人的利益继续代理"))), .valid, "委托代理人实施的代理行为有效"⟩,
  ⟨2, (.fact "作为被代理人的法人、非法人组织终止"), .procedure, "参照被代理人死亡后不知且不应知、继承人承认、以事务完成为期或为继承人利益续办等例外"⟩
]

-- 第一百七十五条 · rules/books12.rules:348
def art175 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "被代理人取得或者恢复完全民事行为能力") (.fact "代理人丧失民事行为能力")) (.fact "代理人或者被代理人死亡")) (.fact "法律规定的其他情形")), .status, "法定代理终止"⟩
]

-- 第一百七十六条 · rules/books12.rules:349
def art176 : Array Rule := #[
  ⟨1, (.fact "民事主体负有法定或约定义务"), .duty, "民事主体依照法律规定或者按照当事人约定，履行民事义务，承担民事责任"⟩
]

-- 第一百七十七条 · rules/books12.rules:350
def art177 : Array Rule := #[
  ⟨1, (.both (.fact "二人以上依法承担按份责任") (.fact "能够确定责任大小")), .liability, "各自承担相应的责任"⟩,
  ⟨1, (.both (.fact "二人以上依法承担按份责任") (.fact "难以确定责任大小")), .liability, "平均承担责任"⟩
]

-- 第一百七十八条 · rules/books12.rules:352
def art178 : Array Rule := #[
  ⟨1, (.fact "二人以上依法承担连带责任"), .right, "权利人有权请求部分或者全部连带责任人承担责任"⟩,
  ⟨2, (.both (.fact "连带责任") (.neg (.fact "难以确定责任大小"))), .liability, "连带责任人的责任份额根据各自责任大小确定"⟩,
  ⟨2, (.both (.fact "连带责任") (.fact "难以确定责任大小")), .liability, "平均承担责任"⟩,
  ⟨2, (.fact "实际承担责任超过自己责任份额的连带责任人"), .right, "有权向其他连带责任人追偿"⟩,
  ⟨3, (.either (.fact "有法定连带责任依据") (.fact "当事人约定连带责任")), .status, "连带责任可依法成立"⟩
]

-- 第一百七十九条 · rules/books12.rules:357
def art179 : Array Rule := #[
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括停止侵害"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括排除妨碍"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括消除危险"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括返还财产"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括恢复原状"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括修理、重作、更换"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括继续履行"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括赔偿损失"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括支付违约金"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括消除影响、恢复名誉"⟩,
  ⟨1, (.fact "确定民事责任的承担方式"), .definition, "民事责任的主要方式包括赔礼道歉"⟩,
  ⟨2, (.fact "法律规定惩罚性赔偿"), .priority, "依法律规定适用惩罚性赔偿"⟩,
  ⟨3, (.fact "确定民事责任的承担方式"), .power, "可以单独适用，也可以合并适用"⟩
]

-- 第一百八十条 · rules/books12.rules:370
def art180 : Array Rule := #[
  ⟨1, (.both (.fact "因不可抗力不能履行民事义务") (.neg (.fact "法律另有规定"))), .exception, "不承担民事责任"⟩,
  ⟨1, (.both (.fact "因不可抗力不能履行民事义务") (.fact "法律另有规定")), .priority, "依照其规定"⟩,
  ⟨2, (.both (.both (.fact "客观情况不可预见") (.fact "不可避免")) (.fact "不能克服")), .definition, "不可抗力"⟩
]

-- 第一百八十一条 · rules/books12.rules:373
def art181 : Array Rule := #[
  ⟨1, (.both (.fact "因正当防卫造成损害") (.neg (.both (.fact "正当防卫超过必要的限度") (.fact "造成不应有的损害")))), .exception, "不承担民事责任"⟩,
  ⟨2, (.both (.fact "正当防卫超过必要的限度") (.fact "造成不应有的损害")), .liability, "正当防卫人应当承担适当的民事责任"⟩
]

-- 第一百八十二条 · rules/books12.rules:375
def art182 : Array Rule := #[
  ⟨1, (.both (.fact "因紧急避险造成损害") (.fact "有人引起险情")), .liability, "由引起险情发生的人承担民事责任"⟩,
  ⟨2, (.both (.both (.fact "因紧急避险造成损害") (.fact "危险由自然原因引起")) (.neg (.both (.fact "紧急避险采取措施不当或者超过必要的限度") (.fact "造成不应有的损害")))), .exception, "紧急避险人不承担民事责任"⟩,
  ⟨2, (.both (.both (.fact "因紧急避险造成损害") (.fact "危险由自然原因引起")) (.neg (.both (.fact "紧急避险采取措施不当或者超过必要的限度") (.fact "造成不应有的损害")))), .power, "可以给予适当补偿"⟩,
  ⟨3, (.both (.fact "紧急避险采取措施不当或者超过必要的限度") (.fact "造成不应有的损害")), .liability, "紧急避险人应当承担适当的民事责任"⟩
]

-- 第一百八十三条 · rules/books12.rules:379
def art183 : Array Rule := #[
  ⟨1, (.both (.fact "因保护他人民事权益使自己受到损害") (.fact "存在侵权人")), .liability, "由侵权人承担民事责任"⟩,
  ⟨1, (.both (.fact "因保护他人民事权益使自己受到损害") (.neg (.both (.either (.either (.neg (.fact "存在侵权人")) (.fact "侵权人逃逸")) (.fact "侵权人无力承担民事责任")) (.fact "受害人请求补偿")))), .power, "受益人可以给予适当补偿"⟩,
  ⟨1, (.both (.both (.fact "因保护他人民事权益使自己受到损害") (.either (.either (.neg (.fact "存在侵权人")) (.fact "侵权人逃逸")) (.fact "侵权人无力承担民事责任"))) (.fact "受害人请求补偿")), .duty, "受益人应当给予适当补偿"⟩
]

-- 第一百八十四条 · rules/books12.rules:382
def art184 : Array Rule := #[
  ⟨1, (.fact "因自愿实施紧急救助行为造成受助人损害"), .exception, "救助人不承担民事责任"⟩
]

-- 第一百八十五条 · rules/books12.rules:383
def art185 : Array Rule := #[
  ⟨1, (.both (.fact "侵害英雄烈士等的姓名、肖像、名誉、荣誉") (.fact "损害社会公共利益")), .liability, "应当承担民事责任"⟩
]

-- 第一百八十六条 · rules/books12.rules:384
def art186 : Array Rule := #[
  ⟨1, (.both (.fact "因当事人一方的违约行为") (.fact "损害对方人身权益、财产权益")), .right, "受损害方有权选择请求其承担违约责任或者侵权责任"⟩
]

-- 第一百八十七条 · rules/books12.rules:385
def art187 : Array Rule := #[
  ⟨1, (.fact "民事主体因同一行为应当承担民事责任、行政责任和刑事责任"), .liability, "承担行政责任或者刑事责任不影响承担民事责任"⟩,
  ⟨1, (.both (.fact "民事主体因同一行为应当承担民事责任、行政责任和刑事责任") (.fact "民事主体的财产不足以支付")), .priority, "优先用于承担民事责任"⟩
]

-- 第一百八十八条 · rules/books12.rules:387
def art188 : Array Rule := #[
  ⟨1, (.both (.both (.fact "向法院请求保护民事权利") (.fact "请求权适用时效")) (.neg (.fact "法律另有规定"))), .procedure, "普通诉讼时效期间三年"⟩,
  ⟨1, (.both (.fact "请求权适用时效") (.fact "法律另有规定")), .priority, "依照其规定"⟩,
  ⟨2, (.both (.fact "请求权适用时效") (.neg (.fact "法律另有规定"))), .procedure, "诉讼时效期间自权利人知道或者应当知道权利受到损害以及义务人之日起计算"⟩,
  ⟨2, (.both (.fact "请求权适用时效") (.fact "法律另有规定")), .priority, "依照其规定"⟩,
  ⟨2, (.both (.both (.fact "请求权适用时效") (.fact "自权利受到损害之日起超过二十年")) (.neg (.fact "法院依法决定延长"))), .status, "人民法院不予保护"⟩,
  ⟨2, (.both (.both (.both (.fact "请求权适用时效") (.fact "自权利受到损害之日起超过二十年")) (.fact "有特殊情况")) (.fact "权利人申请延长")), .power, "人民法院可以根据权利人的申请决定延长"⟩
]

-- 第一百八十九条 · rules/books12.rules:393
def art189 : Array Rule := #[
  ⟨1, (.fact "当事人约定同一债务分期履行"), .procedure, "诉讼时效期间自最后一期履行期限届满之日起计算"⟩
]

-- 第一百九十条 · rules/books12.rules:394
def art190 : Array Rule := #[
  ⟨1, (.fact "无民事行为能力人或者限制民事行为能力人对其法定代理人的请求权的诉讼时效期间"), .procedure, "自该法定代理终止之日起计算"⟩
]

-- 第一百九十一条 · rules/books12.rules:395
def art191 : Array Rule := #[
  ⟨1, (.fact "未成年人遭受性侵害的损害赔偿请求权的诉讼时效期间"), .procedure, "自受害人年满十八周岁之日起计算"⟩
]

-- 第一百九十二条 · rules/books12.rules:396
def art192 : Array Rule := #[
  ⟨1, (.both (.both (.fact "诉讼时效期间届满") (.neg (.fact "届满后义务人同意履行"))) (.neg (.fact "届满后义务人已自愿履行"))), .right, "义务人可以提出不履行义务的抗辩"⟩,
  ⟨2, (.both (.fact "诉讼时效期间届满") (.fact "届满后义务人同意履行")), .forbid, "不得以诉讼时效期间届满为由抗辩"⟩,
  ⟨2, (.both (.fact "诉讼时效期间届满") (.fact "届满后义务人已自愿履行")), .forbid, "不得请求返还"⟩
]

-- 第一百九十三条 · rules/books12.rules:399
def art193 : Array Rule := #[
  ⟨1, (.fact "法院审理民事请求"), .forbid, "人民法院不得主动适用诉讼时效的规定"⟩
]

-- 第一百九十四条 · rules/books12.rules:400
def art194 : Array Rule := #[
  ⟨1, (.both (.both (.fact "在诉讼时效期间的最后六个月内") (.either (.either (.either (.either (.fact "不可抗力") (.both (.either (.fact "无民事行为能力人") (.fact "限制民事行为能力人")) (.either (.either (.either (.fact "无法定代理人") (.fact "法定代理人死亡")) (.fact "法定代理人丧失民事行为能力")) (.fact "法定代理人丧失代理权")))) (.fact "继承开始后未确定继承人或者遗产管理人")) (.fact "权利人被义务人或者其他人控制")) (.fact "其他导致权利人不能行使请求权的障碍"))) (.fact "不能行使请求权")), .status, "诉讼时效中止"⟩,
  ⟨2, (.both (.fact "时效中止") (.compare "中止事由消除后的完整月数" .ge 6)), .status, "诉讼时效期间届满"⟩
]

-- 第一百九十五条 · rules/books12.rules:402
def art195 : Array Rule := #[
  ⟨1, (.both (.fact "诉讼时效已起算且尚未届满") (.fact "权利人向义务人提出履行请求")), .status, "诉讼时效中断，从中断时起重新计算"⟩,
  ⟨1, (.both (.fact "诉讼时效已起算且尚未届满") (.fact "义务人同意履行义务")), .status, "诉讼时效中断，从中断时起重新计算"⟩,
  ⟨1, (.both (.fact "诉讼时效已起算且尚未届满") (.either (.fact "权利人提起诉讼") (.fact "权利人申请仲裁"))), .status, "诉讼时效中断，从有关程序终结时起重新计算"⟩,
  ⟨1, (.both (.fact "诉讼时效已起算且尚未届满") (.fact "与提起诉讼或者申请仲裁具有同等效力的其他情形")), .status, "诉讼时效中断，从有关程序终结时起重新计算"⟩
]

-- 第一百九十六条 · rules/books12.rules:406
def art196 : Array Rule := #[
  ⟨1, (.either (.either (.fact "请求停止侵害") (.fact "请求排除妨碍")) (.fact "请求消除危险")), .exception, "不适用诉讼时效规定"⟩,
  ⟨1, (.both (.either (.fact "不动产物权人") (.fact "登记的动产物权人")) (.fact "请求返还原物")), .exception, "不适用诉讼时效规定"⟩,
  ⟨1, (.either (.either (.fact "请求支付抚养费") (.fact "请求支付赡养费")) (.fact "请求支付扶养费")), .exception, "不适用诉讼时效规定"⟩,
  ⟨1, (.fact "依法不适用诉讼时效的其他请求权"), .exception, "不适用诉讼时效规定"⟩
]

-- 第一百九十七条 · rules/books12.rules:410
def art197 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "当事人约定诉讼时效期间") (.fact "当事人约定时效计算方法")) (.fact "当事人约定时效中止事由")) (.fact "当事人约定时效中断事由")), .invalid, "当事人约定无效"⟩,
  ⟨2, (.fact "当事人预先放弃诉讼时效利益"), .invalid, "预先放弃无效"⟩
]

-- 第一百九十八条 · rules/books12.rules:412
def art198 : Array Rule := #[
  ⟨1, (.fact "法律对仲裁时效有规定"), .priority, "依照其规定"⟩,
  ⟨1, (.both (.fact "仲裁时效") (.neg (.fact "法律对仲裁时效有规定"))), .procedure, "适用诉讼时效的规定"⟩
]

-- 第一百九十九条 · rules/books12.rules:414
def art199 : Array Rule := #[
  ⟨1, (.both (.fact "法律规定或者当事人约定的撤销权、解除权等权利的存续期间") (.neg (.fact "法律另有规定"))), .procedure, "自权利人知道或者应当知道权利产生之日起计算，不适用有关诉讼时效中止、中断和延长的规定"⟩,
  ⟨1, (.both (.fact "法律规定或者当事人约定的撤销权、解除权等权利的存续期间") (.fact "存续期间届满")), .status, "撤销权、解除权等权利消灭"⟩
]

-- 第二百条 · rules/books12.rules:416
def art200 : Array Rule := #[
  ⟨1, (.fact "计算民法期间"), .procedure, "民法所称的期间按照公历年、月、日、小时计算"⟩
]

def block151 : Array (Array Rule) := #[art151, art152, art153, art154, art155, art156, art157, art158, art159, art160, art161, art162, art163, art164, art165, art166, art167, art168, art169, art170, art171, art172, art173, art174, art175, art176, art177, art178, art179, art180, art181, art182, art183, art184, art185, art186, art187, art188, art189, art190, art191, art192, art193, art194, art195, art196, art197, art198, art199, art200]

end CivilCode.Codex
