// Run from any directory after building the native tax binary.
import assert from 'node:assert/strict';
import {execFileSync, spawnSync} from 'node:child_process';
import {readFileSync} from 'node:fs';
import {fileURLToPath} from 'node:url';
import {calculate, evaluate, missingFacts} from '../web/dist/tax-engine.js';

const root = fileURLToPath(new URL('../', import.meta.url));
const native = fileURLToPath(new URL('../.lake/build/bin/tax', import.meta.url));
const data = JSON.parse(readFileSync(new URL('../web/dist/data.json', import.meta.url)));
execFileSync('python3', ['scripts/web_data.py', '--check'], {cwd: root, stdio: 'inherit'});

const fixtures = JSON.parse(execFileSync('python3', ['-c', [
  'import sys, json',
  'sys.path.insert(0, "scripts")',
  'from check_rules import collect',
  'from build_models import LAWS',
  'print(json.dumps([(law, n, args) for law in LAWS for n, args in collect(law)], ensure_ascii=False))'
].join('\n')], {cwd: root, encoding: 'utf8'}));
let ruleChecks = 0;
for (const [law, n, args] of fixtures) {
  const article = data.laws[law].articles[n - 1];
  const rows = JSON.parse(execFileSync(native, ['eval-json', law, String(n), ...args], {encoding: 'utf8'}));
  const facts = new Map(args.map(arg => [arg.slice(1), arg[0] === '+']));
  assert.equal(rows.length, article.rules.length);
  rows.forEach((expected, i) => {
    const rule = article.rules[i];
    const message = [law,n,i+1,...args].join(' ');
    assert.equal(rule.effect, expected.effect, message);
    assert.equal(evaluate(rule.tree, facts), {满足:1, 不满足:0, 待查:null}[expected.result], message);
    assert.deepEqual(missingFacts(rule.tree, facts), expected.missing, message);
    ruleChecks++;
  });
}

const numericCases = [];
function add(law, mode, args, fields) { numericCases.push({law, mode, args, fields}); }
for (const mode of ['annual','business','monthly']) {
  const rows = data.tables[mode === 'business' ? 1 : 0].bands;
  for (const amount of ['0', '0.01', '180000', '99999999999999999999.99']) {
    add('pit', mode, [amount], ['tax']);
  }
  for (const {upper_yuan: upper} of rows) {
    if (upper === null) continue;
    const edge = upper * 100 / (mode === 'monthly' ? 12 : 1);
    for (const offset of [-1,0,1]) {
      const cents = edge + offset;
      add('pit', mode, [String(Math.floor(cents / 100)) + '.' + String(cents % 100).padStart(2,'0')], ['tax']);
    }
  }
}
for (const args of [
  ['96000','0','0.01','0','0','0','0'], ['50000','0','0','0','0','0','0'],
  ['20000','54000','4000','6500.02','1000','2000','100']
]) add('pit','resident',args,['base','tax']);
for (const args of [['1300','1500'],['1500','1300'],['1500','1500'],['0','0']]) {
  add('vat','general',args,['payable','excess']);
}
for (const rate of ['0','6','9','13']) add('vat','output',[rate,'123.45'],['tax']);
for (const amount of ['0','0.01','10000000']) add('vat','simple',[amount],['tax']);
for (const amount of ['0','0.01','10000000']) add('cit','ordinary',[amount],['tax']);
for (const args of [
  ['100000','10000','5000','20000','10000','1000','750'],
  ['100','0','0','110','0','0','0'], ['0.01','0','0','0','0','0','0']
]) {
  add('cit','annual',args,['balance','tax']);
  add('cit','balance',args.slice(0,5),['balance']);
}

function canonical(s) {
  const [whole, decimals = ''] = s.split('.');
  const fraction = decimals.replace(/0+$/, '');
  return whole + (fraction ? '.' + fraction : '');
}
function atScale(amount, digits) {
  const [whole, fraction = ''] = amount.split('.');
  assert(fraction.length <= digits);
  return BigInt(whole + fraction.padEnd(digits, '0'));
}
for (const {law, mode, args, fields} of numericCases) {
  const result = calculate(data, law, mode, args);
  const output = execFileSync(native, ['calc',law,mode,...args], {encoding:'utf8'});
  const expected = Array.from(output.matchAll(/(-?\d+\.\d+) 元/g), m => canonical(m[1]));
  assert.deepEqual(fields.map(key => result[key]), expected, [law,mode,...args].join(' '));
  if (result.bands) {
    const basePlaces = mode === 'resident' ? 4 : 2;
    let totalTax = 0n, totalBase = 0n;
    for (const band of result.bands) {
      const slice = atScale(band.base, basePlaces);
      const tax = atScale(band.tax, basePlaces + 2);
      assert.equal(tax, slice * BigInt(band.rate));
      totalTax += tax;
      totalBase += slice;
    }
    assert.equal(totalTax, atScale(result.tax,basePlaces+2));
    assert.equal(totalBase, atScale(result.base,basePlaces));
    const bracket = result.bands.find(b => b.high === null || totalBase <= atScale(b.high, basePlaces));
    assert.equal(result.rate, bracket.rate);
  }
}

const invalid = [
  ['cit','ordinary',['-1']], ['pit','annual',['0.001']], ['vat','general',['1','']],
  ['vat','output',['10','100']], ['cit','annual',['100','90','20','0','0','0','0']],
  ['cit','annual',['100','0','0','105','10','0','0']], ['cit','annual',['100','0','0','0','0','26','0']]
];
for (const [law,mode,args] of invalid) {
  assert.throws(() => calculate(data,law,mode,args));
  assert.notEqual(spawnSync(native,['calc',law,mode,...args]).status,0);
}
console.log('对照原生 Lean 通过 ' + ruleChecks + ' 次逐规则求值及待查事实比对，' +
  numericCases.length + ' 个计税算例和 ' + invalid.length + ' 个无效输入检查。');
