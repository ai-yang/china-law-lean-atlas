const TRUTH = { yes: "满足", no: "不满足", unknown: "待认定" };
const KINDS = {
  duty: "义务",
  right: "权利",
  forbid: "禁止",
  valid: "生效或有效",
  invalid: "无效",
  power: "权限",
  liability: "责任",
  definition: "定义",
  principle: "原则",
  procedure: "程序",
  status: "状态",
  priority: "顺位",
  exception: "例外",
};
const SIGNS = { lt: "<", le: "≤", eq: "=", ge: "≥", gt: ">" };
const inverse = { yes: "no", no: "yes", unknown: "unknown" };
const drafts = new Map();
const activeViews = new WeakMap();
let nextView = 0;

function natural(value) {
  if (typeof value === "number" && !Number.isSafeInteger(value)) {
    throw new Error("数值须使用精确的十进制整数。");
  }
  const digits = String(value);
  if (!/^[0-9]+$/.test(digits)) throw new Error("请输入非负整数。");
  return BigInt(digits);
}

function compare(op, v, k) {
  switch (op) {
    case "eq":
      return v === k;
    case "lt":
      return v < k;
    case "le":
      return v <= k;
    case "gt":
      return v > k;
    case "ge":
      return v >= k;
    default:
      throw new Error("无法识别的比较条件。");
  }
}

// These are the same three truth values and connectives as CivilCode.Norm.
export function evaluateCondition(condition, facts = {}) {
  const asserted = new Set(facts.asserted || []);
  const denied = new Set(facts.denied || []);
  const quantities = facts.quantities || {};
  if ([...asserted].some((k) => denied.has(k)))
    throw new Error("同一事实存在矛盾取值。");
  function walk([op, a, b, c]) {
    switch (op) {
      case "always":
        return { status: "yes", missing: [] };
      case "fact":
        if (asserted.has(a)) return { status: "yes", missing: [] };
        if (denied.has(a)) return { status: "no", missing: [] };
        return { status: "unknown", missing: [a] };
      case "compare":
        if (!Object.hasOwn(quantities, a))
          return { status: "unknown", missing: [a] };
        return {
          status: compare(b, natural(quantities[a]), natural(c)) ? "yes" : "no",
          missing: [],
        };
      case "neg": {
        const child = walk(a);
        return { status: inverse[child.status], missing: child.missing };
      }
      case "both":
      case "either": {
        const left = walk(a);
        const right = walk(b);
        const decisive = op === "both" ? "no" : "yes";
        if (left.status === decisive || right.status === decisive)
          return { status: decisive, missing: [] };
        if (left.status === "unknown" || right.status === "unknown") {
          return {
            status: "unknown",
            missing: [...new Set([...left.missing, ...right.missing])],
          };
        }
        return { status: op === "both" ? "yes" : "no", missing: [] };
      }
      default:
        throw new Error("无法识别的规则条件。");
    }
  }
  return walk(condition);
}

function conditionLabel([op, a, b, c]) {
  switch (op) {
    case "always":
      return "无附加条件";
    case "fact":
      return a;
    case "compare":
      return a + " " + SIGNS[b] + " " + c;
    case "neg":
      return "非（" + conditionLabel(a) + "）";
    case "both":
      return "（" + conditionLabel(a) + " 且 " + conditionLabel(b) + "）";
    case "either":
      return "（" + conditionLabel(a) + " 或 " + conditionLabel(b) + "）";
    default:
      throw new Error("无法识别的条件。");
  }
}

function inputKeys(rules) {
  const found = new Map();
  function walk([op, a, b]) {
    if (op === "fact" || op === "compare")
      found.set(op + ":" + a, { type: op, key: a });
    if (op === "neg") walk(a);
    if (op === "both" || op === "either") {
      walk(a);
      walk(b);
    }
  }
  rules.forEach((rule) => walk(rule.condition));
  return [...found.values()];
}

function el(tag, className = "", label) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (label !== undefined) node.textContent = label;
  return node;
}

async function nativeEngine() {
  if (!["localhost", "127.0.0.1", "[::1]", "::1"].includes(location.hostname))
    return false;
  const abort = new AbortController();
  const limit = setTimeout(() => abort.abort(), 2000);
  try {
    const response = await fetch("/api/capabilities", {
      signal: abort.signal,
      cache: "no-store",
    });
    if (
      !response.ok ||
      !response.headers.get("Content-Type")?.includes("application/json")
    )
      return false;
    return (await response.json()).nativeLean === true;
  } catch {
    return false;
  } finally {
    clearTimeout(limit);
  }
}

async function nativeResults(article, facts, signal) {
  const response = await fetch("/api/eval", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ article, ...facts }),
    signal,
  });
  if (!response.headers.get("Content-Type")?.includes("application/json")) {
    throw new Error("本机 Lean 服务没有返回结果，请重新运行本地服务后重试。");
  }
  const value = await response.json();
  if (!response.ok) throw new Error(value.error || "本机 Lean 求值失败。");
  return value.results;
}

function resultCard(rule, index, result) {
  const card = el("article", "ev-card ev-" + result.status);
  const meta = el("div", "ev-result-meta");
  const status = el("span", "ev-status", TRUTH[result.status]);
  const kind = el("span", "ev-kind", KINDS[rule.kind] || rule.kind);
  meta.append(
    status,
    kind,
    el(
      "span",
      "ev-locator",
      "第 " + rule.paragraph + " 段 · 规则 " + (index + 1),
    ),
  );
  card.append(meta, el("p", "ev-effect", rule.effect));
  if (result.missing.length) {
    const missing = el("div", "ev-missing");
    missing.append(
      el("span", "ev-missing-title", "待补事实"),
      el("span", "", result.missing.join("、")),
    );
    card.append(missing);
  }
  const details = el("details", "ev-conditions");
  details.append(
    el("summary", "", "查看判断条件"),
    el("p", "", conditionLabel(rule.condition)),
  );
  card.append(details);
  return card;
}

export function renderEvaluator(container, { article, rules }) {
  const id = ++nextView;
  const view = { id, run: null };
  activeViews.get(container)?.run?.abort();
  activeViews.set(container, view);
  const saved = drafts.get(article.number) || new Map();
  const keys = inputKeys(rules);
  const form = el("form", "ev-form");
  const title = el("div", "ev-title");
  title.append(
    el("h3", "", "案件事实"),
    el("span", "ev-count", keys.length + " 项"),
  );
  form.append(
    title,
    el(
      "p",
      "ev-help",
      keys.length
        ? "选择已查明的事实，尚未确定的项目保留为待认定。"
        : "本条规则可直接求值。",
    ),
  );
  const fields = [];
  keys.forEach(({ type, key }, i) => {
    const group = el("fieldset", "ev-field");
    const legend = el("legend", "ev-label", key);
    group.append(legend);
    const name = "ev-" + id + "-" + i;
    const storageKey = type + ":" + key;
    if (type === "fact") {
      const options = el("div", "ev-options");
      for (const [v, caption] of [
        ["unknown", "待认定"],
        ["yes", "成立"],
        ["no", "不成立"],
      ]) {
        const label = el("label", "ev-choice");
        const input = el("input");
        input.type = "radio";
        input.name = name;
        input.value = v;
        input.checked = (saved.get(storageKey) || "unknown") === v;
        label.append(input, el("span", "", caption));
        options.append(label);
      }
      fields.push({
        type,
        key,
        storageKey,
        read: () => group.querySelector("input:checked").value,
        clear: () => {
          options.querySelector("input").checked = true;
        },
      });
      group.append(options);
    } else {
      const input = el("input", "ev-number");
      input.id = name;
      input.name = name;
      input.type = "text";
      input.inputMode = "numeric";
      input.placeholder = "输入非负整数";
      input.value = saved.get(storageKey) || "";
      legend.id = name + "-label";
      input.setAttribute("aria-labelledby", legend.id);
      input.addEventListener("input", () => input.setCustomValidity(""));
      fields.push({
        type,
        key,
        storageKey,
        input,
        read: () => input.value.trim().normalize("NFKC"),
        clear: () => {
          input.value = "";
          input.setCustomValidity("");
        },
      });
      group.append(input);
    }
    form.append(group);
  });
  const actions = el("div", "ev-actions");
  const run = el("button", "ev-run", "运行规则");
  run.type = "submit";
  const reset = el("button", "ev-reset", "重置");
  reset.type = "button";
  actions.append(run);
  if (keys.length) actions.append(reset);
  const message = el("p", "ev-message");
  message.setAttribute("role", "status");
  form.append(actions, message);
  const results = el("section", "ev-results");
  results.setAttribute("aria-label", "求值结果");
  const root = el("div", "ev-root");
  root.append(form, results);
  container.replaceChildren(root);
  const native = nativeEngine();
  let revision = 0;
  function changed() {
    revision++;
    view.run?.abort();
    if (results.childElementCount || run.disabled)
      message.textContent = "事实已更改，请重新运行规则。";
    results.replaceChildren();
    run.disabled = false;
    run.textContent = "运行规则";
    const values = new Map();
    fields.forEach((f) => {
      const v = f.read();
      if (v && v !== "unknown") values.set(f.storageKey, v);
    });
    if (values.size) drafts.set(article.number, values);
    else drafts.delete(article.number);
  }
  form.addEventListener("input", changed);
  reset.addEventListener("click", () => {
    fields.forEach((f) => f.clear());
    changed();
    message.textContent = "已重置本条事实。";
  });
  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    const facts = { asserted: [], denied: [], quantities: Object.create(null) };
    for (const field of fields) {
      const value = field.read();
      if (field.type === "fact") {
        if (value === "yes") facts.asserted.push(field.key);
        if (value === "no") facts.denied.push(field.key);
      } else if (value !== "") {
        try {
          facts.quantities[field.key] = natural(value).toString();
        } catch {
          field.input.setCustomValidity("请填写非负整数，或留空表示待认定。");
          field.input.reportValidity();
          return;
        }
      }
    }
    const version = ++revision;
    const controller = new AbortController();
    view.run?.abort();
    view.run = controller;
    const current = () =>
      version === revision &&
      activeViews.get(container) === view &&
      container.contains(root);
    run.disabled = true;
    run.textContent = "求值中…";
    message.textContent = "";
    results.replaceChildren();
    try {
      const local = await native;
      if (!current()) return;
      const output = local
        ? await nativeResults(article.number, facts, controller.signal)
        : rules.map((rule) => evaluateCondition(rule.condition, facts));
      if (!current()) return;
      if (
        !Array.isArray(output) ||
        output.length !== rules.length ||
        output.some(
          (row) =>
            !row ||
            !Object.hasOwn(TRUTH, row.status) ||
            !Array.isArray(row.missing),
        )
      ) {
        throw new Error("返回的结果与本条规则不匹配，请刷新后重试。");
      }
      const heading = el("div", "ev-title");
      heading.append(
        el("h3", "", "求值结果"),
        el("span", "ev-engine", local ? "本机 Lean" : "浏览器求值"),
      );
      results.append(
        heading,
        ...rules.map((rule, i) => resultCard(rule, i, output[i])),
      );
      message.textContent = "已完成 " + rules.length + " 条规则求值。";
    } catch (error) {
      if (current()) message.textContent = "求值失败。" + error.message;
    } finally {
      if (current()) {
        run.disabled = false;
        run.textContent = "运行规则";
      }
    }
  });
}
