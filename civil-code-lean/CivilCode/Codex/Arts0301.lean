import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第三百零一条 · rules/books12.rules:597
def art301 : Array Rule := #[
  ⟨1, (.both (.both (.fact "处分共有的不动产或者动产以及对共有的不动产或者动产作重大修缮、变更性质或者用途") (.neg (.fact "共有人另有约定"))) (.fact "按份共有")), .duty, "须经占份额三分之二以上的共有人同意"⟩,
  ⟨1, (.both (.both (.fact "处分共有的不动产或者动产以及对共有的不动产或者动产作重大修缮、变更性质或者用途") (.neg (.fact "共有人另有约定"))) (.fact "共同共有")), .duty, "须经全体共有人同意"⟩,
  ⟨1, (.both (.fact "处分共有的不动产或者动产以及对共有的不动产或者动产作重大修缮、变更性质或者用途") (.fact "共有人另有约定")), .priority, "依共有人约定"⟩
]

-- 第三百零二条 · rules/books12.rules:600
def art302 : Array Rule := #[
  ⟨1, (.both (.fact "共有人对共有物的管理费用以及其他负担") (.fact "明确约定负担")), .priority, "按照其约定"⟩,
  ⟨1, (.both (.both (.fact "共有人对共有物的管理费用以及其他负担") (.fact "没有约定或者约定不明确")) (.fact "按份共有")), .liability, "按份共有人按照其份额负担"⟩,
  ⟨1, (.both (.both (.fact "共有人对共有物的管理费用以及其他负担") (.fact "没有约定或者约定不明确")) (.fact "共同共有")), .liability, "共同共有人共同负担"⟩
]

-- 第三百零三条 · rules/books12.rules:603
def art303 : Array Rule := #[
  ⟨1, (.both (.both (.fact "共有人约定不得分割共有的不动产或者动产") (.fact "以维持共有关系")) (.neg (.fact "有重大理由需要分割"))), .duty, "应当按照约定"⟩,
  ⟨1, (.both (.fact "共有人约定不得分割共有的不动产或者动产") (.fact "有重大理由需要分割")), .right, "可以请求分割"⟩,
  ⟨1, (.both (.fact "没有约定或者约定不明确") (.fact "按份共有")), .right, "按份共有人可以随时请求分割"⟩,
  ⟨1, (.both (.both (.fact "没有约定或者约定不明确") (.fact "共同共有")) (.either (.fact "共有基础丧失") (.fact "有重大理由需要分割"))), .right, "可以请求分割"⟩,
  ⟨1, (.fact "因分割造成其他共有人损害"), .liability, "应当给予赔偿"⟩
]

-- 第三百零四条 · rules/books12.rules:608
def art304 : Array Rule := #[
  ⟨1, (.fact "共有人分割共有物"), .power, "共有人可以协商确定分割方式"⟩,
  ⟨1, (.both (.fact "达不成协议") (.fact "共有的不动产或者动产可以分割且不会因分割减损价值")), .duty, "应当对实物予以分割"⟩,
  ⟨1, (.both (.fact "达不成协议") (.fact "难以分割或者因分割会减损价值")), .duty, "应当对折价或者拍卖、变卖取得的价款予以分割"⟩,
  ⟨2, (.fact "共有人分割所得的不动产或者动产有瑕疵"), .liability, "其他共有人应当分担损失"⟩
]

-- 第三百零五条 · rules/books12.rules:612
def art305 : Array Rule := #[
  ⟨1, (.fact "按份共有"), .right, "按份共有人可以转让其享有的共有的不动产或者动产份额"⟩,
  ⟨1, (.both (.fact "共有份额转让") (.fact "同等购买条件")), .priority, "其他共有人在同等条件下享有优先购买的权利"⟩
]

-- 第三百零六条 · rules/books12.rules:614
def art306 : Array Rule := #[
  ⟨1, (.fact "按份共有人转让其享有的共有的不动产或者动产份额"), .duty, "应当将转让条件及时通知其他共有人"⟩,
  ⟨1, (.fact "其他共有人主张优先购买权"), .duty, "其他共有人应当在合理期限内行使优先购买权"⟩,
  ⟨2, (.fact "两个以上其他共有人主张行使优先购买权"), .procedure, "协商确定各自的购买比例"⟩,
  ⟨2, (.both (.fact "两个以上其他共有人主张行使优先购买权") (.fact "协商不成")), .procedure, "按照转让时各自的共有份额比例行使优先购买权"⟩
]

-- 第三百零七条 · rules/books12.rules:618
def art307 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "因共有的不动产或者动产产生的债权债务") (.fact "在对外关系上")) (.neg (.fact "法律另有规定"))) (.neg (.fact "第三人知道不具连带关系"))), .liability, "共有人享有连带债权、承担连带债务"⟩,
  ⟨1, (.both (.both (.both (.fact "因共有的不动产或者动产产生的债权债务") (.fact "在共有人内部关系上")) (.neg (.fact "共有人另有约定"))) (.fact "按份共有")), .liability, "按份共有人按照份额享有债权、承担债务"⟩,
  ⟨1, (.both (.both (.both (.fact "因共有的不动产或者动产产生的债权债务") (.fact "在共有人内部关系上")) (.neg (.fact "共有人另有约定"))) (.fact "共同共有")), .liability, "共同共有人共同享有债权、承担债务"⟩,
  ⟨1, (.fact "偿还债务超过自己应当承担份额的按份共有人"), .right, "有权向其他共有人追偿"⟩
]

-- 第三百零八条 · rules/books12.rules:622
def art308 : Array Rule := #[
  ⟨1, (.both (.fact "未约定或未明确约定共有类型") (.neg (.fact "具有家庭关系等例外"))), .status, "视为按份共有"⟩
]

-- 第三百零九条 · rules/books12.rules:623
def art309 : Array Rule := #[
  ⟨1, (.both (.both (.fact "按份共有人对共有的不动产或者动产享有的份额") (.fact "没有约定或者约定不明确")) (.neg (.fact "不能确定出资额"))), .procedure, "按照出资额确定"⟩,
  ⟨1, (.both (.both (.fact "按份共有人对共有的不动产或者动产享有的份额") (.fact "没有约定或者约定不明确")) (.fact "不能确定出资额")), .status, "视为等额享有"⟩
]

-- 第三百一十条 · rules/books12.rules:625
def art310 : Array Rule := #[
  ⟨1, (.fact "两个以上组织、个人共同享有用益物权、担保物权"), .procedure, "参照共有章规则处理共同享有的用益物权或担保物权"⟩
]

-- 第三百一十一条 · rules/books12.rules:626
def art311 : Array Rule := #[
  ⟨1, (.both (.both (.fact "无处分权人将不动产或者动产转让给受让人") (.either (.either (.neg (.fact "受让时善意")) (.neg (.fact "合理价格转让"))) (.neg (.either (.both (.fact "依法须登记") (.fact "已登记")) (.both (.neg (.fact "依法须登记")) (.fact "已交付")))))) (.neg (.fact "另有法律例外"))), .right, "所有权人有权追回"⟩,
  ⟨1, (.both (.both (.both (.both (.fact "无处分权人将不动产或者动产转让给受让人") (.fact "受让时善意")) (.fact "合理价格转让")) (.either (.both (.fact "依法须登记") (.fact "已登记")) (.both (.neg (.fact "依法须登记")) (.fact "已交付")))) (.neg (.fact "另有法律例外"))), .status, "受让人取得该不动产或者动产的所有权"⟩,
  ⟨2, (.fact "受让人依据前款规定取得不动产或者动产的所有权"), .right, "原所有权人有权向无处分权人请求损害赔偿"⟩,
  ⟨3, (.fact "当事人善意取得其他物权"), .procedure, "参照适用善意取得及原权利人向无处分权人求偿的规定"⟩
]

-- 第三百一十二条 · rules/books12.rules:630
def art312 : Array Rule := #[
  ⟨1, (.fact "遗失物"), .right, "所有权人或者其他权利人有权追回遗失物"⟩,
  ⟨1, (.fact "该遗失物通过转让被他人占有"), .right, "权利人有权向无处分权人请求损害赔偿"⟩,
  ⟨1, (.both (.fact "该遗失物通过转让被他人占有") (.fact "知或应知受让人之日起二年内")), .right, "可向受让人请求返还原物"⟩,
  ⟨1, (.both (.both (.fact "该遗失物通过转让被他人占有") (.fact "受让人通过拍卖或者向具有经营资格的经营者购得该遗失物")) (.fact "权利人请求返还")), .duty, "权利人请求返还原物时应当支付受让人所付的费用"⟩,
  ⟨1, (.fact "权利人向受让人支付所付费用后"), .right, "有权向无处分权人追偿"⟩
]

-- 第三百一十三条 · rules/books12.rules:635
def art313 : Array Rule := #[
  ⟨1, (.both (.fact "善意受让人取得动产后") (.neg (.fact "受让时知或应知原有权利"))), .status, "该动产上的原有权利消灭"⟩
]

-- 第三百一十四条 · rules/books12.rules:636
def art314 : Array Rule := #[
  ⟨1, (.fact "拾得遗失物"), .duty, "应当返还权利人，拾得人应当及时通知权利人领取，或者送交公安等有关部门"⟩
]

-- 第三百一十五条 · rules/books12.rules:637
def art315 : Array Rule := #[
  ⟨1, (.both (.fact "有关部门收到遗失物") (.fact "知道权利人")), .duty, "应当及时通知其领取"⟩,
  ⟨1, (.both (.fact "有关部门收到遗失物") (.neg (.fact "知道权利人"))), .duty, "应当及时发布招领公告"⟩
]

-- 第三百一十六条 · rules/books12.rules:639
def art316 : Array Rule := #[
  ⟨1, (.either (.fact "拾得人在遗失物送交有关部门前") (.fact "有关部门在遗失物被领取前")), .duty, "应当妥善保管遗失物"⟩,
  ⟨1, (.both (.either (.fact "拾得人在遗失物送交有关部门前") (.fact "有关部门在遗失物被领取前")) (.fact "因故意或者重大过失致使遗失物毁损、灭失")), .liability, "应当承担民事责任"⟩
]

-- 第三百一十七条 · rules/books12.rules:641
def art317 : Array Rule := #[
  ⟨1, (.both (.fact "权利人领取遗失物时") (.neg (.fact "拾得人侵占遗失物"))), .duty, "应当向拾得人或者有关部门支付保管遗失物等支出的必要费用"⟩,
  ⟨2, (.both (.both (.fact "权利人悬赏寻找遗失物") (.fact "领取遗失物")) (.neg (.fact "拾得人侵占遗失物"))), .duty, "领取遗失物时应当按照承诺履行义务"⟩,
  ⟨3, (.fact "拾得人侵占遗失物"), .status, "无权请求保管遗失物等支出的费用，也无权请求权利人按照承诺履行义务"⟩
]

-- 第三百一十八条 · rules/books12.rules:644
def art318 : Array Rule := #[
  ⟨1, (.fact "遗失物自发布招领公告之日起一年内无人认领"), .status, "归国家所有"⟩
]

-- 第三百一十九条 · rules/books12.rules:645
def art319 : Array Rule := #[
  ⟨1, (.both (.fact "拾得漂流物、发现埋藏物或者隐藏物") (.neg (.fact "法律另有规定"))), .procedure, "参照适用拾得遗失物的有关规定"⟩,
  ⟨1, (.both (.fact "拾得漂流物、发现埋藏物或者隐藏物") (.fact "法律另有规定")), .priority, "依照其规定"⟩
]

-- 第三百二十条 · rules/books12.rules:647
def art320 : Array Rule := #[
  ⟨1, (.both (.fact "主物转让") (.neg (.fact "当事人另有约定"))), .status, "从物随主物转让"⟩
]

-- 第三百二十一条 · rules/books12.rules:648
def art321 : Array Rule := #[
  ⟨1, (.both (.both (.fact "天然孳息") (.neg (.fact "既有所有权人又有用益物权人"))) (.neg (.fact "当事人另有约定"))), .status, "由所有权人取得"⟩,
  ⟨1, (.both (.both (.fact "天然孳息") (.fact "既有所有权人又有用益物权人")) (.neg (.fact "当事人另有约定"))), .status, "由用益物权人取得"⟩,
  ⟨1, (.both (.fact "天然孳息") (.fact "当事人另有约定")), .priority, "按照其约定"⟩,
  ⟨2, (.both (.fact "法定孳息") (.fact "明确约定")), .priority, "按照约定取得"⟩,
  ⟨2, (.both (.fact "法定孳息") (.fact "没有约定或者约定不明确")), .procedure, "按照交易习惯取得"⟩
]

-- 第三百二十二条 · rules/books12.rules:653
def art322 : Array Rule := #[
  ⟨1, (.both (.fact "因加工、附合、混合而产生的物的归属") (.fact "明确约定")), .priority, "按照约定"⟩,
  ⟨1, (.both (.both (.fact "因加工、附合、混合而产生的物的归属") (.fact "没有约定或者约定不明确")) (.neg (.fact "法律没有规定"))), .priority, "依照法律规定"⟩,
  ⟨1, (.both (.both (.fact "因加工、附合、混合而产生的物的归属") (.fact "没有约定或者约定不明确")) (.fact "法律没有规定")), .procedure, "按照充分发挥物的效用以及保护无过错当事人的原则确定"⟩,
  ⟨1, (.fact "因一方当事人的过错或者确定物的归属造成另一方当事人损害"), .liability, "应当给予赔偿或者补偿"⟩
]

-- 第三百二十三条 · rules/books12.rules:657
def art323 : Array Rule := #[
  ⟨1, (.fact "用益物权人对他人所有的不动产或者动产"), .right, "依法享有占有、使用和收益的权利"⟩
]

-- 第三百二十四条 · rules/books12.rules:658
def art324 : Array Rule := #[
  ⟨1, (.fact "国家所有或者国家所有由集体使用以及法律规定属于集体所有的自然资源"), .right, "组织、个人依法可以占有、使用和收益"⟩
]

-- 第三百二十五条 · rules/books12.rules:659
def art325 : Array Rule := #[
  ⟨1, (.both (.fact "使用自然资源") (.neg (.fact "法律另有规定"))), .principle, "国家实行自然资源有偿使用制度"⟩
]

-- 第三百二十六条 · rules/books12.rules:660
def art326 : Array Rule := #[
  ⟨1, (.fact "用益物权人行使权利"), .duty, "应当遵守法律有关保护和合理开发利用资源、保护生态环境的规定"⟩,
  ⟨1, (.fact "用益物权人行使权利"), .forbid, "所有权人不得干涉用益物权人行使权利"⟩
]

-- 第三百二十七条 · rules/books12.rules:662
def art327 : Array Rule := #[
  ⟨1, (.fact "因不动产或者动产被征收、征用致使用益物权消灭或者影响用益物权行使"), .right, "用益物权人有权依据本法第二百四十三条、第二百四十五条的规定获得相应补偿"⟩
]

-- 第三百二十八条 · rules/books12.rules:663
def art328 : Array Rule := #[
  ⟨1, (.fact "依法取得海域使用权"), .right, "依法取得的海域使用权受法律保护"⟩
]

-- 第三百二十九条 · rules/books12.rules:664
def art329 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "依法取得探矿权") (.fact "依法取得采矿权")) (.fact "依法取得取水权")) (.fact "依法取得水域滩涂养殖捕捞权")), .right, "依法取得的探矿权、采矿权、取水权和使用水域、滩涂从事养殖、捕捞的权利受法律保护"⟩
]

-- 第三百三十条 · rules/books12.rules:665
def art330 : Array Rule := #[
  ⟨1, (.fact "农村集体经济组织"), .principle, "农村集体经济组织实行家庭承包经营为基础、统分结合的双层经营体制"⟩,
  ⟨2, (.fact "农民集体所有和国家所有由农民集体使用的耕地、林地、草地以及其他用于农业的土地"), .status, "依法实行土地承包经营制度"⟩
]

-- 第三百三十一条 · rules/books12.rules:667
def art331 : Array Rule := #[
  ⟨1, (.fact "土地承包经营权人"), .right, "土地承包经营权人依法对其承包经营的耕地、林地、草地等享有占有、使用和收益的权利，有权从事种植业、林业、畜牧业等农业生产"⟩
]

-- 第三百三十二条 · rules/books12.rules:668
def art332 : Array Rule := #[
  ⟨1, (.fact "承包耕地"), .status, "耕地的承包期为三十年"⟩,
  ⟨1, (.fact "承包草地"), .status, "草地的承包期为三十年至五十年"⟩,
  ⟨1, (.fact "承包林地"), .status, "林地的承包期为三十年至七十年"⟩,
  ⟨2, (.fact "前款规定的承包期限届满"), .right, "由土地承包经营权人依照农村土地承包的法律规定继续承包"⟩
]

-- 第三百三十三条 · rules/books12.rules:672
def art333 : Array Rule := #[
  ⟨1, (.fact "土地承包经营权合同生效"), .status, "设立土地承包经营权"⟩,
  ⟨2, (.fact "确认土地承包经营权"), .duty, "登记机构应当向土地承包经营权人发放土地承包经营权证、林权证等证书，并登记造册，确认土地承包经营权"⟩
]

-- 第三百三十四条 · rules/books12.rules:674
def art334 : Array Rule := #[
  ⟨1, (.fact "土地承包经营权人"), .right, "有权将土地承包经营权互换、转让"⟩,
  ⟨1, (.fact "未经依法批准"), .forbid, "不得将承包地用于非农建设"⟩
]

-- 第三百三十五条 · rules/books12.rules:676
def art335 : Array Rule := #[
  ⟨1, (.fact "土地承包经营权互换、转让"), .power, "当事人可以向登记机构申请登记"⟩,
  ⟨1, (.both (.both (.fact "土地承包经营权互换、转让") (.fact "未经登记")) (.fact "第三人善意")), .forbid, "不得对抗善意第三人"⟩
]

-- 第三百三十六条 · rules/books12.rules:678
def art336 : Array Rule := #[
  ⟨1, (.both (.fact "承包期内") (.neg (.fact "有法定特殊调整事由"))), .forbid, "承包期内发包人不得调整承包地"⟩,
  ⟨2, (.both (.fact "因自然灾害严重毁损承包地等特殊情形") (.fact "需要适当调整承包的耕地和草地")), .duty, "应当依照农村土地承包的法律规定办理"⟩
]

-- 第三百三十七条 · rules/books12.rules:680
def art337 : Array Rule := #[
  ⟨1, (.both (.fact "承包期内") (.neg (.fact "法律另有规定"))), .forbid, "承包期内发包人不得收回承包地"⟩,
  ⟨1, (.both (.fact "承包期内") (.fact "法律另有规定")), .priority, "依照其规定"⟩
]

-- 第三百三十八条 · rules/books12.rules:682
def art338 : Array Rule := #[
  ⟨1, (.fact "承包地被征收"), .right, "土地承包经营权人有权依据本法第二百四十三条的规定获得相应补偿"⟩
]

-- 第三百三十九条 · rules/books12.rules:683
def art339 : Array Rule := #[
  ⟨1, (.fact "土地承包经营权人"), .power, "土地承包经营权人可以自主决定依法采取出租、入股或者其他方式向他人流转土地经营权"⟩
]

-- 第三百四十条 · rules/books12.rules:684
def art340 : Array Rule := #[
  ⟨1, (.both (.fact "土地经营权人") (.fact "在合同约定期限内")), .right, "土地经营权人有权在合同约定的期限内占有农村土地，自主开展农业生产经营并取得收益"⟩
]

-- 第三百四十一条 · rules/books12.rules:685
def art341 : Array Rule := #[
  ⟨1, (.both (.compare "土地经营权流转年数" .ge 5) (.fact "流转合同生效")), .status, "自流转合同生效时设立"⟩,
  ⟨1, (.compare "土地经营权流转年数" .ge 5), .power, "当事人可以向登记机构申请土地经营权登记"⟩,
  ⟨1, (.both (.both (.compare "土地经营权流转年数" .ge 5) (.fact "未经登记")) (.fact "第三人善意")), .forbid, "不得对抗善意第三人"⟩
]

-- 第三百四十二条 · rules/books12.rules:688
def art342 : Array Rule := #[
  ⟨1, (.both (.fact "通过招标、拍卖、公开协商等方式承包农村土地") (.fact "经依法登记取得权属证书")), .power, "可以依法采取出租、入股、抵押或者其他方式流转土地经营权"⟩
]

-- 第三百四十三条 · rules/books12.rules:689
def art343 : Array Rule := #[
  ⟨1, (.fact "国家所有的农用地实行承包经营"), .procedure, "参照适用物权编有关规定"⟩
]

-- 第三百四十四条 · rules/books12.rules:690
def art344 : Array Rule := #[
  ⟨1, (.fact "建设用地使用权人"), .right, "建设用地使用权人依法对国家所有的土地享有占有、使用和收益的权利，有权利用该土地建造建筑物、构筑物及其附属设施"⟩
]

-- 第三百四十五条 · rules/books12.rules:691
def art345 : Array Rule := #[
  ⟨1, (.fact "设立建设用地使用权"), .power, "建设用地使用权可以在土地的地表、地上或者地下分别设立"⟩
]

-- 第三百四十六条 · rules/books12.rules:692
def art346 : Array Rule := #[
  ⟨1, (.fact "设立建设用地使用权"), .duty, "应当符合节约资源、保护生态环境的要求，遵守法律、行政法规关于土地用途的规定"⟩,
  ⟨1, (.fact "设立建设用地使用权"), .forbid, "不得损害已经设立的用益物权"⟩
]

-- 第三百四十七条 · rules/books12.rules:694
def art347 : Array Rule := #[
  ⟨1, (.fact "设立建设用地使用权"), .power, "可以采取出让或者划拨等方式"⟩,
  ⟨2, (.either (.fact "经营性用地") (.compare "同一土地意向用地者人数" .ge 2)), .duty, "应当采取招标、拍卖等公开竞价的方式出让"⟩,
  ⟨3, (.fact "拟划拨设立建设用地使用权"), .principle, "严格限制以划拨方式设立建设用地使用权"⟩
]

-- 第三百四十八条 · rules/books12.rules:697
def art348 : Array Rule := #[
  ⟨1, (.fact "通过招标、拍卖、协议等出让方式设立建设用地使用权"), .duty, "当事人应当采用书面形式订立建设用地使用权出让合同"⟩,
  ⟨2, (.fact "订立建设用地使用权出让合同"), .definition, "建设用地使用权出让合同一般载明当事人的名称和住所"⟩,
  ⟨2, (.fact "订立建设用地使用权出让合同"), .definition, "建设用地使用权出让合同一般载明土地界址、面积等"⟩,
  ⟨2, (.fact "订立建设用地使用权出让合同"), .definition, "建设用地使用权出让合同一般载明建筑物、构筑物及其附属设施占用的空间"⟩,
  ⟨2, (.fact "订立建设用地使用权出让合同"), .definition, "建设用地使用权出让合同一般载明土地用途、规划条件"⟩,
  ⟨2, (.fact "订立建设用地使用权出让合同"), .definition, "建设用地使用权出让合同一般载明建设用地使用权期限"⟩,
  ⟨2, (.fact "订立建设用地使用权出让合同"), .definition, "建设用地使用权出让合同一般载明出让金等费用及其支付方式"⟩,
  ⟨2, (.fact "订立建设用地使用权出让合同"), .definition, "建设用地使用权出让合同一般载明解决争议的方法"⟩
]

-- 第三百四十九条 · rules/books12.rules:705
def art349 : Array Rule := #[
  ⟨1, (.fact "设立建设用地使用权"), .duty, "应当向登记机构申请建设用地使用权登记"⟩,
  ⟨1, (.fact "建设用地使用权已登记"), .status, "建设用地使用权自登记时设立"⟩,
  ⟨1, (.fact "建设用地使用权已登记"), .duty, "登记机构应当向建设用地使用权人发放权属证书"⟩
]

-- 第三百五十条 · rules/books12.rules:708
def art350 : Array Rule := #[
  ⟨1, (.fact "建设用地使用权人"), .duty, "建设用地使用权人应当合理利用土地"⟩,
  ⟨1, (.both (.fact "建设用地使用权人") (.fact "未经批准改变土地用途")), .forbid, "不得改变土地用途"⟩,
  ⟨1, (.fact "需要改变土地用途"), .duty, "应当依法经有关行政主管部门批准"⟩
]

def block301 : Array (Array Rule) := #[art301, art302, art303, art304, art305, art306, art307, art308, art309, art310, art311, art312, art313, art314, art315, art316, art317, art318, art319, art320, art321, art322, art323, art324, art325, art326, art327, art328, art329, art330, art331, art332, art333, art334, art335, art336, art337, art338, art339, art340, art341, art342, art343, art344, art345, art346, art347, art348, art349, art350]

end CivilCode.Codex
