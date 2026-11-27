import { calculate } from "./tax-engine.js";

const modes = {
  pit: {
    annual: {
      name: "年度综合所得",
      fields: [["年度应纳税所得额", "180000"]],
      hint: "输入已减除年度费用及适用扣除的金额。",
      title: "累进税率阶梯图",
      note: "居民个人综合所得，按年度适用七级超额累进税率。",
      refs: [3, 6],
    },
    business: {
      name: "年度经营所得",
      fields: [["年度应纳税所得额", "180000"]],
      hint: "输入经营收入扣除准予扣除的成本、费用和损失后的余额。",
      title: "累进税率阶梯图",
      note: "经营所得按年度适用五级超额累进税率。",
      refs: [3, 6],
    },
    monthly: {
      name: "非居民换算税率",
      fields: [["应纳税所得额", "15000"]],
      hint: "输入按月确定的工资应税额，或按次确定的劳务、稿酬、特许权使用费应税额。",
      title: "累进税率阶梯图",
      note: "非居民的四项所得依税率表一按月换算。",
      refs: [3, 6],
    },
    resident: {
      name: "从全年收入计算",
      fields: [
        ["工资薪金", "240000"],
        ["劳务报酬", "0"],
        ["稿酬", "0"],
        ["特许权使用费", "0"],
        ["专项扣除", "0"],
        ["专项附加扣除", "0"],
        ["其他依法确定的扣除", "0"],
      ],
      hint: "自动扣除年度费用 60,000 元。四类收入按全年原始金额填入。",
      title: "累进税率阶梯图",
      note: "先折算四类收入并扣除费用，再按年度税率表逐档计算。",
      refs: [2, 3, 6],
    },
  },
  vat: {
    general: {
      name: "一般计税",
      fields: [
        ["当期销项税额", "1300"],
        ["当期可抵扣进项税额", "1500"],
      ],
      hint: "两项均输入税额，假定期初留抵为零。",
      title: "进销抵扣对照图",
      note: "比较当期销项与可抵扣进项，查看应纳额与留抵差额。",
      refs: [14, 21, 22],
    },
    output: {
      name: "计算销项税额",
      fields: [
        ["适用税率", "13", "rate"],
        ["不含税销售额", "10000"],
      ],
      hint: "按已确认的适用税率计算。",
      title: "销售额与销项税额",
      note: "图中分别列出不含税销售额与按法定税率计算的销项税额。",
      refs: [10, 14, 16],
    },
    simple: {
      name: "简易计税",
      fields: [["不含税销售额", "10000"]],
      hint: "按法定征收率计算，实际适用的阶段性优惠另行认定。",
      title: "简易计税分解图",
      note: "以不含税销售额和法定征收率 3% 计算基准税额。",
      refs: [11, 14],
    },
  },
  cit: {
    annual: {
      name: "年度计算",
      fields: [
        ["收入总额", "100000"],
        ["不征税收入", "10000"],
        ["免税收入", "5000"],
        ["准予扣除", "20000"],
        ["本年实际弥补亏损", "10000"],
        ["减免税额", "1000"],
        ["抵免税额", "750"],
      ],
      hint: "按通常税率 25% 计算。各项输入均须属于同一纳税年度。",
      title: "企业所得税分解图",
      note: "从年度收入扣除相关项目，再按税率计算并减除本期减免、抵免。",
      refs: [4, 5, 22],
    },
    ordinary: {
      name: "按应税所得计算",
      fields: [["应纳税所得额", "100000"]],
      hint: "适用通常税率 25%，未计入优惠和抵免。",
      title: "应税所得与税额",
      note: "比较已确定的应纳税所得额和通常税率下的税额。",
      refs: [4, 22],
    },
  },
};

const names = { pit: "个人所得税法", vat: "增值税法", cit: "企业所得税法" };
const chosen = new Map();
const remembered = new Map();
const palette = [
  "#638acb",
  "#597dd0",
  "#546fc6",
  "#6364bc",
  "#735ab1",
  "#8356a8",
  "#92559d",
];

function escapeText(s) {
  return String(s)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function money(value, min = 2) {
  const [whole, fraction = ""] = String(value).split(".");
  const decimal = fraction.replace(/0+$/, "").padEnd(min, "0");
  return (
    whole.replace(/\B(?=(\d{3})+(?!\d))/g, ",") + (decimal ? "." + decimal : "")
  );
}

function chartIcon(type) {
  const paths = {
    plot: '<path d="M3 4v16h18M6 15l4-4 3 2 6-7"/>',
    sliders:
      '<path d="M4 7h5m5 0h6M4 17h9m5 0h2"/><circle cx="11" cy="7" r="2"/><circle cx="15" cy="17" r="2"/>',
    book: '<path d="M3 4.5h6c1.2 0 2.2.5 3 1.3.8-.8 1.8-1.3 3-1.3h6v15h-6a5 5 0 0 0-3 1.2 5 5 0 0 0-3-1.2H3zM12 6v14"/>',
  };
  return (
    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' +
    paths[type] +
    "</svg>"
  );
}

function titleBlock(kind, title, secondary = "") {
  return `<div class="tc-heading"><span class="tc-icon">${chartIcon(kind)}</span><div><h3>${title}</h3>${secondary ? "<p>" + secondary + "</p>" : ""}</div></div>`;
}

function sourceLinks(law, nums) {
  return `<div class="tc-sources">${chartIcon("book")}<span>条文依据</span>${nums.map((n) => `<a href="#law/${law}/${n}" title="《${names[law]}》第${n}条">第 ${n} 条</a>`).join("")}</div>`;
}

function summaryRows(pairs) {
  return pairs
    .map(([label, val]) => `<div><dt>${label}</dt><dd>${val}</dd></div>`)
    .join("");
}

function compactWan(yuan) {
  const n = Number(yuan);
  return (n / 10000).toLocaleString("zh-CN", { maximumFractionDigits: 3 });
}

function stairChart(result, narrow) {
  const { bands, base, rate } = result;
  const width = narrow ? 544 : 756;
  const left = narrow ? 35 : 41,
    right = width - 12,
    top = 22,
    bottom = 202;
  const active = Math.max(
    0,
    bands.findIndex((b) => b.high === null || Number(base) <= Number(b.high)),
  );
  const finalLow = Number(bands.at(-1).low);
  const finalHigh = Math.max(Number(base), finalLow * 1.25);
  const step = (right - left) / bands.length;
  const y = (r) => bottom - (r / 50) * (bottom - top);
  const xs = (i) => left + i * step;
  const svg = [];
  for (const value of [0, 10, 20, 30, 40, 50]) {
    svg.push(
      `<path d="M${left} ${y(value)}H${right}" class="tc-grid"/><text x="${left - 8}" y="${y(value) + 4}" text-anchor="end" class="tc-tick">${value}%</text>`,
    );
  }
  let path = "";
  bands.forEach((b, i) => {
    const x = xs(i),
      ey = y(b.rate),
      color = palette[Math.round((i * 6) / (bands.length - 1))];
    svg.push(`<rect x="${x}" y="${ey}" width="${step}" height="${bottom - ey}" fill="url(#tc-grad-${i})"><title>第 ${i + 1} 档 · ${b.rate}%</title></rect>
      <path d="M${x} ${ey}h${step}" stroke="${color}" stroke-width="2.6" fill="none"/>
      <text x="${x + step / 2}" y="${ey - 8}" text-anchor="middle" class="tc-rate-label" fill="${color}">${b.rate}%</text>
      <text x="${x}" y="${bottom + 19}" text-anchor="middle" class="tc-tick">${compactWan(b.low)}</text>`);
    if (i) path += `M${x} ${y(bands[i - 1].rate)}V${ey} `;
  });
  const lo = Number(bands[active].low);
  const hi =
    bands[active].high === null ? finalHigh : Number(bands[active].high);
  const selectedNum = Number(base);
  const fraction = Number.isFinite(selectedNum)
    ? Math.max(0, Math.min(1, (selectedNum - lo) / (hi - lo)))
    : 1;
  const x = xs(active) + step * fraction,
    cy = y(rate);
  const tip = `${Number.isFinite(selectedNum) && selectedNum < 1e11 ? compactWan(base) + " 万元" : "当前所得"}`;
  const tagW = Math.min(112, Math.max(68, 18 + tip.length * 8)),
    tagX = Math.max(left, Math.min(x - tagW / 2, right - tagW));
  const pillY = 1;
  svg.push(`<path d="${path}" fill="none" stroke="#7773bc" stroke-width="2"/><path d="M${x} ${pillY + 22}V${bottom}" stroke="#21375e" stroke-width="1.35" stroke-dasharray="4 4"/>
    <circle cx="${x}" cy="${cy}" r="5.5" fill="#24395e" stroke="white" stroke-width="2.4"/>
    <rect x="${tagX}" y="${pillY}" width="${tagW}" height="21" rx="4" fill="#253b62"/>
    <text x="${tagX + tagW / 2}" y="${pillY + 14.5}" text-anchor="middle" class="tc-tag">${tip}</text>
    <text x="${right}" y="${bottom + 19}" text-anchor="end" class="tc-tick">以上</text>`);
  const defs = bands
    .map((b, i) => {
      const c = palette[Math.round((i * 6) / (bands.length - 1))];
      return `<linearGradient id="tc-grad-${i}" x1="0" x2="0" y1="0" y2="1" gradientUnits="objectBoundingBox"><stop stop-color="${c}" stop-opacity=".49"/><stop offset="1" stop-color="${c}" stop-opacity=".18"/></linearGradient>`;
    })
    .join("");
  return `<div class="tc-plot-unit">边际税率（%）</div><svg class="tc-plot" viewBox="0 0 ${width} 234" role="img" aria-label="应税所得 ${escapeText(base)} 元，对应第 ${active + 1} 档，边际税率 ${rate}%。各档依次为 ${bands.map((b) => b.rate + "%").join("、")}">
    <defs>${defs}</defs>${svg.join("")}</svg>
    <div class="tc-chart-note"><span class="tc-legend"><i class="tc-step-key"></i>边际税率</span><span class="tc-legend"><i class="tc-dot-key"></i>当前所得</span><span class="tc-axis-unit">应纳税所得额（万元）· 各档等宽</span></div>`;
}

function barChart(rows, alt) {
  const parseParts = (value) => {
    const [whole, fractional = ""] = String(value).replace(/^-/, "").split(".");
    return [whole, fractional];
  };
  const maxDecimals = Math.max(
    0,
    ...rows.map((r) => parseParts(r[1])[1].length),
  );
  const sizes = rows.map((r) => {
    const [whole, tail] = parseParts(r[1]);
    return BigInt(whole + tail.padEnd(maxDecimals, "0"));
  });
  const maximum = sizes.reduce((a, b) => (a > b ? a : b), 1n);
  return `<div class="tc-bars" role="group" aria-label="${alt}">${rows
    .map(([name, value, color], i) => {
      const width = Number((sizes[i] * 10000n) / maximum) / 100;
      return `<div class="tc-bar-row"><div class="tc-bar-label"><span>${name}</span><b>${money(value)} 元</b></div><div class="tc-bar-track"><div style="width:${width}%;background:${color}"></div></div></div>`;
    })
    .join("")}</div>`;
}

function displayModel(law, mode, result, narrow) {
  if (law === "pit") {
    const index = result.bands.findIndex(
      (b) => b.high === null || Number(result.base) <= Number(b.high),
    );
    return {
      chart: stairChart(result, narrow),
      total: result.tax,
      caption: "税率表税额",
      stats:
        mode === "resident"
          ? [
              ["应纳税所得额", money(result.base) + " 元"],
              ["边际税率", result.rate + "%"],
            ]
          : [
              ["当前税档", `第 ${index + 1} 档 / 共 ${result.bands.length} 档`],
              ["边际税率", result.rate + "%"],
            ],
      detail: `<table><thead><tr><th>税档</th><th>边际税率</th><th>落入本档的所得（元）</th><th>本档税额（元）</th></tr></thead><tbody>${result.bands.map((b, i) => `<tr><td>第 ${i + 1} 档</td><td>${b.rate}%</td><td>${money(b.base)}</td><td>${money(b.tax)}</td></tr>`).join("")}</tbody></table>`,
    };
  }
  if (law === "vat" && mode === "general") {
    return {
      chart: barChart(
        [
          ["当期销项税额", result.output, "#5778c4"],
          ["可抵扣进项税额", result.input, "#8773bc"],
          ["当期应纳税额", result.payable, "#2b6a99"],
          ["进项超出销项的差额", result.excess, "#649d9b"],
        ],
        "增值税当期进销抵扣对照",
      ),
      total: result.payable,
      caption: "当期应纳税额",
      stats: [
        ["留抵差额", money(result.excess) + " 元"],
        ["期初留抵", "0.00 元"],
      ],
    };
  }
  if (law === "cit" && mode === "annual") {
    return {
      chart: barChart(
        [
          ["收入总额", result.gross, "#637bc2"],
          ["扣除及弥补后所得余额", result.balance, "#8a79b9"],
          ["减免抵免前税额", result.grossTax, "#6c9bb5"],
          ["减免抵免后税额", result.tax, "#416c9a"],
        ],
        "企业收入、所得、税款的分解",
      ),
      total: result.tax,
      caption: "年度应纳税额",
      stats: [
        ["通常税率", "25%"],
        ["应税所得余额", money(result.balance) + " 元"],
      ],
    };
  }
  const vat = law === "vat";
  const caption = vat && mode === "output" ? "销项税额" : "法定税率下税额";
  const fieldLabel = vat ? "不含税销售额" : "应纳税所得额";
  const base = vat ? result.sales : result.base;
  return {
    chart: barChart(
      [
        [fieldLabel, base, "#637bc2"],
        [caption, result.tax, "#8a79b9"],
      ],
      fieldLabel + "与税额对照",
    ),
    total: result.tax,
    caption,
    stats: [
      [fieldLabel, money(base) + " 元"],
      [mode === "simple" ? "法定征收率" : "适用税率", result.rate + "%"],
    ],
  };
}

function formField(field, index, values) {
  const [label, def, kind] = field;
  const id = "tc-input-" + index;
  if (kind === "rate") {
    return `<div class="tc-field"><label for="${id}">${label}</label><select id="${id}" data-index="${index}">${[13, 9, 6, 0].map((r) => `<option value="${r}" ${values[index] === String(r) ? "selected" : ""}>${r}%</option>`).join("")}</select></div>`;
  }
  return `<div class="tc-field"><label for="${id}">${label}</label><div class="tc-amount"><span aria-hidden="true">¥</span><input type="text" id="${id}" inputmode="decimal" autocomplete="off" data-index="${index}" value="${escapeText(values[index] ?? def)}" aria-label="${label}（元）"><small>元</small></div></div>`;
}

export function mountCalculator(host, data, law) {
  let mode = chosen.get(law) || Object.keys(modes[law])[0];

  function draw() {
    const model = modes[law][mode];
    const key = law + "-" + mode;
    const values = remembered.get(key) || model.fields.map((field) => field[1]);
    remembered.set(key, values);
    host.innerHTML = `<div class="tc-workspace"><section class="tc-card tc-visual">
      <header>${titleBlock("plot", model.title, model.note)}</header>
      <div class="tc-chart-content"></div><div class="tc-details-slot"></div>
      ${sourceLinks(law, model.refs)}</section>
      <section class="tc-card tc-calculator" aria-label="税额测算"><header>${titleBlock("sliders", "参数设置")}
        <select class="tc-mode" aria-label="计算口径">${Object.entries(
          modes[law],
        )
          .map(
            ([k, v]) =>
              `<option value="${k}" ${k === mode ? "selected" : ""}>${v.name}</option>`,
          )
          .join("")}</select></header>
      <div class="tc-controls"><div class="tc-fields ${model.fields.length > 3 ? "tc-many" : ""}">${model.fields.map((f, i) => formField(f, i, values)).join("")}</div>
        <p class="tc-hint">${model.hint}</p>
        ${law === "pit" && mode !== "resident" ? '<label class="tc-vis-hidden" for="tc-slider">调整应纳税所得额</label><input type="range" id="tc-slider" class="tc-slider" min="0" value="0"><div class="tc-slider-labels"><span>0 元</span><span data-max></span></div>' : ""}
      </div>
      <div class="tc-error" role="status" hidden></div><div class="tc-output" aria-live="polite"></div><div class="tc-note-action"><button type="button">复制 Lean 命令</button><code hidden></code></div></section></div>`;
    const slider = host.querySelector(".tc-slider");
    const detailsSlot = host.querySelector(".tc-details-slot");
    const chart = host.querySelector(".tc-chart-content");
    const output = host.querySelector(".tc-output");
    const error = host.querySelector(".tc-error");
    const commandBox = host.querySelector(".tc-note-action");
    const copy = commandBox.querySelector("button");
    const command = commandBox.querySelector("code");
    copy.addEventListener("click", async () => {
      const text = [".lake/build/bin/tax", "calc", law, mode, ...values].join(
        " ",
      );
      try {
        await navigator.clipboard.writeText(text);
        copy.textContent = "已复制 Lean 命令";
      } catch {
        command.textContent = text;
        command.hidden = false;
        const range = document.createRange();
        range.selectNodeContents(command);
        const selection = window.getSelection();
        selection?.removeAllRanges();
        selection?.addRange(range);
        copy.textContent = "选择并复制下方命令";
      }
    });
    function update() {
      copy.textContent = "复制 Lean 命令";
      command.hidden = true;
      try {
        const r = calculate(data, law, mode, values);
        const view = displayModel(
          law,
          mode,
          r,
          (host.getBoundingClientRect().width || 960) < 640,
        );
        chart.innerHTML = view.chart;
        output.innerHTML = `<div class="tc-result-label">${view.caption}<span>人民币</span></div><div class="tc-total"><span>¥</span>${money(view.total)}</div><dl class="tc-stats">${summaryRows(view.stats)}</dl>`;
        const open = detailsSlot.querySelector("details")?.open;
        detailsSlot.innerHTML = view.detail
          ? `<details ${open ? "open" : ""}><summary>查看各档税额明细</summary><div class="tc-table-scroll">${view.detail}</div></details>`
          : "";
        if (slider) {
          const threshold =
            mode === "business"
              ? 600000
              : mode === "monthly"
                ? 100000
                : 1200000;
          const stop = Math.min(Math.max(threshold, Number(r.base)), 1e12);
          slider.max = String(stop);
          slider.step = "0.01";
          slider.value = String(Math.min(Number(r.base), stop));
          slider.style.setProperty(
            "--tc-progress",
            (100 * Number(slider.value)) / stop + "%",
          );
          host.querySelector("[data-max]").textContent =
            compactWan(stop) + " 万元";
        }
        error.hidden = true;
        commandBox.hidden = false;
      } catch (e) {
        commandBox.hidden = true;
        output.innerHTML = "";
        chart.innerHTML =
          '<div class="tc-await">请检查输入的参数以显示图表。</div>';
        detailsSlot.innerHTML = "";
        error.textContent = e.message || "请填写有效的金额。";
        error.hidden = false;
      }
    }
    host.querySelector(".tc-mode").addEventListener("change", (e) => {
      mode = e.target.value;
      chosen.set(law, mode);
      draw();
      host.querySelector(".tc-mode").focus();
    });
    const fields = [...host.querySelectorAll("[data-index]")];
    fields.forEach((node, i) =>
      node.addEventListener(
        node.tagName === "SELECT" ? "change" : "input",
        () => {
          values[i] = node.value.trim();
          update();
        },
      ),
    );
    slider?.addEventListener("input", () => {
      fields[0].value = values[0] = slider.value;
      update();
    });
    update();
  }
  draw();
}
