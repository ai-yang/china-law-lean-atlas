import { mountCalculator } from "./calc.js";
import { mountReader, mountSearch } from "./reader.js";

const main = document.querySelector("#workspace");
const dialog = document.querySelector("#find-dialog");
const searchInput = document.querySelector("#find-input");
const colors = { pit: "pit", vat: "vat", cit: "cit" };
const names = { pit: "个人所得税", vat: "增值税", cit: "企业所得税" };
const icons = {
  pit: '<circle cx="11" cy="7.5" r="3.1"/><path d="M4.5 19c.5-4 3.2-6 6.5-6 2.1 0 3.9.7 5.1 2"/><path d="m16 19 2 2 4-5"/>',
  vat: '<path d="M5 3.5 7 5l2-1.5L11 5l2-1.5L15 5l2-1.5V21l-2-1.5-2 1.5-2-1.5L9 21l-2-1.5L5 21Z"/><path d="M8.5 9h5.5m-5.5 4h5.5"/>',
  cit: '<path d="M3 21h18M6 21V5l9-2v18m0-11 4 1v10M9 8h.1m2.7-.6h.1M9 12h.1m2.7-.6h.1M9 16h.1m2.7-.6h.1"/>',
  check: '<path d="m5 12 4 4L19 6"/>',
};
const icon = (id, cls = "") =>
  '<svg aria-hidden="true" class="symbol ' +
  cls +
  '" viewBox="0 0 24 24">' +
  icons[id] +
  "</svg>";
let data;
let selected = "pit";

function openSearch() {
  if (!dialog.open) dialog.showModal();
  searchInput.focus();
  searchInput.select();
}
function search(query) {
  const q = query.trim();
  if (!q) return;
  dialog.close();
  location.hash = "search/" + encodeURIComponent(q);
}
document.querySelector("#search-open").addEventListener("click", openSearch);
document
  .querySelector(".dialog-close")
  .addEventListener("click", () => dialog.close());
dialog.addEventListener("click", (e) => {
  if (e.target === dialog) dialog.close();
});
document.querySelector("#find-form").addEventListener("submit", (e) => {
  e.preventDefault();
  search(searchInput.value);
});
document
  .querySelectorAll(".quick-terms button")
  .forEach((b) => b.addEventListener("click", () => search(b.textContent)));
document.addEventListener("keydown", (e) => {
  if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === "k") {
    e.preventDefault();
    openSearch();
  }
});
document.querySelector(".skip").addEventListener("click", (e) => {
  e.preventDefault();
  main.focus();
});
if (!/Mac|iPhone|iPad/.test(navigator.platform))
  document.querySelector(".search-open kbd").textContent = "Ctrl K";

function counts(articles) {
  return articles.reduce((sum, a) => sum + a.rules.length, 0);
}
function chooseTax(page) {
  return (
    '<nav class="tax-switch" aria-label="选择税种">' +
    Object.keys(names)
      .map((code) => {
        const a = data.laws[code].articles;
        return (
          '<a class="tax-tile ' +
          colors[code] +
          (code === selected ? " selected" : "") +
          '" href="#' +
          page +
          "/" +
          code +
          '"' +
          (code === selected ? ' aria-current="true"' : "") +
          '><span class="tile-icon">' +
          icon(code) +
          '</span><span class="tile-label"><strong>' +
          names[code] +
          "</strong><span>" +
          a.length +
          " 条法条<i>·</i>" +
          counts(a) +
          ' 条规则</span></span><span class="selection" aria-hidden="true">' +
          (code === selected ? icon("check") : "") +
          "</span></a>"
        );
      })
      .join("") +
    "</nav>"
  );
}
function hero() {
  const laws = Object.values(data.laws);
  const articles = laws.flatMap((l) => l.articles);
  return (
    '<section class="hero"><div class="hero-text"><h1>税法测算工作台</h1>' +
    "<p>调整计税条件，观察税额变化，查看每一步的法条依据。</p></div>" +
    '<div class="hero-stats"><div><strong>' +
    articles.length +
    "</strong><span>收录法条</span></div><div><strong>" +
    counts(articles) +
    "</strong><span>可求值规则</span></div></div></section>"
  );
}
function heading(title, desc) {
  return (
    '<header class="page-heading"><h1>' +
    title +
    "</h1><p>" +
    desc +
    "</p></header>"
  );
}
function renderAbout() {
  main.innerHTML =
    heading("模型说明", "核对法源版本、计算口径与已验证的性质。") +
    '<section class="about-card"><h2>法律底本</h2><p>底本固定于 2026 年 11 月 26 日。下表链接指向国家税务总局发布的法律原文。</p><div class="about-overflow"><table><thead><tr><th>法律</th><th>版本</th><th>条文</th><th>规则</th></tr></thead><tbody>' +
    Object.entries(data.laws)
      .map(
        ([code, law]) =>
          '<tr><td><a target="_blank" rel="noreferrer" href="' +
          law.source +
          '">' +
          law.title +
          "</a></td><td>" +
          {
            pit: "2018 年第七次修正",
            vat: "2024 年通过，2026 年施行",
            cit: "2018 年第二次修正",
          }[code] +
          "</td><td>" +
          law.articles.length +
          "</td><td>" +
          counts(law.articles) +
          "</td></tr>",
      )
      .join("") +
    '</tbody></table></div></section><section class="about-card"><h2>如何理解图表与求值</h2><dl>' +
    "<dt>金额与精度</dt><dd>输入人民币元，至多两位小数。模型用整数保留计算产生的分以下精度。图表为帮助阅读会缩写刻度，金额明细保留计算精度。</dd>" +
    "<dt>税款口径</dt><dd>个税依所选税率表计算，增值税一般计税的示例假定期初留抵为零，企业所得税按通常税率计算。实际所属期的优惠、预缴和申报舍入需另行确认。</dd>" +
    "<dt>规则中的事实</dt><dd>按同一主体、同一事项与同一纳税期间填写事实。欠缺证据时可保留“待查”；每个结果均对应当前法条的一项规则。</dd>" +
    "<dt>与 Lean 的关系</dt><dd>网页版在当前浏览器计算。法条、规则和税率表取自原项目，网页计算结果通过本项目的原生 Lean 程序作对照核验。模拟输入保留在当前页面。</dd>" +
    "</dl></section>";
}
function route() {
  if (!data) return;
  const parts = location.hash.slice(1).split("/");
  let mode = parts[0] || "calc";
  if (!["calc", "law", "search", "about"].includes(mode)) mode = "calc";
  if ((mode === "calc" || mode === "law") && Object.hasOwn(names, parts[1]))
    selected = parts[1];
  document.querySelectorAll(".main-nav a").forEach((a) => {
    const nav = a.dataset.nav;
    if (nav === "calc" || nav === "law") a.href = "#" + nav + "/" + selected;
    if (nav === mode || (mode === "search" && nav === "law"))
      a.setAttribute("aria-current", "page");
    else a.removeAttribute("aria-current");
  });
  const label = {
    calc: "测算工作台",
    law: "法条与规则",
    search: "检索结果",
    about: "模型说明",
  }[mode];
  document.title = label + " · 税研台";
  if (mode === "about") renderAbout();
  if (mode === "search") {
    let query;
    try {
      query = decodeURIComponent(parts.slice(1).join("/"));
    } catch {
      query = "";
    }
    main.innerHTML = '<div id="search-host"></div>';
    mountSearch(document.querySelector("#search-host"), data, query);
  }
  if (mode === "law") {
    main.innerHTML =
      heading(
        "法条与规则",
        "检索三部税法，阅读条文并检验给定事实下的法律效果。",
      ) +
      chooseTax("law") +
      '<div id="reader-host"></div>';
    mountReader(
      document.querySelector("#reader-host"),
      data,
      selected,
      Number(parts[2]) || null,
    );
  }
  if (mode === "calc") {
    main.innerHTML = hero() + chooseTax("calc") + '<div id="calc-host"></div>';
    mountCalculator(document.querySelector("#calc-host"), data, selected);
  }
}
function revealRoute() {
  if (
    matchMedia("(max-width:760px)").matches &&
    /^#law\/(pit|vat|cit)\/\d+$/.test(location.hash)
  ) {
    const article = main.querySelector(".rd-original");
    if (article) {
      article.scrollIntoView();
      return;
    }
  }
  window.scrollTo({ top: 0, behavior: "instant" });
}
window.addEventListener("hashchange", () => {
  route();
  revealRoute();
});
try {
  const embedded = document.getElementById("tax-data");
  if (embedded) data = JSON.parse(embedded.textContent);
  else {
    const response = await fetch("./data.json");
    if (!response.ok) throw new Error("数据读取失败");
    data = await response.json();
  }
  route();
  if (location.hash) revealRoute();
} catch (error) {
  main.innerHTML =
    '<div class="loading" role="alert">研究台载入失败，请刷新后重试。<button type="button">重新载入</button></div>';
  main
    .querySelector("button")
    .addEventListener("click", () => location.reload());
  console.error(error);
}
