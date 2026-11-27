import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第三百五十一条 · rules/books12.rules:711
def art351 : Array Rule := #[
  ⟨1, (.fact "建设用地使用权人"), .duty, "建设用地使用权人应当依照法律规定以及合同约定支付出让金等费用"⟩
]

-- 第三百五十二条 · rules/books12.rules:712
def art352 : Array Rule := #[
  ⟨1, (.both (.fact "建设用地使用权人在其用地上建造建筑物构筑物或附属设施") (.neg (.fact "有相反证据证明"))), .status, "建设用地使用权人建造的建筑物、构筑物及其附属设施的所有权属于建设用地使用权人"⟩
]

-- 第三百五十三条 · rules/books12.rules:713
def art353 : Array Rule := #[
  ⟨1, (.both (.fact "建设用地使用权人") (.neg (.fact "法律另有规定"))), .right, "建设用地使用权人有权将建设用地使用权转让、互换、出资、赠与或者抵押"⟩
]

-- 第三百五十四条 · rules/books12.rules:714
def art354 : Array Rule := #[
  ⟨1, (.fact "建设用地使用权转让、互换、出资、赠与或者抵押"), .duty, "当事人应当采用书面形式订立相应的合同"⟩,
  ⟨1, (.fact "建设用地使用权转让、互换、出资、赠与或者抵押"), .duty, "使用期限由当事人约定，但是不得超过建设用地使用权的剩余期限"⟩
]

-- 第三百五十五条 · rules/books12.rules:716
def art355 : Array Rule := #[
  ⟨1, (.fact "建设用地使用权转让、互换、出资或者赠与"), .duty, "应当向登记机构申请变更登记"⟩
]

-- 第三百五十六条 · rules/books12.rules:717
def art356 : Array Rule := #[
  ⟨1, (.fact "建设用地使用权转让、互换、出资或者赠与"), .status, "附着于该土地上的建筑物、构筑物及其附属设施一并处分"⟩
]

-- 第三百五十七条 · rules/books12.rules:718
def art357 : Array Rule := #[
  ⟨1, (.fact "建筑物、构筑物及其附属设施转让、互换、出资或者赠与"), .status, "该建筑物、构筑物及其附属设施占用范围内的建设用地使用权一并处分"⟩
]

-- 第三百五十八条 · rules/books12.rules:719
def art358 : Array Rule := #[
  ⟨1, (.both (.fact "建设用地使用权期限届满前") (.fact "因公共利益需要提前收回该土地")), .duty, "应当依据本法第二百四十三条的规定对该土地上的房屋以及其他不动产给予补偿，并退还相应的出让金"⟩
]

-- 第三百五十九条 · rules/books12.rules:720
def art359 : Array Rule := #[
  ⟨1, (.fact "住宅建设用地使用权期限届满"), .status, "自动续期"⟩,
  ⟨1, (.fact "住宅建设用地续期费用缴纳或减免"), .procedure, "依照法律、行政法规的规定办理"⟩,
  ⟨2, (.fact "非住宅建设用地使用权期限届满后的续期"), .procedure, "依照法律规定办理"⟩,
  ⟨2, (.both (.both (.fact "非住宅建设用地使用权期限届满后的续期") (.fact "该土地上的房屋以及其他不动产的归属")) (.fact "有明确约定")), .priority, "按照约定"⟩,
  ⟨2, (.both (.both (.fact "非住宅建设用地使用权期限届满后的续期") (.fact "该土地上的房屋以及其他不动产的归属")) (.fact "没有约定或者约定不明确")), .procedure, "依照法律、行政法规的规定办理"⟩
]

-- 第三百六十条 · rules/books12.rules:725
def art360 : Array Rule := #[
  ⟨1, (.fact "建设用地使用权消灭"), .duty, "出让人应当及时办理注销登记，登记机构应当收回权属证书"⟩
]

-- 第三百六十一条 · rules/books12.rules:726
def art361 : Array Rule := #[
  ⟨1, (.fact "集体所有的土地作为建设用地"), .duty, "应当依照土地管理的法律规定办理"⟩
]

-- 第三百六十二条 · rules/books12.rules:727
def art362 : Array Rule := #[
  ⟨1, (.fact "宅基地使用权人"), .right, "宅基地使用权人依法对集体所有的土地享有占有和使用的权利，有权依法利用该土地建造住宅及其附属设施"⟩
]

-- 第三百六十三条 · rules/books12.rules:728
def art363 : Array Rule := #[
  ⟨1, (.fact "宅基地使用权的取得、行使和转让"), .priority, "适用土地管理的法律和国家有关规定"⟩
]

-- 第三百六十四条 · rules/books12.rules:729
def art364 : Array Rule := #[
  ⟨1, (.fact "宅基地因自然灾害等原因灭失"), .status, "宅基地使用权消灭"⟩,
  ⟨1, (.both (.fact "宅基地因自然灾害等原因灭失") (.fact "村民失去宅基地")), .duty, "应当依法重新分配宅基地"⟩
]

-- 第三百六十五条 · rules/books12.rules:731
def art365 : Array Rule := #[
  ⟨1, (.fact "已经登记的宅基地使用权转让或者消灭"), .duty, "应当及时办理变更登记或者注销登记"⟩
]

-- 第三百六十六条 · rules/books12.rules:732
def art366 : Array Rule := #[
  ⟨1, (.fact "居住权人"), .right, "居住权人有权按照合同约定，对他人的住宅享有占有、使用的用益物权，以满足生活居住的需要"⟩
]

-- 第三百六十七条 · rules/books12.rules:733
def art367 : Array Rule := #[
  ⟨1, (.fact "设立居住权"), .duty, "当事人应当采用书面形式订立居住权合同"⟩,
  ⟨2, (.fact "订立居住权合同"), .definition, "居住权合同一般载明当事人的姓名或者名称和住所"⟩,
  ⟨2, (.fact "订立居住权合同"), .definition, "居住权合同一般载明住宅的位置"⟩,
  ⟨2, (.fact "订立居住权合同"), .definition, "居住权合同一般载明居住的条件和要求"⟩,
  ⟨2, (.fact "订立居住权合同"), .definition, "居住权合同一般载明居住权期限"⟩,
  ⟨2, (.fact "订立居住权合同"), .definition, "居住权合同一般载明解决争议的方法"⟩
]

-- 第三百六十八条 · rules/books12.rules:739
def art368 : Array Rule := #[
  ⟨1, (.both (.fact "设立居住权") (.neg (.fact "另有有偿设立约定"))), .status, "居住权无偿设立"⟩,
  ⟨1, (.fact "设立居住权"), .duty, "应当向登记机构申请居住权登记"⟩,
  ⟨1, (.fact "居住权已登记"), .status, "居住权自登记时设立"⟩
]

-- 第三百六十九条 · rules/books12.rules:742
def art369 : Array Rule := #[
  ⟨1, (.fact "居住权"), .forbid, "居住权不得转让、继承"⟩,
  ⟨1, (.both (.fact "住宅设有居住权") (.neg (.fact "当事人另有出租约定"))), .forbid, "设立居住权的住宅不得出租"⟩
]

-- 第三百七十条 · rules/books12.rules:744
def art370 : Array Rule := #[
  ⟨1, (.either (.fact "居住权期限届满") (.fact "居住权人死亡")), .status, "居住权消灭"⟩,
  ⟨1, (.fact "居住权消灭"), .duty, "应当及时办理注销登记"⟩
]

-- 第三百七十一条 · rules/books12.rules:746
def art371 : Array Rule := #[
  ⟨1, (.fact "以遗嘱方式设立居住权"), .procedure, "参照适用居住权章的规定"⟩
]

-- 第三百七十二条 · rules/books12.rules:747
def art372 : Array Rule := #[
  ⟨1, (.fact "地役权人"), .right, "地役权人有权按照合同约定，利用他人的不动产，以提高自己的不动产的效益"⟩,
  ⟨2, (.fact "为提高自己不动产效益而利用他人不动产"), .definition, "前款所称他人的不动产为供役地，自己的不动产为需役地"⟩
]

-- 第三百七十三条 · rules/books12.rules:749
def art373 : Array Rule := #[
  ⟨1, (.fact "设立地役权"), .duty, "当事人应当采用书面形式订立地役权合同"⟩,
  ⟨2, (.fact "订立地役权合同"), .definition, "地役权合同一般载明当事人的姓名或者名称和住所"⟩,
  ⟨2, (.fact "订立地役权合同"), .definition, "地役权合同一般载明供役地和需役地的位置"⟩,
  ⟨2, (.fact "订立地役权合同"), .definition, "地役权合同一般载明利用目的和方法"⟩,
  ⟨2, (.fact "订立地役权合同"), .definition, "地役权合同一般载明地役权期限"⟩,
  ⟨2, (.fact "订立地役权合同"), .definition, "地役权合同一般载明费用及其支付方式"⟩,
  ⟨2, (.fact "订立地役权合同"), .definition, "地役权合同一般载明解决争议的方法"⟩
]

-- 第三百七十四条 · rules/books12.rules:756
def art374 : Array Rule := #[
  ⟨1, (.fact "地役权合同生效"), .status, "地役权设立"⟩,
  ⟨1, (.fact "当事人要求登记"), .power, "可以向登记机构申请地役权登记"⟩,
  ⟨1, (.both (.fact "地役权未经登记") (.fact "第三人善意")), .forbid, "不得对抗善意第三人"⟩
]

-- 第三百七十五条 · rules/books12.rules:759
def art375 : Array Rule := #[
  ⟨1, (.fact "供役地权利人"), .duty, "供役地权利人应当按照合同约定，允许地役权人利用其不动产"⟩,
  ⟨1, (.fact "供役地权利人"), .forbid, "不得妨害地役权人行使权利"⟩
]

-- 第三百七十六条 · rules/books12.rules:761
def art376 : Array Rule := #[
  ⟨1, (.fact "地役权人利用供役地"), .duty, "地役权人应当按照合同约定的利用目的和方法利用供役地，尽量减少对供役地权利人物权的限制"⟩
]

-- 第三百七十七条 · rules/books12.rules:762
def art377 : Array Rule := #[
  ⟨1, (.fact "约定地役权期限"), .duty, "地役权期限由当事人约定，不得超过土地承包经营权、建设用地使用权等用益物权的剩余期限"⟩
]

-- 第三百七十八条 · rules/books12.rules:763
def art378 : Array Rule := #[
  ⟨1, (.both (.fact "土地所有权人享有地役权或者负担地役权") (.fact "设立土地承包经营权、宅基地使用权等用益物权时")), .status, "该用益物权人继续享有或者负担已经设立的地役权"⟩
]

-- 第三百七十九条 · rules/books12.rules:764
def art379 : Array Rule := #[
  ⟨1, (.both (.fact "土地上已经设立土地承包经营权、建设用地使用权、宅基地使用权等用益物权") (.fact "未经用益物权人同意")), .forbid, "土地所有权人不得设立地役权"⟩
]

-- 第三百八十条 · rules/books12.rules:765
def art380 : Array Rule := #[
  ⟨1, (.fact "单独转让地役权"), .forbid, "地役权不得单独转让"⟩,
  ⟨1, (.both (.fact "土地承包经营权、建设用地使用权等转让") (.neg (.fact "合同另有约定"))), .status, "地役权一并转让"⟩
]

-- 第三百八十一条 · rules/books12.rules:767
def art381 : Array Rule := #[
  ⟨1, (.fact "单独抵押地役权"), .forbid, "地役权不得单独抵押"⟩,
  ⟨1, (.both (.fact "土地经营权、建设用地使用权等抵押") (.fact "在实现抵押权时")), .status, "地役权一并转让"⟩
]

-- 第三百八十二条 · rules/books12.rules:769
def art382 : Array Rule := #[
  ⟨1, (.both (.fact "需役地以及需役地上的土地承包经营权、建设用地使用权等部分转让时") (.fact "转让部分涉及地役权")), .right, "受让人同时享有地役权"⟩
]

-- 第三百八十三条 · rules/books12.rules:770
def art383 : Array Rule := #[
  ⟨1, (.both (.fact "供役地以及供役地上的土地承包经营权、建设用地使用权等部分转让时") (.fact "转让部分涉及地役权")), .valid, "地役权对受让人具有法律约束力"⟩
]

-- 第三百八十四条 · rules/books12.rules:771
def art384 : Array Rule := #[
  ⟨1, (.both (.either (.fact "违反法律规定") (.fact "违反合同约定")) (.fact "滥用地役权")), .right, "供役地权利人有权解除地役权合同"⟩,
  ⟨1, (.both (.both (.both (.fact "有偿利用供役地") (.fact "约定付款期限届满")) (.fact "合理期限内已催告两次")) (.fact "仍未支付费用")), .right, "供役地权利人有权解除地役权合同"⟩,
  ⟨1, (.fact "因滥用地役权或因有偿利用期限届满经两次催告仍未支付而依法解除地役权合同"), .status, "地役权消灭"⟩
]

-- 第三百八十五条 · rules/books12.rules:774
def art385 : Array Rule := #[
  ⟨1, (.fact "已经登记的地役权变更、转让或者消灭"), .duty, "应当及时办理变更登记或者注销登记"⟩
]

-- 第三百八十六条 · rules/books12.rules:775
def art386 : Array Rule := #[
  ⟨1, (.both (.either (.fact "债务人不履行到期债务") (.fact "约定实现担保物权情形发生")) (.neg (.fact "法律另有规定"))), .priority, "依法享有就担保财产优先受偿的权利"⟩
]

-- 第三百八十七条 · rules/books12.rules:776
def art387 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债权人在借贷、买卖等民事活动中") (.fact "为保障实现其债权")) (.fact "需要担保")), .power, "可以依照本法和其他法律的规定设立担保物权"⟩,
  ⟨2, (.fact "第三人为债务人向债权人提供担保"), .right, "可以要求债务人提供反担保"⟩,
  ⟨2, (.fact "设立反担保"), .procedure, "反担保适用本法和其他法律的规定"⟩
]

-- 第三百八十八条 · rules/books12.rules:779
def art388 : Array Rule := #[
  ⟨1, (.fact "设立担保物权"), .duty, "应当依照本法和其他法律的规定订立担保合同"⟩,
  ⟨1, (.fact "认定担保合同"), .definition, "担保合同包括抵押合同、质押合同和其他具有担保功能的合同，担保合同是主债权债务合同的从合同"⟩,
  ⟨1, (.both (.fact "主债权债务合同无效") (.neg (.fact "法律另有规定"))), .invalid, "担保合同无效"⟩,
  ⟨2, (.both (.fact "担保合同被确认无效后") (.fact "债务人、担保人、债权人有过错")), .liability, "应当根据其过错各自承担相应的民事责任"⟩
]

-- 第三百八十九条 · rules/books12.rules:783
def art389 : Array Rule := #[
  ⟨1, (.both (.fact "担保物权") (.neg (.fact "当事人另有约定"))), .status, "担保物权的担保范围包括主债权及其利息、违约金、损害赔偿金、保管担保财产和实现担保物权的费用"⟩,
  ⟨1, (.both (.fact "担保物权") (.fact "当事人另有约定")), .priority, "按照其约定"⟩
]

-- 第三百九十条 · rules/books12.rules:785
def art390 : Array Rule := #[
  ⟨1, (.both (.fact "担保期间") (.fact "担保财产毁损、灭失或者被征收等")), .priority, "担保物权人可以就获得的保险金、赔偿金或者补偿金等优先受偿"⟩,
  ⟨1, (.both (.both (.fact "担保期间") (.fact "担保财产毁损、灭失或者被征收等")) (.fact "被担保债权的履行期限未届满")), .power, "也可以提存该保险金、赔偿金或者补偿金等"⟩
]

-- 第三百九十一条 · rules/books12.rules:787
def art391 : Array Rule := #[
  ⟨1, (.both (.both (.fact "第三人提供担保") (.fact "未经其书面同意")) (.fact "债权人允许债务人转移全部或者部分债务")), .exception, "担保人不再承担相应的担保责任"⟩
]

-- 第三百九十二条 · rules/books12.rules:788
def art392 : Array Rule := #[
  ⟨1, (.both (.both (.fact "被担保的债权既有物的担保又有人的担保") (.fact "债务人不履行到期债务或者发生当事人约定的实现担保物权的情形")) (.fact "实现顺序有明确约定")), .priority, "债权人应当按照约定实现债权"⟩,
  ⟨1, (.both (.both (.both (.fact "被担保的债权既有物的担保又有人的担保") (.fact "债务人不履行到期债务或者发生当事人约定的实现担保物权的情形")) (.fact "没有约定或者约定不明确")) (.fact "债务人自己提供物的担保")), .priority, "债权人应当先就该物的担保实现债权"⟩,
  ⟨1, (.both (.both (.both (.both (.fact "被担保的债权既有物的担保又有人的担保") (.fact "债务人不履行到期债务或者发生当事人约定的实现担保物权的情形")) (.fact "没有约定或者约定不明确")) (.fact "第三人提供物的担保")) (.neg (.fact "债务人自有物保应先实现"))), .right, "债权人可以就物的担保实现债权，也可以请求保证人承担保证责任"⟩,
  ⟨1, (.fact "提供担保的第三人承担担保责任后"), .right, "有权向债务人追偿"⟩
]

-- 第三百九十三条 · rules/books12.rules:792
def art393 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "主债权消灭") (.fact "担保物权实现")) (.fact "债权人放弃担保物权")) (.fact "法律规定担保物权消灭的其他情形")), .status, "担保物权消灭"⟩
]

-- 第三百九十四条 · rules/books12.rules:793
def art394 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "为担保债务的履行") (.fact "债务人或者第三人不转移财产的占有")) (.fact "将该财产抵押给债权人")) (.fact "债务人不履行到期债务或者发生当事人约定的实现抵押权的情形")), .priority, "债权人有权就该财产优先受偿"⟩,
  ⟨2, (.fact "债务人或第三人不移转占有抵押财产给债权人"), .definition, "前款规定的债务人或者第三人为抵押人，债权人为抵押权人，提供担保的财产为抵押财产"⟩
]

-- 第三百九十五条 · rules/books12.rules:795
def art395 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债务人或第三人有权处分") (.either (.either (.either (.either (.either (.either (.fact "建筑物和其他土地附着物") (.fact "建设用地使用权")) (.fact "海域使用权")) (.fact "生产设备、原材料、半成品、产品")) (.fact "正在建造的建筑物、船舶、航空器")) (.fact "交通运输工具")) (.fact "法律、行政法规未禁止抵押的其他财产"))) (.neg (.fact "属于禁止抵押的财产"))), .power, "可以抵押"⟩,
  ⟨2, (.fact "抵押人以数项依法可抵押的财产担保"), .power, "抵押人可以将前款所列财产一并抵押"⟩
]

-- 第三百九十六条 · rules/books12.rules:797
def art396 : Array Rule := #[
  ⟨1, (.fact "企业或个体工商户或农业生产经营者"), .power, "企业、个体工商户、农业生产经营者可以将现有的以及将有的生产设备、原材料、半成品、产品抵押"⟩,
  ⟨1, (.both (.fact "已设浮动抵押") (.fact "债务人不履行到期债务或者发生当事人约定的实现抵押权的情形")), .priority, "债权人有权就抵押财产确定时的动产优先受偿"⟩
]

-- 第三百九十七条 · rules/books12.rules:799
def art397 : Array Rule := #[
  ⟨1, (.fact "以建筑物抵押"), .status, "该建筑物占用范围内的建设用地使用权一并抵押"⟩,
  ⟨1, (.fact "以建设用地使用权抵押"), .status, "该土地上的建筑物一并抵押"⟩,
  ⟨2, (.fact "抵押人未依据前款规定一并抵押"), .status, "未抵押的财产视为一并抵押"⟩
]

-- 第三百九十八条 · rules/books12.rules:802
def art398 : Array Rule := #[
  ⟨1, (.fact "乡镇村企业建设用地使用权"), .forbid, "乡镇、村企业的建设用地使用权不得单独抵押"⟩,
  ⟨1, (.fact "以乡镇、村企业的厂房等建筑物抵押"), .status, "其占用范围内的建设用地使用权一并抵押"⟩
]

-- 第三百九十九条 · rules/books12.rules:804
def art399 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.either (.fact "土地所有权") (.both (.fact "宅基地自留地自留山等集体土地使用权") (.neg (.fact "法律规定可抵押")))) (.fact "学校、幼儿园、医疗机构等为公益目的成立的非营利法人的教育设施、医疗卫生设施和其他公益设施")) (.fact "所有权、使用权不明或者有争议的财产")) (.fact "依法被查封、扣押、监管的财产")) (.fact "法律、行政法规规定不得抵押的其他财产")), .forbid, "不得抵押"⟩
]

-- 第四百条 · rules/books12.rules:805
def art400 : Array Rule := #[
  ⟨1, (.fact "设立抵押权"), .duty, "当事人应当采用书面形式订立抵押合同"⟩,
  ⟨2, (.fact "订立抵押合同"), .definition, "抵押合同一般载明被担保债权的种类和数额"⟩,
  ⟨2, (.fact "订立抵押合同"), .definition, "抵押合同一般载明债务人履行债务的期限"⟩,
  ⟨2, (.fact "订立抵押合同"), .definition, "抵押合同一般载明抵押财产的名称、数量等情况"⟩,
  ⟨2, (.fact "订立抵押合同"), .definition, "抵押合同一般载明担保的范围"⟩
]

def block351 : Array (Array Rule) := #[art351, art352, art353, art354, art355, art356, art357, art358, art359, art360, art361, art362, art363, art364, art365, art366, art367, art368, art369, art370, art371, art372, art373, art374, art375, art376, art377, art378, art379, art380, art381, art382, art383, art384, art385, art386, art387, art388, art389, art390, art391, art392, art393, art394, art395, art396, art397, art398, art399, art400]

end CivilCode.Codex
