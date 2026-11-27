import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第八百五十一条 · rules/contracts_b_tort.rules:164
def art851 : Array Rule := #[
  ⟨1, (.fact "约定研发新技术产品工艺品种材料或其系统"), .definition, "技术开发合同"⟩,
  ⟨2, (.either (.fact "委托开发合同") (.fact "合作开发合同")), .definition, "属于技术开发合同"⟩,
  ⟨3, (.fact "订立技术开发合同"), .duty, "采用书面形式"⟩,
  ⟨4, (.fact "订约转化具有实用价值的科技成果"), .procedure, "参照技术开发合同规则"⟩
]

-- 第八百五十二条 · rules/contracts_b_tort.rules:168
def art852 : Array Rule := #[
  ⟨1, (.fact "委托开发合同"), .duty, "委托人依约支付经费报酬、提供资料、提出要求、完成协作并接受成果"⟩
]

-- 第八百五十三条 · rules/contracts_b_tort.rules:169
def art853 : Array Rule := #[
  ⟨1, (.fact "委托开发合同"), .duty, "研发人依约制订实施计划、合理用款、按期研发交付、提供资料指导并帮助掌握成果"⟩
]

-- 第八百五十四条 · rules/contracts_b_tort.rules:170
def art854 : Array Rule := #[
  ⟨1, (.both (.fact "委托开发一方违约") (.fact "导致研发停滞延误或失败")), .liability, "违约方承担违约责任"⟩
]

-- 第八百五十五条 · rules/contracts_b_tort.rules:171
def art855 : Array Rule := #[
  ⟨1, (.fact "合作开发合同"), .duty, "当事人依约投资含技术投资、分工参与且协作"⟩
]

-- 第八百五十六条 · rules/contracts_b_tort.rules:172
def art856 : Array Rule := #[
  ⟨1, (.both (.fact "合作开发一方违约") (.fact "导致研发停滞延误或失败")), .liability, "违约方承担违约责任"⟩
]

-- 第八百五十七条 · rules/contracts_b_tort.rules:173
def art857 : Array Rule := #[
  ⟨1, (.both (.fact "标的技术已被他人公开") (.fact "继续履行已无意义")), .power, "当事人可以解除开发合同"⟩
]

-- 第八百五十八条 · rules/contracts_b_tort.rules:174
def art858 : Array Rule := #[
  ⟨1, (.both (.fact "不可克服的技术困难致全部或部分开发失败") (.fact "有风险分配约定")), .status, "按约分担风险"⟩,
  ⟨1, (.both (.fact "不可克服的技术困难致全部或部分开发失败") (.fact "风险分配依约定及第510条仍不能确定")), .status, "当事人合理分担风险"⟩,
  ⟨2, (.fact "发现技术困难可能导致全部或部分开发失败"), .duty, "及时通知对方并采取适当减损措施"⟩,
  ⟨2, (.both (.fact "未及时通知并采取适当减损措施") (.fact "因而损失扩大")), .liability, "就扩大部分负责"⟩
]

-- 第八百五十九条 · rules/contracts_b_tort.rules:178
def art859 : Array Rule := #[
  ⟨1, (.both (.both (.fact "委托开发完成发明创造") (.neg (.fact "法律另有规定"))) (.neg (.fact "另约专利申请权归属"))), .right, "研究开发人享有专利申请权"⟩,
  ⟨1, (.fact "委托开发的研究开发人取得专利权"), .right, "委托人可依法实施专利"⟩,
  ⟨2, (.both (.fact "研发人转让委托开发的专利申请权") (.fact "委托人受让条件相同")), .priority, "委托人优先受让"⟩
]

-- 第八百六十条 · rules/contracts_b_tort.rules:181
def art860 : Array Rule := #[
  ⟨1, (.both (.fact "合作开发完成发明创造") (.neg (.fact "另约申请权归属"))), .status, "专利申请权共有"⟩,
  ⟨1, (.both (.both (.fact "一方转让共有专利申请权") (.fact "其他方受让条件相同")) (.neg (.fact "另有优先受让约定"))), .priority, "其他合作开发方优先受让"⟩,
  ⟨2, (.both (.fact "合作一方声明放弃共有申请权") (.neg (.fact "另有申请约定"))), .right, "另一方可单独或其他各方共同申请"⟩,
  ⟨2, (.both (.fact "一方放弃共有申请权") (.fact "申请人取得专利权")), .right, "放弃方可免费实施"⟩,
  ⟨3, (.fact "合作一方不同意申请专利"), .forbid, "其他方申请该专利"⟩
]

-- 第八百六十一条 · rules/contracts_b_tort.rules:186
def art861 : Array Rule := #[
  ⟨1, (.both (.fact "开发技术秘密") (.fact "有使用转让收益约定")), .status, "按约分配使用权、转让权及收益"⟩,
  ⟨1, (.both (.both (.fact "开发技术秘密") (.fact "分配依约定及第510条仍不能确定")) (.fact "尚无相同方案获专利")), .right, "当事人均可使用，转让受委托开发交付前限制"⟩,
  ⟨1, (.both (.fact "委托开发技术秘密") (.fact "研发人尚未交付成果")), .forbid, "研发人将成果转让第三人"⟩
]

-- 第八百六十二条 · rules/contracts_b_tort.rules:189
def art862 : Array Rule := #[
  ⟨1, (.fact "合法技术权利人让与特定现有专利、专利申请或技术秘密权利"), .definition, "技术转让合同"⟩,
  ⟨2, (.fact "合法技术权利人许可实施现有特定专利或使用现有特定技术秘密"), .definition, "技术许可合同"⟩,
  ⟨3, (.fact "技术转让或许可中约定提供实施设备原料或咨询服务"), .status, "该约定为合同组成部分"⟩
]

-- 第八百六十三条 · rules/contracts_b_tort.rules:192
def art863 : Array Rule := #[
  ⟨1, (.either (.either (.fact "专利权转让") (.fact "专利申请权转让")) (.fact "技术秘密转让")), .definition, "技术转让合同"⟩,
  ⟨2, (.either (.fact "许可实施专利") (.fact "许可使用技术秘密")), .definition, "技术许可合同"⟩,
  ⟨3, (.either (.fact "订立技术转让合同") (.fact "订立技术许可合同")), .duty, "采用书面形式"⟩
]

-- 第八百六十四条 · rules/contracts_b_tort.rules:195
def art864 : Array Rule := #[
  ⟨1, (.fact "技术转让或技术许可"), .right, "可约定实施专利或使用秘密的范围"⟩,
  ⟨1, (.fact "技术转让或技术许可"), .forbid, "限制技术竞争和发展"⟩
]

-- 第八百六十五条 · rules/contracts_b_tort.rules:197
def art865 : Array Rule := #[
  ⟨1, (.fact "专利实施许可合同"), .status, "许可效力限于专利权存续期"⟩,
  ⟨1, (.either (.fact "专利期满") (.fact "专利权被宣告无效")), .forbid, "专利权人再就该专利订立实施许可合同"⟩
]

-- 第八百六十六条 · rules/contracts_b_tort.rules:199
def art866 : Array Rule := #[
  ⟨1, (.fact "专利实施许可合同"), .duty, "许可人依约许可实施、交付技术资料并提供必要指导"⟩
]

-- 第八百六十七条 · rules/contracts_b_tort.rules:200
def art867 : Array Rule := #[
  ⟨1, (.fact "专利实施许可合同"), .duty, "被许可人依约实施并支付使用费，不得许可约定以外第三人实施"⟩
]

-- 第八百六十八条 · rules/contracts_b_tort.rules:201
def art868 : Array Rule := #[
  ⟨1, (.fact "转让或许可技术秘密"), .duty, "让与人或许可人依约提供资料和指导、保证实用可靠并保密"⟩,
  ⟨2, (.both (.fact "技术秘密许可人负保密义务") (.neg (.fact "另约专利申请限制"))), .right, "许可人仍可申请专利"⟩
]

-- 第八百六十九条 · rules/contracts_b_tort.rules:203
def art869 : Array Rule := #[
  ⟨1, (.fact "受让或获准使用技术秘密"), .duty, "受让人或被许可人依约使用技术、支付转让费或使用费并保密"⟩
]

-- 第八百七十条 · rules/contracts_b_tort.rules:204
def art870 : Array Rule := #[
  ⟨1, (.fact "技术转让或技术许可"), .duty, "提供者保证合法拥有技术，技术完整、无误、有效且能达到约定目标"⟩
]

-- 第八百七十一条 · rules/contracts_b_tort.rules:205
def art871 : Array Rule := #[
  ⟨1, (.fact "受让人或被许可人取得技术的未公开秘密部分"), .duty, "在约定范围期限内保密"⟩
]

-- 第八百七十二条 · rules/contracts_b_tort.rules:206
def art872 : Array Rule := #[
  ⟨1, (.fact "许可人未依约许可技术"), .liability, "返还部分或全部使用费并承担违约责任"⟩,
  ⟨1, (.either (.fact "许可人超范围使用专利或秘密") (.fact "许可人违约擅自转许可")), .liability, "停止违约行为并承担违约责任"⟩,
  ⟨1, (.fact "许可人违反约定保密义务"), .liability, "许可人承担违约责任"⟩,
  ⟨2, (.fact "技术让与人违约"), .procedure, "参照许可人违约责任规则"⟩
]

-- 第八百七十三条 · rules/contracts_b_tort.rules:210
def art873 : Array Rule := #[
  ⟨1, (.fact "被许可人未依约支付使用费"), .duty, "补费并依约支付违约金"⟩,
  ⟨1, (.fact "被许可人不补交使用费或不支付违约金"), .liability, "停用专利或秘密、交还资料并承担违约责任"⟩,
  ⟨1, (.either (.fact "被许可人超范围使用") (.fact "未经许可人同意擅自转许可")), .liability, "停止违约行为并承担违约责任"⟩,
  ⟨1, (.fact "被许可人违反约定保密义务"), .liability, "被许可人承担违约责任"⟩,
  ⟨2, (.fact "技术受让人违约"), .procedure, "参照被许可人违约责任规则"⟩
]

-- 第八百七十四条 · rules/contracts_b_tort.rules:215
def art874 : Array Rule := #[
  ⟨1, (.both (.both (.fact "受让人或被许可人依约实施专利使用秘密") (.fact "侵害他人权益")) (.neg (.fact "另约责任分担"))), .liability, "让与人或许可人承担责任"⟩
]

-- 第八百七十五条 · rules/contracts_b_tort.rules:216
def art875 : Array Rule := #[
  ⟨1, (.fact "双方依互利原则约定后续改进成果分享"), .status, "依约分享"⟩,
  ⟨1, (.fact "后续改进分享依约定及第510条仍不能确定"), .status, "他方无权分享一方改进的成果"⟩
]

-- 第八百七十六条 · rules/contracts_b_tort.rules:218
def art876 : Array Rule := #[
  ⟨1, (.fact "转让或许可集成电路布图设计权、植物新品种权、软件著作权等其他知识产权"), .procedure, "参照技术转让与技术许可规定"⟩
]

-- 第八百七十七条 · rules/contracts_b_tort.rules:219
def art877 : Array Rule := #[
  ⟨1, (.both (.fact "技术进出口或专利或专利申请合同") (.fact "法律行政法规另有规定")), .priority, "依该特别规定"⟩
]

-- 第八百七十八条 · rules/contracts_b_tort.rules:220
def art878 : Array Rule := #[
  ⟨1, (.fact "用技术知识就特定项目提供论证预测调查或评价报告"), .definition, "技术咨询合同"⟩,
  ⟨2, (.both (.both (.fact "用技术知识解决特定技术问题") (.neg (.fact "属于承揽合同"))) (.neg (.fact "属于建设工程合同"))), .definition, "技术服务合同"⟩
]

-- 第八百七十九条 · rules/contracts_b_tort.rules:222
def art879 : Array Rule := #[
  ⟨1, (.fact "技术咨询合同"), .duty, "委托人依约阐明问题、提供背景及资料、接受成果并支付报酬"⟩
]

-- 第八百八十条 · rules/contracts_b_tort.rules:223
def art880 : Array Rule := #[
  ⟨1, (.fact "技术咨询合同"), .duty, "受托人按期完成报告或解答问题，报告应符合约定"⟩
]

-- 第八百八十一条 · rules/contracts_b_tort.rules:224
def art881 : Array Rule := #[
  ⟨1, (.either (.fact "委托人未依约供资料而影响进度和质量") (.fact "委托人不接受或逾期接受咨询成果")), .status, "已付报酬不能追回，欠付报酬应支付"⟩,
  ⟨2, (.either (.fact "咨询报告逾期") (.fact "咨询报告不符约定")), .liability, "受托人承担减收或免收报酬等违约责任"⟩,
  ⟨3, (.both (.fact "按符合约定的咨询意见作决策致损") (.neg (.fact "另约损失分担"))), .liability, "委托人承担决策损失"⟩
]

-- 第八百八十二条 · rules/contracts_b_tort.rules:227
def art882 : Array Rule := #[
  ⟨1, (.fact "技术服务合同"), .duty, "委托人依约提供条件、配合、接受成果并付款"⟩
]

-- 第八百八十三条 · rules/contracts_b_tort.rules:228
def art883 : Array Rule := #[
  ⟨1, (.fact "技术服务合同"), .duty, "受托人依约完成服务、解决问题、保证质量并传授相关知识"⟩
]

-- 第八百八十四条 · rules/contracts_b_tort.rules:229
def art884 : Array Rule := #[
  ⟨1, (.either (.fact "委托人未依约履行义务致技术服务进度和质量受影响") (.fact "委托人不接受或逾期接受技术服务成果")), .status, "已付报酬不能追回，欠付报酬应支付"⟩,
  ⟨2, (.fact "受托人未依约完成技术服务"), .liability, "受托人承担免收报酬等违约责任"⟩
]

-- 第八百八十五条 · rules/contracts_b_tort.rules:231
def art885 : Array Rule := #[
  ⟨1, (.both (.fact "咨询或服务受托人利用委托方资料及工作条件取得新成果") (.neg (.fact "另约归属"))), .status, "新成果属于受托人"⟩,
  ⟨1, (.both (.fact "咨询或服务委托人利用受托方工作成果取得新成果") (.neg (.fact "另约归属"))), .status, "新成果属于委托人"⟩
]

-- 第八百八十六条 · rules/contracts_b_tort.rules:233
def art886 : Array Rule := #[
  ⟨1, (.fact "咨询或服务合同未明确正常工作费用负担"), .status, "正常工作费用由受托人负担"⟩
]

-- 第八百八十七条 · rules/contracts_b_tort.rules:234
def art887 : Array Rule := #[
  ⟨1, (.both (.fact "技术中介或培训合同") (.fact "法律行政法规另有规定")), .priority, "适用该特别规定"⟩
]

-- 第八百八十八条 · rules/contracts_b_tort.rules:235
def art888 : Array Rule := #[
  ⟨1, (.fact "约定保管寄存人交付的物品并返还原物"), .definition, "保管合同"⟩,
  ⟨2, (.both (.both (.both (.fact "购物就餐住宿等活动") (.fact "在指定场所存放物品")) (.neg (.fact "另有约定"))) (.neg (.fact "另有交易习惯"))), .status, "视为保管"⟩
]

-- 第八百八十九条 · rules/contracts_b_tort.rules:237
def art889 : Array Rule := #[
  ⟨1, (.fact "有保管费约定"), .duty, "寄存人依约付费"⟩,
  ⟨2, (.fact "保管费依约定及第510条仍不能确定"), .status, "视为无偿保管"⟩
]

-- 第八百九十条 · rules/contracts_b_tort.rules:239
def art890 : Array Rule := #[
  ⟨1, (.both (.fact "保管物交付") (.neg (.fact "另约成立时间"))), .status, "保管合同成立"⟩
]

-- 第八百九十一条 · rules/contracts_b_tort.rules:240
def art891 : Array Rule := #[
  ⟨1, (.both (.fact "保管物交付") (.neg (.fact "另有凭证交易习惯"))), .duty, "保管人出具保管凭证"⟩
]

-- 第八百九十二条 · rules/contracts_b_tort.rules:241
def art892 : Array Rule := #[
  ⟨1, (.fact "保管人保管寄存物"), .duty, "妥善保管"⟩,
  ⟨2, (.fact "订立保管合同"), .right, "双方可约定保管场所及方法"⟩,
  ⟨2, (.both (.neg (.fact "紧急情况")) (.neg (.fact "为维护寄存人利益"))), .forbid, "保管人擅自改变保管场所或方法"⟩
]

-- 第八百九十三条 · rules/contracts_b_tort.rules:244
def art893 : Array Rule := #[
  ⟨1, (.either (.fact "保管物有瑕疵") (.fact "按性质需特殊保管")), .duty, "寄存人向保管人告知有关情况"⟩,
  ⟨1, (.both (.fact "寄存人未告知瑕疵或特殊保管需要") (.fact "因此寄存物受损")), .exception, "保管人免赔该损失"⟩,
  ⟨1, (.both (.both (.fact "寄存人未告知瑕疵或特殊保管需要") (.fact "因此保管人受损")) (.neg (.both (.fact "保管人知道或应当知道") (.fact "未采取补救措施")))), .liability, "寄存人赔偿保管人"⟩
]

-- 第八百九十四条 · rules/contracts_b_tort.rules:247
def art894 : Array Rule := #[
  ⟨1, (.both (.fact "保管物交付") (.neg (.fact "约定可以转交第三人保管"))), .forbid, "保管人转交第三人保管"⟩,
  ⟨2, (.both (.fact "保管人违反约定或法定限制转交第三人") (.fact "因此保管物受损")), .liability, "保管人赔偿"⟩
]

-- 第八百九十五条 · rules/contracts_b_tort.rules:249
def art895 : Array Rule := #[
  ⟨1, (.both (.fact "保管人持有保管物") (.neg (.fact "约定允许使用"))), .forbid, "保管人使用或许可他人使用保管物"⟩
]

-- 第八百九十六条 · rules/contracts_b_tort.rules:250
def art896 : Array Rule := #[
  ⟨1, (.both (.fact "第三人主张保管物权利") (.neg (.fact "依法采取保全或执行措施"))), .duty, "保管人仍向寄存人返还"⟩,
  ⟨2, (.either (.fact "第三人对保管人起诉") (.fact "第三人申请扣押保管物")), .duty, "保管人及时通知寄存人"⟩
]

-- 第八百九十七条 · rules/contracts_b_tort.rules:252
def art897 : Array Rule := #[
  ⟨1, (.both (.fact "保管不善致保管物毁损灭失") (.neg (.both (.fact "无偿保管") (.fact "保管人证明无故意及重大过失")))), .liability, "保管人赔偿"⟩,
  ⟨1, (.both (.both (.fact "保管不善致保管物毁损灭失") (.fact "无偿保管")) (.fact "保管人证明无故意及重大过失")), .exception, "保管人免赔"⟩
]

-- 第八百九十八条 · rules/contracts_b_tort.rules:254
def art898 : Array Rule := #[
  ⟨1, (.fact "寄存货币有价证券或贵重物品"), .duty, "寄存人声明，由保管人验收或封存"⟩,
  ⟨1, (.both (.fact "寄存贵重物品未声明") (.fact "物品毁损灭失")), .right, "保管人可按一般物品赔偿"⟩
]

-- 第八百九十九条 · rules/contracts_b_tort.rules:256
def art899 : Array Rule := #[
  ⟨1, (.fact "寄存人领取寄存物"), .right, "可以随时领取"⟩,
  ⟨2, (.fact "保管期限未明确约定"), .right, "保管人可随时请求寄存人领取"⟩,
  ⟨2, (.both (.fact "约定保管期限") (.neg (.fact "提前领取的特别事由"))), .forbid, "保管人请求提前领取"⟩
]

-- 第九百条 · rules/contracts_b_tort.rules:259
def art900 : Array Rule := #[
  ⟨1, (.either (.fact "保管期满") (.fact "寄存人提前领取")), .duty, "归还原物及其孳息"⟩
]

def block851 : Array (Array Rule) := #[art851, art852, art853, art854, art855, art856, art857, art858, art859, art860, art861, art862, art863, art864, art865, art866, art867, art868, art869, art870, art871, art872, art873, art874, art875, art876, art877, art878, art879, art880, art881, art882, art883, art884, art885, art886, art887, art888, art889, art890, art891, art892, art893, art894, art895, art896, art897, art898, art899, art900]

end CivilCode.Codex
