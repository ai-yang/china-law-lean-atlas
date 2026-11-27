import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第四百零一条 · rules/books12.rules:810
def art401 : Array Rule := #[
  ⟨1, (.both (.fact "抵押权人在债务履行期限届满前") (.fact "与抵押人约定债务人不履行到期债务时抵押财产归债权人所有")), .priority, "只能依法就抵押财产优先受偿"⟩
]

-- 第四百零二条 · rules/books12.rules:811
def art402 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "建筑物及其他土地附着物抵押") (.fact "建设用地使用权抵押")) (.fact "海域使用权抵押")) (.fact "正在建造的建筑物抵押")), .duty, "应当办理抵押登记"⟩,
  ⟨1, (.both (.either (.either (.either (.fact "建筑物及其他土地附着物抵押") (.fact "建设用地使用权抵押")) (.fact "海域使用权抵押")) (.fact "正在建造的建筑物抵押")) (.fact "抵押已登记")), .status, "抵押权自登记时设立"⟩
]

-- 第四百零三条 · rules/books12.rules:813
def art403 : Array Rule := #[
  ⟨1, (.both (.fact "以动产抵押") (.fact "抵押合同生效")), .status, "抵押权自抵押合同生效时设立"⟩,
  ⟨1, (.both (.both (.fact "以动产抵押") (.fact "未经登记")) (.fact "第三人善意")), .forbid, "不得对抗善意第三人"⟩
]

-- 第四百零四条 · rules/books12.rules:815
def art404 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "以动产抵押") (.fact "买受人系正常经营活动中购买")) (.fact "已支付合理价款")) (.fact "已取得抵押财产")), .forbid, "不得对抗正常经营活动中已经支付合理价款并取得抵押财产的买受人"⟩
]

-- 第四百零五条 · rules/books12.rules:816
def art405 : Array Rule := #[
  ⟨1, (.both (.fact "抵押权设立前") (.fact "抵押财产已经出租并转移占有")), .valid, "原租赁关系不受该抵押权的影响"⟩
]

-- 第四百零六条 · rules/books12.rules:817
def art406 : Array Rule := #[
  ⟨1, (.both (.fact "抵押期间") (.neg (.fact "当事人另有约定"))), .power, "抵押人可以转让抵押财产"⟩,
  ⟨1, (.both (.fact "抵押期间") (.fact "当事人另有约定")), .priority, "按照其约定"⟩,
  ⟨1, (.fact "抵押财产转让"), .status, "抵押权不受影响"⟩,
  ⟨2, (.fact "抵押人转让抵押财产"), .duty, "应当及时通知抵押权人"⟩,
  ⟨2, (.both (.fact "抵押人转让抵押财产") (.fact "抵押权人能够证明抵押财产转让可能损害抵押权")), .right, "可以请求抵押人将转让所得的价款向抵押权人提前清偿债务或者提存"⟩,
  ⟨2, (.fact "以转让价款清偿且价款超过债权"), .status, "转让的价款超过债权数额的部分归抵押人所有"⟩,
  ⟨2, (.fact "以转让价款清偿且价款不足"), .liability, "不足部分由债务人清偿"⟩
]

-- 第四百零七条 · rules/books12.rules:824
def art407 : Array Rule := #[
  ⟨1, (.fact "抵押权与债权分离"), .forbid, "抵押权不得与债权分离而单独转让或者作为其他债权的担保"⟩,
  ⟨1, (.both (.both (.fact "债权转让") (.neg (.fact "法律另有规定"))) (.neg (.fact "当事人另有约定"))), .status, "担保该债权的抵押权一并转让"⟩
]

-- 第四百零八条 · rules/books12.rules:826
def art408 : Array Rule := #[
  ⟨1, (.fact "抵押人的行为足以使抵押财产价值减少"), .right, "抵押权人有权请求抵押人停止其行为"⟩,
  ⟨1, (.fact "因抵押人行为减少抵押财产价值"), .right, "抵押权人有权请求恢复抵押财产的价值，或者提供与减少的价值相应的担保"⟩,
  ⟨1, (.both (.both (.fact "因抵押人行为减少抵押财产价值") (.fact "抵押人不恢复抵押财产的价值")) (.fact "也不提供担保")), .right, "抵押权人有权请求债务人提前清偿债务"⟩
]

-- 第四百零九条 · rules/books12.rules:829
def art409 : Array Rule := #[
  ⟨1, (.fact "抵押权人"), .power, "抵押权人可以放弃抵押权或者抵押权的顺位"⟩,
  ⟨1, (.fact "抵押人与抵押权人协商一致"), .power, "抵押权人与抵押人可以协议变更抵押权顺位以及被担保的债权数额等内容"⟩,
  ⟨1, (.fact "抵押权的变更未经其他抵押权人书面同意"), .forbid, "不得对其他抵押权人产生不利影响"⟩,
  ⟨2, (.both (.both (.fact "债务人以自己的财产设定抵押") (.fact "抵押权人放弃该抵押权、抵押权顺位或者变更抵押权")) (.neg (.fact "其他担保人承诺继续担保"))), .exception, "其他担保人在抵押权人丧失优先受偿权益的范围内免除担保责任"⟩
]

-- 第四百一十条 · rules/books12.rules:833
def art410 : Array Rule := #[
  ⟨1, (.fact "债务人不履行到期债务或者发生当事人约定的实现抵押权的情形"), .right, "抵押权人可以与抵押人协议以抵押财产折价或者以拍卖、变卖该抵押财产所得的价款优先受偿"⟩,
  ⟨1, (.fact "协议损害其他债权人利益"), .right, "其他债权人可以请求人民法院撤销该协议"⟩,
  ⟨2, (.both (.fact "已具备实现抵押权条件") (.fact "抵押权人与抵押人未就抵押权实现方式达成协议")), .right, "抵押权人可以请求人民法院拍卖、变卖抵押财产"⟩,
  ⟨3, (.fact "抵押财产折价或者变卖"), .duty, "应当参照市场价格"⟩
]

-- 第四百一十一条 · rules/books12.rules:837
def art411 : Array Rule := #[
  ⟨1, (.both (.fact "已就生产设备原材料半成品产品设立浮动抵押") (.either (.either (.either (.either (.both (.fact "债务履行期限届满") (.fact "债权未实现")) (.fact "抵押人被宣告破产")) (.fact "抵押人解散")) (.fact "当事人约定的实现抵押权情形发生")) (.fact "严重影响债权实现的其他情形"))), .status, "抵押财产确定"⟩
]

-- 第四百一十二条 · rules/books12.rules:838
def art412 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债务人不履行到期债务或者发生当事人约定的实现抵押权的情形") (.fact "致使抵押财产被人民法院依法扣押")) (.fact "天然孳息")), .right, "自扣押日起可收取天然孳息"⟩,
  ⟨1, (.both (.both (.both (.fact "债务人不履行到期债务或者发生当事人约定的实现抵押权的情形") (.fact "致使抵押财产被人民法院依法扣押")) (.fact "法定孳息")) (.fact "已通知应清偿法定孳息的义务人")), .right, "自扣押日起可收取法定孳息"⟩,
  ⟨2, (.fact "抵押权人依法收取扣押抵押财产孳息"), .priority, "前款规定的孳息应当先充抵收取孳息的费用"⟩
]

-- 第四百一十三条 · rules/books12.rules:841
def art413 : Array Rule := #[
  ⟨1, (.both (.fact "抵押财产折价或者拍卖、变卖后") (.fact "处置价款超过债权额")), .status, "其价款超过债权数额的部分归抵押人所有"⟩,
  ⟨1, (.both (.fact "抵押财产折价或者拍卖、变卖后") (.fact "处置价款不足清偿")), .liability, "不足部分由债务人清偿"⟩
]

-- 第四百一十四条 · rules/books12.rules:843
def art414 : Array Rule := #[
  ⟨1, (.both (.both (.fact "同一财产向两个以上债权人抵押") (.fact "相互比较的抵押权均已登记")) (.neg (.fact "比较的两项权利之间有依法取得的价款债权超级优先权"))), .priority, "按登记先后受偿"⟩,
  ⟨1, (.both (.fact "同一财产向两个以上债权人抵押") (.fact "比较已登记与未登记抵押权")), .priority, "已登记者优先"⟩,
  ⟨1, (.both (.fact "同一财产向两个以上债权人抵押") (.fact "相互比较的抵押权均未登记")), .priority, "按照各债权比例清偿"⟩,
  ⟨2, (.fact "其他可以登记的担保物权"), .priority, "参照已登记按时间、已登记优于未登记、未登记按债权比例的顺序"⟩
]

-- 第四百一十五条 · rules/books12.rules:847
def art415 : Array Rule := #[
  ⟨1, (.both (.fact "同一财产既设立抵押权又设立质权") (.neg (.fact "比较的两项权利之间有依法取得的价款债权超级优先权"))), .priority, "拍卖、变卖该财产所得的价款按照登记、交付的时间先后确定清偿顺序"⟩
]

-- 第四百一十六条 · rules/books12.rules:848
def art416 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "动产抵押担保的主债权是抵押物的价款") (.fact "交付后已办理抵押登记")) (.compare "按期间规则计算的交付后登记日数" .le 10)) (.neg (.fact "竞争权利人为留置权人"))), .priority, "该抵押权人优先于抵押物买受人的其他担保物权人受偿"⟩
]

-- 第四百一十七条 · rules/books12.rules:849
def art417 : Array Rule := #[
  ⟨1, (.both (.fact "建设用地使用权抵押后") (.fact "其上新增建筑物")), .status, "该土地上新增的建筑物不属于抵押财产"⟩,
  ⟨1, (.both (.both (.fact "建设用地使用权抵押后") (.fact "其上新增建筑物")) (.fact "该建设用地使用权实现抵押权时")), .duty, "应当将该土地上新增的建筑物与建设用地使用权一并处分"⟩,
  ⟨1, (.both (.fact "建设用地使用权抵押后") (.fact "新增建筑物所得的价款")), .status, "抵押权人无权优先受偿"⟩
]

-- 第四百一十八条 · rules/books12.rules:852
def art418 : Array Rule := #[
  ⟨1, (.both (.both (.fact "以集体所有土地的使用权依法抵押") (.fact "实现抵押权后")) (.fact "未经法定程序")), .forbid, "不得改变土地所有权的性质和土地用途"⟩
]

-- 第四百一十九条 · rules/books12.rules:853
def art419 : Array Rule := #[
  ⟨1, (.fact "抵押权人行使抵押权"), .duty, "抵押权人应当在主债权诉讼时效期间行使抵押权"⟩,
  ⟨1, (.fact "主债权时效期间内未行使抵押权"), .status, "人民法院不予保护"⟩
]

-- 第四百二十条 · rules/books12.rules:855
def art420 : Array Rule := #[
  ⟨1, (.both (.both (.fact "为担保债务的履行") (.fact "债务人或者第三人对一定期间内将要连续发生的债权提供担保财产")) (.fact "债务人不履行到期债务或者发生当事人约定的实现抵押权的情形")), .priority, "抵押权人有权在最高债权额限度内就该担保财产优先受偿"⟩,
  ⟨2, (.both (.fact "最高额抵押权设立前已经存在的债权") (.fact "经当事人同意")), .power, "可以转入最高额抵押担保的债权范围"⟩
]

-- 第四百二十一条 · rules/books12.rules:857
def art421 : Array Rule := #[
  ⟨1, (.both (.both (.fact "最高额抵押担保的债权确定前") (.fact "部分债权转让")) (.neg (.fact "当事人另有约定"))), .forbid, "最高额抵押权不得转让"⟩
]

-- 第四百二十二条 · rules/books12.rules:858
def art422 : Array Rule := #[
  ⟨1, (.fact "最高额抵押担保的债权确定前"), .power, "抵押权人与抵押人可以通过协议变更债权确定的期间、债权范围以及最高债权额"⟩,
  ⟨1, (.both (.fact "最高额抵押担保的债权确定前") (.fact "协议变更最高额抵押")), .forbid, "变更的内容不得对其他抵押权人产生不利影响"⟩
]

-- 第四百二十三条 · rules/books12.rules:860
def art423 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.either (.fact "约定的债权确定期间届满") (.both (.both (.fact "没有明确约定债权确定期间") (.fact "最高额抵押设立已满二年")) (.fact "抵押权人或抵押人请求确定债权"))) (.fact "新的债权不可能发生")) (.fact "抵押权人知道或者应当知道抵押财产被查封、扣押")) (.fact "债务人、抵押人被宣告破产或者解散")) (.fact "法律规定债权确定的其他情形")), .status, "抵押权人的债权确定"⟩
]

-- 第四百二十四条 · rules/books12.rules:861
def art424 : Array Rule := #[
  ⟨1, (.fact "最高额抵押权"), .procedure, "适用最高额抵押规则及一般抵押权有关规定"⟩
]

-- 第四百二十五条 · rules/books12.rules:862
def art425 : Array Rule := #[
  ⟨1, (.both (.both (.fact "为担保债务的履行") (.fact "债务人或者第三人将其动产出质给债权人占有")) (.fact "债务人不履行到期债务或者发生当事人约定的实现质权的情形")), .priority, "债权人有权就该动产优先受偿"⟩,
  ⟨2, (.fact "债务人或第三人交付动产出质"), .definition, "前款规定的债务人或者第三人为出质人，债权人为质权人，交付的动产为质押财产"⟩
]

-- 第四百二十六条 · rules/books12.rules:864
def art426 : Array Rule := #[
  ⟨1, (.fact "法律或行政法规禁止转让该动产"), .forbid, "该动产不得出质"⟩
]

-- 第四百二十七条 · rules/books12.rules:865
def art427 : Array Rule := #[
  ⟨1, (.fact "设立质权"), .duty, "当事人应当采用书面形式订立质押合同"⟩,
  ⟨2, (.fact "订立质押合同"), .definition, "质押合同一般载明被担保债权的种类和数额"⟩,
  ⟨2, (.fact "订立质押合同"), .definition, "质押合同一般载明债务人履行债务的期限"⟩,
  ⟨2, (.fact "订立质押合同"), .definition, "质押合同一般载明质押财产的名称、数量等情况"⟩,
  ⟨2, (.fact "订立质押合同"), .definition, "质押合同一般载明担保的范围"⟩,
  ⟨2, (.fact "订立质押合同"), .definition, "质押合同一般载明质押财产交付的时间、方式"⟩
]

-- 第四百二十八条 · rules/books12.rules:871
def art428 : Array Rule := #[
  ⟨1, (.both (.fact "质权人在债务履行期限届满前") (.fact "与出质人约定债务人不履行到期债务时质押财产归债权人所有")), .priority, "只能依法就质押财产优先受偿"⟩
]

-- 第四百二十九条 · rules/books12.rules:872
def art429 : Array Rule := #[
  ⟨1, (.fact "出质人已交付质押财产"), .status, "质权自交付时设立"⟩
]

-- 第四百三十条 · rules/books12.rules:873
def art430 : Array Rule := #[
  ⟨1, (.both (.fact "质权人") (.neg (.fact "合同另有约定"))), .right, "质权人有权收取质押财产的孳息"⟩,
  ⟨2, (.fact "质权人收取质押财产孳息"), .priority, "前款规定的孳息应当先充抵收取孳息的费用"⟩
]

-- 第四百三十一条 · rules/books12.rules:875
def art431 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "质权人在质权存续期间") (.fact "未经出质人同意")) (.fact "擅自使用、处分质押财产")) (.fact "造成出质人损害")), .liability, "应当承担赔偿责任"⟩
]

-- 第四百三十二条 · rules/books12.rules:876
def art432 : Array Rule := #[
  ⟨1, (.fact "质权人占有质押财产"), .duty, "质权人负有妥善保管质押财产的义务"⟩,
  ⟨1, (.fact "因保管不善致使质押财产毁损、灭失"), .liability, "应当承担赔偿责任"⟩,
  ⟨2, (.fact "质权人的行为可能使质押财产毁损、灭失"), .right, "出质人可以请求质权人将质押财产提存，或者请求提前清偿债务并返还质押财产"⟩
]

-- 第四百三十三条 · rules/books12.rules:879
def art433 : Array Rule := #[
  ⟨1, (.both (.fact "因不可归责于质权人的事由可能使质押财产毁损或者价值明显减少") (.fact "足以危害质权人权利")), .right, "质权人有权请求出质人提供相应的担保"⟩,
  ⟨1, (.both (.both (.fact "因不可归责于质权人的事由可能使质押财产毁损或者价值明显减少") (.fact "足以危害质权人权利")) (.fact "出质人不提供")), .power, "质权人可以拍卖、变卖质押财产，并与出质人协议将拍卖、变卖所得的价款提前清偿债务或者提存"⟩
]

-- 第四百三十四条 · rules/books12.rules:881
def art434 : Array Rule := #[
  ⟨1, (.both (.both (.fact "质权人在质权存续期间") (.fact "未经出质人同意转质")) (.fact "造成质押财产毁损、灭失")), .liability, "应当承担赔偿责任"⟩
]

-- 第四百三十五条 · rules/books12.rules:882
def art435 : Array Rule := #[
  ⟨1, (.fact "质权人"), .power, "质权人可以放弃质权"⟩,
  ⟨1, (.both (.both (.fact "债务人以自己的财产出质") (.fact "质权人放弃该质权")) (.neg (.fact "其他担保人承诺继续担保"))), .exception, "其他担保人在质权人丧失优先受偿权益的范围内免除担保责任"⟩
]

-- 第四百三十六条 · rules/books12.rules:884
def art436 : Array Rule := #[
  ⟨1, (.fact "债务人履行债务或者出质人提前清偿所担保的债权"), .duty, "质权人应当返还质押财产"⟩,
  ⟨2, (.fact "债务人不履行到期债务或者发生当事人约定的实现质权的情形"), .power, "质权人可以与出质人协议以质押财产折价"⟩,
  ⟨2, (.fact "债务人不履行到期债务或者发生当事人约定的实现质权的情形"), .priority, "也可以就拍卖、变卖质押财产所得的价款优先受偿"⟩,
  ⟨3, (.fact "质押财产折价或者变卖"), .duty, "应当参照市场价格"⟩
]

-- 第四百三十七条 · rules/books12.rules:888
def art437 : Array Rule := #[
  ⟨1, (.fact "债务履行期限届满"), .right, "出质人可以请求质权人在债务履行期限届满后及时行使质权"⟩,
  ⟨1, (.both (.both (.fact "债务履行期限届满") (.fact "出质人请求及时行使")) (.fact "质权人不行使")), .right, "出质人可以请求人民法院拍卖、变卖质押财产"⟩,
  ⟨2, (.both (.fact "出质人请求质权人及时行使质权") (.fact "因质权人怠于行使权利造成出质人损害")), .liability, "由质权人承担赔偿责任"⟩
]

-- 第四百三十八条 · rules/books12.rules:891
def art438 : Array Rule := #[
  ⟨1, (.both (.fact "质押财产折价或者拍卖、变卖后") (.fact "处置价款超过债权额")), .status, "其价款超过债权数额的部分归出质人所有"⟩,
  ⟨1, (.both (.fact "质押财产折价或者拍卖、变卖后") (.fact "处置价款不足清偿")), .liability, "不足部分由债务人清偿"⟩
]

-- 第四百三十九条 · rules/books12.rules:893
def art439 : Array Rule := #[
  ⟨1, (.fact "出质人与质权人协议设立最高额质权"), .power, "出质人与质权人可以协议设立最高额质权"⟩,
  ⟨2, (.fact "最高额质权"), .procedure, "适用动产质权有关规定并参照最高额抵押权规则"⟩
]

-- 第四百四十条 · rules/books12.rules:895
def art440 : Array Rule := #[
  ⟨1, (.both (.fact "债务人或第三人有权处分") (.either (.either (.either (.either (.either (.either (.fact "汇票、本票、支票") (.fact "债券、存款单")) (.fact "仓单、提单")) (.fact "可以转让的基金份额、股权")) (.fact "可以转让的注册商标专用权、专利权、著作权等知识产权中的财产权")) (.fact "现有的以及将有的应收账款")) (.fact "法律、行政法规规定可以出质的其他财产权利"))), .power, "可以设立权利质权"⟩
]

-- 第四百四十一条 · rules/books12.rules:896
def art441 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "以汇票、本票、支票、债券、存款单、仓单、提单出质") (.fact "有权利凭证")) (.fact "已交付权利凭证")) (.neg (.fact "法律另有规定"))), .status, "质权自权利凭证交付质权人时设立"⟩,
  ⟨1, (.both (.both (.both (.fact "以汇票、本票、支票、债券、存款单、仓单、提单出质") (.fact "没有权利凭证")) (.fact "已办理出质登记")) (.neg (.fact "法律另有规定"))), .status, "质权自办理出质登记时设立"⟩,
  ⟨1, (.both (.fact "以汇票、本票、支票、债券、存款单、仓单、提单出质") (.fact "法律另有规定")), .priority, "依照其规定"⟩
]

-- 第四百四十二条 · rules/books12.rules:899
def art442 : Array Rule := #[
  ⟨1, (.fact "汇票、本票、支票、债券、存款单、仓单、提单的兑现日期或者提货日期先于主债权到期"), .power, "质权人可以兑现或者提货，并与出质人协议将兑现的价款或者提取的货物提前清偿债务或者提存"⟩
]

-- 第四百四十三条 · rules/books12.rules:900
def art443 : Array Rule := #[
  ⟨1, (.both (.fact "以基金份额、股权出质") (.fact "已办理出质登记")), .status, "质权自办理出质登记时设立"⟩,
  ⟨2, (.both (.fact "基金份额、股权出质后") (.neg (.fact "出质人与质权人协商同意"))), .forbid, "不得转让"⟩,
  ⟨2, (.both (.fact "基金份额、股权出质后") (.fact "有转让所得价款")), .duty, "应当向质权人提前清偿债务或者提存"⟩
]

-- 第四百四十四条 · rules/books12.rules:903
def art444 : Array Rule := #[
  ⟨1, (.both (.fact "以注册商标专用权、专利权、著作权等知识产权中的财产权出质") (.fact "已办理出质登记")), .status, "质权自办理出质登记时设立"⟩,
  ⟨2, (.both (.fact "知识产权中的财产权出质后") (.neg (.fact "出质人与质权人协商同意"))), .forbid, "出质人不得转让或者许可他人使用"⟩,
  ⟨2, (.both (.fact "知识产权中的财产权出质后") (.fact "有转让或许可使用所得价款")), .duty, "应当向质权人提前清偿债务或者提存"⟩
]

-- 第四百四十五条 · rules/books12.rules:906
def art445 : Array Rule := #[
  ⟨1, (.both (.fact "以应收账款出质") (.fact "已办理出质登记")), .status, "质权自办理出质登记时设立"⟩,
  ⟨2, (.both (.fact "应收账款出质后") (.neg (.fact "出质人与质权人协商同意"))), .forbid, "不得转让"⟩,
  ⟨2, (.both (.fact "应收账款出质后") (.fact "有转让所得价款")), .duty, "应当向质权人提前清偿债务或者提存"⟩
]

-- 第四百四十六条 · rules/books12.rules:909
def art446 : Array Rule := #[
  ⟨1, (.fact "权利质权"), .procedure, "适用权利质权特别规定以及动产质权有关规定"⟩
]

-- 第四百四十七条 · rules/books12.rules:910
def art447 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "债务人不履行到期债务") (.fact "债权人已合法占有债务人动产")) (.either (.fact "动产与债权同一法律关系") (.fact "企业之间留置"))) (.neg (.fact "法律禁止留置"))) (.neg (.fact "约定禁止留置"))), .right, "债权人可以留置已经合法占有的债务人的动产，并有权就该动产优先受偿"⟩,
  ⟨2, (.fact "债权人依法留置债务人的动产"), .definition, "前款规定的债权人为留置权人，占有的动产为留置财产"⟩
]

-- 第四百四十八条 · rules/books12.rules:912
def art448 : Array Rule := #[
  ⟨1, (.both (.fact "债权人留置的动产") (.neg (.fact "企业之间留置"))), .duty, "应当与债权属于同一法律关系"⟩
]

-- 第四百四十九条 · rules/books12.rules:913
def art449 : Array Rule := #[
  ⟨1, (.fact "法律规定或者当事人约定不得留置的动产"), .forbid, "不得留置"⟩
]

-- 第四百五十条 · rules/books12.rules:914
def art450 : Array Rule := #[
  ⟨1, (.fact "留置财产为可分物"), .duty, "留置财产的价值应当相当于债务的金额"⟩
]

def block401 : Array (Array Rule) := #[art401, art402, art403, art404, art405, art406, art407, art408, art409, art410, art411, art412, art413, art414, art415, art416, art417, art418, art419, art420, art421, art422, art423, art424, art425, art426, art427, art428, art429, art430, art431, art432, art433, art434, art435, art436, art437, art438, art439, art440, art441, art442, art443, art444, art445, art446, art447, art448, art449, art450]

end CivilCode.Codex
