import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一千二百五十一条 · rules/contracts_b_tort.rules:635
def art1251 : Array Rule := #[
  ⟨1, (.fact "饲养动物"), .duty, "遵守法律法规，尊重社会公德，不妨碍他人生活"⟩
]

-- 第一千二百五十二条 · rules/contracts_b_tort.rules:636
def art1252 : Array Rule := #[
  ⟨1, (.both (.fact "建筑物构筑物或其他设施倒塌塌陷致害") (.neg (.fact "建设和施工单位证明不存在质量缺陷"))), .liability, "建设与施工单位连带负责"⟩,
  ⟨1, (.both (.fact "建设或施工单位已因倒塌塌陷赔偿") (.fact "有其他责任人")), .right, "可向其他责任人追偿"⟩,
  ⟨2, (.fact "因设施所有人管理人使用人或第三人原因致倒塌塌陷损害"), .liability, "相应所有人管理人使用人或第三人承担侵权责任"⟩
]

-- 第一千二百五十三条 · rules/contracts_b_tort.rules:639
def art1253 : Array Rule := #[
  ⟨1, (.both (.fact "设施或搁置悬挂物脱落坠落致害") (.neg (.fact "所有人管理人或使用人证明无过错"))), .liability, "相应所有人管理人或使用人承担侵权责任"⟩,
  ⟨1, (.both (.fact "设施或搁置悬挂物脱落坠落的赔偿者已赔偿") (.fact "有其他责任人")), .right, "可向其他责任人追偿"⟩
]

-- 第一千二百五十四条 · rules/contracts_b_tort.rules:641
def art1254 : Array Rule := #[
  ⟨1, (.fact "从建筑物中抛掷物品"), .forbid, "实施高空抛物行为"⟩,
  ⟨1, (.both (.fact "建筑物抛掷或坠落物致他人损害") (.fact "具体侵权人已确定")), .liability, "侵权人依法承担侵权责任"⟩,
  ⟨1, (.both (.both (.both (.fact "建筑物抛掷或坠落物致他人损害") (.fact "调查后难以确定具体侵权人")) (.fact "系可能加害的建筑物使用人")) (.neg (.fact "该使用人证明自己不是侵权人"))), .liability, "使用人给予补偿"⟩,
  ⟨1, (.fact "可能加害的建筑物使用人已补偿"), .right, "可向实际侵权人追偿"⟩,
  ⟨2, (.fact "物业企业等管理建筑物"), .duty, "采取必要安全保障措施防止抛坠物损害"⟩,
  ⟨2, (.fact "建筑物管理人未采取必要保障措施防止抛坠物损害"), .liability, "依法承担未履行安全保障义务的侵权责任"⟩,
  ⟨3, (.either (.fact "从建筑物中抛掷物品") (.fact "建筑物抛掷或坠落物致他人损害")), .duty, "公安等机关依法及时调查查清责任人"⟩
]

-- 第一千二百五十五条 · rules/contracts_b_tort.rules:648
def art1255 : Array Rule := #[
  ⟨1, (.both (.fact "堆放物倒塌滚落滑落致害") (.neg (.fact "堆放人证明自己无过错"))), .liability, "堆放人承担侵权责任"⟩
]

-- 第一千二百五十六条 · rules/contracts_b_tort.rules:649
def art1256 : Array Rule := #[
  ⟨1, (.fact "公共道路堆放倾倒遗撒妨碍通行物品致害"), .liability, "行为人承担侵权责任"⟩,
  ⟨1, (.both (.fact "公共道路堆放倾倒遗撒妨碍通行物品致害") (.neg (.fact "道路管理人证明尽到清理防护警示等义务"))), .liability, "管理人承担相应责任"⟩
]

-- 第一千二百五十七条 · rules/contracts_b_tort.rules:651
def art1257 : Array Rule := #[
  ⟨1, (.both (.fact "林木折断倾倒或果实坠落等致害") (.neg (.fact "林木所有人或管理人证明自己无过错"))), .liability, "该所有人或管理人承担侵权责任"⟩
]

-- 第一千二百五十八条 · rules/contracts_b_tort.rules:652
def art1258 : Array Rule := #[
  ⟨1, (.both (.fact "公共场所或道路挖掘修缮安装地下设施等致害") (.neg (.both (.fact "施工人证明已设明显标志") (.fact "施工人证明已采取安全措施")))), .liability, "施工人承担侵权责任"⟩,
  ⟨2, (.both (.fact "窨井等地下设施致害") (.neg (.fact "管理人证明已尽管理职责"))), .liability, "管理人承担侵权责任"⟩
]

-- 第一千二百五十九条 · rules/contracts_b_tort.rules:654
def art1259 : Array Rule := #[
  ⟨1, (.fact "民法用语为以上、以下、以内或届满"), .definition, "包括本数"⟩,
  ⟨1, (.fact "民法用语为不满、超过或以外"), .definition, "不包括本数"⟩
]

-- 第一千二百六十条 · rules/contracts_b_tort.rules:656
def art1260 : Array Rule := #[
  ⟨1, (.compare "公历日期" .ge 20210101), .status, "民法典施行，婚姻法、继承法、民法通则、收养法、担保法、合同法、物权法、侵权责任法、民法总则同时废止"⟩
]

def block1251 : Array (Array Rule) := #[art1251, art1252, art1253, art1254, art1255, art1256, art1257, art1258, art1259, art1260]

end CivilCode.Codex
