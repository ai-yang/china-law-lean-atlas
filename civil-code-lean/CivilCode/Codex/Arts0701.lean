import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第七百零一条 · rules/contracts_a.rules:461
def art701 : Array Rule := #[
  ⟨1, (.fact "债务人对债权人有抗辩或已放弃该抗辩"), .right, "保证人仍可向债权人主张该抗辩"⟩
]

-- 第七百零二条 · rules/contracts_a.rules:462
def art702 : Array Rule := #[
  ⟨1, (.either (.fact "债务人对债权人有抵销权") (.fact "债务人对债权人有撤销权")), .right, "保证人可在对应范围拒绝承担保证责任"⟩
]

-- 第七百零三条 · rules/contracts_a.rules:463
def art703 : Array Rule := #[
  ⟨1, (.both (.fact "约定交物供使用收益") (.fact "承租人支付租金")), .definition, "属于租赁合同"⟩
]

-- 第七百零四条 · rules/contracts_a.rules:464
def art704 : Array Rule := #[
  ⟨1, (.fact "订立租赁合同"), .principle, "一般载明租赁物名称数量用途、租期、租金及支付期限方式、维修等"⟩
]

-- 第七百零五条 · rules/contracts_a.rules:465
def art705 : Array Rule := #[
  ⟨1, (.fact "租赁期限超过二十年"), .invalid, "超出二十年的部分无效"⟩,
  ⟨2, (.fact "租赁期限届满"), .power, "可续订，续订之日起租赁期限不得超过二十年"⟩
]

-- 第七百零六条 · rules/contracts_a.rules:467
def art706 : Array Rule := #[
  ⟨1, (.fact "租赁合同未依法登记备案"), .status, "该情形不影响合同效力"⟩
]

-- 第七百零七条 · rules/contracts_a.rules:468
def art707 : Array Rule := #[
  ⟨1, (.fact "租赁期限至少六个月"), .duty, "须采用书面形式"⟩,
  ⟨1, (.both (.fact "租赁未采用书面形式") (.fact "无法确定租期")), .status, "视为不定期租赁"⟩
]

-- 第七百零八条 · rules/contracts_a.rules:470
def art708 : Array Rule := #[
  ⟨1, (.fact "出租租赁物"), .duty, "按约交付，租赁期内保持租赁物符合约定用途"⟩
]

-- 第七百零九条 · rules/contracts_a.rules:471
def art709 : Array Rule := #[
  ⟨1, (.fact "租赁物使用方法已约定"), .duty, "承租人按约定方法使用"⟩,
  ⟨1, (.both (.fact "租赁物使用方法欠缺或不明") (.fact "依510条仍不能确定")), .duty, "根据租赁物性质使用"⟩
]

-- 第七百一十条 · rules/contracts_a.rules:473
def art710 : Array Rule := #[
  ⟨1, (.both (.fact "依约定方法或租赁物性质使用") (.fact "造成租赁物正常损耗")), .exception, "承租人不承担赔偿责任"⟩
]

-- 第七百一十一条 · rules/contracts_a.rules:474
def art711 : Array Rule := #[
  ⟨1, (.both (.fact "承租人不依约或物的性质使用") (.fact "致租赁物受损")), .right, "出租人可解除并请求损失赔偿"⟩
]

-- 第七百一十二条 · rules/contracts_a.rules:475
def art712 : Array Rule := #[
  ⟨1, (.both (.both (.fact "出租租赁物") (.neg (.fact "另约维修义务"))) (.neg (.fact "承租人过错致需维修"))), .duty, "出租人负维修义务"⟩
]

-- 第七百一十三条 · rules/contracts_a.rules:476
def art713 : Array Rule := #[
  ⟨1, (.both (.fact "租赁物需要维修") (.fact "出租人负维修义务")), .right, "承租人可请求合理期内维修"⟩,
  ⟨1, (.fact "出租人未履行维修义务"), .right, "承租人可自行维修，费用由出租人负担"⟩,
  ⟨1, (.both (.fact "出租人负维修义务") (.fact "维修影响使用")), .duty, "相应减租或延长租期"⟩,
  ⟨2, (.fact "承租人过错致需维修"), .exception, "出租人不承担713条第一款维修义务"⟩
]

-- 第七百一十四条 · rules/contracts_a.rules:480
def art714 : Array Rule := #[
  ⟨1, (.fact "承租人占有租赁物"), .duty, "妥善保管"⟩,
  ⟨1, (.fact "承租人保管不善致租赁物毁损灭失"), .liability, "承租人赔偿损失"⟩
]

-- 第七百一十五条 · rules/contracts_a.rules:482
def art715 : Array Rule := #[
  ⟨1, (.fact "出租人同意改善或增设"), .power, "承租人可改善租赁物或增设他物"⟩,
  ⟨2, (.fact "承租人擅自改善或增设"), .right, "出租人可请求恢复原状或赔偿损失"⟩
]

-- 第七百一十六条 · rules/contracts_a.rules:484
def art716 : Array Rule := #[
  ⟨1, (.fact "出租人同意转租"), .power, "承租人可转租给第三人"⟩,
  ⟨1, (.fact "承租人转租"), .status, "原租赁合同继续有效"⟩,
  ⟨1, (.both (.fact "承租人转租") (.fact "第三人造成租赁物损失")), .liability, "承租人赔偿损失"⟩,
  ⟨2, (.both (.both (.fact "承租人转租") (.neg (.fact "出租人同意转租"))) (.neg (.fact "依法视为同意转租"))), .right, "出租人可解除合同"⟩
]

-- 第七百一十七条 · rules/contracts_a.rules:488
def art717 : Array Rule := #[
  ⟨1, (.both (.both (.fact "出租人同意转租") (.fact "转租期超过剩余租期")) (.neg (.fact "出租人与承租人另有约定"))), .status, "超期部分对出租人无约束力"⟩
]

-- 第七百一十八条 · rules/contracts_a.rules:489
def art718 : Array Rule := #[
  ⟨1, (.both (.fact "出租人知道或应知转租") (.fact "自该时起六个月内未异议")), .status, "视为出租人同意转租"⟩
]

-- 第七百一十九条 · rules/contracts_a.rules:490
def art719 : Array Rule := #[
  ⟨1, (.both (.fact "承租人欠租") (.fact "转租对出租人有约束力")), .right, "次承租人可代付欠租和违约金"⟩,
  ⟨2, (.fact "次承租人代付欠租及违约金"), .right, "可充抵自身应付租金，超额可向承租人追偿"⟩
]

-- 第七百二十条 · rules/contracts_a.rules:492
def art720 : Array Rule := #[
  ⟨1, (.both (.fact "租期内因占有使用租赁物获收益") (.neg (.fact "另约收益归属"))), .status, "收益归承租人"⟩
]

-- 第七百二十一条 · rules/contracts_a.rules:493
def art721 : Array Rule := #[
  ⟨1, (.fact "已约定租金支付期限"), .duty, "承租人按期付租"⟩,
  ⟨1, (.both (.both (.fact "付租期限欠缺或不明") (.fact "依510条仍不能确定")) (.fact "租期不满一年")), .duty, "租期届满时付租"⟩,
  ⟨1, (.both (.both (.fact "付租期限欠缺或不明") (.fact "依510条仍不能确定")) (.fact "租期至少一年")), .duty, "每满一年付租，剩余不足一年部分在届满时支付"⟩
]

-- 第七百二十二条 · rules/contracts_a.rules:496
def art722 : Array Rule := #[
  ⟨1, (.fact "无正当理由未付或迟付租金"), .right, "出租人可请求在合理期内支付"⟩,
  ⟨1, (.both (.fact "无正当理由未付或迟付租金") (.fact "催告后合理期内仍未支付")), .right, "出租人可解除租赁合同"⟩
]

-- 第七百二十三条 · rules/contracts_a.rules:498
def art723 : Array Rule := #[
  ⟨1, (.fact "第三人主张权利导致不能使用收益"), .right, "承租人可请求减租或不支付租金"⟩,
  ⟨2, (.fact "第三人对租赁物主张权利"), .duty, "承租人应及时通知出租人"⟩
]

-- 第七百二十四条 · rules/contracts_a.rules:500
def art724 : Array Rule := #[
  ⟨1, (.both (.both (.fact "租赁物无法使用") (.neg (.fact "可归责于承租人"))) (.either (.either (.fact "司法或行政机关依法查封扣押租赁物") (.fact "租赁物权属有争议")) (.fact "违反法定使用条件的强制性规定"))), .right, "承租人可解除合同"⟩
]

-- 第七百二十五条 · rules/contracts_a.rules:501
def art725 : Array Rule := #[
  ⟨1, (.fact "承租人依租约占有期间所有权变动"), .status, "租赁合同效力不受影响"⟩
]

-- 第七百二十六条 · rules/contracts_a.rules:502
def art726 : Array Rule := #[
  ⟨1, (.both (.both (.fact "出租人拟出卖租赁房屋") (.neg (.fact "按份共有人行使优先购买权"))) (.neg (.fact "向近亲属出售"))), .duty, "出卖前合理期内通知承租人，承租人有同等条件优先购买权"⟩,
  ⟨2, (.both (.fact "出租人已履行售房通知义务") (.fact "承租人十五日内未明确表示购买")), .status, "视为放弃优先购买权"⟩
]

-- 第七百二十七条 · rules/contracts_a.rules:504
def art727 : Array Rule := #[
  ⟨1, (.fact "出租人委托拍卖租赁房屋"), .duty, "应在拍卖五日前通知承租人"⟩,
  ⟨1, (.both (.fact "已通知租赁房屋拍卖") (.fact "承租人未参加拍卖")), .status, "视为放弃优先购买权"⟩
]

-- 第七百二十八条 · rules/contracts_a.rules:506
def art728 : Array Rule := #[
  ⟨1, (.fact "妨碍承租人优先购买权包括未通知"), .right, "承租人可请求出租人赔偿，出租人与第三人的买卖合同效力不受影响"⟩
]

-- 第七百二十九条 · rules/contracts_a.rules:507
def art729 : Array Rule := #[
  ⟨1, (.fact "不可归责于承租人的事由致租赁物部分或全部毁损灭失"), .right, "承租人可请求减租或不付租金"⟩,
  ⟨1, (.both (.fact "租赁物部分或全部毁损灭失") (.fact "致合同目的落空")), .right, "承租人可解除合同"⟩
]

-- 第七百三十条 · rules/contracts_a.rules:509
def art730 : Array Rule := #[
  ⟨1, (.both (.fact "租期欠缺或不明") (.fact "依510条仍不能确定")), .status, "视为不定期租赁，双方可随时解除但须提前合理期限通知"⟩
]

-- 第七百三十一条 · rules/contracts_a.rules:510
def art731 : Array Rule := #[
  ⟨1, (.fact "租赁物危及承租人的安全或健康"), .right, "虽订约时明知不合格仍可随时解除"⟩
]

-- 第七百三十二条 · rules/contracts_a.rules:511
def art732 : Array Rule := #[
  ⟨1, (.both (.fact "房屋租期内承租人死亡") (.either (.fact "生前共同居住人") (.fact "共同经营人"))), .right, "相应人员可按原合同租赁房屋"⟩
]

-- 第七百三十三条 · rules/contracts_a.rules:512
def art733 : Array Rule := #[
  ⟨1, (.fact "租赁期限届满"), .duty, "承租人返还租赁物，符合依约或依物的性质使用后的状态"⟩
]

-- 第七百三十四条 · rules/contracts_a.rules:513
def art734 : Array Rule := #[
  ⟨1, (.both (.both (.fact "租赁期限届满") (.fact "承租人继续使用")) (.fact "出租人未异议")), .valid, "原租赁合同延续为不定期租赁"⟩,
  ⟨2, (.fact "房屋租赁期满"), .right, "承租人在同等条件下优先承租"⟩
]

-- 第七百三十五条 · rules/contracts_a.rules:515
def art735 : Array Rule := #[
  ⟨1, (.both (.both (.fact "出租人按承租人选择购买租赁物") (.fact "交承租人使用")) (.fact "承租人支付租金")), .definition, "属于融资租赁合同"⟩
]

-- 第七百三十六条 · rules/contracts_a.rules:516
def art736 : Array Rule := #[
  ⟨1, (.fact "订立融资租赁合同"), .principle, "一般约定物的名称数量规格技术性能、检验、租期、租金构成支付期限方式币种及期满归属"⟩,
  ⟨2, (.fact "订立融资租赁合同"), .duty, "采用书面形式"⟩
]

-- 第七百三十七条 · rules/contracts_a.rules:518
def art737 : Array Rule := #[
  ⟨1, (.fact "以虚构租赁物订立融资租赁合同"), .invalid, "融资租赁合同无效"⟩
]

-- 第七百三十八条 · rules/contracts_a.rules:519
def art738 : Array Rule := #[
  ⟨1, (.both (.fact "租赁物经营使用依法须许可") (.fact "出租人未取得许可")), .status, "该情形不影响融资租赁合同效力"⟩
]

-- 第七百三十九条 · rules/contracts_a.rules:520
def art739 : Array Rule := #[
  ⟨1, (.fact "出租人依承租人对出卖人及物的选择购买租赁物"), .duty, "出卖人依约交付承租人，承租人享有与受领有关的买受人权利"⟩
]

-- 第七百四十条 · rules/contracts_a.rules:521
def art740 : Array Rule := #[
  ⟨1, (.both (.fact "融资租赁卖方违反交付义务") (.either (.fact "严重不符约定") (.both (.fact "未按约交付") (.fact "承租人或出租人催告后合理期内仍未交付")))), .right, "承租人可拒收"⟩,
  ⟨2, (.fact "融资租赁承租人拒收"), .duty, "及时通知出租人"⟩
]

-- 第七百四十一条 · rules/contracts_a.rules:523
def art741 : Array Rule := #[
  ⟨1, (.both (.fact "融资租赁三方约定由承租人索赔") (.fact "出卖人违反买卖合同")), .right, "承租人可行使索赔权"⟩,
  ⟨1, (.fact "融资租赁承租人行使索赔权"), .duty, "出租人应协助"⟩
]

-- 第七百四十二条 · rules/contracts_a.rules:525
def art742 : Array Rule := #[
  ⟨1, (.both (.fact "承租人向出卖人索赔") (.neg (.either (.fact "依赖出租人技能选物") (.fact "出租人干预选物")))), .duty, "仍须履行支付租金义务"⟩,
  ⟨1, (.both (.fact "承租人向出卖人索赔") (.either (.fact "依赖出租人技能选物") (.fact "出租人干预选物"))), .right, "承租人可请求减免相应租金"⟩
]

-- 第七百四十三条 · rules/contracts_a.rules:527
def art743 : Array Rule := #[
  ⟨1, (.both (.either (.fact "出租人明知质量瑕疵不告知") (.fact "索赔时未及时提供必要协助")) (.fact "致承租人向出卖人索赔失败")), .right, "承租人可请求出租人承担相应责任"⟩,
  ⟨2, (.both (.fact "出租人怠于行使专属其行使的对出卖人索赔权") (.fact "致承租人受损")), .right, "承租人可请求出租人赔偿"⟩
]

-- 第七百四十四条 · rules/contracts_a.rules:529
def art744 : Array Rule := #[
  ⟨1, (.both (.fact "出租人依承租人对出卖人及物的选择购买租赁物") (.fact "未获承租人同意")), .forbid, "不得变更与承租人有关的买卖合同内容"⟩
]

-- 第七百四十五条 · rules/contracts_a.rules:530
def art745 : Array Rule := #[
  ⟨1, (.both (.fact "融资租赁出租人所有权未登记") (.fact "第三人善意")), .forbid, "不得对抗善意第三人"⟩
]

-- 第七百四十六条 · rules/contracts_a.rules:531
def art746 : Array Rule := #[
  ⟨1, (.both (.fact "融资租赁") (.neg (.fact "另约租金确定方式"))), .procedure, "按购置租赁物的大部分或全部成本及合理利润确定租金"⟩
]

-- 第七百四十七条 · rules/contracts_a.rules:532
def art747 : Array Rule := #[
  ⟨1, (.both (.fact "融资租赁物不符约定或使用目的") (.neg (.either (.fact "依赖出租人技能选物") (.fact "出租人干预选物")))), .exception, "出租人不承担责任"⟩
]

-- 第七百四十八条 · rules/contracts_a.rules:533
def art748 : Array Rule := #[
  ⟨1, (.fact "融资租赁"), .duty, "出租人应保证承租人占有和使用租赁物"⟩,
  ⟨2, (.either (.either (.either (.fact "无正当理由收回融资租赁物") (.fact "无正当理由妨碍干扰占有使用")) (.fact "出租人原因致第三人主张权利")) (.fact "其他不当影响占有使用")), .right, "承租人可请求出租人赔偿损失"⟩
]

-- 第七百四十九条 · rules/contracts_a.rules:535
def art749 : Array Rule := #[
  ⟨1, (.both (.fact "融资租赁承租人占有期间") (.fact "租赁物致第三人人身或财产损害")), .exception, "出租人不承担责任"⟩
]

-- 第七百五十条 · rules/contracts_a.rules:536
def art750 : Array Rule := #[
  ⟨1, (.fact "融资租赁承租人占有租赁物"), .duty, "妥善保管使用租赁物"⟩,
  ⟨2, (.fact "融资租赁承租人占有租赁物"), .duty, "承租人履行维修义务"⟩
]

def block701 : Array (Array Rule) := #[art701, art702, art703, art704, art705, art706, art707, art708, art709, art710, art711, art712, art713, art714, art715, art716, art717, art718, art719, art720, art721, art722, art723, art724, art725, art726, art727, art728, art729, art730, art731, art732, art733, art734, art735, art736, art737, art738, art739, art740, art741, art742, art743, art744, art745, art746, art747, art748, art749, art750]

end CivilCode.Codex
