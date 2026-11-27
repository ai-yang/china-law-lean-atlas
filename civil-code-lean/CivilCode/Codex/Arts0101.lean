import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一百零一条 · rules/books12.rules:221
def art101 : Array Rule := #[
  ⟨1, (.either (.fact "居民委员会") (.fact "村民委员会")), .status, "居民委员会、村民委员会具有基层群众性自治组织法人资格"⟩,
  ⟨1, (.either (.fact "居民委员会") (.fact "村民委员会")), .power, "可以从事为履行职能所需要的民事活动"⟩,
  ⟨2, (.fact "未设立村集体经济组织"), .power, "村民委员会可以依法代行村集体经济组织的职能"⟩
]

-- 第一百零二条 · rules/books12.rules:224
def art102 : Array Rule := #[
  ⟨1, (.both (.fact "组织无法人资格") (.fact "可依法以自己名义从事民事活动")), .definition, "属于非法人组织"⟩,
  ⟨2, (.either (.either (.fact "个人独资企业") (.fact "合伙企业")) (.fact "无法人资格的专业服务机构")), .definition, "属于非法人组织"⟩
]

-- 第一百零三条 · rules/books12.rules:226
def art103 : Array Rule := #[
  ⟨1, (.fact "非法人组织"), .duty, "非法人组织应当依照法律的规定登记"⟩,
  ⟨2, (.both (.fact "设立非法人组织") (.fact "法律、行政法规规定须经有关机关批准")), .duty, "依法取得有关机关批准"⟩
]

-- 第一百零四条 · rules/books12.rules:228
def art104 : Array Rule := #[
  ⟨1, (.both (.fact "非法人组织的财产不足以清偿债务") (.neg (.fact "法律另有规定"))), .liability, "其出资人或者设立人承担无限责任"⟩,
  ⟨1, (.both (.fact "非法人组织的财产不足以清偿债务") (.fact "法律另有规定")), .priority, "依照其规定"⟩
]

-- 第一百零五条 · rules/books12.rules:230
def art105 : Array Rule := #[
  ⟨1, (.fact "非法人组织"), .power, "非法人组织可以确定一人或者数人代表该组织从事民事活动"⟩
]

-- 第一百零六条 · rules/books12.rules:231
def art106 : Array Rule := #[
  ⟨1, (.either (.either (.fact "章程规定的存续期间届满或者章程规定的其他解散事由出现") (.fact "出资人或者设立人决定解散")) (.fact "法律规定的其他情形")), .status, "非法人组织解散"⟩
]

-- 第一百零七条 · rules/books12.rules:232
def art107 : Array Rule := #[
  ⟨1, (.fact "非法人组织解散"), .duty, "应当依法进行清算"⟩
]

-- 第一百零八条 · rules/books12.rules:233
def art108 : Array Rule := #[
  ⟨1, (.fact "非法人组织"), .procedure, "非法人组织除适用本章规定外，参照适用本编第三章第一节的有关规定"⟩
]

-- 第一百零九条 · rules/books12.rules:234
def art109 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "自然人的人身自由、人格尊严受法律保护"⟩
]

-- 第一百一十条 · rules/books12.rules:235
def art110 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "自然人享有生命权、身体权、健康权、姓名权、肖像权、名誉权、荣誉权、隐私权、婚姻自主权等权利"⟩,
  ⟨2, (.either (.fact "法人") (.fact "非法人组织")), .right, "法人、非法人组织享有名称权、名誉权和荣誉权"⟩
]

-- 第一百一十一条 · rules/books12.rules:237
def art111 : Array Rule := #[
  ⟨1, (.fact "自然人个人信息"), .right, "自然人的个人信息受法律保护"⟩,
  ⟨1, (.fact "任何组织或者个人需要获取他人个人信息"), .duty, "应当依法取得并确保信息安全"⟩,
  ⟨1, (.fact "处理他人个人信息"), .forbid, "不得非法收集、使用、加工、传输他人个人信息，不得非法买卖、提供或者公开他人个人信息"⟩
]

-- 第一百一十二条 · rules/books12.rules:240
def art112 : Array Rule := #[
  ⟨1, (.fact "婚姻家庭关系等产生人身权利"), .right, "自然人因婚姻家庭关系等产生的人身权利受法律保护"⟩
]

-- 第一百一十三条 · rules/books12.rules:241
def art113 : Array Rule := #[
  ⟨1, (.fact "民事主体具有财产权利"), .right, "民事主体的财产权利受法律平等保护"⟩
]

-- 第一百一十四条 · rules/books12.rules:242
def art114 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "民事主体依法享有物权"⟩,
  ⟨2, (.fact "权利人依法对特定物直接支配且排他"), .definition, "物权是权利人依法对特定的物享有直接支配和排他的权利，包括所有权、用益物权和担保物权"⟩
]

-- 第一百一十五条 · rules/books12.rules:244
def art115 : Array Rule := #[
  ⟨1, (.either (.fact "不动产") (.fact "动产")), .definition, "属于物"⟩,
  ⟨1, (.fact "法律规定权利作为物权客体"), .status, "该权利可作为物权客体"⟩
]

-- 第一百一十六条 · rules/books12.rules:246
def art116 : Array Rule := #[
  ⟨1, (.fact "确立物权种类或内容"), .principle, "由法律规定"⟩
]

-- 第一百一十七条 · rules/books12.rules:247
def art117 : Array Rule := #[
  ⟨1, (.both (.fact "为了公共利益的需要") (.fact "依照法律规定的权限和程序征收、征用不动产或者动产")), .duty, "应当给予公平、合理的补偿"⟩
]

-- 第一百一十八条 · rules/books12.rules:248
def art118 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "民事主体依法享有债权"⟩,
  ⟨2, (.either (.either (.either (.either (.fact "合同") (.fact "侵权行为")) (.fact "无因管理")) (.fact "不当得利")) (.fact "其他法定债之发生原因")), .definition, "债权为权利人请求特定义务人为或者不为一定行为的权利"⟩
]

-- 第一百一十九条 · rules/books12.rules:250
def art119 : Array Rule := #[
  ⟨1, (.fact "依法成立的合同"), .valid, "对当事人具有法律约束力"⟩
]

-- 第一百二十条 · rules/books12.rules:251
def art120 : Array Rule := #[
  ⟨1, (.fact "民事权益受到侵害"), .right, "被侵权人有权请求侵权人承担侵权责任"⟩
]

-- 第一百二十一条 · rules/books12.rules:252
def art121 : Array Rule := #[
  ⟨1, (.both (.fact "没有法定的或者约定的义务") (.fact "为避免他人利益受损失而进行管理的人")), .right, "有权请求受益人偿还由此支出的必要费用"⟩
]

-- 第一百二十二条 · rules/books12.rules:253
def art122 : Array Rule := #[
  ⟨1, (.both (.both (.fact "他人取得利益") (.fact "缺乏法律根据")) (.fact "因此受损")), .right, "受损失的人有权请求其返还不当利益"⟩
]

-- 第一百二十三条 · rules/books12.rules:254
def art123 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "民事主体依法享有知识产权"⟩,
  ⟨2, (.either (.either (.either (.either (.either (.either (.either (.either (.either (.fact "作品") (.fact "发明")) (.fact "实用新型")) (.fact "外观设计")) (.fact "商标")) (.fact "地理标志")) (.fact "商业秘密")) (.fact "集成电路布图设计")) (.fact "植物新品种")) (.fact "法律规定的其他客体")), .definition, "知识产权客体，权利人依法享有专有权利"⟩
]

-- 第一百二十四条 · rules/books12.rules:256
def art124 : Array Rule := #[
  ⟨1, (.fact "自然人"), .right, "自然人依法享有继承权"⟩,
  ⟨2, (.fact "自然人合法的私有财产"), .right, "可以依法继承"⟩
]

-- 第一百二十五条 · rules/books12.rules:258
def art125 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "民事主体依法享有股权和其他投资性权利"⟩
]

-- 第一百二十六条 · rules/books12.rules:259
def art126 : Array Rule := #[
  ⟨1, (.fact "民事主体"), .right, "民事主体享有法律规定的其他民事权利和利益"⟩
]

-- 第一百二十七条 · rules/books12.rules:260
def art127 : Array Rule := #[
  ⟨1, (.fact "法律对数据、网络虚拟财产的保护有规定"), .priority, "依有关数据、网络虚拟财产保护规定"⟩
]

-- 第一百二十八条 · rules/books12.rules:261
def art128 : Array Rule := #[
  ⟨1, (.fact "法律对未成年人、老年人、残疾人、妇女、消费者等的民事权利保护有特别规定"), .priority, "依有关民事权利特别保护规定"⟩
]

-- 第一百二十九条 · rules/books12.rules:262
def art129 : Array Rule := #[
  ⟨1, (.either (.either (.either (.fact "民事法律行为") (.fact "事实行为")) (.fact "法律规定的事件")) (.fact "法律规定的其他取得方式")), .power, "可以依法取得民事权利"⟩
]

-- 第一百三十条 · rules/books12.rules:263
def art130 : Array Rule := #[
  ⟨1, (.fact "民事主体按照自己的意愿依法行使民事权利"), .right, "不受干涉"⟩
]

-- 第一百三十一条 · rules/books12.rules:264
def art131 : Array Rule := #[
  ⟨1, (.fact "民事主体行使权利时"), .duty, "应当履行法律规定的和当事人约定的义务"⟩
]

-- 第一百三十二条 · rules/books12.rules:265
def art132 : Array Rule := #[
  ⟨1, (.fact "民事主体行使民事权利"), .forbid, "民事主体不得滥用民事权利损害国家利益、社会公共利益或者他人合法权益"⟩
]

-- 第一百三十三条 · rules/books12.rules:266
def art133 : Array Rule := #[
  ⟨1, (.fact "民事主体通过意思表示设立变更或终止民事法律关系"), .definition, "属于民事法律行为"⟩
]

-- 第一百三十四条 · rules/books12.rules:267
def art134 : Array Rule := #[
  ⟨1, (.either (.fact "双方或多方意思表示一致") (.fact "可依单方意思表示实施且已作出表示")), .status, "民事法律行为可以成立"⟩,
  ⟨2, (.fact "法人、非法人组织依照法律或者章程规定的议事方式和表决程序作出决议"), .status, "该决议行为成立"⟩
]

-- 第一百三十五条 · rules/books12.rules:269
def art135 : Array Rule := #[
  ⟨1, (.both (.fact "民事法律行为") (.neg (.fact "法律、行政法规规定或者当事人约定采用特定形式"))), .power, "民事法律行为可以采用书面形式、口头形式或者其他形式"⟩,
  ⟨1, (.fact "法律、行政法规规定或者当事人约定采用特定形式"), .duty, "应当采用特定形式"⟩
]

-- 第一百三十六条 · rules/books12.rules:271
def art136 : Array Rule := #[
  ⟨1, (.both (.both (.fact "民事法律行为成立") (.neg (.fact "法律另有规定"))) (.neg (.fact "当事人另有约定"))), .valid, "民事法律行为自成立时生效"⟩,
  ⟨2, (.both (.neg (.fact "法律允许变更解除")) (.neg (.fact "对方同意"))), .forbid, "不得擅自变更或者解除民事法律行为"⟩
]

-- 第一百三十七条 · rules/books12.rules:273
def art137 : Array Rule := #[
  ⟨1, (.both (.fact "以对话方式作出的意思表示") (.fact "相对人知道其内容")), .valid, "意思表示生效"⟩,
  ⟨2, (.both (.both (.fact "以非对话方式作出的意思表示") (.neg (.fact "采用数据电文"))) (.fact "已经到达相对人")), .valid, "意思表示生效"⟩,
  ⟨2, (.both (.both (.both (.fact "以非对话方式作出的采用数据电文形式的意思表示") (.fact "相对人指定特定系统接收数据电文")) (.fact "数据电文进入指定系统")) (.neg (.fact "当事人对采用数据电文形式的意思表示的生效时间另有约定"))), .valid, "意思表示生效"⟩,
  ⟨2, (.both (.both (.both (.fact "以非对话方式作出的采用数据电文形式的意思表示") (.fact "未指定特定系统")) (.fact "相对人知道或应当知道电文进入其系统")) (.neg (.fact "当事人对采用数据电文形式的意思表示的生效时间另有约定"))), .valid, "意思表示生效"⟩,
  ⟨2, (.both (.fact "以非对话方式作出的采用数据电文形式的意思表示") (.fact "当事人对采用数据电文形式的意思表示的生效时间另有约定")), .priority, "按照其约定"⟩
]

-- 第一百三十八条 · rules/books12.rules:278
def art138 : Array Rule := #[
  ⟨1, (.both (.both (.fact "无相对人的意思表示") (.fact "表示完成")) (.neg (.fact "法律另有规定"))), .valid, "意思表示生效"⟩,
  ⟨1, (.both (.fact "无相对人的意思表示") (.fact "法律另有规定")), .priority, "依照其规定"⟩
]

-- 第一百三十九条 · rules/books12.rules:280
def art139 : Array Rule := #[
  ⟨1, (.both (.fact "以公告方式作出的意思表示") (.fact "公告已发布")), .valid, "意思表示生效"⟩
]

-- 第一百四十条 · rules/books12.rules:281
def art140 : Array Rule := #[
  ⟨1, (.fact "作出意思表示"), .power, "行为人可以明示或者默示作出意思表示"⟩,
  ⟨2, (.both (.fact "沉默") (.either (.either (.fact "法律规定沉默有表示效力") (.fact "约定沉默有表示效力")) (.fact "符合当事人间交易习惯"))), .status, "可视为意思表示"⟩
]

-- 第一百四十一条 · rules/books12.rules:283
def art141 : Array Rule := #[
  ⟨1, (.either (.fact "撤回通知先于原表示到达") (.fact "撤回通知与原表示同时到达")), .power, "可以撤回意思表示"⟩
]

-- 第一百四十二条 · rules/books12.rules:284
def art142 : Array Rule := #[
  ⟨1, (.fact "有相对人的意思表示的解释"), .duty, "应当按照所使用的词句，结合相关条款、行为的性质和目的、习惯以及诚信原则，确定意思表示的含义"⟩,
  ⟨2, (.fact "无相对人的意思表示的解释"), .duty, "不能完全拘泥于所使用的词句，而应当结合相关条款、行为的性质和目的、习惯以及诚信原则，确定行为人的真实意思"⟩
]

-- 第一百四十三条 · rules/books12.rules:286
def art143 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "行为人具有相应的民事行为能力") (.fact "意思表示真实")) (.fact "未违反法律行政法规强制性规定")) (.fact "不违背公序良俗")), .valid, "满足民事法律行为一般有效要件"⟩
]

-- 第一百四十四条 · rules/books12.rules:287
def art144 : Array Rule := #[
  ⟨1, (.fact "无民事行为能力人亲自实施民事法律行为"), .invalid, "民事法律行为无效"⟩
]

-- 第一百四十五条 · rules/books12.rules:288
def art145 : Array Rule := #[
  ⟨1, (.both (.fact "限制民事行为能力人") (.either (.either (.either (.fact "纯获利益") (.fact "与年龄智力精神健康状况相适应")) (.fact "法定代理人同意")) (.fact "法定代理人追认"))), .valid, "从行为能力要件看该行为有效"⟩,
  ⟨2, (.fact "限制民事行为能力人实施待追认行为"), .power, "相对人可以催告法定代理人自收到通知之日起三十日内予以追认"⟩,
  ⟨2, (.both (.fact "法定代理人收到催告满三十日") (.fact "法定代理人未作表示")), .status, "视为拒绝追认"⟩,
  ⟨2, (.both (.both (.fact "待追认行为") (.fact "尚未追认")) (.fact "相对人善意")), .right, "善意相对人有撤销的权利，撤销应当以通知的方式作出"⟩
]

-- 第一百四十六条 · rules/books12.rules:292
def art146 : Array Rule := #[
  ⟨1, (.fact "行为人与相对人以虚假意思表示实施民事法律行为"), .invalid, "外观行为无效"⟩,
  ⟨2, (.fact "虚假意思表示隐藏另一民事法律行为"), .procedure, "另依有关法律判断隐藏行为效力"⟩
]

-- 第一百四十七条 · rules/books12.rules:294
def art147 : Array Rule := #[
  ⟨1, (.fact "基于重大误解实施的民事法律行为"), .right, "行为人有权请求人民法院或者仲裁机构予以撤销"⟩
]

-- 第一百四十八条 · rules/books12.rules:295
def art148 : Array Rule := #[
  ⟨1, (.both (.fact "一方以欺诈手段") (.fact "使对方在违背真实意思的情况下实施的民事法律行为")), .right, "受欺诈方有权请求人民法院或者仲裁机构予以撤销"⟩
]

-- 第一百四十九条 · rules/books12.rules:296
def art149 : Array Rule := #[
  ⟨1, (.both (.both (.fact "第三人实施欺诈行为") (.fact "使一方在违背真实意思的情况下实施的民事法律行为")) (.fact "对方知道或者应当知道该欺诈行为")), .right, "受欺诈方有权请求人民法院或者仲裁机构予以撤销"⟩
]

-- 第一百五十条 · rules/books12.rules:297
def art150 : Array Rule := #[
  ⟨1, (.both (.fact "一方或者第三人以胁迫手段") (.fact "使对方在违背真实意思的情况下实施的民事法律行为")), .right, "受胁迫方有权请求人民法院或者仲裁机构予以撤销"⟩
]

def block101 : Array (Array Rule) := #[art101, art102, art103, art104, art105, art106, art107, art108, art109, art110, art111, art112, art113, art114, art115, art116, art117, art118, art119, art120, art121, art122, art123, art124, art125, art126, art127, art128, art129, art130, art131, art132, art133, art134, art135, art136, art137, art138, art139, art140, art141, art142, art143, art144, art145, art146, art147, art148, art149, art150]

end CivilCode.Codex
