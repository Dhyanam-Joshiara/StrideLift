// Draws assets/food/<slug>.webp for every dish in recipes.py. Needs Node with Playwright, and Python with Pillow.
import { createRequire } from 'module';
import { execSync } from 'child_process';
import fs from 'fs';
import os from 'os';
import path from 'path';
import { fileURLToPath } from 'url';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '../..');
const require = createRequire(import.meta.url);
const { chromium } = require(path.join(execSync('npm root -g').toString().trim(), 'playwright'));

const text = fs.readFileSync(path.join(here, 'recipes.py'), 'utf8').split('"""')[3];
const dishes = text.trim().split('\n').map((l) => l.split(' | ')).map((c) => ({ slug: c[0].trim(), art: c[6].trim() }));

let seed = 1;
const rnd = () => ((seed = (seed * 16807) % 2147483647) / 2147483647);
const mix = (hex, to, k) => '#' + [0, 2, 4].map((i) => Math.round(parseInt(hex.slice(i, i + 2), 16) * (1 - k) + to * k).toString(16).padStart(2, '0')).join('');
const dark = (h, k = 0.25) => mix(h, 0, k);
const light = (h, k = 0.35) => mix(h, 255, k);
const c = (x, y, r, f, more = '') => `<circle cx="${x}" cy="${y}" r="${r}" fill="${f}" ${more}/>`;
const blob = (x, y, r, wob, n = 14) => {
  const p = [...Array(n)].map((_, i) => { const a = (i / n) * 2 * Math.PI, q = r * (1 + (rnd() - 0.5) * wob); return [x + q * Math.cos(a), y + q * Math.sin(a)]; });
  return p.reduce((d, _, i) => { const a = p[i], b = p[(i + 1) % n]; return d + `${i ? 'Q' : `M${(p[n - 1][0] + a[0]) / 2} ${(p[n - 1][1] + a[1]) / 2}Q`}${a[0]} ${a[1]} ${(a[0] + b[0]) / 2} ${(a[1] + b[1]) / 2}`; }, '') + 'Z';
};
const scatter = (n, R, fn) => [...Array(n)].map(() => { const a = rnd() * 6.283, q = R * Math.sqrt(rnd()); return fn(160 + q * Math.cos(a), 160 + q * Math.sin(a)); }).join('');
const leaf = (x, y, f, s = 1) => `<path transform="translate(${x} ${y}) rotate(${rnd() * 360}) scale(${s})" d="M-9 0Q0-8 9 0Q0 8-9 0Z" fill="${f}"/>`;
const steel = `<radialGradient id="st" cx=".4" cy=".35" r=".8"><stop offset="0" stop-color="#eef2f7"/><stop offset=".7" stop-color="#b9c3d1"/><stop offset="1" stop-color="#8b97a8"/></radialGradient>`;
const katori = (inside) => c(160, 164, 138, 'url(#st)') + c(160, 164, 121, '#7f8b9c') + inside;
const chunk = (x, y, f) => `<rect x="${x - 15}" y="${y - 13}" width="30" height="26" rx="6" transform="rotate(${rnd() * 90} ${x} ${y})" fill="${dark(f, 0.18)}"/><rect x="${x - 14}" y="${y - 15}" width="28" height="24" rx="6" transform="rotate(${rnd() * 90} ${x} ${y})" fill="#${f}"/>`;
const ring = (n, R, fn) => [...Array(n)].map((_, i) => { const a = (i / n) * 6.283 + 0.6; return fn(160 + R * Math.cos(a), 160 + R * Math.sin(a), a); }).join('');

const draw = {
  flat(col, style = '1') {
    let s = `<path d="${blob(163, 168, 132, 0.03)}" fill="${dark(col, 0.3)}"/><path d="${blob(160, 160, 132, 0.035)}" fill="#${col}"/><path d="${blob(160, 158, 112, 0.05)}" fill="${light(col, 0.22)}"/>`;
    if (style === '2') s += [40, 70, 100].map((r) => c(160, 160, r, 'none', `stroke="${dark(col, 0.14)}" stroke-width="4" stroke-dasharray="${r * 1.4} 22"`)).join('');
    if (style === '3') s += scatter(16, 95, (x, y) => leaf(x, y, '#5a9a3c')) + scatter(12, 95, (x, y) => c(x, y, 6, '#c0392b'));
    return s + scatter(style === '3' ? 14 : 24, 108, (x, y) => `<ellipse cx="${x}" cy="${y}" rx="${5 + rnd() * 9}" ry="${4 + rnd() * 6}" fill="${dark(col, 0.42)}" opacity="${0.3 + rnd() * 0.35}" transform="rotate(${rnd() * 180} ${x} ${y})"/>`);
  },
  naan(col, extra) {
    const d = 'M150 24C214 22 262 92 270 170C276 236 226 298 160 298C92 298 44 240 52 172C60 96 92 26 150 24Z';
    return `<path d="${d}" transform="translate(4 8)" fill="${dark(col, 0.3)}"/><path d="${d}" fill="#${col}"/><path d="${d}" transform="translate(160 164) scale(.84) translate(-160 -164)" fill="${light(col, 0.25)}"/>` +
      scatter(13, 88, (x, y) => c(x, y + 8, 8 + rnd() * 11, dark(col, 0.45), 'opacity=".4"')) +
      (extra ? scatter(20, 90, (x, y) => leaf(x, y + 8, '#4d8a38')) + scatter(14, 85, (x, y) => c(x, y + 8, 5, '#fff7e0')) : '');
  },
  puff(col) {
    return c(164, 172, 118, dark(col, 0.32)) + c(160, 160, 120, '#' + col) + `<ellipse cx="132" cy="122" rx="62" ry="46" fill="${light(col, 0.45)}" opacity=".75" transform="rotate(-30 132 122)"/>` +
      scatter(9, 90, (x, y) => c(x, y + 10, 5 + rnd() * 8, dark(col, 0.3), 'opacity=".35"'));
  },
  rice(col, bits = '') {
    const grain = (x, y) => `<rect x="${x - 9}" y="${y - 3}" width="18" height="6.5" rx="3.2" transform="rotate(${rnd() * 180} ${x} ${y})" fill="${rnd() > 0.5 ? '#' + col : dark(col, 0.09)}" stroke="${dark(col, 0.17)}" stroke-width=".8"/>`;
    const b = bits ? bits.split(',') : [];
    return katori(c(160, 164, 112, dark(col, 0.12)) + scatter(330, 104, grain) + b.map((f) => scatter(b.length > 1 ? 6 : 9, 84, (x, y) => (f === '5a9a3c' ? c(x, y, 8, '#' + f) : ['5b3a1c', '9c5a24', 'e8862e'].includes(f) ? `<rect x="${x - 9}" y="${y - 4}" width="18" height="8" rx="4" transform="rotate(${rnd() * 180} ${x} ${y})" fill="#${f}"/>` : chunk(x, y, f)))).join(''));
  },
  bowl(col, bits = '') {
    const b = bits ? bits.split(',') : [];
    const same = b.length === 2 && b[0] === b[1];
    return katori(c(160, 164, 112, '#' + col) + `<path d="${blob(150, 152, 82, 0.2)}" fill="${light(col, 0.16)}" opacity=".7"/>` +
      `<path d="M84 122A92 92 0 0 1 150 74" stroke="#fff" stroke-width="7" stroke-linecap="round" fill="none" opacity=".4"/>` +
      b.map((f, i) => {
        if (f === '5a9a3c') return scatter(11, 82, (x, y) => leaf(x, y, '#4d9a3c', 1.1));
        if (['c0392b', '5b3a1c', '9c5a24', 'e8c14a'].includes(f)) return scatter(9, 82, (x, y) => c(x, y, 5.5, '#' + f));
        if (same && i) return '';
        return ring(same ? 6 : 4, 56 + i * 8, (x, y) => chunk(x + (rnd() - 0.5) * 26 - i * 18, y + (rnd() - 0.5) * 26 + i * 14, f));
      }).join(''));
  },
  cubes(col) { return [[96, 190], [180, 200], [138, 120], [220, 128]].map(([x, y]) => `<path d="M${x - 44} ${y - 20}l44-22 44 22-44 22z" fill="${light(col, 0.5)}"/><path d="M${x - 44} ${y - 20}v46l44 22v-46z" fill="${dark(col, 0.1)}"/><path d="M${x + 44} ${y - 20}v46l-44 22v-46z" fill="${dark(col, 0.2)}"/>`).join(''); },
  squares(col, top) {
    return [[104, 118], [214, 104], [118, 226], [226, 214]].map(([x, y]) => { const r = rnd() * 24 - 12; return `<g transform="rotate(${r} ${x} ${y})"><rect x="${x - 44}" y="${y - 36}" width="90" height="86" rx="10" fill="${dark(col, 0.25)}"/><rect x="${x - 46}" y="${y - 46}" width="92" height="86" rx="10" fill="#${col}"/>` + (top ? [...Array(5)].map(() => leaf(x + rnd() * 56 - 28, y + rnd() * 50 - 30, '#' + top)).join('') : `<rect x="${x - 32}" y="${y - 32}" width="64" height="58" rx="6" fill="#fff" opacity=".4"/>`) + '</g>'; }).join('');
  },
  skewer(col, veg) {
    return [100, 220].map((x, k) => `<rect x="${x - 4}" y="14" width="8" height="292" rx="4" fill="#a7825a"/>` + [62, 126, 190, 252].map((y, i) => (veg && i % 2 === 1 ? `<rect x="${x - 38}" y="${y - 20}" width="76" height="38" rx="10" fill="#${veg}"/>` : `<rect x="${x - 42}" y="${y - 27}" width="84" height="56" rx="14" fill="${dark(col, 0.3)}"/><rect x="${x - 42}" y="${y - 30}" width="84" height="54" rx="14" fill="#${col}"/><path d="M${x - 26} ${y - 14}l22 24M${x} ${y - 18}l24 26" stroke="${dark(col, 0.55)}" stroke-width="7" stroke-linecap="round" opacity=".55"/>`)).join('')).join('');
  },
  drum(col) { return `<g transform="rotate(40 160 160)"><rect x="146" y="206" width="28" height="92" rx="14" fill="#f4e6cf"/><circle cx="150" cy="298" r="15" fill="#f4e6cf"/><circle cx="172" cy="298" r="15" fill="#f4e6cf"/><path d="M160 14C226 14 246 84 226 142C212 184 190 224 160 224C130 224 108 184 94 142C74 84 94 14 160 14Z" fill="#${col}"/><path d="M122 62l46 40M112 104l62 50M130 150l42 34" stroke="${dark(col, 0.6)}" stroke-width="9" stroke-linecap="round" opacity=".55"/><path d="M186 46q26 26 20 66" stroke="#fff" stroke-width="8" stroke-linecap="round" fill="none" opacity=".3"/></g>`; },
  idli(col) { return [[112, 118], [214, 128], [158, 214]].map(([x, y]) => `<ellipse cx="${x}" cy="${y + 12}" rx="66" ry="54" fill="${dark(col, 0.22)}"/><ellipse cx="${x}" cy="${y}" rx="66" ry="54" fill="#${col}"/><ellipse cx="${x - 12}" cy="${y - 12}" rx="38" ry="26" fill="#fff" opacity=".8"/>`).join('') + scatter(8, 90, (x, y) => c(x, y, 2.6, dark(col, 0.2))); },
  dosa(col, fill) {
    return `<g transform="rotate(-24 160 160)">` + (fill ? `<ellipse cx="292" cy="162" rx="20" ry="40" fill="#${fill}"/>` : '') +
      `<rect x="12" y="116" width="284" height="96" rx="46" fill="${dark(col, 0.32)}"/><rect x="12" y="106" width="284" height="96" rx="46" fill="#${col}"/><path d="M40 128q120-16 238 0M36 156q120-14 246 0M44 182q120-10 234 0" stroke="${light(col, 0.4)}" stroke-width="7" stroke-linecap="round" fill="none" opacity=".75"/><ellipse cx="284" cy="154" rx="14" ry="44" fill="${dark(col, 0.42)}"/></g>`;
  },
  donut(col) { return c(164, 172, 116, dark(col, 0.35)) + c(160, 160, 118, '#' + col) + c(160, 160, 88, 'none', `stroke="${light(col, 0.3)}" stroke-width="26" opacity=".6"`) + c(160, 162, 36, dark(col, 0.45)) + c(160, 164, 28, '#fff', 'opacity=".0"') + scatter(14, 105, (x, y) => c(x, y, 4, dark(col, 0.4), 'opacity=".5"')); },
  samosa(col) { return `<path d="M160 26Q174 26 184 44L292 238Q304 268 268 276Q160 300 52 276Q16 268 28 238L136 44Q146 26 160 26Z" fill="${dark(col, 0.32)}" transform="translate(3 9)"/><path d="M160 26Q174 26 184 44L292 238Q304 268 268 276Q160 300 52 276Q16 268 28 238L136 44Q146 26 160 26Z" fill="#${col}"/><path d="M160 50L96 262M160 50Q196 160 250 262" stroke="${dark(col, 0.25)}" stroke-width="6" fill="none" stroke-linecap="round"/><path d="M138 80L70 220" stroke="${light(col, 0.55)}" stroke-width="12" stroke-linecap="round" opacity=".7"/>` + scatter(12, 70, (x, y) => c(x, y + 40, 4.5, dark(col, 0.35), 'opacity=".5"')); },
  pakora(col) { return [[108, 112], [214, 122], [120, 216], [220, 222], [164, 166]].map(([x, y]) => `<path d="${blob(x + 2, y + 8, 56, 0.3, 11)}" fill="${dark(col, 0.35)}"/><path d="${blob(x, y, 56, 0.3, 11)}" fill="#${col}"/>` + [...Array(5)].map(() => c(x + rnd() * 60 - 30, y + rnd() * 60 - 30, 4 + rnd() * 6, light(col, 0.45), 'opacity=".7"')).join('')).join(''); },
  bun(col) { return `<path d="M30 176Q30 60 160 60Q290 60 290 176Z" fill="#dd9a4c"/><path d="M64 140Q84 84 150 80" stroke="#f7d6a4" stroke-width="13" stroke-linecap="round" fill="none"/><ellipse cx="160" cy="182" rx="122" ry="34" fill="#${col}"/><path d="M42 186q20 18 40 0t40 0 40 0 40 0 40 0 36 0" stroke="#4d8a38" stroke-width="13" fill="none" stroke-linecap="round"/><path d="M30 206H290V226Q290 262 252 262H68Q30 262 30 226Z" fill="#efc17f"/>`; },
  momo(col) { return [[106, 118], [214, 118], [160, 214]].map(([x, y]) => `<path d="${blob(x + 2, y + 9, 60, 0.06)}" fill="${dark(col, 0.25)}"/><path d="${blob(x, y, 60, 0.06)}" fill="#${col}"/>` + [...Array(9)].map((_, i) => { const a = (i / 9) * 6.283; return `<path d="M${x + 9 * Math.cos(a)} ${y + 9 * Math.sin(a)}Q${x + 34 * Math.cos(a + 0.35)} ${y + 34 * Math.sin(a + 0.35)} ${x + 50 * Math.cos(a + 0.2)} ${y + 50 * Math.sin(a + 0.2)}" stroke="${dark(col, 0.2)}" stroke-width="4.5" fill="none" stroke-linecap="round"/>`; }).join('') + c(x, y, 9, dark(col, 0.16))).join(''); },
  balls(col) { return [[108, 116], [214, 118], [160, 212]].map(([x, y]) => c(x + 3, y + 9, 60, dark(col, 0.4)) + c(x, y, 60, '#' + col) + `<ellipse cx="${x - 20}" cy="${y - 24}" rx="22" ry="14" fill="#fff" opacity=".45" transform="rotate(-35 ${x - 20} ${y - 24})"/>`).join(''); },
  jalebi(col) { const sp = (x, y, k) => { let d = ''; for (let i = 0; i <= 130; i++) { const a = i / 130 * 6.283 * 3.1 + k, r = 10 + i / 130 * 64; d += (i ? 'L' : 'M') + (x + r * Math.cos(a)).toFixed(1) + ' ' + (y + r * Math.sin(a)).toFixed(1); } return `<path d="${d}" stroke="${dark(col, 0.28)}" stroke-width="20" fill="none" stroke-linecap="round"/><path d="${d}" stroke="#${col}" stroke-width="15" fill="none" stroke-linecap="round"/><path d="${d}" stroke="#ffd58a" stroke-width="4" fill="none" stroke-linecap="round" opacity=".8"/>`; }; return sp(108, 112, 0) + sp(212, 206, 2); },
  cup(col) { return `<path d="M232 122H262Q296 122 296 160T256 206H222" fill="none" stroke="#e6ebf3" stroke-width="20"/><path d="M44 96H248L230 250Q226 284 192 284H100Q66 284 62 250Z" fill="#f7f9fc"/><path d="M44 96H248L245 122H47Z" fill="#dfe5ee"/><ellipse cx="146" cy="98" rx="102" ry="28" fill="#e6ebf3"/><ellipse cx="146" cy="100" rx="90" ry="22" fill="#${col}"/><ellipse cx="126" cy="96" rx="40" ry="8" fill="${light(col, 0.35)}"/>`; },
  glass(col) { return `<path d="M76 24H244L224 278Q222 298 200 298H120Q98 298 96 278Z" fill="#d7e3f1" opacity=".75"/><path d="M84 74H236L220 272Q218 288 200 288H120Q102 288 100 272Z" fill="#${col}"/><ellipse cx="160" cy="74" rx="76" ry="16" fill="${light(col, 0.55)}"/><path d="M106 104L118 258" stroke="#fff" stroke-width="12" stroke-linecap="round" opacity=".6"/>` + `<path d="M150 66q14-26 34-10q-10 18-34 10Z" fill="#4d9a3c"/>`; },
  thali(col, bun) { return c(160, 164, 146, 'url(#st)') + c(160, 164, 132, '#cfd7e2') + c(112, 184, 74, '#7f8b9c') + c(112, 184, 66, '#' + col) + scatter(1, 1, () => '') + [...Array(8)].map(() => leaf(112 + rnd() * 80 - 40, 184 + rnd() * 80 - 40, '#4d9a3c')).join('') + `<rect x="98" y="168" width="28" height="22" rx="4" fill="#ffe9a3"/>` + [[206, 104], [232, 186]].map(([x, y]) => `<rect x="${x - 42}" y="${y - 32}" width="84" height="74" rx="22" fill="${dark(bun, 0.25)}"/><rect x="${x - 42}" y="${y - 40}" width="84" height="74" rx="22" fill="#${bun}"/><ellipse cx="${x - 8}" cy="${y - 20}" rx="24" ry="10" fill="#fff" opacity=".35"/>`).join(''); },
};

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'dishes-'));
const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 320, height: 320 } });
for (const [i, d] of dishes.entries()) {
  seed = 7919 * (i + 1);
  const [kind, ...args] = d.art.split(':');
  await page.setContent(`<body style="margin:0"><svg xmlns="http://www.w3.org/2000/svg" width="320" height="320"><defs>${steel}</defs>${draw[kind](...args)}</svg></body>`);
  await page.screenshot({ path: path.join(tmp, d.slug + '.png'), omitBackground: true });
}
await browser.close();
execSync(`python3 -c "
import glob,os,sys
from PIL import Image
for f in glob.glob(sys.argv[1]+'/*.png'):
    Image.open(f).save(os.path.join(sys.argv[2],os.path.basename(f)[:-4]+'.webp'),quality=82,method=4)
" ${tmp} ${path.join(root, 'assets/food')}`);
fs.rmSync(tmp, { recursive: true });
console.log(`${dishes.length} drawings`);
