import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第五百零一条 · rules/contracts_a.rules:73
def art501 : Array Rule := #[
  ⟨1, (.fact "订约中知悉商业秘密或应保密信息"), .forbid, "无论合同成立与否不得泄露或不正当使用"⟩,
  ⟨1, (.both (.both (.fact "订约中知悉商业秘密或应保密信息") (.either (.fact "泄露") (.fact "不正当使用"))) (.fact "因此造成对方损失")), .liability, "赔偿对方损失"⟩
]

-- 第五百零二条 · rules/contracts_a.rules:75
def art502 : Array Rule := #[
  ⟨1, (.both (.both (.fact "合同依法成立") (.neg (.fact "法律另定生效时点"))) (.neg (.fact "约定其他生效时点"))), .valid, "合同自成立时生效"⟩,
  ⟨2, (.fact "合同依法须办理批准等手续"), .duty, "按法律行政法规办理批准等手续"⟩,
  ⟨2, (.fact "未办理批准手续影响合同生效"), .valid, "报批义务及相关条款效力不受影响"⟩,
  ⟨2, (.fact "未履行申请批准义务"), .right, "对方可请求承担违反报批义务的责任"⟩,
  ⟨3, (.fact "合同变更转让解除等依法须批准"), .procedure, "适用502条第二款的报批手续、独立效力及责任规则"⟩
]

-- 第五百零三条 · rules/contracts_a.rules:80
def art503 : Array Rule := #[
  ⟨1, (.both (.fact "无权代理人以被代理人名义订约") (.either (.fact "被代理人开始履行") (.fact "被代理人接受履行"))), .status, "视为被代理人追认"⟩
]

-- 第五百零四条 · rules/contracts_a.rules:81
def art504 : Array Rule := #[
  ⟨1, (.both (.both (.fact "法定代表人或非法人组织负责人越权订约") (.neg (.fact "相对人知道越权"))) (.neg (.fact "相对人应当知道越权"))), .valid, "代表行为有效，合同对法人或非法人组织生效"⟩
]

-- 第五百零五条 · rules/contracts_a.rules:82
def art505 : Array Rule := #[
  ⟨1, (.fact "超越经营范围订约"), .forbid, "依总则效力及合同编规定判断，不得仅因越界认定无效"⟩
]

-- 第五百零六条 · rules/contracts_a.rules:83
def art506 : Array Rule := #[
  ⟨1, (.both (.fact "免责条款") (.either (.fact "造成对方人身损害") (.both (.either (.fact "故意") (.fact "重大过失")) (.fact "造成对方财产损失")))), .invalid, "该免责条款无效"⟩
]

-- 第五百零七条 · rules/contracts_a.rules:84
def art507 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "合同不生效") (.fact "合同无效")) (.fact "合同被撤销")) (.fact "合同终止")), .status, "争议解决条款效力不受该情形影响"⟩
]

-- 第五百零八条 · rules/contracts_a.rules:85
def art508 : Array Rule := #[
  ⟨1, (.fact "合同效力问题在合同编无规定"), .priority, "适用第一编第六章"⟩
]

-- 第五百零九条 · rules/contracts_a.rules:86
def art509 : Array Rule := #[
  ⟨1, (.fact "负有合同义务"), .duty, "依约全面履行"⟩,
  ⟨2, (.fact "履行合同"), .duty, "依诚信及合同性质目的和交易习惯履行通知协助保密等义务"⟩,
  ⟨3, (.fact "履行合同"), .duty, "避免资源浪费、环境污染及生态破坏"⟩
]

-- 第五百一十条 · rules/contracts_a.rules:89
def art510 : Array Rule := #[
  ⟨1, (.both (.fact "合同生效") (.fact "合同内容欠缺或不明")), .power, "可就质量、价款报酬、履行地点等协议补充"⟩,
  ⟨1, (.both (.both (.fact "合同生效") (.fact "合同内容欠缺或不明")) (.fact "补充协议不成")), .procedure, "依相关条款或交易习惯确定"⟩
]

-- 第五百一十一条 · rules/contracts_a.rules:91
def art511 : Array Rule := #[
  ⟨1, (.both (.both (.fact "依510条仍不能确定") (.fact "质量不明")) (.fact "有强制性国标")), .priority, "按强制性国家标准履行"⟩,
  ⟨1, (.both (.both (.both (.fact "依510条仍不能确定") (.fact "质量不明")) (.neg (.fact "有强制性国标"))) (.fact "有推荐性国标")), .priority, "按推荐性国家标准履行"⟩,
  ⟨1, (.both (.both (.both (.both (.fact "依510条仍不能确定") (.fact "质量不明")) (.neg (.fact "有强制性国标"))) (.neg (.fact "有推荐性国标"))) (.fact "有行业标准")), .priority, "按行业标准履行"⟩,
  ⟨1, (.both (.both (.both (.both (.fact "依510条仍不能确定") (.fact "质量不明")) (.neg (.fact "有强制性国标"))) (.neg (.fact "有推荐性国标"))) (.neg (.fact "有行业标准"))), .priority, "按通常标准或符合合同目的的特定标准履行"⟩,
  ⟨1, (.both (.both (.fact "依510条仍不能确定") (.fact "价款报酬不明")) (.neg (.fact "依法执行政府定价指导价"))), .duty, "按订约时履行地市场价格履行"⟩,
  ⟨1, (.both (.both (.fact "依510条仍不能确定") (.fact "价款报酬不明")) (.fact "依法执行政府定价指导价")), .priority, "依政府定价或指导价履行"⟩,
  ⟨1, (.both (.both (.fact "依510条仍不能确定") (.fact "履行地点不明")) (.fact "给付货币")), .status, "在受领货币方所在地履行"⟩,
  ⟨1, (.both (.both (.fact "依510条仍不能确定") (.fact "履行地点不明")) (.fact "交付不动产")), .status, "在不动产所在地履行"⟩,
  ⟨1, (.both (.both (.both (.fact "依510条仍不能确定") (.fact "履行地点不明")) (.neg (.fact "给付货币"))) (.neg (.fact "交付不动产"))), .status, "在履行义务方所在地履行"⟩,
  ⟨1, (.both (.fact "依510条仍不能确定") (.fact "履行期限不明")), .right, "债务人可随时履行，债权人可随时请求履行，均须给予对方必要准备时间"⟩,
  ⟨1, (.both (.fact "依510条仍不能确定") (.fact "履行方式不明")), .duty, "采取有利于实现合同目的的方式"⟩,
  ⟨1, (.both (.fact "依510条仍不能确定") (.fact "履行费用负担不明")), .duty, "履行义务方负担履行费用，债权人原因增加部分由债权人负担"⟩
]

-- 第五百一十二条 · rules/contracts_a.rules:103
def art512 : Array Rule := #[
  ⟨1, (.both (.both (.fact "网络电子合同") (.fact "快递交付商品")) (.neg (.fact "另约交付方式时间"))), .status, "收货人签收时交付"⟩,
  ⟨1, (.both (.both (.both (.fact "电子服务合同") (.fact "凭证载明时间")) (.fact "载明与实际服务时间一致")) (.neg (.fact "另约交付方式时间"))), .status, "以凭证所载时间为提供服务时间"⟩,
  ⟨1, (.both (.both (.fact "电子服务合同") (.either (.neg (.fact "凭证载明时间")) (.fact "载明与实际服务时间不一致"))) (.neg (.fact "另约交付方式时间"))), .status, "以实际服务时间为准"⟩,
  ⟨2, (.both (.both (.both (.fact "电子合同在线传输") (.fact "进入指定系统")) (.fact "可检索识别")) (.neg (.fact "另约交付方式时间"))), .status, "该时点为交付时间"⟩,
  ⟨3, (.both (.fact "电子合同") (.fact "另约交付方式时间")), .priority, "依约定交付商品或提供服务"⟩
]

-- 第五百一十三条 · rules/contracts_a.rules:108
def art513 : Array Rule := #[
  ⟨1, (.both (.fact "执行政府定价指导价") (.fact "约定交付期内调价")), .status, "按交付时价格计价"⟩,
  ⟨1, (.both (.both (.fact "执行政府定价指导价") (.fact "逾期交付")) (.fact "价格上涨")), .status, "按原价履行"⟩,
  ⟨1, (.both (.both (.fact "执行政府定价指导价") (.fact "逾期交付")) (.fact "价格下降")), .status, "按新价履行"⟩,
  ⟨1, (.both (.both (.fact "执行政府定价指导价") (.either (.fact "逾期提取") (.fact "逾期付款"))) (.fact "价格上涨")), .status, "按新价履行"⟩,
  ⟨1, (.both (.both (.fact "执行政府定价指导价") (.either (.fact "逾期提取") (.fact "逾期付款"))) (.fact "价格下降")), .status, "按原价履行"⟩
]

-- 第五百一十四条 · rules/contracts_a.rules:113
def art514 : Array Rule := #[
  ⟨1, (.both (.both (.fact "金钱债务") (.neg (.fact "法律另定币种"))) (.neg (.fact "约定其他币种"))), .right, "债权人可请求以实际履行地法定货币支付"⟩
]

-- 第五百一十五条 · rules/contracts_a.rules:114
def art515 : Array Rule := #[
  ⟨1, (.both (.fact "多项标的只须履行一项") (.neg (.either (.either (.fact "法律另定选择权") (.fact "另约选择权")) (.fact "交易习惯另定选择权")))), .right, "债务人享有选择权"⟩,
  ⟨2, (.both (.fact "选择期限或履行期限届满未选择") (.fact "催告后合理期内仍未选择")), .status, "选择权转移对方"⟩
]

-- 第五百一十六条 · rules/contracts_a.rules:116
def art516 : Array Rule := #[
  ⟨1, (.fact "行使选择权"), .duty, "应及时通知对方"⟩,
  ⟨1, (.fact "选择通知到达对方"), .status, "所选标的确定"⟩,
  ⟨1, (.both (.fact "所选标的已确定") (.neg (.fact "对方同意变更"))), .forbid, "不得变更所选标的"⟩,
  ⟨2, (.both (.fact "选择标的不能履行") (.neg (.fact "对方造成不能履行"))), .forbid, "不得选择该不能履行标的"⟩
]

-- 第五百一十七条 · rules/contracts_a.rules:120
def art517 : Array Rule := #[
  ⟨1, (.both (.both (.compare "债权人数" .ge 2) (.fact "标的可分")) (.fact "各自按份享有债权")), .definition, "属于按份债权"⟩,
  ⟨1, (.both (.both (.compare "债务人数" .ge 2) (.fact "标的可分")) (.fact "各自按份负担债务")), .definition, "属于按份债务"⟩,
  ⟨2, (.both (.either (.fact "按份债权") (.fact "按份债务")) (.fact "份额难确定")), .status, "视为份额相同"⟩
]

-- 第五百一十八条 · rules/contracts_a.rules:123
def art518 : Array Rule := #[
  ⟨1, (.both (.compare "债权人数" .ge 2) (.fact "部分或全部债权人均可请求履行债务")), .definition, "属于连带债权"⟩,
  ⟨1, (.both (.compare "债务人数" .ge 2) (.fact "可请求部分或全部债务人履行全部债务")), .definition, "属于连带债务"⟩,
  ⟨2, (.either (.fact "法律规定连带") (.fact "当事人约定连带")), .status, "具有相应连带债权或连带债务基础"⟩
]

-- 第五百一十九条 · rules/contracts_a.rules:126
def art519 : Array Rule := #[
  ⟨1, (.both (.fact "连带债务") (.fact "内部份额难确定")), .status, "视为份额相同"⟩,
  ⟨2, (.fact "连带债务人实际承担超过自身份额"), .right, "可就超额向其他债务人在其未履行份额内追偿并相应享有债权人权利，不得损害债权人"⟩,
  ⟨2, (.both (.fact "连带债务人被追偿") (.fact "有对债权人之抗辩")), .right, "可向追偿人主张该抗辩"⟩,
  ⟨3, (.fact "被追偿连带债务人不能承担份额"), .duty, "其他连带债务人在相应范围按比例分担"⟩
]

-- 第五百二十条 · rules/contracts_a.rules:130
def art520 : Array Rule := #[
  ⟨1, (.either (.either (.fact "部分连带债务人履行") (.fact "部分连带债务人抵销")) (.fact "部分连带债务人提存")), .status, "其他债务人的债务相应消灭，承担者可按519条追偿"⟩,
  ⟨2, (.fact "部分连带债务被免除"), .status, "在被免除者应承担份额内，其他债务人对外债务消灭"⟩,
  ⟨3, (.fact "部分连带债务与债权混同"), .status, "扣除混同者份额后，其余连带债权继续存在"⟩,
  ⟨4, (.fact "债权人对部分连带债务人给付受领迟延"), .status, "迟延对其他连带债务人生效"⟩
]

-- 第五百二十一条 · rules/contracts_a.rules:134
def art521 : Array Rule := #[
  ⟨1, (.both (.fact "连带债权") (.fact "内部份额难确定")), .status, "视为份额相同"⟩,
  ⟨2, (.fact "连带债权人实际受领"), .duty, "按比例向其他连带债权人返还"⟩,
  ⟨3, (.fact "连带债权"), .procedure, "参照合同履行章有关连带债务的规定"⟩
]

-- 第五百二十二条 · rules/contracts_a.rules:137
def art522 : Array Rule := #[
  ⟨1, (.both (.fact "约定向第三人履行") (.either (.fact "未向第三人履行") (.fact "向第三人履行不符约定"))), .liability, "债务人向债权人承担违约责任"⟩,
  ⟨2, (.both (.both (.either (.fact "依法第三人可直接请求") (.fact "约定第三人可直接请求")) (.neg (.fact "第三人在合理期内明确拒绝"))) (.either (.fact "未向第三人履行") (.fact "向第三人履行不符约定"))), .right, "第三人可请求债务人承担违约责任，债务人可向其主张对债权人的抗辩"⟩
]

-- 第五百二十三条 · rules/contracts_a.rules:139
def art523 : Array Rule := #[
  ⟨1, (.both (.fact "约定由第三人履行") (.either (.fact "第三人不履行") (.fact "第三人履行不符约定"))), .liability, "债务人对债权人承担违约责任"⟩
]

-- 第五百二十四条 · rules/contracts_a.rules:140
def art524 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债务人不履行") (.fact "第三人对履行具合法利益")) (.neg (.either (.either (.fact "性质要求本人履行") (.fact "约定本人履行")) (.fact "法定本人履行")))), .right, "第三人可代为履行"⟩,
  ⟨2, (.both (.fact "债权人接受有合法利益第三人代履行") (.neg (.fact "债务人与第三人另约"))), .status, "债权转让给第三人"⟩
]

-- 第五百二十五条 · rules/contracts_a.rules:142
def art525 : Array Rule := #[
  ⟨1, (.both (.fact "互负债务") (.fact "无先后顺序")), .duty, "同时履行"⟩,
  ⟨1, (.both (.both (.fact "互负债务") (.fact "无先后顺序")) (.fact "对方尚未履行")), .right, "拒绝对方履行请求"⟩,
  ⟨1, (.both (.both (.fact "互负债务") (.fact "无先后顺序")) (.fact "对方履行不符约定")), .right, "拒绝相应履行请求"⟩
]

-- 第五百二十六条 · rules/contracts_a.rules:145
def art526 : Array Rule := #[
  ⟨1, (.both (.both (.fact "互负债务") (.fact "有先后顺序")) (.fact "先履行者未履行")), .right, "后履行者可拒绝履行请求"⟩,
  ⟨1, (.both (.both (.fact "互负债务") (.fact "有先后顺序")) (.fact "先履行者履行不符约定")), .right, "后履行者可拒绝相应请求"⟩
]

-- 第五百二十七条 · rules/contracts_a.rules:147
def art527 : Array Rule := #[
  ⟨1, (.both (.both (.fact "负有先履行义务") (.fact "有确切证据")) (.either (.either (.either (.fact "对方经营状况严重恶化") (.both (.either (.fact "对方转移财产") (.fact "对方抽逃资金")) (.fact "为逃避债务"))) (.fact "对方丧失商业信誉")) (.fact "对方其他丧失或可能丧失履行能力情形"))), .right, "可中止履行"⟩,
  ⟨2, (.both (.fact "以对方履行能力为由中止履行") (.neg (.fact "有确切证据"))), .liability, "中止方承担违约责任"⟩
]

-- 第五百二十八条 · rules/contracts_a.rules:149
def art528 : Array Rule := #[
  ⟨1, (.fact "行使不安抗辩中止履行"), .duty, "及时通知对方"⟩,
  ⟨1, (.both (.fact "行使不安抗辩中止履行") (.fact "对方提供适当担保")), .duty, "恢复履行"⟩,
  ⟨1, (.both (.both (.fact "行使不安抗辩中止履行") (.fact "合理期内未恢复履行能力")) (.fact "合理期内未提供适当担保")), .right, "视为对方以行为表示不履行主要债务，可解除合同并请求违约责任"⟩
]

-- 第五百二十九条 · rules/contracts_a.rules:152
def art529 : Array Rule := #[
  ⟨1, (.both (.both (.either (.either (.fact "债权人分立") (.fact "债权人合并")) (.fact "债权人变更住所")) (.fact "未通知债务人")) (.fact "致履行困难")), .right, "债务人可中止履行或提存"⟩
]

-- 第五百三十条 · rules/contracts_a.rules:153
def art530 : Array Rule := #[
  ⟨1, (.both (.fact "提前履行") (.fact "提前履行损害债权人利益")), .right, "债权人可拒绝"⟩,
  ⟨2, (.fact "提前履行增加债权人费用"), .duty, "债务人负担增加费用"⟩
]

-- 第五百三十一条 · rules/contracts_a.rules:155
def art531 : Array Rule := #[
  ⟨1, (.both (.fact "部分履行") (.fact "部分履行损害债权人利益")), .right, "债权人可拒绝"⟩,
  ⟨2, (.fact "部分履行增加债权人费用"), .duty, "债务人负担增加费用"⟩
]

-- 第五百三十二条 · rules/contracts_a.rules:157
def art532 : Array Rule := #[
  ⟨1, (.both (.fact "合同生效") (.either (.fact "姓名名称变更") (.fact "法定代表人负责人承办人变动"))), .forbid, "不得以此拒绝履行合同"⟩
]

-- 第五百三十三条 · rules/contracts_a.rules:158
def art533 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "合同成立后基础条件重大变化") (.fact "订约时无法预见")) (.neg (.fact "属于商业风险"))) (.fact "继续履行对一方明显不公平")), .right, "受不利方可重新协商"⟩,
  ⟨1, (.both (.both (.both (.both (.fact "合同成立后基础条件重大变化") (.fact "订约时无法预见")) (.neg (.fact "属于商业风险"))) (.fact "继续履行对一方明显不公平")) (.fact "合理期内协商不成")), .right, "当事人可请求法院或仲裁机构变更或解除合同"⟩,
  ⟨2, (.fact "法院或仲裁机构处理情势变更请求"), .duty, "结合实际情况按公平原则变更或解除"⟩
]

-- 第五百三十四条 · rules/contracts_a.rules:161
def art534 : Array Rule := #[
  ⟨1, (.fact "利用合同危害国家利益或社会公共利益"), .power, "市场监管等行政主管部门依法监督处理"⟩
]

-- 第五百三十五条 · rules/contracts_a.rules:162
def art535 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债务人怠于行使债权或从权利") (.fact "影响债权人到期债权实现")) (.neg (.fact "权利专属债务人"))), .right, "债权人可请求法院以自己名义代位行使"⟩,
  ⟨2, (.fact "行使代位权"), .status, "以债权人到期债权为限，必要费用由债务人负担"⟩,
  ⟨3, (.both (.fact "债权人代位请求") (.fact "相对人有对债务人的抗辩")), .right, "相对人可向债权人主张抗辩"⟩
]

-- 第五百三十六条 · rules/contracts_a.rules:165
def art536 : Array Rule := #[
  ⟨1, (.both (.both (.fact "债权人债权尚未到期") (.either (.either (.fact "债务人债权或从权利时效将届满") (.fact "未及时申报破产债权")) (.fact "其他需要保全权利情形"))) (.fact "影响债权实现")), .right, "可代位请求向债务人履行、申报破产债权或实施其他必要行为"⟩
]

-- 第五百三十七条 · rules/contracts_a.rules:166
def art537 : Array Rule := #[
  ⟨1, (.both (.fact "法院认定代位权成立") (.neg (.either (.fact "代位标的被保全执行") (.fact "债务人破产")))), .duty, "相对人向债权人履行"⟩,
  ⟨1, (.both (.fact "法院认定代位权成立") (.fact "债权人已接受履行")), .status, "债权人与债务人、债务人与相对人间权利义务相应终止"⟩,
  ⟨1, (.either (.fact "代位标的被保全执行") (.fact "债务人破产")), .priority, "依相应保全、执行、破产法律处理"⟩
]

-- 第五百三十八条 · rules/contracts_a.rules:169
def art538 : Array Rule := #[
  ⟨1, (.both (.either (.either (.either (.either (.fact "放弃债权") (.fact "放弃债权担保")) (.fact "无偿转让财产")) (.fact "其他无偿处分财产权益")) (.fact "恶意延长到期债权履行期")) (.fact "影响债权实现")), .right, "债权人可请求法院撤销"⟩
]

-- 第五百三十九条 · rules/contracts_a.rules:170
def art539 : Array Rule := #[
  ⟨1, (.both (.both (.either (.either (.fact "明显不合理低价转让") (.fact "明显不合理高价受让")) (.fact "为他人债务提供担保")) (.fact "影响债权实现")) (.either (.fact "相对人知道该情形") (.fact "相对人应知该情形"))), .right, "债权人可请求法院撤销"⟩
]

-- 第五百四十条 · rules/contracts_a.rules:171
def art540 : Array Rule := #[
  ⟨1, (.fact "行使债权人撤销权"), .status, "限于债权人的债权，必要费用由债务人负担"⟩
]

-- 第五百四十一条 · rules/contracts_a.rules:172
def art541 : Array Rule := #[
  ⟨1, (.fact "行使债权人撤销权"), .duty, "自知道或应知撤销事由之日起一年内行使"⟩,
  ⟨1, (.fact "债务人行为发生满五年仍未行使撤销权"), .status, "撤销权消灭"⟩
]

-- 第五百四十二条 · rules/contracts_a.rules:174
def art542 : Array Rule := #[
  ⟨1, (.fact "影响债权实现的行为被依法撤销"), .invalid, "行为自始没有法律约束力"⟩
]

-- 第五百四十三条 · rules/contracts_a.rules:175
def art543 : Array Rule := #[
  ⟨1, (.fact "当事人协商一致变更合同"), .power, "可以变更合同"⟩
]

-- 第五百四十四条 · rules/contracts_a.rules:176
def art544 : Array Rule := #[
  ⟨1, (.fact "合同变更内容不明确"), .status, "推定未变更"⟩
]

-- 第五百四十五条 · rules/contracts_a.rules:177
def art545 : Array Rule := #[
  ⟨1, (.both (.fact "拟转让债权全部或部分") (.neg (.either (.either (.fact "性质禁止转让") (.fact "约定禁止转让")) (.fact "法律禁止转让")))), .right, "债权人可以转让给第三人"⟩,
  ⟨2, (.both (.both (.fact "约定禁止转让") (.fact "非金钱债权")) (.fact "第三人善意")), .forbid, "不得以禁转约定对抗该第三人"⟩,
  ⟨2, (.both (.fact "约定禁止转让") (.fact "金钱债权")), .forbid, "不得以禁转约定对抗第三人"⟩
]

-- 第五百四十六条 · rules/contracts_a.rules:180
def art546 : Array Rule := #[
  ⟨1, (.both (.fact "债权转让") (.neg (.fact "已通知债务人"))), .status, "转让对债务人不生效"⟩,
  ⟨2, (.both (.fact "已通知债务人转让") (.neg (.fact "受让人同意撤销通知"))), .forbid, "不得撤销通知"⟩
]

-- 第五百四十七条 · rules/contracts_a.rules:182
def art547 : Array Rule := #[
  ⟨1, (.both (.fact "债权转让") (.neg (.fact "从权利专属债权人"))), .status, "受让人取得有关从权利"⟩,
  ⟨2, (.both (.fact "受让人取得从权利") (.either (.fact "未转移登记") (.fact "未转移占有"))), .status, "取得从权利不受影响"⟩
]

-- 第五百四十八条 · rules/contracts_a.rules:184
def art548 : Array Rule := #[
  ⟨1, (.both (.fact "债务人收到债权转让通知") (.fact "有对让与人的抗辩")), .right, "债务人可向受让人主张该抗辩"⟩
]

-- 第五百四十九条 · rules/contracts_a.rules:185
def art549 : Array Rule := #[
  ⟨1, (.either (.both (.fact "收到转让通知时对让与人有债权") (.fact "该债权不晚于转让债权到期")) (.fact "两笔债权基于同一合同")), .right, "债务人可向受让人主张抵销"⟩
]

-- 第五百五十条 · rules/contracts_a.rules:186
def art550 : Array Rule := #[
  ⟨1, (.fact "转让债权增加履行费用"), .duty, "让与人负担增加费用"⟩
]

def block501 : Array (Array Rule) := #[art501, art502, art503, art504, art505, art506, art507, art508, art509, art510, art511, art512, art513, art514, art515, art516, art517, art518, art519, art520, art521, art522, art523, art524, art525, art526, art527, art528, art529, art530, art531, art532, art533, art534, art535, art536, art537, art538, art539, art540, art541, art542, art543, art544, art545, art546, art547, art548, art549, art550]

end CivilCode.Codex
