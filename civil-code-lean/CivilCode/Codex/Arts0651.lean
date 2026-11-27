import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第六百五十一条 · rules/contracts_a.rules:366
def art651 : Array Rule := #[
  ⟨1, (.fact "向用户供电"), .duty, "依国家供电质量标准及约定安全供电"⟩,
  ⟨1, (.both (.fact "违反国家标准或约定的安全供电义务") (.fact "因此造成用电人损失")), .liability, "供电人应赔偿"⟩
]

-- 第六百五十二条 · rules/contracts_a.rules:368
def art652 : Array Rule := #[
  ⟨1, (.fact "因检修限电违法用电等需中断供电"), .duty, "按国家规定事先通知用电人"⟩,
  ⟨1, (.both (.fact "未事先通知即中断供电") (.fact "因此造成用电人损失")), .liability, "供电人应赔偿"⟩
]

-- 第六百五十三条 · rules/contracts_a.rules:370
def art653 : Array Rule := #[
  ⟨1, (.fact "自然灾害等致断电"), .duty, "按国家规定及时抢修"⟩,
  ⟨1, (.both (.both (.fact "自然灾害等致断电") (.fact "未及时抢修")) (.fact "因此造成用电人损失")), .liability, "供电人应赔偿"⟩
]

-- 第六百五十四条 · rules/contracts_a.rules:372
def art654 : Array Rule := #[
  ⟨1, (.fact "用电人使用电力"), .duty, "依国家规定及约定及时付电费"⟩,
  ⟨1, (.fact "逾期不支付电费"), .duty, "依约支付违约金"⟩,
  ⟨1, (.fact "经催告合理期内仍未支付电费和违约金"), .power, "供电人可依国家规定程序中止供电"⟩,
  ⟨2, (.fact "供电人因欠费中止供电"), .duty, "先行通知用电人"⟩
]

-- 第六百五十五条 · rules/contracts_a.rules:376
def art655 : Array Rule := #[
  ⟨1, (.fact "用电人使用电力"), .duty, "依国家规定及约定安全、节约和计划用电"⟩,
  ⟨1, (.both (.fact "违规或违约用电") (.fact "致供电人受损")), .liability, "用电人应赔偿"⟩
]

-- 第六百五十六条 · rules/contracts_a.rules:378
def art656 : Array Rule := #[
  ⟨1, (.either (.either (.fact "供用水合同") (.fact "供用气合同")) (.fact "供用热力合同")), .priority, "参照供用电合同规定"⟩
]

-- 第六百五十七条 · rules/contracts_a.rules:379
def art657 : Array Rule := #[
  ⟨1, (.both (.fact "赠与人无偿给予自己财产") (.fact "受赠人表示接受")), .definition, "属于赠与合同"⟩
]

-- 第六百五十八条 · rules/contracts_a.rules:380
def art658 : Array Rule := #[
  ⟨1, (.both (.both (.fact "赠与财产权利未转移") (.neg (.fact "赠与合同经过公证"))) (.neg (.fact "依法不可撤销的公益或道德义务赠与"))), .right, "赠与人可撤销赠与"⟩,
  ⟨2, (.either (.fact "赠与合同经过公证") (.fact "依法不可撤销的公益或道德义务赠与")), .exception, "不适用权利转移前任意撤销规则"⟩
]

-- 第六百五十九条 · rules/contracts_a.rules:382
def art659 : Array Rule := #[
  ⟨1, (.fact "赠与财产依法需要登记或办理其他手续"), .duty, "办理有关手续"⟩
]

-- 第六百六十条 · rules/contracts_a.rules:383
def art660 : Array Rule := #[
  ⟨1, (.both (.either (.fact "赠与合同经过公证") (.fact "依法不可撤销的公益或道德义务赠与")) (.fact "赠与人不交付")), .right, "受赠人可请求交付"⟩,
  ⟨2, (.both (.both (.either (.fact "赠与合同经过公证") (.fact "依法不可撤销的公益或道德义务赠与")) (.either (.fact "赠与人故意") (.fact "赠与人重大过失"))) (.fact "导致赠与财产毁损灭失")), .liability, "赠与人应赔偿"⟩
]

-- 第六百六十一条 · rules/contracts_a.rules:385
def art661 : Array Rule := #[
  ⟨1, (.fact "订立赠与合同"), .power, "赠与可以附义务"⟩,
  ⟨2, (.fact "赠与附义务"), .duty, "受赠人依约履行所附义务"⟩
]

-- 第六百六十二条 · rules/contracts_a.rules:387
def art662 : Array Rule := #[
  ⟨1, (.both (.both (.fact "赠与财产有瑕疵") (.neg (.fact "赠与附义务"))) (.neg (.both (.either (.fact "赠与人故意不告知瑕疵") (.fact "赠与人保证无瑕疵")) (.fact "因此造成受赠人损失")))), .exception, "赠与人不负瑕疵责任"⟩,
  ⟨1, (.both (.fact "赠与财产有瑕疵") (.fact "赠与附义务")), .liability, "在所附义务限度内负与出卖人相同的责任"⟩,
  ⟨2, (.both (.either (.fact "赠与人故意不告知瑕疵") (.fact "赠与人保证无瑕疵")) (.fact "因此造成受赠人损失")), .liability, "赠与人赔偿损失"⟩
]

-- 第六百六十三条 · rules/contracts_a.rules:390
def art663 : Array Rule := #[
  ⟨1, (.either (.either (.fact "受赠人严重侵害赠与人或其近亲属权益") (.fact "受赠人不履行对赠与人的扶养义务")) (.fact "不履行赠与合同约定义务")), .right, "赠与人可撤销赠与"⟩,
  ⟨2, (.fact "赠与人行使赠与法定撤销权"), .duty, "自知道或应知道撤销事由起一年内行使"⟩
]

-- 第六百六十四条 · rules/contracts_a.rules:392
def art664 : Array Rule := #[
  ⟨1, (.fact "因受赠人违法行为致赠与人死亡或丧失行为能力"), .right, "赠与人的继承人或法定代理人可撤销赠与"⟩,
  ⟨2, (.fact "继承人或法定代理人行使赠与撤销权"), .duty, "自知道或应知道撤销事由起六个月内行使"⟩
]

-- 第六百六十五条 · rules/contracts_a.rules:394
def art665 : Array Rule := #[
  ⟨1, (.fact "赠与已被撤销权人撤销"), .right, "可请求受赠人返还赠与财产"⟩
]

-- 第六百六十六条 · rules/contracts_a.rules:395
def art666 : Array Rule := #[
  ⟨1, (.both (.fact "赠与人经济状况显著恶化") (.fact "严重影响其生产经营或家庭生活")), .right, "可不再履行赠与义务"⟩
]

-- 第六百六十七条 · rules/contracts_a.rules:396
def art667 : Array Rule := #[
  ⟨1, (.fact "双方约定由贷款人出借款项借款人到期返还"), .definition, "借款合同，利息依支付利息规定确定"⟩
]

-- 第六百六十八条 · rules/contracts_a.rules:397
def art668 : Array Rule := #[
  ⟨1, (.both (.fact "订立借款合同") (.neg (.both (.fact "自然人之间借款") (.fact "另约借款形式")))), .duty, "采用书面形式"⟩,
  ⟨2, (.fact "订立借款合同"), .principle, "一般约定借款种类、币种、用途、数额、利率、期限和还款方式"⟩
]

-- 第六百六十九条 · rules/contracts_a.rules:399
def art669 : Array Rule := #[
  ⟨1, (.both (.fact "订立借款合同") (.fact "贷款人要求业务财务资料")), .duty, "借款人应提供与借款有关的业务活动和财务状况真实情况"⟩
]

-- 第六百七十条 · rules/contracts_a.rules:400
def art670 : Array Rule := #[
  ⟨1, (.fact "发放贷款"), .forbid, "不得预先在本金中扣除利息"⟩,
  ⟨1, (.fact "利息已从本金预扣"), .duty, "以实际借款数额还本并计息"⟩
]

-- 第六百七十一条 · rules/contracts_a.rules:402
def art671 : Array Rule := #[
  ⟨1, (.both (.fact "贷款人未按约定日期或数额放款") (.fact "造成借款人损失")), .liability, "贷款人赔偿损失"⟩,
  ⟨2, (.fact "借款人未按约定日期或数额收款"), .duty, "按约定日期和数额支付利息"⟩
]

-- 第六百七十二条 · rules/contracts_a.rules:404
def art672 : Array Rule := #[
  ⟨1, (.fact "借款合同约定监督资金用途"), .power, "贷款人可检查监督使用情况"⟩,
  ⟨1, (.fact "借款合同约定定期提供资料"), .duty, "借款人按约定期提供财务会计报表或其他资料"⟩
]

-- 第六百七十三条 · rules/contracts_a.rules:406
def art673 : Array Rule := #[
  ⟨1, (.fact "借款人未按约定用途使用借款"), .right, "贷款人可停发、提前收回或解除合同"⟩
]

-- 第六百七十四条 · rules/contracts_a.rules:407
def art674 : Array Rule := #[
  ⟨1, (.fact "约定付息期限"), .duty, "借款人依约定期限付息"⟩,
  ⟨1, (.both (.both (.fact "付息期限欠缺或不明") (.fact "依510条仍不能确定")) (.fact "借款期间不满一年")), .duty, "返还借款时一并付息"⟩,
  ⟨1, (.both (.both (.fact "付息期限欠缺或不明") (.fact "依510条仍不能确定")) (.fact "借款期间至少一年")), .duty, "每满一年付息，剩余不足一年部分还款时付息"⟩
]

-- 第六百七十五条 · rules/contracts_a.rules:410
def art675 : Array Rule := #[
  ⟨1, (.fact "约定借款期限"), .duty, "借款人按时返还借款"⟩,
  ⟨1, (.both (.fact "借款期限欠缺或不明") (.fact "依510条仍不能确定")), .right, "借款人可随时返还；贷款人可催告合理期内返还"⟩
]

-- 第六百七十六条 · rules/contracts_a.rules:412
def art676 : Array Rule := #[
  ⟨1, (.fact "未按约定期限还款"), .duty, "按约定或国家规定付逾期利息"⟩
]

-- 第六百七十七条 · rules/contracts_a.rules:413
def art677 : Array Rule := #[
  ⟨1, (.both (.fact "提前还款") (.neg (.fact "另约提前还款计息"))), .duty, "按实际借款期间计息"⟩
]

-- 第六百七十八条 · rules/contracts_a.rules:414
def art678 : Array Rule := #[
  ⟨1, (.fact "还款期未届满"), .power, "借款人可申请展期"⟩,
  ⟨1, (.both (.fact "借款人申请展期") (.fact "贷款人同意")), .power, "可以展期"⟩
]

-- 第六百七十九条 · rules/contracts_a.rules:416
def art679 : Array Rule := #[
  ⟨1, (.both (.fact "自然人之间借款") (.fact "贷款人已提供借款")), .valid, "借款合同成立"⟩
]

-- 第六百八十条 · rules/contracts_a.rules:417
def art680 : Array Rule := #[
  ⟨1, (.fact "发放贷款"), .forbid, "禁止高利放贷，利率不得违反国家规定"⟩,
  ⟨2, (.fact "借款合同未约定支付利息"), .status, "视为无息"⟩,
  ⟨3, (.both (.both (.fact "利息约定不明") (.fact "未能达成补充协议")) (.neg (.fact "自然人之间借款"))), .procedure, "依当地或当事人交易方式、交易习惯、市场利率等确定"⟩,
  ⟨3, (.both (.both (.fact "利息约定不明") (.fact "未能达成补充协议")) (.fact "自然人之间借款")), .status, "视为无息"⟩
]

-- 第六百八十一条 · rules/contracts_a.rules:421
def art681 : Array Rule := #[
  ⟨1, (.both (.fact "为保障债权") (.fact "保证人与债权人约定届期不履行或约定情形发生时由保证人履行或负责")), .definition, "属于保证合同"⟩
]

-- 第六百八十二条 · rules/contracts_a.rules:422
def art682 : Array Rule := #[
  ⟨1, (.fact "保证合同已订立"), .status, "保证合同为主债权债务合同的从合同"⟩,
  ⟨1, (.both (.fact "主债权债务合同无效") (.neg (.fact "法律另定保证效力"))), .invalid, "保证合同无效"⟩,
  ⟨2, (.both (.fact "保证合同被确认无效") (.fact "债务人保证人或债权人有过错")), .liability, "有过错者按各自过错承担相应责任"⟩
]

-- 第六百八十三条 · rules/contracts_a.rules:425
def art683 : Array Rule := #[
  ⟨1, (.both (.fact "机关法人") (.neg (.both (.fact "国务院批准转贷") (.fact "使用外国政府或国际经济组织贷款")))), .forbid, "不得为保证人"⟩,
  ⟨2, (.either (.fact "以公益为目的的非营利法人") (.fact "以公益为目的的非法人组织")), .forbid, "不得为保证人"⟩
]

-- 第六百八十四条 · rules/contracts_a.rules:427
def art684 : Array Rule := #[
  ⟨1, (.fact "订立保证合同"), .principle, "一般约定主债权种类数额、债务履行期限及保证方式、范围、期间"⟩
]

-- 第六百八十五条 · rules/contracts_a.rules:428
def art685 : Array Rule := #[
  ⟨1, (.fact "订立保证合同"), .power, "可单独书面订立或纳入主合同保证条款"⟩,
  ⟨2, (.both (.both (.fact "第三人单方向债权人书面作出保证") (.fact "债权人接收")) (.fact "债权人未提出异议")), .valid, "保证合同成立"⟩
]

-- 第六百八十六条 · rules/contracts_a.rules:430
def art686 : Array Rule := #[
  ⟨1, (.fact "设定保证"), .definition, "保证方式有一般保证和连带责任保证"⟩,
  ⟨2, (.fact "保证方式未约定或不明"), .status, "按一般保证承担责任"⟩
]

-- 第六百八十七条 · rules/contracts_a.rules:432
def art687 : Array Rule := #[
  ⟨1, (.fact "约定债务人不能履行时由保证人负责"), .definition, "属于一般保证"⟩,
  ⟨2, (.both (.both (.fact "一般保证") (.neg (.fact "已就主债审判或仲裁并强制执行债务人财产仍不能履行"))) (.neg (.either (.either (.either (.both (.fact "债务人下落不明") (.fact "债务人无财产可执行")) (.fact "法院已受理债务人破产")) (.either (.fact "债权人有证据证明债务人财产不足以履行全部债务") (.fact "债权人有证据证明债务人丧失履行能力"))) (.fact "保证人书面放弃先诉抗辩")))), .right, "保证人可拒绝向债权人承担保证责任"⟩
]

-- 第六百八十八条 · rules/contracts_a.rules:434
def art688 : Array Rule := #[
  ⟨1, (.fact "约定保证人与债务人对债务承担连带责任"), .definition, "属于连带责任保证"⟩,
  ⟨2, (.both (.fact "连带责任保证") (.either (.fact "债务人不履行到期债务") (.fact "约定的承担保证责任事由发生"))), .right, "债权人可请求债务人履行或保证人在范围内承担责任"⟩
]

-- 第六百八十九条 · rules/contracts_a.rules:436
def art689 : Array Rule := #[
  ⟨1, (.fact "为债务人提供保证"), .right, "保证人可要求债务人提供反担保"⟩
]

-- 第六百九十条 · rules/contracts_a.rules:437
def art690 : Array Rule := #[
  ⟨1, (.fact "保证人与债权人协商一致"), .power, "可订最高额保证，对一定期间内连续发生债权在最高债权额内保证"⟩,
  ⟨2, (.fact "最高额保证"), .priority, "适用保证合同章并参照物权编最高额抵押权规定"⟩
]

-- 第六百九十一条 · rules/contracts_a.rules:439
def art691 : Array Rule := #[
  ⟨1, (.both (.fact "保证合同") (.neg (.fact "另约保证范围"))), .status, "保证范围包括主债权、利息、违约金、损害赔偿金和实现债权费用"⟩,
  ⟨1, (.both (.fact "保证合同") (.fact "另约保证范围")), .priority, "依约定保证范围"⟩
]

-- 第六百九十二条 · rules/contracts_a.rules:441
def art692 : Array Rule := #[
  ⟨1, (.fact "保证期间"), .status, "确定承担保证责任的期间，不中止、不中断、不延长"⟩,
  ⟨2, (.fact "订立保证合同"), .power, "债权人与保证人可约定保证期间"⟩,
  ⟨2, (.fact "保证期间早于或同时于主债履行期限届满"), .status, "视为未约定保证期间"⟩,
  ⟨2, (.either (.fact "保证期间未约定或不明") (.fact "保证期间早于或同时于主债履行期限届满")), .status, "保证期间为主债务履行期届满之日起六个月"⟩,
  ⟨3, (.fact "主债务履行期限未约定或不明"), .procedure, "保证期间自债权人要求履行的宽限期届满之日起算"⟩
]

-- 第六百九十三条 · rules/contracts_a.rules:446
def art693 : Array Rule := #[
  ⟨1, (.both (.fact "一般保证") (.fact "保证期内未对债务人起诉或申请仲裁")), .exception, "保证人不再承担保证责任"⟩,
  ⟨2, (.both (.fact "连带责任保证") (.fact "保证期内未请求保证人承担责任")), .exception, "保证人不再承担保证责任"⟩
]

-- 第六百九十四条 · rules/contracts_a.rules:448
def art694 : Array Rule := #[
  ⟨1, (.both (.fact "一般保证") (.fact "保证期内对债务人起诉或仲裁")), .procedure, "保证债务诉讼时效自保证人拒绝担责权消灭之日起算"⟩,
  ⟨2, (.both (.fact "连带责任保证") (.fact "保证期内请求保证人担责")), .procedure, "保证债务诉讼时效自请求保证人担责之日起算"⟩
]

-- 第六百九十五条 · rules/contracts_a.rules:450
def art695 : Array Rule := #[
  ⟨1, (.both (.fact "未获保证人书面同意变更主债内容") (.fact "减轻债务")), .liability, "保证人对减轻后的债务继续负责"⟩,
  ⟨1, (.both (.fact "未获保证人书面同意变更主债内容") (.fact "加重债务")), .exception, "保证人不承担加重部分"⟩,
  ⟨2, (.both (.fact "变更主债履行期限") (.fact "未经保证人书面同意")), .status, "保证期间不受影响"⟩
]

-- 第六百九十六条 · rules/contracts_a.rules:453
def art696 : Array Rule := #[
  ⟨1, (.both (.fact "转让全部或部分债权") (.fact "未通知保证人")), .status, "转让对保证人不生效"⟩,
  ⟨2, (.both (.both (.fact "保证人与债权人约定禁止转让") (.fact "转让债权")) (.fact "未经保证人书面同意")), .exception, "保证人对受让人不再担责"⟩
]

-- 第六百九十七条 · rules/contracts_a.rules:455
def art697 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债权人同意转移债务") (.fact "未经保证人书面同意")) (.neg (.fact "债权人与保证人另约"))), .exception, "保证人不对未经同意转移的债务担责"⟩,
  ⟨2, (.fact "第三人加入债务"), .status, "保证责任不受影响"⟩
]

-- 第六百九十八条 · rules/contracts_a.rules:457
def art698 : Array Rule := #[
  ⟨1, (.both (.both (.fact "一般保证") (.fact "主债履行期满后提供债务人可执行财产真实情况")) (.fact "债权人放弃或怠于行权致该财产不能执行")), .exception, "保证人在所提供可执行财产价值范围内免除保证责任"⟩
]

-- 第六百九十九条 · rules/contracts_a.rules:458
def art699 : Array Rule := #[
  ⟨1, (.both (.compare "同一债务的保证人数" .ge 2) (.fact "约定保证份额")), .duty, "按约定份额承担保证责任"⟩,
  ⟨1, (.both (.compare "同一债务的保证人数" .ge 2) (.neg (.fact "约定保证份额"))), .right, "债权人可请求任一保证人在其保证范围内担责"⟩
]

-- 第七百条 · rules/contracts_a.rules:460
def art700 : Array Rule := #[
  ⟨1, (.both (.fact "保证人已承担保证责任") (.neg (.fact "另约保证追偿"))), .right, "可在承担范围内向债务人追偿并享有债权人权利，不得损害债权人"⟩
]

def block651 : Array (Array Rule) := #[art651, art652, art653, art654, art655, art656, art657, art658, art659, art660, art661, art662, art663, art664, art665, art666, art667, art668, art669, art670, art671, art672, art673, art674, art675, art676, art677, art678, art679, art680, art681, art682, art683, art684, art685, art686, art687, art688, art689, art690, art691, art692, art693, art694, art695, art696, art697, art698, art699, art700]

end CivilCode.Codex
