import CivilCode.Norm

namespace CivilCode.Codex
open CivilCode.Norm

-- 第一千一百五十一条 · rules/personality_family_succession.rules:319
def art1151 : Array Rule := #[
  ⟨1, (.fact "存有遗产"), .duty, "妥善保管遗产"⟩,
  ⟨1, .always, .forbid, "任何组织个人侵吞或争抢遗产"⟩
]

-- 第一千一百五十二条 · rules/personality_family_succession.rules:321
def art1152 : Array Rule := #[
  ⟨1, (.both (.both (.fact "继承开始后遗产分割前继承人死亡") (.fact "该继承人未放弃继承")) (.neg (.fact "遗嘱另有安排"))), .status, "应继份额转给该继承人的继承人"⟩
]

-- 第一千一百五十三条 · rules/personality_family_succession.rules:322
def art1153 : Array Rule := #[
  ⟨1, (.both (.fact "遗产分割涉及夫妻共同所有财产") (.neg (.fact "有财产份额约定"))), .priority, "先分一半归生存配偶，其余为被继承人遗产"⟩,
  ⟨2, (.fact "遗产在家庭共有财产中"), .priority, "先分出他人财产"⟩
]

-- 第一千一百五十四条 · rules/personality_family_succession.rules:324
def art1154 : Array Rule := #[
  ⟨1, (.either (.either (.either (.either (.fact "遗嘱继承人或受遗赠人放弃") (.fact "遗嘱继承人或受遗赠人丧失权利")) (.fact "遗嘱指定接受者先于遗嘱人死亡或终止")) (.fact "遗嘱无效部分涉及财产")) (.fact "遗嘱未处分财产")), .procedure, "有关部分依照法定继承办理"⟩
]

-- 第一千一百五十五条 · rules/personality_family_succession.rules:325
def art1155 : Array Rule := #[
  ⟨1, (.fact "遗产分割有胎儿"), .duty, "保留胎儿继承份额"⟩,
  ⟨1, (.both (.fact "已保留胎儿继承份额") (.fact "胎儿娩出时为死体")), .procedure, "保留份额按法定继承办理"⟩
]

-- 第一千一百五十六条 · rules/personality_family_succession.rules:327
def art1156 : Array Rule := #[
  ⟨1, (.fact "分割遗产"), .principle, "有利于生产生活需要，不损害遗产效用"⟩,
  ⟨2, (.fact "遗产不宜分割"), .right, "可折价、适当补偿或共有等"⟩
]

-- 第一千一百五十七条 · rules/personality_family_succession.rules:329
def art1157 : Array Rule := #[
  ⟨1, (.both (.fact "一方死亡") (.fact "生存配偶再婚")), .right, "可处分所继承财产，任何组织或个人不得干涉"⟩
]

-- 第一千一百五十八条 · rules/personality_family_succession.rules:330
def art1158 : Array Rule := #[
  ⟨1, (.fact "自然人与继承人以外的组织或个人"), .right, "可以签订遗赠扶养协议"⟩,
  ⟨1, (.fact "已订立遗赠扶养协议"), .status, "依协议负生养死葬义务并享受遗赠权"⟩
]

-- 第一千一百五十九条 · rules/personality_family_succession.rules:332
def art1159 : Array Rule := #[
  ⟨1, (.fact "分割遗产"), .duty, "清偿死者依法应缴税款及债务"⟩,
  ⟨1, (.both (.both (.fact "分割遗产") (.fact "继承人缺乏劳动能力")) (.fact "继承人没有生活来源")), .duty, "为其保留必要遗产"⟩
]

-- 第一千一百六十条 · rules/personality_family_succession.rules:334
def art1160 : Array Rule := #[
  ⟨1, (.both (.both (.fact "无人继承") (.fact "无人受遗赠")) (.neg (.fact "死者生前是集体所有制组织成员"))), .status, "遗产归国家所有并用于公益事业"⟩,
  ⟨1, (.both (.both (.fact "无人继承") (.fact "无人受遗赠")) (.fact "死者生前是集体所有制组织成员")), .status, "遗产归所在集体所有制组织"⟩
]

-- 第一千一百六十一条 · rules/personality_family_succession.rules:336
def art1161 : Array Rule := #[
  ⟨1, (.fact "继承人取得遗产"), .liability, "以所得遗产实际价值为限清偿死者依法应缴的税款和债务"⟩,
  ⟨1, (.fact "继承人自愿偿还超过所得遗产价值部分"), .exception, "可以自愿超额偿还"⟩,
  ⟨2, (.fact "继承人放弃继承"), .exception, "对死者依法应缴的税款和债务可以不负清偿责任"⟩
]

-- 第一千一百六十二条 · rules/personality_family_succession.rules:339
def art1162 : Array Rule := #[
  ⟨1, (.fact "执行遗赠"), .forbid, "妨碍清偿遗赠人依法应缴的税款和债务"⟩
]

-- 第一千一百六十三条 · rules/personality_family_succession.rules:340
def art1163 : Array Rule := #[
  ⟨1, (.fact "同时存在法定继承与遗嘱继承或遗赠"), .priority, "法定继承人先清偿死者依法应缴税款债务"⟩,
  ⟨1, (.both (.fact "同时存在法定继承与遗嘱继承或遗赠") (.fact "税款债务超过法定继承遗产实际价值")), .liability, "超出部分由遗嘱继承人和受遗赠人按比例以所得遗产清偿"⟩
]

-- 第一千一百六十四条 · rules/personality_family_succession.rules:342
def art1164 : Array Rule := #[
  ⟨1, (.fact "因侵害民事权益产生民事关系"), .definition, "属于侵权责任编调整范围"⟩
]

-- 第一千一百六十五条 · rules/contracts_b_tort.rules:469
def art1165 : Array Rule := #[
  ⟨1, (.both (.fact "行为人有过错") (.fact "行为侵害他人民事权益并造成损害")), .liability, "行为人承担侵权责任"⟩,
  ⟨2, (.both (.both (.fact "侵害民事权益造成损害") (.fact "法律推定行为人有过错")) (.neg (.fact "行为人证明没有过错"))), .liability, "行为人承担侵权责任"⟩
]

-- 第一千一百六十六条 · rules/contracts_b_tort.rules:471
def art1166 : Array Rule := #[
  ⟨1, (.both (.fact "行为造成他人民事权益损害") (.fact "法律规定不以过错为责任要件")), .liability, "依无过错责任特别规定承担侵权责任"⟩
]

-- 第一千一百六十七条 · rules/contracts_b_tort.rules:472
def art1167 : Array Rule := #[
  ⟨1, (.fact "侵权行为危及他人人身或财产安全"), .right, "被侵权人可请求停止侵害、排除妨碍、消除危险等"⟩
]

-- 第一千一百六十八条 · rules/contracts_b_tort.rules:473
def art1168 : Array Rule := #[
  ⟨1, (.both (.compare "共同实施侵权人数" .ge 2) (.fact "共同侵权造成他人损害")), .liability, "共同侵权人承担连带责任"⟩
]

-- 第一千一百六十九条 · rules/contracts_b_tort.rules:474
def art1169 : Array Rule := #[
  ⟨1, (.both (.fact "教唆或帮助他人实施侵权") (.neg (.either (.fact "被教唆帮助者无民事行为能力") (.fact "被教唆帮助者为限制民事行为能力人")))), .liability, "教唆帮助者与行为人承担连带责任"⟩,
  ⟨2, (.both (.fact "教唆或帮助他人实施侵权") (.either (.fact "被教唆帮助者无民事行为能力") (.fact "被教唆帮助者为限制民事行为能力人"))), .liability, "教唆帮助者承担侵权责任"⟩,
  ⟨2, (.both (.both (.fact "教唆或帮助他人实施侵权") (.either (.fact "被教唆帮助者无民事行为能力") (.fact "被教唆帮助者为限制民事行为能力人"))) (.fact "监护人未尽监护职责")), .liability, "监护人承担相应责任"⟩
]

-- 第一千一百七十条 · rules/contracts_b_tort.rules:477
def art1170 : Array Rule := #[
  ⟨1, (.both (.both (.compare "危险行为人数" .ge 2) (.fact "其中一人或数人行为造成损害")) (.fact "能确定具体侵权人")), .liability, "由具体侵权人承担责任"⟩,
  ⟨1, (.both (.both (.compare "危险行为人数" .ge 2) (.fact "其中一人或数人行为造成损害")) (.neg (.fact "能确定具体侵权人"))), .liability, "危险行为人连带负责"⟩
]

-- 第一千一百七十一条 · rules/contracts_b_tort.rules:479
def art1171 : Array Rule := #[
  ⟨1, (.both (.both (.compare "分别侵权人数" .ge 2) (.fact "造成同一损害")) (.fact "每个人行为足以造成全部损害")), .liability, "行为人连带负责"⟩
]

-- 第一千一百七十二条 · rules/contracts_b_tort.rules:480
def art1172 : Array Rule := #[
  ⟨1, (.both (.both (.both (.compare "分别侵权人数" .ge 2) (.fact "造成同一损害")) (.neg (.fact "每个人行为足以造成全部损害"))) (.fact "能确定责任大小")), .liability, "各自承担相应责任"⟩,
  ⟨1, (.both (.both (.both (.compare "分别侵权人数" .ge 2) (.fact "造成同一损害")) (.neg (.fact "每个人行为足以造成全部损害"))) (.neg (.fact "能确定责任大小"))), .liability, "平均承担责任"⟩
]

-- 第一千一百七十三条 · rules/contracts_b_tort.rules:482
def art1173 : Array Rule := #[
  ⟨1, (.fact "受害人对同一损害的发生或扩大有过错"), .power, "可以减轻侵权人的责任"⟩
]

-- 第一千一百七十四条 · rules/contracts_b_tort.rules:483
def art1174 : Array Rule := #[
  ⟨1, (.fact "损害由受害人故意造成"), .exception, "行为人不承担责任"⟩
]

-- 第一千一百七十五条 · rules/contracts_b_tort.rules:484
def art1175 : Array Rule := #[
  ⟨1, (.fact "第三人造成损害"), .liability, "第三人承担侵权责任"⟩
]

-- 第一千一百七十六条 · rules/contracts_b_tort.rules:485
def art1176 : Array Rule := #[
  ⟨1, (.both (.both (.fact "自愿参加有一定风险文体活动") (.fact "受其他参加者行为损害")) (.neg (.fact "该参加者故意或重大过失"))), .forbid, "向该参加者请求侵权责任"⟩,
  ⟨2, (.fact "文体活动组织者责任争议"), .procedure, "适用第1198至1201条"⟩
]

-- 第一千一百七十七条 · rules/contracts_b_tort.rules:487
def art1177 : Array Rule := #[
  ⟨1, (.both (.both (.both (.fact "合法权益受侵害") (.fact "情况紧迫")) (.fact "不能及时获国家机关保护")) (.fact "不立即行动会有难以弥补的损害")), .right, "可在必要范围内采取扣留侵权人财物等合理措施，并须立即请求国家机关处理"⟩,
  ⟨2, (.fact "受害人自助措施不当而致他人损害"), .liability, "受害人承担侵权责任"⟩
]

-- 第一千一百七十八条 · rules/contracts_b_tort.rules:489
def art1178 : Array Rule := #[
  ⟨1, (.fact "民法典或其他法律另定免责减责情形"), .priority, "依该免责或减责规定"⟩
]

-- 第一千一百七十九条 · rules/contracts_b_tort.rules:490
def art1179 : Array Rule := #[
  ⟨1, (.fact "侵害他人导致人身损害"), .liability, "赔偿治疗康复合理费用如医疗护理交通营养住院伙食补助，以及误工减少的收入"⟩,
  ⟨1, (.fact "侵害他人导致残疾"), .liability, "另赔辅助器具费及残疾赔偿金"⟩,
  ⟨1, (.fact "侵害他人导致死亡"), .liability, "另赔丧葬费及死亡赔偿金"⟩
]

-- 第一千一百八十条 · rules/contracts_b_tort.rules:493
def art1180 : Array Rule := #[
  ⟨1, (.fact "同一侵权行为致多人死亡"), .power, "可按相同数额确定死亡赔偿金"⟩
]

-- 第一千一百八十一条 · rules/contracts_b_tort.rules:494
def art1181 : Array Rule := #[
  ⟨1, (.both (.fact "被侵权人死亡") (.fact "请求人为近亲属")), .right, "可请求侵权人承担责任"⟩,
  ⟨1, (.both (.fact "受侵害组织分立或合并") (.fact "请求组织承继权利")), .right, "承继组织可请求侵权人承担责任"⟩,
  ⟨2, (.both (.both (.fact "被侵权人死亡") (.fact "请求人支付了合理医疗丧葬等费用")) (.neg (.fact "侵权人已付该费用"))), .right, "费用支付者可请求侵权人赔偿该费用"⟩
]

-- 第一千一百八十二条 · rules/contracts_b_tort.rules:497
def art1182 : Array Rule := #[
  ⟨1, (.both (.fact "侵害人身权益造成财产损失") (.fact "损失或获益可确定")), .status, "依受害人的损失或侵权人的获益确定赔偿"⟩,
  ⟨1, (.both (.both (.both (.fact "侵害人身权益造成财产损失") (.fact "损失和获益均难确定")) (.fact "赔偿数额协商不成")) (.fact "已诉至法院")), .power, "法院依实际情况确定赔偿额"⟩
]

-- 第一千一百八十三条 · rules/contracts_b_tort.rules:499
def art1183 : Array Rule := #[
  ⟨1, (.both (.fact "侵害自然人人身权益") (.fact "造成严重精神损害")), .right, "受害人可请求精神损害赔偿"⟩,
  ⟨2, (.both (.both (.either (.fact "故意") (.fact "重大过失")) (.fact "侵害自然人具有人身意义的特定物")) (.fact "造成严重精神损害")), .right, "受害人可请求精神损害赔偿"⟩
]

-- 第一千一百八十四条 · rules/contracts_b_tort.rules:501
def art1184 : Array Rule := #[
  ⟨1, (.fact "侵害他人财产"), .status, "按损失发生时市价或其他合理方式计算损失"⟩
]

-- 第一千一百八十五条 · rules/contracts_b_tort.rules:502
def art1185 : Array Rule := #[
  ⟨1, (.both (.fact "故意侵害他人知识产权") (.fact "情节严重")), .right, "可请求相应的惩罚性赔偿"⟩
]

-- 第一千一百八十六条 · rules/contracts_b_tort.rules:503
def art1186 : Array Rule := #[
  ⟨1, (.both (.both (.fact "损害发生") (.fact "受害人与行为人均无过错")) (.fact "法律规定双方分担")), .status, "双方法定分担损失"⟩
]

-- 第一千一百八十七条 · rules/contracts_b_tort.rules:504
def art1187 : Array Rule := #[
  ⟨1, (.fact "损害发生"), .right, "当事人可协商赔偿费支付方式"⟩,
  ⟨1, (.both (.fact "支付方式协商不一致") (.neg (.fact "一次性支付确有困难"))), .duty, "一次性赔付"⟩,
  ⟨1, (.both (.fact "支付方式协商不一致") (.fact "一次性支付确有困难")), .right, "可分期支付，被侵权人可请求相应担保"⟩
]

-- 第一千一百八十八条 · rules/contracts_b_tort.rules:507
def art1188 : Array Rule := #[
  ⟨1, (.fact "无或限制民事行为能力人致他人损害"), .liability, "监护人承担侵权责任"⟩,
  ⟨1, (.both (.fact "无或限制民事行为能力人致他人损害") (.fact "监护人尽到监护职责")), .power, "可以减轻监护人侵权责任"⟩,
  ⟨2, (.both (.fact "无或限制民事行为能力人致他人损害") (.fact "本人有财产")), .priority, "先由本人财产赔付，不足部分由监护人赔偿"⟩
]

-- 第一千一百八十九条 · rules/contracts_b_tort.rules:510
def art1189 : Array Rule := #[
  ⟨1, (.both (.fact "无或限制民事行为能力人致他人损害") (.fact "监护职责已委托他人")), .liability, "监护人仍承担侵权责任"⟩,
  ⟨1, (.both (.both (.fact "无或限制民事行为能力人致他人损害") (.fact "监护职责已委托他人")) (.fact "受托人有过错")), .liability, "受托人承担相应责任"⟩
]

-- 第一千一百九十条 · rules/contracts_b_tort.rules:512
def art1190 : Array Rule := #[
  ⟨1, (.both (.both (.fact "有完全民事行为能力") (.fact "暂时失去意识或控制致害")) (.fact "行为人有过错")), .liability, "行为人承担侵权责任"⟩,
  ⟨1, (.both (.both (.both (.fact "有完全民事行为能力") (.fact "暂时失去意识或控制致害")) (.fact "行为人无过错")) (.neg (.fact "因醉酒或滥用麻醉药品精神药品导致"))), .liability, "依行为人经济状况适当补偿"⟩,
  ⟨2, (.both (.both (.fact "有完全民事行为能力") (.fact "暂时失去意识或控制致害")) (.fact "因醉酒或滥用麻醉药品精神药品导致")), .liability, "行为人承担侵权责任"⟩
]

-- 第一千一百九十一条 · rules/contracts_b_tort.rules:515
def art1191 : Array Rule := #[
  ⟨1, (.both (.fact "工作人员执行工作任务致害") (.neg (.fact "属于劳务派遣"))), .liability, "用人单位承担侵权责任"⟩,
  ⟨1, (.both (.fact "用人单位已承担侵权责任") (.fact "工作人员故意或重大过失")), .right, "用人单位可向该工作人员追偿"⟩,
  ⟨2, (.fact "派遣期间工作人员执行工作任务致害"), .liability, "用工单位承担侵权责任"⟩,
  ⟨2, (.both (.fact "派遣期间工作人员执行工作任务致害") (.fact "派遣单位有过错")), .liability, "派遣单位承担相应责任"⟩
]

-- 第一千一百九十二条 · rules/contracts_b_tort.rules:519
def art1192 : Array Rule := #[
  ⟨1, (.both (.fact "个人之间劳务关系") (.fact "提供劳务方因劳务致他人损害")), .liability, "接受劳务方承担侵权责任"⟩,
  ⟨1, (.both (.both (.fact "个人之间劳务关系") (.fact "接受劳务方已承担侵权责任")) (.fact "提供劳务方故意或重大过失")), .right, "接受劳务方可追偿"⟩,
  ⟨1, (.both (.fact "个人之间劳务关系") (.fact "提供劳务方因劳务自身受损")), .liability, "按双方各自过错承担相应责任"⟩,
  ⟨2, (.both (.fact "个人之间劳务关系") (.fact "提供劳务期间第三人致劳务提供者受损")), .right, "可向第三人请求侵权责任或向接受劳务方请求补偿"⟩,
  ⟨2, (.both (.fact "个人之间劳务关系") (.fact "接受劳务方已补偿第三人造成的损害")), .right, "可向第三人追偿"⟩
]

-- 第一千一百九十三条 · rules/contracts_b_tort.rules:524
def art1193 : Array Rule := #[
  ⟨1, (.both (.fact "承揽工作中致第三人或承揽人自身受损") (.neg (.fact "定作人对定作指示或选任有过错"))), .exception, "定作人免担侵权责任"⟩,
  ⟨1, (.both (.fact "承揽工作中致第三人或承揽人自身受损") (.fact "定作人对定作指示或选任有过错")), .liability, "定作人承担相应责任"⟩
]

-- 第一千一百九十四条 · rules/contracts_b_tort.rules:526
def art1194 : Array Rule := #[
  ⟨1, (.both (.fact "网络用户或服务提供者利用网络侵害民事权益") (.neg (.fact "法律另有规定"))), .liability, "承担侵权责任"⟩
]

-- 第一千一百九十五条 · rules/contracts_b_tort.rules:527
def art1195 : Array Rule := #[
  ⟨1, (.fact "网络用户利用网络服务侵权"), .right, "权利人可通知服务提供者删除屏蔽断链等，须提供初步证据及真实身份"⟩,
  ⟨2, (.fact "网络服务提供者收到侵权通知"), .duty, "及时转送相关用户，并据初步证据和服务类型采取必要措施"⟩,
  ⟨2, (.both (.fact "服务提供者收到侵权通知后未及时采取必要措施") (.fact "损害扩大")), .liability, "就扩大部分与用户连带负责"⟩,
  ⟨3, (.both (.fact "错误通知造成网络用户或服务者损害") (.neg (.fact "法律另有规定"))), .liability, "发出通知的权利人承担侵权责任"⟩
]

-- 第一千一百九十六条 · rules/contracts_b_tort.rules:531
def art1196 : Array Rule := #[
  ⟨1, (.fact "网络用户接到转来的侵权通知"), .right, "可提交不侵权声明，须有初步证据及真实身份信息"⟩,
  ⟨2, (.fact "网络服务提供者收到不侵权声明"), .duty, "转送权利人并告知其可投诉或起诉"⟩,
  ⟨2, (.both (.fact "声明送达权利人后合理期限届满") (.fact "未接到已投诉或起诉的通知")), .duty, "服务提供者及时终止已采取的措施"⟩
]

-- 第一千一百九十七条 · rules/contracts_b_tort.rules:534
def art1197 : Array Rule := #[
  ⟨1, (.both (.fact "服务提供者知道或应知用户利用其网络服务侵权") (.fact "未采取必要措施")), .liability, "服务提供者与用户承担连带责任"⟩
]

-- 第一千一百九十八条 · rules/contracts_b_tort.rules:535
def art1198 : Array Rule := #[
  ⟨1, (.both (.fact "经营或公共场所经营管理者或群众性活动组织者未尽安保义务而致害") (.neg (.fact "损害由第三人行为造成"))), .liability, "经营者、管理者或组织者承担侵权责任"⟩,
  ⟨2, (.both (.fact "损害由第三人行为造成") (.fact "属于场所或群众性活动安全保障责任情形")), .liability, "第三人承担侵权责任"⟩,
  ⟨2, (.both (.fact "损害由第三人行为造成") (.fact "经营管理者或组织者未尽安全保障义务")), .liability, "经营者管理者或组织者负相应补充责任"⟩,
  ⟨2, (.fact "安保义务人已承担第三人致害的补充责任"), .right, "可向第三人追偿"⟩
]

-- 第一千一百九十九条 · rules/contracts_b_tort.rules:539
def art1199 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "无民事行为能力") (.fact "教育机构学习生活期间")) (.fact "受到人身损害")) (.neg (.fact "机构证明尽教育管理职责"))) (.neg (.fact "外部第三人致人身损害"))), .liability, "教育机构承担侵权责任"⟩,
  ⟨1, (.both (.both (.both (.fact "无民事行为能力") (.fact "教育机构学习生活期间")) (.fact "受到人身损害")) (.fact "机构证明尽教育管理职责")), .exception, "教育机构免担侵权责任"⟩
]

-- 第一千二百条 · rules/contracts_b_tort.rules:541
def art1200 : Array Rule := #[
  ⟨1, (.both (.both (.both (.both (.fact "限制民事行为能力") (.fact "教育机构学习生活期间")) (.fact "受到人身损害")) (.fact "机构未尽教育管理职责")) (.neg (.fact "外部第三人致人身损害"))), .liability, "教育机构承担侵权责任"⟩
]

def block1151 : Array (Array Rule) := #[art1151, art1152, art1153, art1154, art1155, art1156, art1157, art1158, art1159, art1160, art1161, art1162, art1163, art1164, art1165, art1166, art1167, art1168, art1169, art1170, art1171, art1172, art1173, art1174, art1175, art1176, art1177, art1178, art1179, art1180, art1181, art1182, art1183, art1184, art1185, art1186, art1187, art1188, art1189, art1190, art1191, art1192, art1193, art1194, art1195, art1196, art1197, art1198, art1199, art1200]

end CivilCode.Codex
