import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第五百五十一条 · rules/contracts_a.rules:187
def art551 : Array Rule := #[
  ⟨1, (.fact "拟将全部或部分债务转移给第三人"), .duty, "须经债权人同意"⟩,
  ⟨2, (.fact "拟转移债务"), .power, "债务人或第三人可催告债权人在合理期内同意"⟩,
  ⟨2, (.both (.fact "债务转移催告后合理期届满") (.fact "债权人未表示")), .status, "视为不同意"⟩
]

-- 第五百五十二条 · rules/contracts_a.rules:190
def art552 : Array Rule := #[
  ⟨1, (.both (.either (.both (.fact "第三人与债务人约定加入债务") (.fact "已通知债权人")) (.fact "第三人向债权人表示加入")) (.neg (.fact "债权人在合理期内明确拒绝"))), .right, "债权人可请求第三人在其自愿范围与债务人承担连带债务"⟩
]

-- 第五百五十三条 · rules/contracts_a.rules:191
def art553 : Array Rule := #[
  ⟨1, (.both (.fact "债务转移") (.fact "原债务人有对债权人的抗辩")), .right, "新债务人可主张抗辩"⟩,
  ⟨1, (.both (.fact "债务转移") (.fact "原债务人对债权人有债权")), .forbid, "新债务人不得据以主张抵销"⟩
]

-- 第五百五十四条 · rules/contracts_a.rules:193
def art554 : Array Rule := #[
  ⟨1, (.both (.fact "债务转移") (.neg (.fact "从债务专属原债务人"))), .duty, "新债务人承担有关从债务"⟩
]

-- 第五百五十五条 · rules/contracts_a.rules:194
def art555 : Array Rule := #[
  ⟨1, (.fact "对方同意概括转让合同"), .power, "可将权利义务一并转让给第三人"⟩
]

-- 第五百五十六条 · rules/contracts_a.rules:195
def art556 : Array Rule := #[
  ⟨1, (.fact "合同权利义务一并转让"), .priority, "适用债权转让及债务转移规则"⟩
]

-- 第五百五十七条 · rules/contracts_a.rules:196
def art557 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.either (.fact "债务履行") (.fact "债务抵销")) (.fact "依法提存")) (.both (.fact "债权人免除债务") (.neg (.fact "债务人在合理期内拒绝")))) (.both (.fact "债权债务混同") (.neg (.fact "损害第三人利益")))) (.fact "法定或约定其他终止事由")), .status, "对应债权债务终止"⟩,
  ⟨2, (.fact "合同解除"), .status, "合同权利义务关系终止"⟩
]

-- 第五百五十八条 · rules/contracts_a.rules:198
def art558 : Array Rule := #[
  ⟨1, (.fact "债权债务终止"), .duty, "依诚信等原则及交易习惯履行通知、协助、保密、旧物回收等义务"⟩
]

-- 第五百五十九条 · rules/contracts_a.rules:199
def art559 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债权债务终止") (.neg (.fact "法律保留从权利"))) (.neg (.fact "约定保留从权利"))), .status, "从权利同时消灭"⟩
]

-- 第五百六十条 · rules/contracts_a.rules:200
def art560 : Array Rule := #[
  ⟨1, (.both (.both (.fact "对同一债权人有数项同类债务") (.fact "给付不足以清偿全部")) (.neg (.fact "另约抵充顺序"))), .power, "债务人可在清偿时指定所履行债务"⟩,
  ⟨2, (.both (.both (.both (.fact "对同一债权人有数项同类债务") (.fact "给付不足以清偿全部")) (.neg (.fact "另约抵充顺序"))) (.neg (.fact "债务人指定"))), .priority, "先到期债务，同已到期则先无担保或担保最少，再选负担较重者，再按到期先后，时间亦同则按比例"⟩
]

-- 第五百六十一条 · rules/contracts_a.rules:202
def art561 : Array Rule := #[
  ⟨1, (.both (.both (.fact "须付主债务利息及实现债权费用") (.fact "给付不足以清偿全部")) (.neg (.fact "另约抵充顺序"))), .priority, "先抵充实现债权费用，再利息，后主债务"⟩
]

-- 第五百六十二条 · rules/contracts_a.rules:203
def art562 : Array Rule := #[
  ⟨1, (.fact "当事人协商一致解除合同"), .power, "可协议解除合同"⟩,
  ⟨2, (.fact "订立合同"), .power, "可约定一方解除事由"⟩,
  ⟨2, (.fact "约定解除事由发生"), .right, "解除权人可解除合同"⟩
]

-- 第五百六十三条 · rules/contracts_a.rules:206
def art563 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.fact "不可抗力致合同目的落空") (.both (.fact "履行期届满前") (.fact "明示或以行为表示不履行主要债务"))) (.both (.fact "迟延履行主要债务") (.fact "催告后合理期内仍未履行"))) (.both (.either (.fact "迟延履行") (.fact "其他违约")) (.fact "致合同目的落空"))) (.fact "其他法定解除事由")), .right, "当事人可解除合同"⟩,
  ⟨2, (.both (.fact "不定期合同") (.fact "债务具有持续履行性质")), .right, "可随时解除，须提前合理期限通知对方"⟩
]

-- 第五百六十四条 · rules/contracts_a.rules:208
def art564 : Array Rule := #[
  ⟨1, (.both (.fact "有法定或约定解除期限") (.fact "期满未行使")), .status, "解除权消灭"⟩,
  ⟨2, (.both (.neg (.fact "有法定或约定解除期限")) (.either (.fact "知道或应知解除事由后满一年未行使") (.fact "催告后合理期内未行使"))), .status, "解除权消灭"⟩
]

-- 第五百六十五条 · rules/contracts_a.rules:210
def art565 : Array Rule := #[
  ⟨1, (.fact "以通知依法行使解除权"), .duty, "应通知对方"⟩,
  ⟨1, (.both (.both (.fact "以通知依法行使解除权") (.fact "通知到达对方")) (.neg (.fact "通知设定自动解除宽限期"))), .status, "通知到达时合同解除"⟩,
  ⟨1, (.both (.both (.fact "以通知依法行使解除权") (.fact "通知设定自动解除宽限期")) (.fact "期满债务人仍不履行")), .status, "宽限期届满时合同解除"⟩,
  ⟨1, (.fact "对通知解除行为有异议"), .right, "任何一方均可请求法院或仲裁机构确认解除效力"⟩,
  ⟨2, (.both (.both (.fact "未先通知") (.fact "直接依法起诉或仲裁请求解除")) (.fact "法院或仲裁机构确认")), .status, "自起诉状或仲裁申请书副本送达对方时解除"⟩
]

-- 第五百六十六条 · rules/contracts_a.rules:215
def art566 : Array Rule := #[
  ⟨1, (.both (.fact "合同解除") (.fact "尚有未履行义务")), .status, "未履行部分终止履行"⟩,
  ⟨1, (.both (.fact "合同解除") (.fact "已有履行")), .right, "依履行情况及合同性质可请求恢复原状或其他补救并请求赔偿损失"⟩,
  ⟨2, (.both (.fact "合同因违约解除") (.neg (.fact "另约违约责任处理"))), .right, "解除权人可请求违约责任"⟩,
  ⟨3, (.both (.both (.fact "主合同解除") (.fact "债务人应承担民事责任")) (.neg (.fact "担保合同另有约定"))), .liability, "担保人对相应责任仍负担保责任"⟩
]

-- 第五百六十七条 · rules/contracts_a.rules:219
def art567 : Array Rule := #[
  ⟨1, (.fact "合同权利义务终止"), .status, "结算和清理条款效力不受影响"⟩
]

-- 第五百六十八条 · rules/contracts_a.rules:220
def art568 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "互负债务") (.fact "标的种类品质相同")) (.fact "对方债务到期")) (.neg (.either (.either (.fact "性质禁止抵销") (.fact "约定禁止抵销")) (.fact "法律禁止抵销")))), .right, "可主张法定抵销"⟩,
  ⟨2, (.fact "主张法定抵销"), .duty, "须通知对方，不得附条件或期限"⟩,
  ⟨2, (.fact "无条件无期限的抵销通知到达对方"), .valid, "抵销通知生效"⟩
]

-- 第五百六十九条 · rules/contracts_a.rules:223
def art569 : Array Rule := #[
  ⟨1, (.both (.both (.fact "互负债务") (.fact "标的种类品质不同")) (.fact "协商一致抵销")), .power, "可协议抵销"⟩
]

-- 第五百七十条 · rules/contracts_a.rules:224
def art570 : Array Rule := #[
  ⟨1, (.both (.fact "难以履行债务") (.either (.either (.either (.either (.fact "债权人无正当理由拒绝受领") (.fact "债权人下落不明")) (.both (.fact "债权人死亡") (.fact "继承人及遗产管理人未确定"))) (.both (.fact "债权人丧失民事行为能力") (.fact "监护人未确定"))) (.fact "其他法定提存情形"))), .right, "债务人可提存标的物"⟩,
  ⟨2, (.both (.fact "具备提存事由") (.either (.fact "标的物不宜提存") (.fact "提存费用过高"))), .right, "可依法拍卖变卖标的并提存价款"⟩
]

-- 第五百七十一条 · rules/contracts_a.rules:226
def art571 : Array Rule := #[
  ⟨1, (.either (.fact "标的物已交付提存部门") (.fact "依法拍卖变卖所得已交付提存部门")), .status, "提存成立"⟩,
  ⟨2, (.fact "提存成立"), .status, "视为提存范围内已交付"⟩
]

-- 第五百七十二条 · rules/contracts_a.rules:228
def art572 : Array Rule := #[
  ⟨1, (.fact "标的物已提存"), .duty, "债务人及时通知债权人或其继承人、遗产管理人、监护人、财产代管人"⟩
]

-- 第五百七十三条 · rules/contracts_a.rules:229
def art573 : Array Rule := #[
  ⟨1, (.fact "标的物已提存"), .status, "债权人承担毁损灭失风险及提存费用，享有提存期间孳息"⟩
]

-- 第五百七十四条 · rules/contracts_a.rules:230
def art574 : Array Rule := #[
  ⟨1, (.both (.both (.fact "标的物已提存") (.fact "债权人领取权尚未消灭")) (.neg (.both (.both (.fact "债权人负有对债务人的到期债务") (.fact "未清偿且未担保")) (.fact "债务人要求拒绝领取")))), .right, "债权人可随时领取提存物"⟩,
  ⟨1, (.both (.both (.fact "债权人负有对债务人的到期债务") (.fact "未清偿且未担保")) (.fact "债务人要求拒绝领取")), .duty, "提存部门应拒绝领取"⟩,
  ⟨2, (.fact "提存之日起满五年未领取"), .status, "债权人的领取权消灭"⟩,
  ⟨2, (.both (.both (.fact "提存之日起满五年未领取") (.neg (.fact "债权人未履行对债务人到期债务"))) (.neg (.fact "债权人书面放弃领取"))), .status, "扣除提存费用后归国家所有"⟩,
  ⟨2, (.both (.either (.fact "债权人未履行对债务人到期债务") (.fact "债权人书面放弃领取")) (.fact "债务人负担提存费用")), .right, "债务人有权取回提存物"⟩
]

-- 第五百七十五条 · rules/contracts_a.rules:235
def art575 : Array Rule := #[
  ⟨1, (.both (.fact "债权人免除全部或部分债务") (.neg (.fact "债务人在合理期内拒绝"))), .status, "债权债务相应终止"⟩
]

-- 第五百七十六条 · rules/contracts_a.rules:236
def art576 : Array Rule := #[
  ⟨1, (.both (.fact "债权债务混同") (.neg (.fact "损害第三人利益"))), .status, "债权债务终止"⟩
]

-- 第五百七十七条 · rules/contracts_a.rules:237
def art577 : Array Rule := #[
  ⟨1, (.either (.fact "未履行合同义务") (.fact "履行不符合约定")), .liability, "承担继续履行、补救或赔偿等违约责任"⟩
]

-- 第五百七十八条 · rules/contracts_a.rules:238
def art578 : Array Rule := #[
  ⟨1, (.both (.fact "履行期届满前") (.either (.fact "明确表示不履行") (.fact "行为表明不履行"))), .right, "对方可提前请求承担违约责任"⟩
]

-- 第五百七十九条 · rules/contracts_a.rules:239
def art579 : Array Rule := #[
  ⟨1, (.fact "未支付价款报酬租金利息或其他金钱债务"), .right, "对方可请求支付"⟩
]

-- 第五百八十条 · rules/contracts_a.rules:240
def art580 : Array Rule := #[
  ⟨1, (.both (.fact "非金钱债务不履行或履行不合约") (.neg (.either (.either (.either (.fact "法律上或事实上不能履行") (.fact "不宜强制履行")) (.fact "履行费用过高")) (.fact "债权人合理期内未请求履行")))), .right, "对方可请求履行"⟩,
  ⟨2, (.both (.both (.both (.fact "非金钱债务不履行或履行不合约") (.either (.either (.either (.fact "法律上或事实上不能履行") (.fact "不宜强制履行")) (.fact "履行费用过高")) (.fact "债权人合理期内未请求履行"))) (.fact "致合同目的落空")) (.fact "当事人请求终止")), .power, "法院或仲裁机构可以终止权利义务关系，违约责任不受影响"⟩
]

-- 第五百八十一条 · rules/contracts_a.rules:242
def art581 : Array Rule := #[
  ⟨1, (.both (.either (.fact "未履行合同义务") (.fact "履行不符合约定")) (.fact "性质不宜强制履行")), .right, "可请求违约方负担第三人替代履行费用"⟩
]

-- 第五百八十二条 · rules/contracts_a.rules:243
def art582 : Array Rule := #[
  ⟨1, (.both (.fact "履行不符合约定") (.fact "约定违约责任明确")), .liability, "依约承担违约责任"⟩,
  ⟨1, (.both (.both (.fact "履行不符合约定") (.fact "违约责任没有约定或不明")) (.fact "依510条仍不能确定")), .right, "受损方可据标的性质及损失合理选择修理、重作、更换、退货、减价或减报酬等"⟩
]

-- 第五百八十三条 · rules/contracts_a.rules:245
def art583 : Array Rule := #[
  ⟨1, (.both (.either (.fact "未履行合同义务") (.fact "履行不符合约定")) (.fact "履行或补救后仍有其他损失")), .liability, "赔偿其他损失"⟩
]

-- 第五百八十四条 · rules/contracts_a.rules:246
def art584 : Array Rule := #[
  ⟨1, (.both (.either (.fact "未履行合同义务") (.fact "履行不符合约定")) (.fact "因此造成对方损失")), .liability, "赔额含履行后可获利益，以订约时违约方已预见或应预见的可能损失为限"⟩
]

-- 第五百八十五条 · rules/contracts_a.rules:247
def art585 : Array Rule := #[
  ⟨1, (.fact "订立合同"), .power, "可约定违约金数额或违约损失计算方法"⟩,
  ⟨2, (.both (.fact "约定违约金低于损失") (.fact "当事人请求增加")), .power, "法院或仲裁机构可以增加违约金"⟩,
  ⟨2, (.both (.fact "约定违约金过分高于损失") (.fact "当事人请求调减")), .power, "法院或仲裁机构可以适当减少违约金"⟩,
  ⟨3, (.both (.fact "约定迟延履行违约金") (.fact "违约方已经支付违约金")), .duty, "仍应履行债务"⟩
]

-- 第五百八十六条 · rules/contracts_a.rules:251
def art586 : Array Rule := #[
  ⟨1, (.both (.fact "约定以定金担保") (.fact "实际交付定金")), .valid, "定金合同自实际交付时成立"⟩,
  ⟨2, (.fact "实际交付定金超主合同标的额百分之二十"), .invalid, "超过20%部分不产生定金效力"⟩,
  ⟨2, (.fact "实际交付定金数额与约定不一致"), .status, "视为变更约定定金数额，仍受20%上限约束"⟩
]

-- 第五百八十七条 · rules/contracts_a.rules:254
def art587 : Array Rule := #[
  ⟨1, (.both (.fact "定金合同成立") (.fact "债务人履行债务")), .duty, "定金抵作价款或收回"⟩,
  ⟨1, (.both (.both (.fact "定金合同成立") (.fact "给付方不履行或履行不合约")) (.fact "致合同目的落空")), .status, "给付方无权请求返还有效定金"⟩,
  ⟨1, (.both (.both (.fact "定金合同成立") (.fact "收受方不履行或履行不合约")) (.fact "致合同目的落空")), .duty, "收受方双倍返还有效定金"⟩
]

-- 第五百八十八条 · rules/contracts_a.rules:257
def art588 : Array Rule := #[
  ⟨1, (.both (.fact "既约定违约金又约定定金") (.fact "一方违约")), .right, "对方可选择适用违约金或定金条款"⟩,
  ⟨2, (.fact "违约损失超过定金数额"), .right, "对方可请求赔偿超出定金部分的损失"⟩
]

-- 第五百八十九条 · rules/contracts_a.rules:259
def art589 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债务人按约履行") (.fact "债权人无正当理由拒收")) (.fact "因此增加费用")), .right, "债务人可请求赔偿增加费用"⟩,
  ⟨2, (.fact "债权人受领迟延期间"), .exception, "债务人无需支付该期间的利息"⟩
]

-- 第五百九十条 · rules/contracts_a.rules:261
def art590 : Array Rule := #[
  ⟨1, (.both (.both (.fact "不可抗力致不能履行") (.neg (.fact "法律另有规定"))) (.neg (.fact "迟延履行后发生不可抗力"))), .exception, "按不可抗力影响部分或全部免责"⟩,
  ⟨1, (.fact "不可抗力致不能履行"), .duty, "及时通知对方以减轻损失，合理期内提供证明"⟩,
  ⟨2, (.fact "迟延履行后发生不可抗力"), .liability, "不免除违约责任"⟩
]

-- 第五百九十一条 · rules/contracts_a.rules:264
def art591 : Array Rule := #[
  ⟨1, (.fact "对方已违约"), .duty, "采取适当措施防止损失扩大"⟩,
  ⟨1, (.both (.fact "对方已违约") (.fact "未采取适当措施致损失扩大")), .forbid, "不得请求赔偿扩大部分"⟩,
  ⟨2, (.fact "守约方为防止损失扩大支出合理费用"), .duty, "违约方负担该费用"⟩
]

-- 第五百九十二条 · rules/contracts_a.rules:267
def art592 : Array Rule := #[
  ⟨1, (.fact "双方均违约"), .liability, "各自承担相应责任"⟩,
  ⟨2, (.both (.fact "一方违约造成对方损失") (.fact "对方对损失发生有过错")), .power, "可相应减少损失赔偿额"⟩
]

-- 第五百九十三条 · rules/contracts_a.rules:269
def art593 : Array Rule := #[
  ⟨1, (.fact "因第三人原因对相对人违约"), .liability, "违约方依法向相对人负责，其与第三人的纠纷依法或依约处理"⟩
]

-- 第五百九十四条 · rules/contracts_a.rules:270
def art594 : Array Rule := #[
  ⟨1, (.either (.fact "国际货物买卖争议起诉或仲裁") (.fact "技术进出口合同争议起诉或仲裁")), .status, "诉讼或仲裁时效期间四年"⟩
]

-- 第五百九十五条 · rules/contracts_a.rules:271
def art595 : Array Rule := #[
  ⟨1, (.both (.fact "约定出卖人转移标的物所有权") (.fact "约定买受人支付价款")), .definition, "属于买卖合同"⟩
]

-- 第五百九十六条 · rules/contracts_a.rules:272
def art596 : Array Rule := #[
  ⟨1, (.fact "订立买卖合同"), .principle, "一般约定名称数量质量价款、履行期限地点方式、包装、检验标准方法、结算及合同文字效力"⟩
]

-- 第五百九十七条 · rules/contracts_a.rules:273
def art597 : Array Rule := #[
  ⟨1, (.fact "出卖人无处分权致所有权不能转移"), .right, "买受人可解除并请求违约责任"⟩,
  ⟨2, (.fact "法律行政法规禁止或限制标的转让"), .priority, "依有关禁止限制转让规定处理"⟩
]

-- 第五百九十八条 · rules/contracts_a.rules:275
def art598 : Array Rule := #[
  ⟨1, (.fact "买卖合同出卖人负交付义务"), .duty, "向买受人交付标的物或提货单证，并转移所有权"⟩
]

-- 第五百九十九条 · rules/contracts_a.rules:276
def art599 : Array Rule := #[
  ⟨1, (.fact "买卖合同需交付有关单证资料"), .duty, "出卖人依约或交易习惯交付提货单证以外的单证资料"⟩
]

-- 第六百条 · rules/contracts_a.rules:277
def art600 : Array Rule := #[
  ⟨1, (.both (.both (.fact "出卖具有知识产权的标的物") (.neg (.fact "法律另定知识产权归属"))) (.neg (.fact "另约知识产权归属"))), .status, "标的物知识产权不属于买受人"⟩
]

def block551 : Array (Array Rule) := #[art551, art552, art553, art554, art555, art556, art557, art558, art559, art560, art561, art562, art563, art564, art565, art566, art567, art568, art569, art570, art571, art572, art573, art574, art575, art576, art577, art578, art579, art580, art581, art582, art583, art584, art585, art586, art587, art588, art589, art590, art591, art592, art593, art594, art595, art596, art597, art598, art599, art600]

end CivilCode.Codex
