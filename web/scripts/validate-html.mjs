import fs from 'node:fs';
import vm from 'node:vm';

const html = fs.readFileSync('index.html', 'utf8');
const markup = html.replace(/<script\\b[\\s\\S]*?<\\/script>/gi, '');
const ids = [...markup.matchAll(/\\bid=["']([^"']+)["']/g)].map(match => match[1]);
const seen = new Set();
const duplicates = [];
for (const id of ids) {
  if (seen.has(id)) duplicates.push(id);
  seen.add(id);
}
if (duplicates.length) {
  console.error('Duplicate HTML IDs:', [...new Set(duplicates)].join(', '));
  process.exitCode = 1;
}
const required = ['game','hud','money','hint','checks','menu','shop','interact','shopBtn','shopItems','toast'];
const missing = required.filter(id => !seen.has(id));
if (missing.length) {
  console.error('Missing hotel game elements:', missing.join(', '));
  process.exitCode = 1;
}
const scripts = [...html.matchAll(/<script\\b([^>]*)>([\\s\\S]*?)<\\/script>/gi)];
let inlineCount = 0;
for (let i = 0; i < scripts.length; i++) {
  const attrs = scripts[i][1];
  const source = scripts[i][2].trim();
  if (!source || /\\bsrc=/i.test(attrs)) continue;
  inlineCount++;
  try {
    new vm.Script(source, { filename: 'inline-script-' + (i + 1) + '.js' });
  } catch (error) {
    console.error('Inline JavaScript syntax error:', error.message);
    process.exitCode = 1;
  }
}
if (inlineCount < 2) {
  console.error('Expected the hotel prototype and 3D scene scripts.');
  process.exitCode = 1;
}
if (!/three(?:\\.min)?\\.js/.test(html)) {
  console.error('Three.js runtime reference is missing.');
  process.exitCode = 1;
}
if (!process.exitCode) console.log('Hotel HTML checks passed: unique IDs, required controls, and ' + inlineCount + ' inline scripts parsed.');
