import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第六百零一条 · rules/contracts_a.rules:278
def art601 : Array Rule := #[
  ⟨1, (.fact "约定交付时间"), .duty, "出卖人依约交付"⟩,
  ⟨1, (.fact "约定交付期限"), .power, "出卖人可在期限内任一时间交付"⟩
]

-- 第六百零二条 · rules/contracts_a.rules:280
def art602 : Array Rule := #[
  ⟨1, (.fact "买卖合同交付期限未约定或不明"), .procedure, "先按510条补充确定，仍不明按511条第四项随时履行或请求履行并留必要准备时间"⟩
]

-- 第六百零三条 · rules/contracts_a.rules:281
def art603 : Array Rule := #[
  ⟨1, (.fact "约定交付地点"), .duty, "在约定地点交付"⟩,
  ⟨2, (.both (.both (.fact "交付地点欠缺或不明") (.fact "依510条仍不能确定")) (.fact "标的需运输")), .duty, "交第一承运人运交买受人"⟩,
  ⟨2, (.both (.both (.both (.fact "交付地点欠缺或不明") (.fact "依510条仍不能确定")) (.neg (.fact "标的需运输"))) (.fact "双方订约时知悉标的所在地")), .duty, "在该地交付"⟩,
  ⟨2, (.both (.both (.both (.fact "交付地点欠缺或不明") (.fact "依510条仍不能确定")) (.neg (.fact "标的需运输"))) (.neg (.fact "双方订约时知悉标的所在地"))), .duty, "在出卖人订约时营业地交付"⟩
]

-- 第六百零四条 · rules/contracts_a.rules:285
def art604 : Array Rule := #[
  ⟨1, (.both (.both (.fact "买卖标的尚未交付") (.neg (.fact "法律另定风险"))) (.neg (.fact "另约风险负担"))), .status, "毁损灭失风险由出卖人承担"⟩,
  ⟨1, (.both (.both (.fact "买卖标的已交付") (.neg (.fact "法律另定风险"))) (.neg (.fact "另约风险负担"))), .status, "毁损灭失风险由买受人承担"⟩
]

-- 第六百零五条 · rules/contracts_a.rules:287
def art605 : Array Rule := #[
  ⟨1, (.fact "买受人原因致未按期交付"), .status, "自违反约定时起买受人负担毁损灭失风险"⟩
]

-- 第六百零六条 · rules/contracts_a.rules:288
def art606 : Array Rule := #[
  ⟨1, (.both (.fact "出卖已交承运人的在途标的") (.neg (.fact "另约风险负担"))), .status, "合同成立时起由买受人承担毁损灭失风险"⟩
]

-- 第六百零七条 · rules/contracts_a.rules:289
def art607 : Array Rule := #[
  ⟨1, (.both (.fact "依约运至买受人指定地点") (.fact "已交承运人")), .status, "买受人承担毁损灭失风险"⟩,
  ⟨2, (.both (.both (.fact "交付地点未约定或不明") (.fact "依法须运输")) (.fact "已交第一承运人")), .status, "买受人承担毁损灭失风险"⟩
]

-- 第六百零八条 · rules/contracts_a.rules:291
def art608 : Array Rule := #[
  ⟨1, (.both (.fact "依约或依法置于交付地") (.fact "买受人违约未收取")), .status, "自违约时起由买受人承担毁损灭失风险"⟩
]

-- 第六百零九条 · rules/contracts_a.rules:292
def art609 : Array Rule := #[
  ⟨1, (.fact "出卖人未按约交付有关单证资料"), .status, "不影响标的物毁损灭失风险转移"⟩
]

-- 第六百一十条 · rules/contracts_a.rules:293
def art610 : Array Rule := #[
  ⟨1, (.fact "不符质量要求致合同目的落空"), .right, "买受人可拒收或解除合同"⟩,
  ⟨1, (.both (.fact "不符质量要求致合同目的落空") (.either (.fact "买受人拒收") (.fact "买受人解除合同"))), .status, "出卖人承担毁损灭失风险"⟩
]

-- 第六百一十一条 · rules/contracts_a.rules:295
def art611 : Array Rule := #[
  ⟨1, (.both (.fact "标的物风险已归买受人") (.fact "出卖人履行不符约定")), .right, "买受人仍可请求违约责任"⟩
]

-- 第六百一十二条 · rules/contracts_a.rules:296
def art612 : Array Rule := #[
  ⟨1, (.both (.both (.fact "出卖人交付标的物") (.neg (.fact "法律另定权利担保"))) (.neg (.fact "买受人订约时知道或应知第三人权利"))), .duty, "保证第三人对标的物不享有权利"⟩
]

-- 第六百一十三条 · rules/contracts_a.rules:297
def art613 : Array Rule := #[
  ⟨1, (.fact "买受人订约时知道或应知第三人权利"), .exception, "出卖人不承担612条的权利瑕疵担保义务"⟩
]

-- 第六百一十四条 · rules/contracts_a.rules:298
def art614 : Array Rule := #[
  ⟨1, (.both (.fact "买受人有确切证据证明第三人享有权利") (.neg (.fact "出卖人提供适当担保"))), .right, "可中止支付相应价款"⟩
]

-- 第六百一十五条 · rules/contracts_a.rules:299
def art615 : Array Rule := #[
  ⟨1, (.fact "买卖合同有约定质量要求"), .duty, "出卖人按约定质量交付"⟩,
  ⟨1, (.fact "出卖人提供质量说明"), .duty, "交付物应符合说明的质量要求"⟩
]

-- 第六百一十六条 · rules/contracts_a.rules:301
def art616 : Array Rule := #[
  ⟨1, (.both (.fact "买卖标的质量约定欠缺或不明") (.fact "依510条仍不能确定")), .priority, "按511条第一项的质量标准顺位履行"⟩
]

-- 第六百一十七条 · rules/contracts_a.rules:302
def art617 : Array Rule := #[
  ⟨1, (.fact "交付的标的物不符质量要求"), .right, "可依582至584条请求补救、损失赔偿等违约责任"⟩
]

-- 第六百一十八条 · rules/contracts_a.rules:303
def art618 : Array Rule := #[
  ⟨1, (.both (.fact "约定减免瑕疵责任") (.either (.fact "出卖人故意未告知瑕疵") (.fact "出卖人重大过失未告知瑕疵"))), .forbid, "出卖人不得援用减免责约定"⟩
]

-- 第六百一十九条 · rules/contracts_a.rules:304
def art619 : Array Rule := #[
  ⟨1, (.fact "包装方式已有约定"), .duty, "按约定包装交付"⟩,
  ⟨1, (.both (.both (.fact "包装约定欠缺或不明") (.fact "依510条仍不能确定")) (.fact "有通用包装方式")), .duty, "用通用方式包装"⟩,
  ⟨1, (.both (.both (.fact "包装约定欠缺或不明") (.fact "依510条仍不能确定")) (.neg (.fact "有通用包装方式"))), .duty, "采用足以保护标的物且有利节约资源保护生态环境的包装"⟩
]

-- 第六百二十条 · rules/contracts_a.rules:307
def art620 : Array Rule := #[
  ⟨1, (.both (.fact "买受人收到标的物") (.fact "约定检验期限")), .duty, "在约定期限内检验"⟩,
  ⟨1, (.both (.fact "买受人收到标的物") (.neg (.fact "约定检验期限"))), .duty, "及时检验"⟩
]

-- 第六百二十一条 · rules/contracts_a.rules:309
def art621 : Array Rule := #[
  ⟨1, (.both (.both (.fact "约定检验期限") (.fact "数量或质量不符约定")) (.neg (.fact "卖方知道或应知不符约定"))), .duty, "买受人在检验期内通知出卖人"⟩,
  ⟨1, (.both (.both (.fact "约定检验期限") (.fact "买受人怠于通知")) (.neg (.fact "卖方知道或应知不符约定"))), .status, "视为数量或质量符合约定"⟩,
  ⟨2, (.both (.both (.neg (.fact "约定检验期限")) (.fact "数量或质量不符约定")) (.neg (.fact "卖方知道或应知不符约定"))), .duty, "应在发现或应发现后的合理期限内通知"⟩,
  ⟨2, (.both (.both (.neg (.fact "约定检验期限")) (.neg (.fact "卖方知道或应知不符约定"))) (.either (.either (.fact "合理期内未通知") (.both (.neg (.fact "有质量保证期")) (.fact "收货起二年内未通知"))) (.both (.fact "有质量保证期") (.fact "质保期内未通知")))), .status, "视为数量或质量符合约定"⟩,
  ⟨3, (.fact "卖方知道或应知不符约定"), .exception, "买受人不受621条前两款通知时间限制"⟩
]

-- 第六百二十二条 · rules/contracts_a.rules:314
def art622 : Array Rule := #[
  ⟨1, (.both (.fact "约定检验期过短") (.fact "依标的性质及交易习惯难以在期内全面检验")), .status, "约定期限仅为外观瑕疵异议期限"⟩,
  ⟨2, (.either (.fact "约定检验期短于法定期限") (.fact "约定质保期短于法定期限")), .priority, "以法律行政法规规定的期限为准"⟩
]

-- 第六百二十三条 · rules/contracts_a.rules:316
def art623 : Array Rule := #[
  ⟨1, (.both (.both (.neg (.fact "约定检验期限")) (.fact "买受人签收载有数量型号规格的送货单确认单等")) (.neg (.fact "有足以推翻之证据"))), .status, "推定买受人已检验数量及外观瑕疵"⟩
]

-- 第六百二十四条 · rules/contracts_a.rules:317
def art624 : Array Rule := #[
  ⟨1, (.both (.fact "依买受人指示向第三人交付") (.fact "两组当事人所定检验标准不一致")), .priority, "适用买卖双方约定的检验标准"⟩
]

-- 第六百二十五条 · rules/contracts_a.rules:318
def art625 : Array Rule := #[
  ⟨1, (.fact "依法或依约有效年限届满后须回收"), .duty, "出卖人应自行或委托第三人回收"⟩
]

-- 第六百二十六条 · rules/contracts_a.rules:319
def art626 : Array Rule := #[
  ⟨1, (.fact "买卖价款数额及支付方式已约定"), .duty, "买受人依约定数额和方式支付"⟩,
  ⟨1, (.fact "买卖价款数额或支付方式欠缺或不明"), .procedure, "依510条补充确定，仍不能确定时数额依511条第二项、方式依第五项处理"⟩
]

-- 第六百二十七条 · rules/contracts_a.rules:321
def art627 : Array Rule := #[
  ⟨1, (.fact "约定支付地点"), .duty, "买受人在约定地支付"⟩,
  ⟨1, (.both (.both (.fact "支付地点欠缺或不明") (.fact "依510条仍不能确定")) (.neg (.fact "约定交物或单证为付款条件"))), .duty, "在出卖人营业地支付"⟩,
  ⟨1, (.both (.both (.fact "支付地点欠缺或不明") (.fact "依510条仍不能确定")) (.fact "约定交物或单证为付款条件")), .duty, "在交物或交提货单证所在地支付"⟩
]

-- 第六百二十八条 · rules/contracts_a.rules:324
def art628 : Array Rule := #[
  ⟨1, (.fact "约定支付时间"), .duty, "按约定时间支付"⟩,
  ⟨1, (.both (.fact "支付时间欠缺或不明") (.fact "依510条仍不能确定")), .duty, "在收到标的物或提货单证时同时支付"⟩
]

-- 第六百二十九条 · rules/contracts_a.rules:326
def art629 : Array Rule := #[
  ⟨1, (.fact "出卖人多交标的物"), .right, "买受人可接收或拒收多交部分"⟩,
  ⟨1, (.fact "买受人接收多交部分"), .duty, "按约定价格支付该部分价款"⟩,
  ⟨1, (.fact "买受人拒收多交部分"), .duty, "及时通知出卖人"⟩
]

-- 第六百三十条 · rules/contracts_a.rules:329
def art630 : Array Rule := #[
  ⟨1, (.both (.fact "交付前产生孳息") (.neg (.fact "另约孳息归属"))), .status, "孳息归出卖人"⟩,
  ⟨1, (.both (.fact "交付后产生孳息") (.neg (.fact "另约孳息归属"))), .status, "孳息归买受人"⟩
]

-- 第六百三十一条 · rules/contracts_a.rules:331
def art631 : Array Rule := #[
  ⟨1, (.fact "因主物不符约定解除合同"), .status, "解除效力及于从物"⟩,
  ⟨1, (.fact "因从物不符约定解除合同"), .status, "解除效力不及于主物"⟩
]

-- 第六百三十二条 · rules/contracts_a.rules:333
def art632 : Array Rule := #[
  ⟨1, (.both (.fact "数物买卖") (.fact "其中一物不符约定")), .right, "买受人可就该物解除"⟩,
  ⟨1, (.both (.both (.fact "数物买卖") (.fact "其中一物不符约定")) (.fact "与他物分离显损价值")), .right, "买受人可就数物解除"⟩
]

-- 第六百三十三条 · rules/contracts_a.rules:335
def art633 : Array Rule := #[
  ⟨1, (.both (.both (.fact "分批交付") (.fact "一批未交或不符约定")) (.fact "该批合同目的落空")), .right, "买受人可就该批解除"⟩,
  ⟨2, (.both (.both (.fact "分批交付") (.fact "一批未交或不符约定")) (.fact "致其后各批目的落空")), .right, "买受人可就该批及之后各批解除"⟩,
  ⟨3, (.both (.fact "买受人就其中一批解除") (.fact "该批与其他各批相互依存")), .right, "可就已交付和未交付各批解除"⟩
]

-- 第六百三十四条 · rules/contracts_a.rules:338
def art634 : Array Rule := #[
  ⟨1, (.both (.both (.fact "分期付款") (.fact "未付到期价款达全部价款五分之一")) (.fact "催告后合理期内仍未支付")), .right, "出卖人可请求全价或解除合同"⟩,
  ⟨2, (.fact "出卖人依法因分期价款逾期解除"), .right, "可请求标的物使用费"⟩
]

-- 第六百三十五条 · rules/contracts_a.rules:340
def art635 : Array Rule := #[
  ⟨1, (.fact "凭样品买卖"), .duty, "双方应封存样品，可说明质量，交付物质量应与样品及其说明相同"⟩
]

-- 第六百三十六条 · rules/contracts_a.rules:341
def art636 : Array Rule := #[
  ⟨1, (.both (.both (.fact "凭样品买卖") (.fact "样品有隐蔽瑕疵")) (.fact "买受人不知")), .duty, "即使交付物同样品，出卖人仍应符合该种物通常质量标准"⟩
]

-- 第六百三十七条 · rules/contracts_a.rules:342
def art637 : Array Rule := #[
  ⟨1, (.fact "试用买卖"), .power, "双方可以约定试用期"⟩,
  ⟨1, (.both (.fact "试用期欠缺或不明") (.fact "依510条仍不能确定")), .power, "由出卖人确定试用期"⟩
]

-- 第六百三十八条 · rules/contracts_a.rules:344
def art638 : Array Rule := #[
  ⟨1, (.fact "试用期内"), .right, "买受人可购买或拒绝购买"⟩,
  ⟨1, (.both (.fact "试用期满") (.fact "买受人未表示购买与否")), .status, "视为购买"⟩,
  ⟨2, (.both (.fact "试用期内") (.either (.either (.either (.fact "支付部分价款") (.fact "出卖试用物")) (.fact "出租试用物")) (.fact "设立担保物权等处分"))), .status, "视为同意购买"⟩
]

-- 第六百三十九条 · rules/contracts_a.rules:347
def art639 : Array Rule := #[
  ⟨1, (.both (.fact "试用买卖") (.fact "使用费欠缺或不明")), .status, "出卖人无权请求使用费"⟩
]

-- 第六百四十条 · rules/contracts_a.rules:348
def art640 : Array Rule := #[
  ⟨1, (.fact "试用期内"), .status, "毁损灭失风险由出卖人承担"⟩
]

-- 第六百四十一条 · rules/contracts_a.rules:349
def art641 : Array Rule := #[
  ⟨1, (.fact "订立买卖合同"), .power, "可约定未付款或未履行其他义务时出卖人保留所有权"⟩,
  ⟨2, (.both (.both (.fact "所有权保留") (.fact "未登记")) (.fact "第三人善意")), .forbid, "出卖人不得以保留所有权对抗该第三人"⟩
]

-- 第六百四十二条 · rules/contracts_a.rules:351
def art642 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "所有权保留") (.fact "所有权尚未转移")) (.either (.either (.both (.fact "未依约付款") (.fact "催告后合理期内仍未支付")) (.fact "未完成约定特定条件")) (.fact "出卖出质或其他不当处分"))) (.fact "造成出卖人损害")) (.neg (.fact "另约取回权"))), .right, "出卖人可取回标的物"⟩,
  ⟨2, (.fact "依法取回所有权保留标的"), .power, "出卖人可与买受人协商取回"⟩,
  ⟨2, (.both (.fact "依法取回所有权保留标的") (.fact "协商不成")), .procedure, "可参照担保物权实现程序"⟩
]

-- 第六百四十三条 · rules/contracts_a.rules:354
def art643 : Array Rule := #[
  ⟨1, (.both (.fact "出卖人已依法取回保留所有权标的") (.fact "约定或指定的合理回赎期内消除取回事由")), .right, "买受人可请求回赎"⟩,
  ⟨2, (.both (.fact "出卖人已依法取回保留所有权标的") (.fact "回赎期内未回赎")), .power, "可合理价出售；扣减欠价及必要费用后有余应返还，不足由买受人清偿"⟩
]

-- 第六百四十四条 · rules/contracts_a.rules:356
def art644 : Array Rule := #[
  ⟨1, (.fact "招标投标买卖"), .priority, "权利义务及程序适用有关法律行政法规"⟩
]

-- 第六百四十五条 · rules/contracts_a.rules:357
def art645 : Array Rule := #[
  ⟨1, (.fact "拍卖交易"), .priority, "权利义务及程序适用有关法律行政法规"⟩
]

-- 第六百四十六条 · rules/contracts_a.rules:358
def art646 : Array Rule := #[
  ⟨1, (.both (.fact "其他有偿合同") (.fact "法律就该合同有规定")), .priority, "适用该规定"⟩,
  ⟨1, (.both (.fact "其他有偿合同") (.neg (.fact "法律就该合同有规定"))), .priority, "参照买卖合同规定"⟩
]

-- 第六百四十七条 · rules/contracts_a.rules:360
def art647 : Array Rule := #[
  ⟨1, (.both (.fact "约定易货") (.fact "转移标的物所有权")), .priority, "参照买卖合同规定"⟩
]

-- 第六百四十八条 · rules/contracts_a.rules:361
def art648 : Array Rule := #[
  ⟨1, (.both (.fact "约定向用户供电") (.fact "约定用户支付电费")), .definition, "属于供用电合同"⟩,
  ⟨2, (.both (.fact "向公众供电") (.fact "用电人提出合理订约要求")), .forbid, "供电人不得拒绝"⟩
]

-- 第六百四十九条 · rules/contracts_a.rules:363
def art649 : Array Rule := #[
  ⟨1, (.fact "订立供用电合同"), .principle, "一般约定供电方式质量时间、用电容量地址性质、计量、电价结算及设施维护责任"⟩
]

-- 第六百五十条 · rules/contracts_a.rules:364
def art650 : Array Rule := #[
  ⟨1, (.both (.fact "供用电合同") (.fact "履行地点明确约定")), .status, "按约定确定履行地"⟩,
  ⟨1, (.both (.fact "供用电合同") (.fact "履行地点欠缺或不明")), .status, "以供电设施产权分界处为履行地"⟩
]

def block601 : Array (Array Rule) := #[art601, art602, art603, art604, art605, art606, art607, art608, art609, art610, art611, art612, art613, art614, art615, art616, art617, art618, art619, art620, art621, art622, art623, art624, art625, art626, art627, art628, art629, art630, art631, art632, art633, art634, art635, art636, art637, art638, art639, art640, art641, art642, art643, art644, art645, art646, art647, art648, art649, art650]

end CivilCode.Codex
