import { evaluate, missingFacts } from "./tax-engine.js";

const textCache = new WeakMap();
const refCache = new WeakMap();
const directoryState = new Map();
const caseFacts = new Map();
const digits = "零一二三四五六七八九";
const numeral = "[一二三四五六七八九十百〇零0-9]+";
const articlePrefix = new RegExp("^第" + numeral + "条[\\s　]*");

function el(tag, css, content) {
  const element = document.createElement(tag);
  if (css) element.className = css;
  if (content != null) element.textContent = content;
  return element;
}
function anchor(text, href, css) {
  const a = el("a", css, text);
  a.href = href;
  return a;
}
function address(law, n) {
  return "#law/" + law + "/" + n;
}
function sourceLink(url) {
  const a = anchor("官方全文", url, "rd-source");
  a.target = "_blank";
  a.rel = "noopener noreferrer";
  return a;
}
function label(n) {
  return "第 " + n + " 条";
}
function bodyText(a) {
  return a.text.replace(articlePrefix, "");
}
function chapter(a) {
  return (a.chapter || "")
    .replace(/　+/g, " ")
    .replace(/(?<=[\u3400-\u9fff]) (?=[\u3400-\u9fff]$)/g, "");
}
function cnNumber(s) {
  if (/^\d+$/.test(s)) return Number(s);
  if (s === "十") return 10;
  if (s.includes("十")) {
    const [left, right] = s.split("十");
    return (
      (left ? digits.indexOf(left) : 1) * 10 +
      (right ? digits.indexOf(right) : 0)
    );
  }
  return digits.indexOf(s);
}
function terms(tree) {
  if (tree[0] === "always") return [];
  if (tree[0] === "fact") return [tree[1]];
  return tree.slice(1).flatMap(terms);
}
function condition(tree, parent = "") {
  const [op, a, b] = tree;
  if (op === "always") return "一般说明";
  if (op === "fact") return a;
  if (op === "neg")
    return (
      "非" + (a[0] === "fact" ? "「" + a[1] + "」" : "（" + condition(a) + "）")
    );
  const out =
    condition(a, op) + (op === "both" ? " 且 " : " 或 ") + condition(b, op);
  return parent && parent !== op ? "（" + out + "）" : out;
}
function contributions(article) {
  if (!textCache.has(article)) {
    const source = [chapter(article), ...bodyText(article).split("\n")];
    const rules = article.rules.map((r) =>
      [r.kind, r.effect, ...terms(r.tree)].join(" "),
    );
    textCache.set(article, [...source, ...rules].filter(Boolean));
  }
  return textCache.get(article);
}

function queryParts(raw, law) {
  let q = raw
    .normalize("NFKC")
    .trim()
    .toLowerCase()
    .replaceAll("中华人民共和国", "");
  const aliases = {
    pit: ["个人所得税法", "个人所得税", "个税"],
    vat: ["增值税法", "增值税"],
    cit: ["企业所得税法", "企业所得税", "企税"],
  };
  const ranks = Object.entries(aliases).flatMap(([id, names]) =>
    names.map((name) => [id, name]),
  );
  for (const [id, name] of ranks) {
    if (
      q.startsWith(name) &&
      (q === name || /^\s*(?:第|\d|\s)/.test(q.slice(name.length)))
    ) {
      if (id !== law) return { excluded: true };
      q = q.slice(name.length).trim();
      break;
    }
  }
  const number = q.match(
    new RegExp("^(?:第\\s*)?(" + numeral + ")\\s*(?:条|$)"),
  );
  if (number) q = q.slice(number[0].length).trim();
  return {
    number: number ? cnNumber(number[1]) : null,
    words: q.split(/\s+/).filter(Boolean),
  };
}
function searchLaw(data, code, query) {
  const { excluded, number, words } = queryParts(query, code);
  if (excluded) return [];
  return data.laws[code].articles
    .filter((a) => {
      if (number != null && number !== a.number) return false;
      return words.every((w) =>
        contributions(a).some((p) =>
          p.normalize("NFKC").toLowerCase().includes(w),
        ),
      );
    })
    .map((a) => {
      let excerpt = bodyText(a).split("\n")[0];
      if (words.length)
        excerpt =
          contributions(a).find((p) =>
            p.normalize("NFKC").toLowerCase().includes(words[0]),
          ) || excerpt;
      return { article: a, excerpt };
    });
}

// 只读取正文中的“本法第…条”及其并列条号。保留原文引句和款号以供核对。
function references(law) {
  if (refCache.has(law)) return refCache.get(law);
  const ref = "第" + numeral + "条(?:第" + numeral + "款)?";
  const chain = new RegExp("本法(?:" + ref + ")(?:、(?:" + ref + "))*", "g");
  const token = new RegExp(
    "第(" + numeral + ")条(?:第" + numeral + "款)?",
    "g",
  );
  const out = [];
  const ids = new Set(law.articles.map((a) => a.number));
  for (const a of law.articles) {
    for (const p of bodyText(a).split(/[。；\n]+/)) {
      for (const match of p.matchAll(chain)) {
        for (const part of match[0].matchAll(token)) {
          const target = cnNumber(part[1]);
          if (ids.has(target) && target !== a.number)
            out.push({
              from: a.number,
              to: target,
              target: part[0],
              quote: p.trim(),
            });
        }
      }
    }
  }
  refCache.set(law, out);
  return out;
}

function filterInput(placeholder, value) {
  const input = el("input", "rd-input");
  input.type = "search";
  input.placeholder = placeholder;
  input.setAttribute("aria-label", placeholder);
  input.value = value;
  return input;
}
function articleDirectory(data, code, selected, initial = "") {
  const law = data.laws[code];
  const state = directoryState.get(code) || { query: initial, scroll: 0 };
  directoryState.set(code, state);
  const side = el("aside", "rd-panel rd-directory");
  const head = el("div", "rd-directory-head");
  const row = el("div", "rd-title-row");
  const count = el("span", "rd-count");
  row.append(el("h2", "", "条文目录"), count);
  const input = filterInput("筛选条号或关键词", state.query);
  head.append(row, input);
  const list = el("nav", "rd-toc");
  list.setAttribute("aria-label", law.title + "目录");
  function draw() {
    const matches = searchLaw(data, code, input.value);
    list.replaceChildren();
    count.textContent = matches.length + " 条";
    let lastChapter = "";
    for (const { article, excerpt } of matches) {
      const chap = chapter(article);
      if (chap && lastChapter !== chap)
        list.append(el("p", "rd-chapter", chap));
      lastChapter = chap;
      const item = anchor("", address(code, article.number), "rd-toc-item");
      if (article.number === selected)
        item.setAttribute("aria-current", "page");
      item.append(el("b", "", label(article.number)), el("span", "", excerpt));
      list.append(item);
    }
    if (!matches.length) list.append(el("p", "rd-empty", "未找到匹配条文。"));
  }
  input.addEventListener("input", () => {
    state.query = input.value;
    state.scroll = 0;
    draw();
    list.scrollTop = 0;
  });
  list.addEventListener(
    "scroll",
    () => {
      state.scroll = list.scrollTop;
    },
    { passive: true },
  );
  draw();
  side.append(head, list);
  requestAnimationFrame(() => {
    if (!list.isConnected) return;
    list.scrollTop = state.scroll;
    const active = list.querySelector('[aria-current="page"]');
    if (!active) return;
    const box = active.getBoundingClientRect(),
      viewport = list.getBoundingClientRect();
    if (box.top < viewport.top || box.bottom > viewport.bottom)
      list.scrollTop += box.top - viewport.top;
  });
  return side;
}

function referenceBlock(data, law, n) {
  const refs = references(data.laws[law]).filter(
    (r) => r.from === n || r.to === n,
  );
  const box = el("section", "rd-panel rd-section");
  box.append(el("h3", "", "条文引用"));
  if (!refs.length) {
    box.append(
      el(
        "p",
        "rd-note",
        "本条没有检出指向同法其他条号的明确引用，也没有其他条文明示援引本条。",
      ),
    );
    return box;
  }
  for (const r of refs) {
    const isOut = r.from === n;
    const row = el("div", "rd-ref");
    const badge = el("span", "rd-ref-kind", isOut ? "本条引用" : "引用本条");
    const a = anchor(
      isOut ? r.target : label(r.from),
      address(law, isOut ? r.to : r.from),
      "rd-ref-link",
    );
    const quote = el("blockquote", "", r.quote);
    row.append(badge, a, quote);
    box.append(row);
  }
  return box;
}

function tableAppendix(tables) {
  const details = el("details", "rd-appendix");
  details.append(el("summary", "", "查看法定税率表与表注"));
  for (const t of tables) {
    const table = el("table", "rd-rates");
    table.append(el("caption", "", t.title + " · " + t.applies_to));
    const header = table.createTHead().insertRow();
    for (const title of t.columns) {
      const th = el("th", "", title);
      th.scope = "col";
      header.append(th);
    }
    const rows = table.createTBody();
    for (const band of t.bands) {
      const row = rows.insertRow();
      for (const value of [band.level, band.text, band.rate_percent + "%"])
        row.append(el("td", "", value));
    }
    details.append(table);
    for (const note of t.notes) details.append(el("p", "rd-note", note));
  }
  return details;
}

function ruleBlock(article, law) {
  const key = law + "/" + article.number;
  const facts = caseFacts.get(key) || new Map();
  caseFacts.set(key, facts);
  const names = [...new Set(article.rules.flatMap((r) => terms(r.tree)))];
  const box = el("section", "rd-panel rd-section");
  const header = el("div", "rd-title-row");
  header.append(
    el("h3", "", "规则求值"),
    el("span", "rd-count", article.rules.length + " 条规则"),
  );
  box.append(header);
  const fields = el("details", "rd-facts");
  const results = el("div", "rd-results");
  const statusText = el("p", "rd-note rd-summary");
  statusText.setAttribute("aria-live", "polite");
  const selects = [];
  function draw() {
    const totals = [0, 0, 0];
    results.replaceChildren();
    for (const r of article.rules) {
      const answer = evaluate(r.tree, facts);
      const type = answer === null ? 2 : answer;
      totals[type]++;
      const row = el("div", "rd-rule");
      const badges = el("div", "rd-rule-labels");
      badges.append(
        el("span", "rd-kind", r.kind),
        el(
          "span",
          "rd-verdict rd-verdict-" + type,
          ["不满足", "满足", "待查"][type],
        ),
      );
      row.append(badges, el("p", "rd-effect", r.effect));
      const cond = el("details", "rd-condition");
      cond.append(
        el("summary", "", "查看条件"),
        el("p", "", condition(r.tree)),
      );
      if (answer === null) {
        const missing = missingFacts(r.tree, facts);
        cond.append(el("p", "rd-missing", "待查事实 · " + missing.join("、")));
      }
      row.append(cond);
      results.append(row);
    }
    statusText.textContent =
      "满足 " +
      totals[1] +
      " 项 · 不满足 " +
      totals[0] +
      " 项 · 待查 " +
      totals[2] +
      " 项";
  }
  if (names.length) {
    fields.append(el("summary", "", "设置本条事实（" + names.length + " 项）"));
    const form = el("div", "rd-facts-form");
    form.append(
      el(
        "p",
        "rd-note",
        "选择同一纳税主体与期间内已查明的事实，结果将实时更新。",
      ),
    );
    for (const name of names) {
      const line = el("label", "rd-fact");
      line.append(el("span", "", name));
      const input = el("select", "");
      for (const [value, text] of [
        ["", "待查"],
        ["yes", "成立"],
        ["no", "不成立"],
      ]) {
        const option = el("option", "", text);
        option.value = value;
        input.append(option);
      }
      input.value = facts.has(name) ? (facts.get(name) ? "yes" : "no") : "";
      input.addEventListener("change", () => {
        if (input.value === "") facts.delete(name);
        else facts.set(name, input.value === "yes");
        draw();
      });
      selects.push(input);
      line.append(input);
      form.append(line);
    }
    const reset = el("button", "rd-link-button", "重置本条事实");
    reset.type = "button";
    reset.addEventListener("click", () => {
      facts.clear();
      for (const s of selects) s.value = "";
      draw();
    });
    form.append(reset);
    fields.append(form);
    box.append(fields);
  }
  draw();
  box.append(statusText, results);
  return box;
}

export function mountReader(host, data, law, articleNum, query = "") {
  const lawData = data.laws[law];
  const selected =
    articleNum == null
      ? lawData.articles[0]
      : lawData.articles.find((a) => a.number === articleNum);
  const view = el("div", "rd-layout");
  view.append(articleDirectory(data, law, selected?.number, query));
  const reader = el("div", "rd-content");
  if (selected) {
    const card = el("article", "rd-panel rd-original");
    const head = el("div", "rd-title-row");
    head.append(
      el("span", "rd-law-name", lawData.title),
      sourceLink(lawData.source),
    );
    card.append(head, el("h2", "", label(selected.number)));
    if (chapter(selected))
      card.append(el("p", "rd-current-chapter", chapter(selected)));
    for (const para of bodyText(selected).split("\n"))
      card.append(el("p", "rd-text", para));
    if (law === "pit" && selected.number === 3)
      card.append(tableAppendix(data.tables));
    card.append(anchor("在四法关系图中查看本条", "../#node/" + law + ":" + selected.number, "atlas-article-link"));
    card.append(anchor("与其他法条比对", "../compare/#" + law + ":" + selected.number, "atlas-article-link"));
    const nav = el("nav", "rd-neighbors");
    nav.setAttribute("aria-label", "相邻条文");
    for (const [offset, title] of [
      [-1, "上一条"],
      [1, "下一条"],
    ]) {
      const other = lawData.articles.find(
        (a) => a.number === selected.number + offset,
      );
      if (other)
        nav.append(
          anchor(
            title + " · " + label(other.number),
            address(law, other.number),
            "",
          ),
        );
    }
    card.append(nav);
    reader.append(
      card,
      ruleBlock(selected, law),
      referenceBlock(data, law, selected.number),
    );
  } else {
    const empty = el("div", "rd-panel rd-section");
    empty.append(
      el("h2", "", "条号超出范围"),
      el(
        "p",
        "rd-note",
        "本法共 " + lawData.articles.length + " 条，请从目录选择。",
      ),
      anchor("回到第一条", address(law, 1), "rd-source"),
    );
    reader.append(empty);
  }
  view.append(reader);
  host.replaceChildren(view);
}

export function mountSearch(host, data, query = "") {
  const panel = el("section", "rd-search");
  panel.append(el("h1", "", "全文检索"));
  const form = el("form", "rd-search-form");
  const input = filterInput("输入条号、关键词或税法名称", query);
  const go = el("button", "rd-submit", "检索");
  go.type = "submit";
  form.append(input, go);
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    location.hash = "search/" + encodeURIComponent(input.value.trim());
  });
  panel.append(form);
  const groups = el("div", "rd-search-groups");
  let count = 0;
  for (const [law, set] of Object.entries(data.laws)) {
    const matches = query.trim() ? searchLaw(data, law, query.trim()) : [];
    if (!matches.length) continue;
    count += matches.length;
    const group = el("section", "rd-panel rd-section");
    const header = el("div", "rd-title-row");
    header.append(
      el("h2", "", set.title),
      el("span", "rd-count", matches.length + " 条"),
    );
    group.append(header);
    for (const { article, excerpt } of matches) {
      const item = anchor("", address(law, article.number), "rd-hit");
      item.append(
        el("strong", "", label(article.number)),
        el("span", "", excerpt),
      );
      group.append(item);
    }
    groups.append(group);
  }
  const status = !query.trim()
    ? "输入关键词可检索三部税法的原文和规则。"
    : count
      ? "“" + query + "” 共匹配 " + count + " 条法条。"
      : "未找到匹配条文。可换用较短的关键词，或输入“第21条”。";
  panel.append(el("p", "rd-search-count", status), groups);
  host.replaceChildren(panel);
}
