import { renderChain } from "./chain.mjs";
import {
  compare,
  neither,
  conditionText,
  factName,
  possibleMask,
} from "./logic.mjs";

const $ = (id) => document.getElementById(id);
const make = (tag, txt, cls) => {
  const element = document.createElement(tag);
  if (txt != null) element.textContent = txt;
  if (cls) element.className = cls;
  return element;
};
function anchor(url, label) {
  const link = make("a", label);
  link.href = url;
  return link;
}
const sides = ["a", "b"],
  lawColors = {
    civil: "#5c92c6",
    pit: "#9378bd",
    vat: "#278d82",
    cit: "#b78742",
  };
let book,
  articles,
  nodes,
  index = null,
  contextCases = [],
  links = [],
  current = [],
  picked = [],
  pairs = [],
  currentEdges = [],
  missingIndex = "";
function name(id) {
  const n = nodes.get(id);
  return book.lawNames[n.law] + "第" + n.number + "条";
}
function message(text, error = false) {
  $("status").textContent = text;
  $("status").classList.toggle("alert", error);
}
function limits(law) {
  return Array.from(articles.values()).filter((a) => a.law === law).length;
}
function populate(side, id) {
  const [law, num] = id.split(":");
  $("law-" + side).value = law;
  const field = $("num-" + side);
  field.max = limits(law);
  field.value = num || "";
}
function formIDs() {
  return sides.map(
    (side) => $("law-" + side).value + ":" + Number($("num-" + side).value),
  );
}
function showCards() {
  sides.forEach((side, i) => {
    const id = current[i],
      n = nodes.get(id),
      a = articles.get(id),
      box = $("card-" + side);
    box.replaceChildren();
    box.style.setProperty("--lawcolor", lawColors[n.law]);
    const meta = make("div", null, "meta");
    meta.append(
      make("span", side.toUpperCase(), "letter" + (i ? " alt" : "")),
      make("b", name(id)),
      make("span", "· " + a.rules.length + " 条规则"),
    );
    const heading = make("h2", n.title),
      det = make("details"),
      src = make("div", null, "sources");
    det.append(make("summary", "阅读条文原文"), make("p", n.text, "bodytext"));
    src.append(
      anchor("../#node/" + id, "图谱定位"),
      anchor(
        n.law === "civil"
          ? "../civil/#atlas/" + n.number
          : "../tax/#law/" + n.law + "/" + n.number,
        "逐条运行",
      ),
      anchor(book.sources[n.law], "官方法源"),
    );
    box.append(meta, heading, det, src);
  });
}
const modeNames = {
  input: "事实衔接",
  exception: "例外条件",
  sequence: "适用顺序",
  scope: "范围对照",
};
function showEvidence(edges) {
  const box = $("evidence");
  box.replaceChildren();
  if (!edges.length) {
    const txt =
      current[0] === current[1]
        ? "本次为同条对照，可以继续检查条内不同规则的适用条件。"
        : "这两条之间尚无收录的直接引文、主题连线或经整理的适用说明。下方可检查双方的规则条件。";
    box.append(make("p", txt, "sub"));
    return;
  }
  for (const e of edges) {
    const entry = make("article", null, "edge " + e.type),
      h = make("h3");
    const category =
      e.type === "citation"
        ? "原文引用"
        : e.type === "topic"
          ? "共同主题"
          : "已整理的适用说明";
    h.append(
      make("span", category, "badge"),
      make("span", e.label || modeNames[e.mode] || "条文关联"),
    );
    entry.append(h);
    if (e.type === "citation")
      entry.append(make("p", name(e.source) + " 引用 " + name(e.target)));
    if (e.type === "bridge") {
      const line =
        name(e.source) +
        (e.sourceRule ? " · 规则 " + e.sourceRule : "") +
        " 至 " +
        name(e.target) +
        (e.targetRule ? " · 规则 " + e.targetRule : "");
      entry.append(
        make("p", line + (e.mode ? " · " + (modeNames[e.mode] || e.mode) : "")),
      );
    }
    if (e.reason) entry.append(make("p", e.reason));
    if (e.guard) entry.append(make("p", "适用前提　" + e.guard));
    if (e.quotes?.length) {
      const d = make("details");
      d.append(make("summary", "核对原文依据"));
      for (const q of e.quotes) {
        const quote = make("blockquote", q.quote);
        quote.append(make("span", q.location || name(q.node)));
        d.append(quote);
      }
      entry.append(d);
    }
    box.append(entry);
  }
}
function rowsFor(edges) {
  const [a, b] = current.map((id) => articles.get(id));
  const relevant = new Set(
    edges
      .filter((e) => e.sourceRule && e.targetRule)
      .map((e) =>
        e.source === current[0]
          ? e.sourceRule + "/" + e.targetRule
          : e.targetRule + "/" + e.sourceRule,
      ),
  );
  const result = [];
  a.rules.forEach((x, i) =>
    b.rules.forEach((y, j) => {
      const numA = i + 1,
        numB = j + 1,
        mask = index ? possibleMask(index, a.id, numA, b.id, numB) : null;
      const id = [a.id + "#" + numA, b.id + "#" + numB].sort().join("~");
      const self = a.id === b.id && i === j;
      const correlation =
        !!index && Object.hasOwn(index.correlations, id) && !self;
      const effect =
        x.outcome &&
        y.outcome &&
        x.outcome.axis === y.outcome.axis &&
        x.outcome.value !== y.outcome.value;
      const candidate = !!effect && mask !== null && !!(mask & 8);
      const guided = relevant.has(numA + "/" + numB);
      result.push({
        i,
        j,
        mask,
        self,
        correlation,
        effect,
        candidate,
        guided,
        score: self
          ? -2
          : 8 * Number(candidate) +
            4 * Number(guided) +
            2 * Number(correlation),
      });
    }),
  );
  return result;
}
function selectPair(i, j, save = true) {
  picked = [i, j];
  for (const [k, side] of sides.entries()) {
    const r = articles.get(current[k]).rules[picked[k]];
    $("pick-" + side).value = String(picked[k]);
    $("pre-" + side).textContent = conditionText(r.p);
    $("effect-" + side).textContent =
      (r.kind ? "【" + r.kind + "】" : "") + r.effect;
  }
  const destination =
    "#" + current.join("/") + "?r=" + (i + 1) + "&s=" + (j + 1);
  if (save && location.hash !== destination)
    history.replaceState(null, "", destination);
  const pair = pairs.find((p) => p.i === i && p.j === j);
  const priority = $("priority");
  if (priority) priority.value = i + "/" + j;
  renderVerdict(pair);
  const [a, b] = current.map((id) => articles.get(id));
  renderChain($("chain-lab"), {
    a,
    b,
    ra: a.rules[i],
    rb: b.rules[j],
    links: currentEdges,
  });
}
function showRules(edges, startRules) {
  for (const [k, side] of sides.entries()) {
    const box = $("rule-" + side);
    box.replaceChildren();
    box.className = "proofcard";
    const a = articles.get(current[k]),
      l = make("label", "法条 " + side.toUpperCase() + " 的规则", "rulelabel"),
      select = make("select");
    select.id = "pick-" + side;
    a.rules.forEach((r, i) =>
      select.add(new Option("规则 " + (i + 1) + " · " + r.kind, i)),
    );
    l.append(select);
    const p = make("p", null, "rulevalue"),
      e = make("p", null, "rulevalue");
    p.id = "pre-" + side;
    e.id = "effect-" + side;
    box.append(
      l,
      make("span", "适用条件", "rulekind"),
      p,
      make("span", "法律效果", "rulekind"),
      e,
    );
    select.onchange = () =>
      selectPair(Number($("pick-a").value), Number($("pick-b").value));
  }
  pairs = rowsFor(edges);
  const ranked = [...pairs].sort((a, b) => b.score - a.score);
  const n = pairs.filter((p) => p.correlation).length,
    candidates = pairs.filter((p) => p.candidate).length;
  const summary = $("rule-scope");
  summary.replaceChildren();
  const countA = articles.get(current[0]).rules.length,
    countB = articles.get(current[1]).rules.length;
  const txt = index
    ? "其中 " +
      n +
      " 组非自对照的条件限制了双方可取的真假组合，" +
      candidates +
      " 组同时满足且标注了同一效果维度的不同取值。"
    : missingIndex;
  summary.append(
    document.createTextNode(
      "共 " + countA + " × " + countB + " 组规则配对。" + txt,
    ),
  );
  const priorities = ranked.filter((p) => p.score > 0);
  if (priorities.length) {
    const label = make("label", "定位有依据的规则组合　", "prior");
    const jump = make("select");
    jump.id = "priority";
    jump.add(new Option("选择规则组合", ""));
    for (const p of priorities) {
      const suffix = p.candidate
        ? "效果待核"
        : p.guided
          ? "有适用说明"
          : "条件有关联";
      jump.add(
        new Option(
          "A" + (p.i + 1) + " / B" + (p.j + 1) + " · " + suffix,
          p.i + "/" + p.j,
        ),
      );
    }
    jump.onchange = () => {
      if (jump.value) {
        const [i, j] = jump.value.split("/").map(Number);
        selectPair(i, j);
      }
    };
    label.append(jump);
    summary.append(label);
  }
  const [i, j] = startRules;
  const selected =
    Number.isInteger(i) &&
    Number.isInteger(j) &&
    i >= 0 &&
    j >= 0 &&
    i < countA &&
    j < countB
      ? { i, j }
      : ranked[0];
  selectPair(selected.i, selected.j, false);
}
function statements(pair, r1, r2, checks) {
  if (pair.self)
    return [
      "同一条规则的自对照",
      "两侧选中了相同规则。可切换任一侧，检查它与另一条规则之间的关系。",
    ];
  const [both, left, right] = checks.map((x) => x.status);
  if (both === "unsat" && (left === "unsat" || right === "unsat"))
    return [
      "存在自身无法满足的前提",
      "其中至少一项规则的前提在已编码模型中没有成立场景，蕴含须另行解释。",
    ];
  if (both === "unsat")
    return ["两项前提互斥", "当前编码中没有让两组前提同时成立的赋值。"];
  if (both === "unknown")
    return ["共同适用条件待定", "查看下方三个组合的搜索结果。"];
  if (pair.candidate)
    return [
      "法律效果有待核对",
      "存在同时满足两项前提的模型赋值。双方对“" +
        r1.outcome.axis +
        "”标注了不同取值。请核对主体、时间、对象、效力顺位和例外。",
    ];
  if (r1.p[0] === "t" || r2.p[0] === "t")
    return [
      "含无条件规则",
      "无附加前提的规则在形式比较中始终成立。还需结合两条的法律效果解释。",
    ];
  if (left === "unsat" && right === "unsat")
    return [
      "两项前提等价",
      "在当前事实口径下，A 成立时 B 成立，B 成立时 A 也成立。",
    ];
  if (left === "unsat")
    return [
      "A 的前提蕴含 B 的前提",
      "存在 A、B 均成立的赋值。所有使 A 成立的模型赋值都使 B 成立。",
    ];
  if (right === "unsat")
    return [
      "B 的前提蕴含 A 的前提",
      "存在 A、B 均成立的赋值。所有使 B 成立的模型赋值都使 A 成立。",
    ];
  if (left === "sat" && right === "sat")
    return [
      "前提可同时成立，双向蕴含均有反例",
      "下方可查看共同满足和单侧满足的赋值。这一结论仅比较已编码的事实条件，法律关系仍需结合原文和效果判断。",
    ];
  return [
    "前提可同时成立，部分方向待定",
    "已找到共同满足的场景。其余组合的检索情况见下方。",
  ];
}
function renderVerdict(pair) {
  const [r1, r2] = current.map((id, k) => articles.get(id).rules[picked[k]]);
  const results = compare(r1.p, r2.p);
  results.neither = neither(r1.p, r2.p);
  const data = [
    ["both", "A、B 均成立", 8],
    ["leftOnly", "仅 A 成立", 4],
    ["rightOnly", "仅 B 成立", 2],
    ["neither", "A、B 均不成立", 1],
  ];
  const checks = data.map(([key, label, bit]) => {
    const runtime = results[key],
      status =
        pair.mask === null ? runtime.status : pair.mask & bit ? "sat" : "unsat";
    if (runtime.status !== "unknown" && status !== runtime.status)
      return { label, status: "unknown", mismatch: true };
    return { label, status, witness: runtime.witness };
  });
  const box = $("verdict");
  box.replaceChildren();
  const [headline, comment] = statements(pair, r1, r2, checks),
    banner = make("div", null, "verdict");
  banner.append(make("strong", headline), make("p", comment));
  box.append(banner);
  if (pair.effect) {
    const a = r1.outcome,
      b = r2.outcome;
    const explain =
      "A 为“" +
      a.value +
      "”，B 为“" +
      b.value +
      "”。" +
      [a.context, b.context].filter(Boolean).join("；");
    banner.append(make("p", explain));
  }
  const ids = current.map((id, i) => id + "#" + (picked[i] + 1));
  const ctx = contextCases.find(x =>
    (x.a === ids[0] && x.b === ids[1]) || (x.a === ids[1] && x.b === ids[0]));
  if (ctx) {
    const scoped = compare(["and",ctx.guard,r1.p],["and",ctx.guard,r2.p]);
    const note = make("div", null, "verdict");
    note.append(make("strong",scoped.both.status === "unsat"
      ? "加入同案约束后，两种效果不能同时触发" : "同案约束下仍需核对适用条件"),
      make("p",ctx.context + " " + ctx.reason));
    const refs = make("div",null,"sources");
    for (const ref of ctx.sources) refs.append(anchor(ref.url,ref.title));
    note.append(refs); box.append(note,make("h3","逐条原始条件的四种组合"));
  }
  const grid = make("div", null, "checks");
  for (const c of checks) {
    const el = make("div", null, "check");
    el.append(make("h4", c.label));
    el.append(
      make(
        "b",
        c.status === "sat"
          ? "可满足"
          : c.status === "unsat"
            ? "无此组合"
            : "待定",
      ),
    );
    if (c.witness) {
      const d = make("details"),
        ul = make("ul");
      d.append(make("summary", "查看示例赋值"));
      for (const [key, v] of Object.entries(c.witness.bools))
        appendWitness(ul, key, v ? "是" : "否");
      for (const [key, v] of Object.entries(c.witness.numbers))
        appendWitness(ul, key, String(v));
      if (!ul.children.length) ul.append(make("li", "无需额外事实"));
      d.append(ul);
      el.append(d);
    } else if (c.status === "sat")
      el.append(make("p", "索引已核对；本次搜索未返回示例。", "sub"));
    if (c.mismatch)
      el.append(make("p", "索引和本地搜索结果不一致，请用 Lean 复核。", "sub"));
    grid.append(el);
  }
  box.append(grid);
  $("cmd").textContent =
    "relations/run.sh web/dist/relations.json " +
    current[0] +
    " " +
    (picked[0] + 1) +
    " " +
    current[1] +
    " " +
    (picked[1] + 1);
}
function appendWitness(ul, key, text) {
  const split = key.indexOf("|");
  const label = (split < 0 ? "" : key.slice(0, split) + " · ") + factName(key);
  ul.append(make("li", label + " = " + text));
}
function navigate() {
  const raw = location.hash.slice(1),
    [path, query] = raw.split("?");
  const [first, second, ...extra] = (path || "civil:626/civil:510").split("/");
  if (
    extra.length ||
    !articles.has(first) ||
    (second !== undefined && !articles.has(second))
  ) {
    $("results").hidden = true;
    message("地址中的法条没有收录，请重新选择法律和条号。", true);
    return;
  }
  if (!second) {
    populate("a", first);
    populate("b", nodes.get(first).law + ":");
    $("results").hidden = true;
    message("已选 " + name(first) + "，请指定第二条法条再检查。");
    return;
  }
  current = [first, second];
  sides.forEach((side, i) => populate(side, current[i]));
  const search = new URLSearchParams(query);
  const start = [Number(search.get("r")) - 1, Number(search.get("s")) - 1];
  const edges = links.filter(
    (x) =>
      (x.source === first && x.target === second) ||
      (x.source === second && x.target === first),
  );
  $("results").hidden = false;
  message("当前对照　" + name(first) + " / " + name(second));
  currentEdges = edges;
  showCards();
  showEvidence(edges);
  showRules(edges, start);
}
async function json(url) {
  const response = await fetch(url);
  if (!response.ok) throw new Error("数据请求失败 " + response.status);
  return response.json();
}
async function readCorpus() {
  const response = await fetch("../relations.json");
  if (!response.ok) throw new Error("规则数据不可用");
  const bytes = await response.arrayBuffer();
  const digest = globalThis.crypto?.subtle
    ? Array.from(
        new Uint8Array(await crypto.subtle.digest("SHA-256", bytes)),
        (v) => v.toString(16).padStart(2, "0"),
      ).join("")
    : null;
  return { data: JSON.parse(new TextDecoder().decode(bytes)), digest };
}
async function init() {
  try {
    const [atlas, bundle, idx, context] = await Promise.all([
      json("../atlas.json"),
      readCorpus(),
      json("../condition-index.json").catch(() => null),
      json("../case-context.json"),
    ]);
    const r = bundle.data;
    contextCases = context.items;
    book = atlas;
    nodes = new Map(book.nodes.map((n) => [n.id, n]));
    articles = new Map(r.articles.map((a) => [a.id, a]));
    if (
      idx?.possible &&
      idx?.correlations &&
      (!bundle.digest || idx.corpusSha256 === bundle.digest) &&
      r.articles.every((a) => idx.possible[a.id]?.length === a.rules.length)
    )
      index = idx;
    else
      missingIndex = "完整配对索引暂不可用，当前选择的两条规则仍可实时求解。";
    links = r.links;
    $("total-articles").textContent = articles.size.toLocaleString("en-US");
    $("total-rules").textContent = r.articles
      .reduce((n, a) => n + a.rules.length, 0)
      .toLocaleString("en-US");
    sides.forEach((side) => {
      const select = $("law-" + side),
        input = $("num-" + side);
      for (const [id, label] of Object.entries(book.lawNames))
        select.add(new Option(label, id));
      select.onchange = () => {
        input.max = limits(select.value);
        if (Number(input.value) > Number(input.max)) input.value = 1;
        dirty();
      };
      input.oninput = dirty;
    });
    populate("a", "civil:626");
    populate("b", "civil:510");
    $("run").disabled = false;
    $("selection").onsubmit = (event) => {
      event.preventDefault();
      const ids = formIDs();
      if (!ids.every((id) => articles.has(id))) {
        message("请输入各法律范围内的有效条号。", true);
        return;
      }
      const hash = "#" + ids.join("/");
      if (location.hash === hash) navigate();
      else location.hash = hash;
    };
    $("swap").onclick = () => {
      const [a, b] = formIDs();
      if (![a, b].every((id) => articles.has(id))) {
        message("请先选择两条有效法条。", true);
        return;
      }
      const hash = "#" + b + "/" + a;
      if (location.hash === hash) navigate();
      else location.hash = hash;
    };
    window.addEventListener("hashchange", navigate);
    navigate();
  } catch (error) {
    message(
      "无法载入比较数据。请刷新页面，或检查本地站点的文件是否完整。",
      true,
    );
    console.error(error);
  }
}
function dirty() {
  $("results").hidden = true;
  message("选项已更改，点击「检查关系」查看当前组合。");
}
init();
