// Browser counterpart of ChinaTax.Norm, Personal, Vat and Corporate.
// All intermediate amounts are scaled integers. Public amounts are exact yuan strings.
export function evaluate(tree, facts) {
  const [op, a, b] = tree;
  switch (op) {
    case "always":
      return 1;
    case "fact":
      if (!facts.has(a)) return null;
      return facts.get(a) ? 1 : 0;
    case "neg": {
      const answer = evaluate(a, facts);
      return answer === null ? null : 1 - answer;
    }
    case "both": {
      const left = evaluate(a, facts);
      const right = evaluate(b, facts);
      if (left === 0 || right === 0) return 0;
      return left === 1 && right === 1 ? 1 : null;
    }
    case "either": {
      const left = evaluate(a, facts);
      const right = evaluate(b, facts);
      if (left === 1 || right === 1) return 1;
      return left === 0 && right === 0 ? 0 : null;
    }
    default:
      throw new Error("无法识别的规则条件");
  }
}

export function missingFacts(tree, facts) {
  const result = new Set();
  function visit(node) {
    if (evaluate(node, facts) !== null) return;
    if (node[0] === "fact") result.add(node[1]);
    else node.slice(1).forEach(visit);
  }
  visit(tree);
  return Array.from(result);
}

function fen(value) {
  if (
    typeof value !== "string" ||
    !/^[0-9]+(?:\.[0-9]{1,2})?$/.test(value) ||
    value.trim() !== value
  ) {
    throw new Error("请输入非负人民币金额，最多保留两位小数。");
  }
  const [whole, cents = ""] = value.split(".");
  return BigInt(whole) * 100n + BigInt(cents.padEnd(2, "0"));
}

function decimal(amount, places) {
  const magnitude = amount < 0n ? -amount : amount;
  const factor = 10n ** BigInt(places);
  const tail = String(magnitude % factor)
    .padStart(places, "0")
    .replace(/0+$/, "");
  return (
    (amount < 0n ? "-" : "") +
    String(magnitude / factor) +
    (tail ? "." + tail : "")
  );
}

function positive(n) {
  return n > 0n ? n : 0n;
}

function progressive(rows, base, precision, divisor) {
  const scale = 10n ** BigInt(precision);
  let total = 0n;
  let rate = rows[0].rate_percent;
  const bands = rows.map((row) => {
    const low = (BigInt(row.lower_yuan) * scale) / divisor;
    const high =
      row.upper_yuan === null
        ? null
        : (BigInt(row.upper_yuan) * scale) / divisor;
    const cap = high === null || base <= high ? base : high;
    const used = positive(cap - low);
    const tax = used * BigInt(row.rate_percent);
    if (used > 0n) rate = row.rate_percent;
    total += tax;
    return {
      low: decimal(low, precision),
      high: high === null ? null : decimal(high, precision),
      rate: row.rate_percent,
      base: decimal(used, precision),
      tax: decimal(tax, precision + 2),
    };
  });
  return {
    base: decimal(base, precision),
    tax: decimal(total, precision + 2),
    rate,
    bands,
  };
}

const counts = {
  pit: { annual: 1, business: 1, monthly: 1, resident: 7 },
  vat: { general: 2, simple: 1, output: 2 },
  cit: { annual: 7, ordinary: 1, balance: 5 },
};

export function calculate(data, law, mode, args) {
  if (
    !Object.hasOwn(counts, law) ||
    !Object.hasOwn(counts[law], mode) ||
    !Array.isArray(args) ||
    args.length !== counts[law][mode]
  ) {
    throw new Error("计税方式或参数数量不正确。");
  }
  if (law === "pit") {
    const rows = data.tables[mode === "business" ? 1 : 0].bands;
    if (mode === "resident") {
      const [salary, labor, manuscript, royalties, special, additional, other] =
        args.map(fen);
      const income =
        salary * 100n + labor * 80n + manuscript * 56n + royalties * 80n;
      const deductions = (6000000n + special + additional + other) * 100n;
      return progressive(rows, positive(income - deductions), 4, 1n);
    }
    return progressive(rows, fen(args[0]), 2, mode === "monthly" ? 12n : 1n);
  }
  if (law === "vat") {
    if (mode === "general") {
      const [output, input] = args.map(fen);
      return {
        output: decimal(output, 2),
        input: decimal(input, 2),
        payable: decimal(positive(output - input), 2),
        excess: decimal(positive(input - output), 2),
      };
    }
    const rateText = mode === "output" ? args[0] : "3";
    if (mode === "output" && !["0", "6", "9", "13"].includes(rateText)) {
      throw new Error("请选择增值税法列出的税率。");
    }
    const sales = fen(mode === "output" ? args[1] : args[0]);
    return {
      sales: decimal(sales, 2),
      rate: Number(rateText),
      tax: decimal(sales * BigInt(rateText), 4),
    };
  }
  if (mode === "ordinary") {
    const base = fen(args[0]);
    return { base: decimal(base, 2), tax: decimal(base * 25n, 4), rate: 25 };
  }
  const [gross, excluded, exempt, deduction, loss, relief = 0n, credit = 0n] =
    args.map(fen);
  const beforeLoss = gross - excluded - exempt - deduction;
  if (excluded + exempt > gross)
    throw new Error("不征税收入与免税收入之和超过了收入总额。");
  if (loss > positive(beforeLoss))
    throw new Error("弥补的以前年度亏损超过本年可用于弥补的所得。");
  const balance = beforeLoss - loss;
  const grossTax = positive(balance) * 25n;
  const tax = grossTax - (relief + credit) * 100n;
  if (tax < 0n) throw new Error("当期减免和抵免税额之和超过本期税额。");
  return {
    gross: decimal(gross, 2),
    excluded: decimal(excluded, 2),
    exempt: decimal(exempt, 2),
    deduction: decimal(deduction, 2),
    loss: decimal(loss, 2),
    relief: decimal(relief, 2),
    credit: decimal(credit, 2),
    balance: decimal(balance, 2),
    grossTax: decimal(grossTax, 4),
    tax: decimal(tax, 4),
    rate: 25,
  };
}
