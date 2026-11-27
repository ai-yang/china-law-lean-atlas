import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第四百五十一条 · rules/books12.rules:915
def art451 : Array Rule := #[
  ⟨1, (.fact "留置权人占有留置财产"), .duty, "留置权人负有妥善保管留置财产的义务"⟩,
  ⟨1, (.fact "因保管不善致使留置财产毁损、灭失"), .liability, "应当承担赔偿责任"⟩
]

-- 第四百五十二条 · rules/books12.rules:917
def art452 : Array Rule := #[
  ⟨1, (.fact "留置权人占有留置财产"), .right, "留置权人有权收取留置财产的孳息"⟩,
  ⟨2, (.fact "留置权人收取留置财产孳息"), .priority, "前款规定的孳息应当先充抵收取孳息的费用"⟩
]

-- 第四百五十三条 · rules/books12.rules:919
def art453 : Array Rule := #[
  ⟨1, (.fact "依法留置财产"), .duty, "留置权人与债务人应当约定留置财产后的债务履行期限"⟩,
  ⟨1, (.both (.both (.fact "依法留置财产") (.fact "没有约定或者约定不明确")) (.neg (.fact "鲜活易腐等不易保管动产"))), .duty, "留置权人应当给债务人六十日以上履行债务的期限"⟩,
  ⟨1, (.both (.fact "依法留置财产") (.fact "债务人逾期未履行")), .power, "留置权人可以与债务人协议以留置财产折价，也可以就拍卖、变卖留置财产所得的价款优先受偿"⟩,
  ⟨2, (.fact "留置财产折价或者变卖"), .duty, "应当参照市场价格"⟩
]

-- 第四百五十四条 · rules/books12.rules:923
def art454 : Array Rule := #[
  ⟨1, (.fact "债务履行期限届满"), .right, "债务人可以请求留置权人在债务履行期限届满后行使留置权"⟩,
  ⟨1, (.both (.both (.fact "债务履行期限届满") (.fact "债务人请求行使")) (.fact "留置权人不行使")), .right, "债务人可以请求人民法院拍卖、变卖留置财产"⟩
]

-- 第四百五十五条 · rules/books12.rules:925
def art455 : Array Rule := #[
  ⟨1, (.both (.fact "留置财产折价或者拍卖、变卖后") (.fact "处置价款超过债权额")), .status, "其价款超过债权数额的部分归债务人所有"⟩,
  ⟨1, (.both (.fact "留置财产折价或者拍卖、变卖后") (.fact "处置价款不足清偿")), .liability, "不足部分由债务人清偿"⟩
]

-- 第四百五十六条 · rules/books12.rules:927
def art456 : Array Rule := #[
  ⟨1, (.both (.fact "同一动产上已经设立抵押权或者质权") (.fact "该动产又被留置")), .priority, "留置权人优先受偿"⟩
]

-- 第四百五十七条 · rules/books12.rules:928
def art457 : Array Rule := #[
  ⟨1, (.either (.fact "留置权人丧失对留置财产的占有") (.fact "留置权人接受债务人另行提供担保")), .status, "留置权消灭"⟩
]

-- 第四百五十八条 · rules/books12.rules:929
def art458 : Array Rule := #[
  ⟨1, (.both (.both (.fact "基于合同关系等产生的占有") (.fact "有关不动产或者动产的使用、收益、违约责任等")) (.fact "明确约定")), .priority, "按照合同约定"⟩,
  ⟨1, (.both (.both (.fact "基于合同关系等产生的占有") (.fact "有关不动产或者动产的使用、收益、违约责任等")) (.fact "合同没有约定或者约定不明确")), .priority, "依照有关法律规定"⟩
]

-- 第四百五十九条 · rules/books12.rules:931
def art459 : Array Rule := #[
  ⟨1, (.both (.both (.fact "占有人因使用占有的不动产或者动产") (.fact "致使该不动产或者动产受到损害")) (.fact "占有人恶意")), .liability, "恶意占有人应当承担赔偿责任"⟩
]

-- 第四百六十条 · rules/books12.rules:932
def art460 : Array Rule := #[
  ⟨1, (.fact "不动产或者动产被占有人占有"), .right, "权利人可以请求返还原物及其孳息"⟩,
  ⟨1, (.both (.fact "不动产或者动产被占有人占有") (.fact "善意占有人为维护该物支出必要费用")), .duty, "应当支付善意占有人因维护该不动产或者动产支出的必要费用"⟩
]

-- 第四百六十一条 · rules/books12.rules:934
def art461 : Array Rule := #[
  ⟨1, (.both (.fact "占有的不动产或者动产毁损、灭失") (.fact "该不动产或者动产的权利人请求赔偿")), .duty, "占有人应当将因毁损、灭失取得的保险金、赔偿金或者补偿金等返还给权利人"⟩,
  ⟨1, (.both (.both (.both (.fact "占有的不动产或者动产毁损、灭失") (.fact "该不动产或者动产的权利人请求赔偿")) (.fact "权利人的损害未得到足够弥补")) (.fact "占有人恶意")), .liability, "恶意占有人还应当赔偿损失"⟩
]

-- 第四百六十二条 · rules/books12.rules:936
def art462 : Array Rule := #[
  ⟨1, (.both (.fact "占有的不动产或者动产被侵占") (.neg (.fact "侵占发生之日起一年内未行使返还请求"))), .right, "占有人有权请求返还原物"⟩,
  ⟨1, (.fact "对妨害占有的行为"), .right, "占有人有权请求排除妨害或者消除危险"⟩,
  ⟨1, (.fact "因侵占或者妨害造成损害"), .right, "占有人有权依法请求损害赔偿"⟩,
  ⟨2, (.both (.both (.fact "占有人因被侵占请求返还原物") (.fact "侵占日起一年届满")) (.fact "期间内未行使返还请求")), .status, "该请求权消灭"⟩
]

-- 第四百六十三条 · rules/contracts_a.rules:1
def art463 : Array Rule := #[
  ⟨1, (.fact "民事关系因合同产生"), .status, "适用合同编"⟩
]

-- 第四百六十四条 · rules/contracts_a.rules:2
def art464 : Array Rule := #[
  ⟨1, (.both (.fact "民事主体间协议") (.either (.either (.fact "设立民事法律关系") (.fact "变更民事法律关系")) (.fact "终止民事法律关系"))), .definition, "属于合同"⟩,
  ⟨2, (.both (.fact "协议涉及婚姻收养监护等身份关系") (.fact "身份关系法有规定")), .priority, "适用有关身份关系法"⟩,
  ⟨2, (.both (.both (.fact "协议涉及婚姻收养监护等身份关系") (.neg (.fact "身份关系法有规定"))) (.fact "性质允许参照合同编")), .power, "可参照合同编"⟩
]

-- 第四百六十五条 · rules/contracts_a.rules:5
def art465 : Array Rule := #[
  ⟨1, (.fact "合同依法成立"), .valid, "合同受法律保护"⟩,
  ⟨2, (.both (.fact "合同依法成立") (.neg (.fact "法律另定对人效力"))), .status, "合同仅约束当事人"⟩
]

-- 第四百六十六条 · rules/contracts_a.rules:7
def art466 : Array Rule := #[
  ⟨1, (.fact "合同条款理解有争议"), .procedure, "依142条第一款结合用语、其他条款、行为性质目的、习惯及诚信解释"⟩,
  ⟨2, (.both (.fact "合同有多种文字文本") (.fact "约定文本同等效力")), .status, "推定各文本词句含义相同"⟩,
  ⟨2, (.both (.both (.fact "合同有多种文字文本") (.fact "约定文本同等效力")) (.fact "文本词句不一致")), .procedure, "依相关条款、性质、目的、诚信解释"⟩
]

-- 第四百六十七条 · rules/contracts_a.rules:10
def art467 : Array Rule := #[
  ⟨1, (.fact "法律未明文规定该类合同"), .priority, "适用合同编通则并可参照最相类似合同规定"⟩,
  ⟨2, (.both (.fact "在中国境内履行") (.either (.either (.fact "中外合资经营企业合同") (.fact "中外合作经营企业合同")) (.fact "中外合作勘探开发自然资源合同"))), .priority, "适用中华人民共和国法律"⟩
]

-- 第四百六十八条 · rules/contracts_a.rules:12
def art468 : Array Rule := #[
  ⟨1, (.both (.fact "非合同之债") (.fact "该类债有专门法律规定")), .priority, "适用有关该债权债务的规定"⟩,
  ⟨1, (.both (.both (.fact "非合同之债") (.neg (.fact "该类债有专门法律规定"))) (.fact "性质允许适用合同编通则")), .priority, "适用合同编通则有关规定"⟩
]

-- 第四百六十九条 · rules/contracts_a.rules:14
def art469 : Array Rule := #[
  ⟨1, (.fact "当事人订立合同"), .power, "可以采用书面、口头或其他形式"⟩,
  ⟨2, (.fact "合同书信件电报电传传真等载体可有形表现内容"), .definition, "属于书面形式"⟩,
  ⟨3, (.both (.fact "数据电文能有形表现内容") (.fact "数据电文可随时调取查用")), .status, "视为书面形式"⟩
]

-- 第四百七十条 · rules/contracts_a.rules:17
def art470 : Array Rule := #[
  ⟨1, (.fact "当事人订立合同"), .power, "约定合同内容，一般包括姓名或名称和住所、标的、数量、质量、价款或报酬、履行期限地点方式、违约责任及争议解决"⟩,
  ⟨2, (.fact "当事人订立合同"), .power, "可参照示范文本"⟩
]

-- 第四百七十一条 · rules/contracts_a.rules:19
def art471 : Array Rule := #[
  ⟨1, (.fact "当事人订立合同"), .power, "可采用要约承诺或其他方式"⟩
]

-- 第四百七十二条 · rules/contracts_a.rules:20
def art472 : Array Rule := #[
  ⟨1, (.both (.both (.fact "表示希望与他人订立合同") (.fact "内容具体确定")) (.fact "表明承诺即受约束")), .definition, "属于要约"⟩
]

-- 第四百七十三条 · rules/contracts_a.rules:21
def art473 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.either (.either (.either (.fact "希望他人向自己发出要约") (.fact "拍卖公告")) (.fact "招标公告")) (.fact "招股说明书")) (.fact "债券募集办法")) (.fact "基金招募说明书")) (.fact "寄送价目表")) (.both (.either (.fact "商业广告") (.fact "商业宣传")) (.neg (.fact "内容符合要约条件")))), .definition, "属于要约邀请"⟩,
  ⟨2, (.both (.either (.fact "商业广告") (.fact "商业宣传")) (.fact "内容符合要约条件")), .definition, "构成要约"⟩
]

-- 第四百七十四条 · rules/contracts_a.rules:23
def art474 : Array Rule := #[
  ⟨1, (.fact "要约已发出"), .procedure, "依137条意思表示规则确定生效时间"⟩
]

-- 第四百七十五条 · rules/contracts_a.rules:24
def art475 : Array Rule := #[
  ⟨1, (.both (.fact "发出要约") (.fact "撤回通知不晚于要约到达")), .power, "依141条撤回要约"⟩
]

-- 第四百七十六条 · rules/contracts_a.rules:25
def art476 : Array Rule := #[
  ⟨1, (.both (.both (.fact "要约有效") (.neg (.fact "以承诺期限等形式明示不可撤销"))) (.neg (.both (.fact "有理由认为不可撤销") (.fact "已为履行作合理准备")))), .power, "要约人可以撤销要约"⟩,
  ⟨1, (.both (.fact "要约有效") (.either (.fact "以承诺期限等形式明示不可撤销") (.both (.fact "有理由认为不可撤销") (.fact "已为履行作合理准备")))), .forbid, "要约不可撤销"⟩
]

-- 第四百七十七条 · rules/contracts_a.rules:27
def art477 : Array Rule := #[
  ⟨1, (.fact "对话撤销要约"), .duty, "撤销内容须在作出承诺前为受要约人知悉"⟩,
  ⟨1, (.fact "非对话撤销要约"), .duty, "撤销表示须在作出承诺前到达受要约人"⟩
]

-- 第四百七十八条 · rules/contracts_a.rules:29
def art478 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "要约被拒绝") (.fact "要约被依法撤销")) (.both (.fact "承诺期限届满") (.fact "未作承诺"))) (.fact "受要约人实质性变更要约")), .status, "要约失效"⟩
]

-- 第四百七十九条 · rules/contracts_a.rules:30
def art479 : Array Rule := #[
  ⟨1, (.fact "受要约人作出同意要约的意思表示"), .definition, "属于承诺"⟩
]

-- 第四百八十条 · rules/contracts_a.rules:31
def art480 : Array Rule := #[
  ⟨1, (.both (.fact "受要约人承诺") (.neg (.either (.fact "交易习惯准许行为承诺") (.fact "要约允许行为承诺")))), .duty, "以通知作出承诺"⟩,
  ⟨1, (.either (.fact "交易习惯准许行为承诺") (.fact "要约允许行为承诺")), .power, "可通过行为作出承诺"⟩
]

-- 第四百八十一条 · rules/contracts_a.rules:33
def art481 : Array Rule := #[
  ⟨1, (.fact "要约确定承诺期限"), .duty, "承诺须在期限内到达要约人"⟩,
  ⟨2, (.both (.neg (.fact "要约确定承诺期限")) (.fact "对话要约")), .duty, "即时作出承诺"⟩,
  ⟨2, (.both (.neg (.fact "要约确定承诺期限")) (.fact "非对话要约")), .duty, "承诺须在合理期限内到达"⟩
]

-- 第四百八十二条 · rules/contracts_a.rules:36
def art482 : Array Rule := #[
  ⟨1, (.both (.fact "信件要约") (.fact "信件载明日期")), .procedure, "自载明日期计算承诺期"⟩,
  ⟨1, (.both (.fact "信件要约") (.neg (.fact "信件载明日期"))), .procedure, "自投寄邮戳日计算承诺期"⟩,
  ⟨1, (.fact "电报要约"), .procedure, "自电报交发日计算承诺期"⟩,
  ⟨1, (.fact "电话传真电子邮件等快速通讯要约"), .procedure, "自到达受要约人时起算承诺期"⟩
]

-- 第四百八十三条 · rules/contracts_a.rules:40
def art483 : Array Rule := #[
  ⟨1, (.both (.both (.fact "承诺生效") (.neg (.fact "法律另定成立时点"))) (.neg (.fact "约定其他成立时点"))), .valid, "合同成立"⟩
]

-- 第四百八十四条 · rules/contracts_a.rules:41
def art484 : Array Rule := #[
  ⟨1, (.fact "以通知方式承诺"), .procedure, "依137条确定生效时间"⟩,
  ⟨2, (.both (.fact "承诺无需通知") (.fact "依交易习惯或要约要求作出承诺行为")), .valid, "承诺生效"⟩
]

-- 第四百八十五条 · rules/contracts_a.rules:43
def art485 : Array Rule := #[
  ⟨1, (.both (.fact "发出承诺") (.fact "撤回通知不晚于承诺到达")), .power, "可依141条撤回承诺"⟩
]

-- 第四百八十六条 · rules/contracts_a.rules:44
def art486 : Array Rule := #[
  ⟨1, (.both (.either (.fact "逾期发出承诺") (.both (.fact "期内发出承诺") (.fact "通常不能及时到达"))) (.neg (.fact "要约人及时通知承诺有效"))), .status, "回复构成新要约"⟩,
  ⟨1, (.both (.either (.fact "逾期发出承诺") (.both (.fact "期内发出承诺") (.fact "通常不能及时到达"))) (.fact "要约人及时通知承诺有效")), .valid, "承诺有效"⟩
]

-- 第四百八十七条 · rules/contracts_a.rules:46
def art487 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "期内发出承诺") (.fact "通常能及时到达")) (.fact "因其他原因实际迟到")) (.neg (.fact "要约人及时通知拒绝迟到承诺"))), .valid, "承诺有效"⟩
]

-- 第四百八十八条 · rules/contracts_a.rules:47
def art488 : Array Rule := #[
  ⟨1, (.fact "作出承诺"), .duty, "承诺内容须与要约一致"⟩,
  ⟨1, (.either (.fact "受要约人实质性变更要约") (.fact "变更标的数量质量价款报酬履行期限地点方式违约责任或争议解决等实质内容")), .status, "回复构成新要约"⟩
]

-- 第四百八十九条 · rules/contracts_a.rules:49
def art489 : Array Rule := #[
  ⟨1, (.both (.both (.fact "非实质性变更要约") (.neg (.fact "要约人及时反对"))) (.neg (.fact "要约排除任何变更"))), .valid, "承诺有效，以承诺内容为合同内容"⟩
]

-- 第四百九十条 · rules/contracts_a.rules:50
def art490 : Array Rule := #[
  ⟨1, (.both (.fact "合同书形式") (.either (.fact "各方均签名盖章或按指印") (.both (.fact "签认完毕前一方已履行主要义务") (.fact "对方接受履行")))), .valid, "合同成立"⟩,
  ⟨2, (.both (.both (.both (.fact "依法或约定须书面订立") (.fact "未采用书面形式")) (.fact "一方已履行主要义务")) (.fact "对方接受履行")), .valid, "合同成立"⟩
]

-- 第四百九十一条 · rules/contracts_a.rules:52
def art491 : Array Rule := #[
  ⟨1, (.both (.both (.fact "以信件数据电文等订约") (.fact "要求确认书")) (.fact "确认书已签订")), .valid, "合同成立"⟩,
  ⟨2, (.both (.both (.fact "网络商品或服务信息构成要约") (.fact "对方已选择并成功提交订单")) (.neg (.fact "约定其他成立时点"))), .valid, "合同成立"⟩
]

-- 第四百九十二条 · rules/contracts_a.rules:54
def art492 : Array Rule := #[
  ⟨1, (.both (.both (.fact "以承诺订约") (.neg (.fact "电子数据订约"))) (.neg (.fact "适用其他成立地点规定"))), .status, "承诺生效地点为成立地"⟩,
  ⟨2, (.both (.both (.fact "电子数据订约") (.neg (.fact "另约成立地点"))) (.fact "收件人有主营业地")), .status, "成立地为收件人主营业地"⟩,
  ⟨2, (.both (.both (.fact "电子数据订约") (.neg (.fact "另约成立地点"))) (.neg (.fact "收件人有主营业地"))), .status, "成立地为收件人住所地"⟩,
  ⟨2, (.both (.fact "电子数据订约") (.fact "另约成立地点")), .priority, "依约定确定成立地"⟩
]

-- 第四百九十三条 · rules/contracts_a.rules:58
def art493 : Array Rule := #[
  ⟨1, (.both (.fact "合同书形式") (.neg (.fact "另约成立地点"))), .status, "最后签名盖章或按指印地为成立地"⟩
]

-- 第四百九十四条 · rules/contracts_a.rules:59
def art494 : Array Rule := #[
  ⟨1, (.fact "国家因抢险救灾疫情防控等需要下达订货或指令任务"), .duty, "有关民事主体依法律行政法规规定权利义务订约"⟩,
  ⟨2, (.fact "依法负有发出要约义务"), .duty, "及时发出合理要约"⟩,
  ⟨3, (.both (.fact "依法负有承诺义务") (.fact "对方提出合理订约要求")), .forbid, "不得拒绝该要求"⟩
]

-- 第四百九十五条 · rules/contracts_a.rules:62
def art495 : Array Rule := #[
  ⟨1, (.fact "约定将来一定期限内订约"), .definition, "认购书订购书预订书等构成预约合同"⟩,
  ⟨2, (.fact "违反预约所定订约义务"), .right, "对方可请求承担预约合同违约责任"⟩
]

-- 第四百九十六条 · rules/contracts_a.rules:64
def art496 : Array Rule := #[
  ⟨1, (.both (.fact "为重复使用而预先拟定条款") (.fact "订约时未协商")), .definition, "属于格式条款"⟩,
  ⟨2, (.fact "采用格式条款"), .duty, "提供人应依公平原则确定权利义务，合理提示免减其责等重大利害条款，应对方要求说明"⟩,
  ⟨2, (.both (.both (.fact "采用格式条款") (.either (.fact "违反提示义务") (.fact "违反说明义务"))) (.fact "致对方未注意或未理解重大利害条款")), .right, "对方可主张条款未纳入合同"⟩
]

-- 第四百九十七条 · rules/contracts_a.rules:67
def art497 : Array Rule := #[
  ⟨1, (.both (.fact "格式条款") (.either (.either (.either (.either (.either (.fact "存在总则民事法律行为无效事由") (.fact "属于506条无效免责")) (.fact "不合理免减提供人责任")) (.fact "不合理加重对方责任")) (.fact "不合理限制对方主要权利")) (.fact "排除对方主要权利"))), .invalid, "格式条款无效"⟩
]

-- 第四百九十八条 · rules/contracts_a.rules:68
def art498 : Array Rule := #[
  ⟨1, (.fact "格式条款理解有争议"), .procedure, "依通常理解解释"⟩,
  ⟨1, (.fact "格式条款有两种以上解释"), .priority, "作不利于提供者的解释"⟩,
  ⟨1, (.fact "格式与非格式条款不一致"), .priority, "采用非格式条款"⟩
]

-- 第四百九十九条 · rules/contracts_a.rules:71
def art499 : Array Rule := #[
  ⟨1, (.both (.fact "公开声明对特定行为付酬") (.fact "行为人已完成该行为")), .right, "行为人可请求悬赏人支付"⟩
]

-- 第五百条 · rules/contracts_a.rules:72
def art500 : Array Rule := #[
  ⟨1, (.both (.both (.fact "订约中") (.either (.either (.either (.fact "假借订约恶意磋商") (.fact "故意隐瞒订约重要事实")) (.fact "提供虚假情况")) (.fact "其他违背诚信行为"))) (.fact "因此造成对方损失")), .liability, "赔偿缔约损失"⟩
]

def block451 : Array (Array Rule) := #[art451, art452, art453, art454, art455, art456, art457, art458, art459, art460, art461, art462, art463, art464, art465, art466, art467, art468, art469, art470, art471, art472, art473, art474, art475, art476, art477, art478, art479, art480, art481, art482, art483, art484, art485, art486, art487, art488, art489, art490, art491, art492, art493, art494, art495, art496, art497, art498, art499, art500]

end CivilCode.Codex
