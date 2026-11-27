// The full graph is preserved. Only the overview chooses a representative sample.
export const laws = {
  civil: "民法典",
  pit: "个人所得税法",
  vat: "增值税法",
  cit: "企业所得税法",
  external: "外部法律",
};
export const kinds = {
  citation: "原文引用",
  topic: "主题关联",
  contains: "法条归属",
};
export function prepare(data) {
  const byId = new Map(data.nodes.map((n) => [n.id, n]));
  const order = { topic: 0, citation: 1, contains: 2 };
  const edges = data.edges
    .map((e, i) => ({ ...e, idx: i }))
    .sort((a, b) => order[a.type] - order[b.type] || a.idx - b.idx);
  const edgeById = new Map(edges.map((e) => [e.idx, e]));
  const counts = Object.fromEntries(
    Object.keys(laws).map((law) => [
      law,
      data.nodes.filter((n) => n.type === "article" && n.law === law).length,
    ]),
  );
  return { nodes: data.nodes, edges, byId, edgeById, counts };
}
export function view(db, { mode, scope, types, focus, theme }) {
  const inScope = (id) => scope === "all" || db.byId.get(id)?.law === scope;
  const eligible = db.edges.filter(
    (e) => types.has(e.type) && (inScope(e.source) || inScope(e.target)),
  );
  let edges = [],
    ids = new Set();
  if (mode === "all") {
    edges = eligible;
    db.nodes.filter((n) => inScope(n.id)).forEach((n) => ids.add(n.id));
  } else if (mode === "theme") {
    edges = eligible.filter(
      (e) => e.type === "topic" && (theme === "*" || e.label === theme),
    );
  } else if (mode === "focus" && db.byId.has(focus)) {
    ids.add(focus);
    edges = eligible.filter((e) => e.source === focus || e.target === focus);
  } else {
    // One example per topic in the overview so a single subject cannot crowd out the rest.
    const themes = new Set();
    for (const e of eligible.filter((e) => e.type === "topic")) {
      if (themes.has(e.label) || themes.size >= 7) continue;
      themes.add(e.label);
      edges.push(e);
    }
    for (const e of edges) {
      ids.add(e.source);
      ids.add(e.target);
    }
    const cites = eligible.filter(
      (e) => e.type === "citation" && e.source !== e.target,
    );
    const chosen = new Set();
    for (const law of Object.keys(laws).filter((k) => k !== "external")) {
      const options = cites.filter((e) => db.byId.get(e.source)?.law === law);
      const pick =
        options.find((e) => db.byId.get(e.target)?.type === "external") ||
        options.find((e) => ids.has(e.source) || ids.has(e.target)) ||
        options[0];
      if (pick && !chosen.has(pick.idx)) {
        edges.push(pick);
        chosen.add(pick.idx);
      }
    }
    // Keep four law anchors in the overview, even when a relation type is turned off.
    db.nodes
      .filter((n) => n.type === "law" && inScope(n.id))
      .forEach((n) => ids.add(n.id));
  }
  edges.forEach((e) => {
    ids.add(e.source);
    ids.add(e.target);
  });
  if (mode !== "all" && types.has("contains")) {
    if (!edges.some((e) => e.type !== "contains") && mode === "overview") {
      for (const law of Object.keys(laws)) {
        const representative = eligible.find(
          (e) => e.type === "contains" && db.byId.get(e.target)?.law === law,
        );
        if (representative) ids.add(representative.target);
      }
    }
    const seen = new Set(edges.map((e) => e.idx));
    for (const e of db.edges) {
      if (e.type === "contains" && ids.has(e.target) && !seen.has(e.idx)) {
        ids.add(e.source);
        edges.push(e);
      }
    }
  }
  return { nodes: db.nodes.filter((n) => ids.has(n.id)), edges };
}
export function numberOf(n) {
  return n?.type === "article" ? Number(n.id.split(":")[1]) : null;
}
export function nameOf(n) {
  if (!n) return "";
  return n.type === "article"
    ? laws[n.law] + " 第" + numberOf(n) + "条"
    : n.label;
}
export function readerURL(n) {
  if (!n || n.law === "external") return null;
  return n.law === "civil"
    ? n.type === "law"
      ? "./civil/#library"
      : "./civil/#atlas/" + numberOf(n)
    : "./tax/#law/" + n.law + (n.type === "article" ? "/" + numberOf(n) : "");
}
const aliases = {
  civil: ["民法典", "民法"],
  pit: ["个人所得税法", "个人所得税", "个税"],
  vat: ["增值税法", "增值税"],
  cit: ["企业所得税法", "企业所得税", "企税"],
};
function numeral(s) {
  if (/^\d+$/.test(s)) return Number(s);
  let total = 0,
    digit = 0;
  for (const c of s) {
    const unit = { 十: 10, 百: 100, 千: 1000 }[c];
    if (unit) {
      total += (digit || 1) * unit;
      digit = 0;
    } else digit = "零一二三四五六七八九".indexOf(c);
  }
  return total + digit;
}
export function searchNodes(db, input) {
  let query = input.normalize("NFKC").replaceAll("中华人民共和国", "").trim();
  let law;
  for (const [key, wordList] of Object.entries(aliases)) {
    const hit = wordList.find((word) => query.startsWith(word));
    if (hit) {
      law = key;
      query = query.slice(hit.length).trim();
      break;
    }
  }
  const numeric = query.match(
    /^(?:第\s*)?([\d零一二三四五六七八九十百千]+)\s*(?:条|$)/,
  );
  const num = numeric ? numeral(numeric[1]) : null;
  if (numeric) query = query.slice(numeric[0].length).trim();
  const terms = query.split(/\s+/).filter(Boolean);
  return db.nodes.filter(
    (n) =>
      (!law || n.law === law) &&
      (num === null || numberOf(n) === num) &&
      terms.every((w) =>
        [n.label, n.title, n.book, n.chapter, n.text].some((v) =>
          v?.includes(w),
        ),
      ),
  );
}
