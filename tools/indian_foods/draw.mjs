// Draws assets/food/<slug>.webp for every dish in recipes.py, or with `spices` for every food in spices.py. Slugs after that draw only those. Needs Node with Playwright, and Python with Pillow.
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
const recipes = text.trim().split('\n').map((l) => l.split(' | ')).map((c) => ({ slug: c[0].trim(), art: c[6].trim() }));
const basics = [...fs.readFileSync(path.join(here, 'spices.py'), 'utf8').split('\nFOODS = {')[1].split('\n}\n')[0]
  .matchAll(/^ {4}'([a-z-]+)': \(.*'([a-z]+:[0-9a-f]{6}(?::[a-z])?)', '/gm)].map((m) => ({ slug: m[1], art: m[2] }));
const only = process.argv.slice(3);
const all = process.argv[2] === 'spices' ? basics : recipes;
const dishes = all.filter((d) => !only.length || only.includes(d.slug));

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
const dish = (inside) => `<ellipse cx="160" cy="176" rx="142" ry="136" fill="#b9b1a4"/><circle cx="160" cy="162" r="140" fill="#f6f2ea"/><circle cx="160" cy="164" r="116" fill="#d9d2c6"/><circle cx="160" cy="170" r="108" fill="#ebe6dc"/>` + inside;
const stick = `<g transform="rotate(-38 232 226)"><rect x="186" y="214" width="96" height="24" rx="8" fill="#9a5b2c" stroke="#6d3c18" stroke-width="4"/><path d="M194 224h80" stroke="#c98a52" stroke-width="5" stroke-linecap="round"/></g>`;
const pepper = (x, y) => `<circle cx="${x}" cy="${y}" r="13" fill="#3b2b22" stroke="#1f140e" stroke-width="3"/><circle cx="${x - 4}" cy="${y - 4}" r="3.5" fill="#8a7568"/>`;
const pod = (x, y, r, f) => `<g transform="translate(${x} ${y}) rotate(${r})"><ellipse rx="30" ry="16" fill="${f}" stroke="#3f4d22" stroke-width="3"/><path d="M-26 0H26" stroke="#3f4d22" stroke-width="3"/></g>`;
const redPod = `<g transform="translate(226 232) rotate(-34)"><path d="M-62 4C-30-22 24-20 54-4Q62 6 50 12C18 24-30 24-62 4Z" fill="#b0261c" stroke="#70140e" stroke-width="4"/><path d="M52 0q18-2 24-16" stroke="#6f7f35" stroke-width="9" fill="none" stroke-linecap="round"/></g>`;
const bay = (x, y, r, f) => `<g transform="translate(${x} ${y}) rotate(${r})"><path d="M-48 0Q0-34 50 0Q0 34-48 0Z" fill="${f}" stroke="#35521f" stroke-width="4"/><path d="M-48 0H44" stroke="#c4d89a" stroke-width="3"/></g>`;
const anise = `<g transform="translate(232 228)">${[...Array(8)].map((_, i) => `<path transform="rotate(${i * 45})" d="M-9-3Q-10-32 0-46Q10-32 9-3Z" fill="#8a4a26" stroke="#512a12" stroke-width="3"/>`).join('')}<circle r="9" fill="#6b3819"/></g>`;
const garnish = {
  a: stick + pepper(78, 236) + pepper(108, 252),
  b: anise + bay(92, 236, 28, '#6f8a3a'),
  c: redPod,
  d: redPod + pod(92, 238, 30, '#8fae62'),
  e: bay(226, 238, -34, '#4d8a38') + bay(184, 258, -4, '#5f9c46'),
  f: pod(224, 236, -32, '#8fae62') + pod(182, 260, -8, '#a2bf74') + stick.replace('rotate(-38 232 226)', 'rotate(34 90 232) translate(-142 6)'),
  g: redPod + bay(92, 236, 30, '#4d8a38'),
  h: stick + redPod.replace('226 232', '92 232').replace('rotate(-34)', 'rotate(34)'),
  i: pepper(226, 232) + pepper(200, 252) + pepper(244, 204) + pod(92, 238, 30, '#8fae62'),
  j: anise + pod(92, 238, 30, '#8fae62'),
};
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
  powder(col, tag) {
    const mound = 'M62 176Q84 138 118 112Q158 66 196 108Q238 138 258 176Q236 218 160 222Q84 218 62 176Z';
    return dish(`<path d="${mound}" fill="#${col}" stroke="${dark(col, 0.18)}" stroke-width="3"/><path d="M92 164Q118 124 158 100" stroke="${light(col, 0.3)}" stroke-width="14" stroke-linecap="round" fill="none" opacity=".75"/>` +
      scatter(90, 62, (x, y) => c(x, y + 6, 1.6 + rnd() * 2.6, rnd() > 0.5 ? dark(col, 0.22) : light(col, 0.22), 'opacity=".75"')) + (tag ? garnish[tag] : ''));
  },
  salt(col) {
    return draw.powder(col) + scatter(26, 58, (x, y) => `<rect x="${x - 6}" y="${y - 2}" width="${8 + rnd() * 8}" height="${8 + rnd() * 6}" rx="2" transform="rotate(${rnd() * 90} ${x} ${y})" fill="${light(col, 0.45)}" stroke="${dark(col, 0.2)}" stroke-width="1.5"/>`);
  },
  seeds(col, shape) {
    const one = (x, y) => {
      const turn = `transform="rotate(${rnd() * 180} ${x} ${y})"`, edge = `stroke="${dark(col, 0.35)}" stroke-width="1.6"`, f = rnd() > 0.5 ? '#' + col : light(col, 0.14);
      if (shape === 'l') return `<ellipse cx="${x}" cy="${y}" rx="13" ry="4.6" fill="${f}" ${edge} ${turn}/>`;
      if (shape === 'a') return `<rect x="${x - 8}" y="${y - 6.5}" width="16" height="13" rx="4" fill="${f}" ${edge} ${turn}/>`;
      return c(x, y, 7.5, f, edge) + c(x - 2, y - 2.5, 2, '#fff', 'opacity=".45"');
    };
    return dish(c(160, 164, 104, dark(col, 0.28), 'opacity=".45"') + scatter(shape === 'r' ? 230 : 210, 100, one));
  },
  paste(col) {
    return dish(c(160, 164, 100, '#' + col) + `<path d="M108 178q4-58 62-58t50 40q-8 34-42 28t-18-30q12-18 30-6" stroke="${dark(col, 0.2)}" stroke-width="13" stroke-linecap="round" fill="none"/><path d="M98 138q20-42 66-44" stroke="#fff" stroke-width="9" stroke-linecap="round" fill="none" opacity=".55"/>` + scatter(30, 82, (x, y) => c(x, y, 2.4, dark(col, 0.25), 'opacity=".55"')));
  },
  chili(col) {
    const pod = 'M-112 10C-60-34 40-34 92-10Q112 0 92 12C40 34-50 40-112 10Z';
    return [[146, 104, -22], [164, 172, 12], [142, 238, -10]].map(([x, y, r]) => `<g transform="translate(${x} ${y}) rotate(${r})"><path d="${pod}" transform="translate(3 9)" fill="${dark(col, 0.4)}"/><path d="${pod}" fill="#${col}"/><path d="M-70-8Q0-24 66-8" stroke="${light(col, 0.4)}" stroke-width="8" stroke-linecap="round" fill="none" opacity=".7"/><path d="M88-12q18 2 18 12t-18 12Z" fill="#6f7f35"/><path d="M102 0q24-2 32-22" stroke="#6f7f35" stroke-width="10" stroke-linecap="round" fill="none"/></g>`).join('');
  },
  pods(col) {
    return [[104, 106, -35], [216, 122, 28], [112, 218, 24], [218, 224, -40]].map(([x, y, r]) => `<g transform="translate(${x} ${y}) rotate(${r})"><path d="M-62 0Q-30-42 14-36Q52-28 66 0Q52 28 14 36Q-30 42-62 0Z" transform="translate(3 8)" fill="${dark(col, 0.4)}"/><path d="M-62 0Q-30-42 14-36Q52-28 66 0Q52 28 14 36Q-30 42-62 0Z" fill="#${col}" stroke="${dark(col, 0.2)}" stroke-width="3"/><path d="M-56 0Q0-24 60 0M-56 0Q0 24 60 0M-56 0H60" stroke="${dark(col, 0.25)}" stroke-width="4" fill="none" stroke-linecap="round"/><path d="M-30-18Q0-30 30-20" stroke="${light(col, 0.45)}" stroke-width="7" fill="none" stroke-linecap="round" opacity=".7"/></g>`).join('');
  },
  star(col) {
    const flower = (x, y, k, r) => `<g transform="translate(${x} ${y}) scale(${k}) rotate(${r})">` + [...Array(8)].map((_, i) => `<g transform="rotate(${i * 45})"><path d="M-22-8Q-30-70 0-112Q30-70 22-8Z" fill="#${col}" stroke="${dark(col, 0.35)}" stroke-width="5" stroke-linejoin="round"/><ellipse cx="0" cy="-52" rx="9" ry="22" fill="${light(col, 0.4)}"/><ellipse cx="0" cy="-54" rx="6" ry="13" fill="${dark(col, 0.3)}"/></g>`).join('') + c(0, 0, 22, dark(col, 0.2)) + '</g>';
    return flower(132, 138, 1, 8) + flower(232, 232, 0.66, 28);
  },
  sprig(col) {
    const blade = (x, y, r, k) => `<g transform="translate(${x} ${y}) rotate(${r}) scale(${k})"><path d="M0 0Q22-30 70-22Q96-10 108 0Q80 26 42 24Q14 18 0 0Z" fill="${rnd() > 0.5 ? '#' + col : light(col, 0.12)}" stroke="${dark(col, 0.25)}" stroke-width="3"/><path d="M6 0Q52-4 98 0" stroke="${light(col, 0.45)}" stroke-width="3" fill="none"/></g>`;
    return `<g transform="translate(20 34) scale(.88)"><path d="M60 296Q150 210 222 52" stroke="#5c7a2a" stroke-width="10" fill="none" stroke-linecap="round"/>` +
      [[98, 260, -8, 1.1], [92, 262, -130, 0.95], [138, 216, 4, 1.15], [134, 216, -138, 1.05], [172, 164, 8, 1.05], [170, 166, -144, 1.05], [200, 112, -2, 0.95], [199, 112, -140, 0.95], [221, 56, -62, 0.9]].map((p) => blade(...p)).join('') + '</g>';
  },
  tamarind(col) {
    const pod = 'M-100 30C-112 4-84-8-62-2C-52-34-16-36 4-22C22-48 66-40 74-14C104-16 112 18 88 30C66 40 56 20 36 30C14 52-16 40-24 28C-44 44-64 24-78 40Q-92 46-100 30Z';
    return [[160, 112, -20, 1.15], [164, 214, 14, 1.2]].map(([x, y, r, k]) => `<g transform="translate(${x} ${y}) rotate(${r}) scale(${k})"><path d="${pod}" transform="translate(3 8)" fill="${dark(col, 0.45)}"/><path d="${pod}" fill="#${col}" stroke="${dark(col, 0.25)}" stroke-width="3"/><path d="M-78 8Q-50 2-40-16M-14-12Q16-28 30-26M46-24Q62-22 68-4" stroke="${light(col, 0.35)}" stroke-width="7" stroke-linecap="round" fill="none" opacity=".75"/>` + [...Array(14)].map(() => c(rnd() * 150 - 75, rnd() * 36 - 10, 3, dark(col, 0.35), 'opacity=".5"')).join('') + '</g>').join('');
  },
  blocks(col) {
    return [[110, 196], [214, 204], [160, 116]].map(([x, y]) => `<path d="M${x - 52} ${y - 14}L${x - 30} ${y - 46}H${x + 34}L${x + 52} ${y - 14}L${x + 40} ${y + 46}H${x - 40}Z" fill="${dark(col, 0.18)}" stroke="${dark(col, 0.3)}" stroke-width="3" stroke-linejoin="round"/><path d="M${x - 52} ${y - 14}L${x - 30} ${y - 46}H${x + 34}L${x + 52} ${y - 14}Z" fill="${light(col, 0.28)}"/>` + [...Array(9)].map(() => c(x + rnd() * 70 - 35, y + rnd() * 46 - 6, 2 + rnd() * 3, light(col, 0.3), 'opacity=".55"')).join('')).join('');
  },
  oil(col) {
    const body = 'M128 82H192V108C192 128 236 138 236 180V272Q236 298 210 298H110Q84 298 84 272V180C84 138 128 128 128 108Z';
    return `<rect x="132" y="30" width="56" height="38" rx="8" fill="#8a5a34"/><rect x="122" y="62" width="76" height="24" rx="8" fill="#dfe5ee"/><path d="${body}" fill="#d7e3f1" opacity=".8"/><path d="M96 176Q160 160 224 176V270Q224 286 208 286H112Q96 286 96 270Z" fill="#${col}"/><ellipse cx="160" cy="176" rx="63" ry="10" fill="${light(col, 0.45)}"/><path d="M108 190V262" stroke="#fff" stroke-width="12" stroke-linecap="round" opacity=".6"/>`;
  },
  thali(col, bun) { return c(160, 164, 146, 'url(#st)') + c(160, 164, 132, '#cfd7e2') + c(112, 184, 74, '#7f8b9c') + c(112, 184, 66, '#' + col) + scatter(1, 1, () => '') + [...Array(8)].map(() => leaf(112 + rnd() * 80 - 40, 184 + rnd() * 80 - 40, '#4d9a3c')).join('') + `<rect x="98" y="168" width="28" height="22" rx="4" fill="#ffe9a3"/>` + [[206, 104], [232, 186]].map(([x, y]) => `<rect x="${x - 42}" y="${y - 32}" width="84" height="74" rx="22" fill="${dark(bun, 0.25)}"/><rect x="${x - 42}" y="${y - 40}" width="84" height="74" rx="22" fill="#${bun}"/><ellipse cx="${x - 8}" cy="${y - 20}" rx="24" ry="10" fill="#fff" opacity=".35"/>`).join(''); },
  gourd(col, shape) {
    const d = {
      b: 'M-128 6C-130-42-84-58-38-44C6-30 34-26 78-26Q118-24 118 0T78 28C34 30 6 40-38 52C-84 64-126 52-128 6Z',
      k: 'M-124 4C-92-42-40-54 10-48C62-44 104-28 126 0C104 30 60 48 8 50C-44 52-94 44-124 4Z',
      r: 'M-134 0C-120-34-70-40 0-36C64-34 116-28 132-4C118 26 62 36 0 38C-70 40-122 34-134 0Z',
      p: 'M-112 0C-70-52 66-54 112 0C66 54-70 52-112 0Z',
    }[shape];
    const one = (x, y, r, k) => {
      let more = '';
      if (shape === 'k') more = [...Array(34)].map((_, i) => `<ellipse cx="${-96 + (i % 12) * 17 + rnd() * 6}" cy="${-26 + Math.floor(i / 12) * 24 + rnd() * 8}" rx="8" ry="6" fill="${light(col, 0.22)}" stroke="${dark(col, 0.25)}" stroke-width="2"/>`).join('');
      if (shape === 'r') more = [-24, -8, 9, 25].map((q) => `<path d="M-122 ${q * 0.4}Q0 ${q * 1.5} 122 ${q * 0.4}" stroke="${dark(col, 0.32)}" stroke-width="6" fill="none"/>`).join('');
      if (shape === 'p') more = [-26, -9, 9, 26].map((q) => `<path d="M-104 0Q0 ${q * 2} 104 0" stroke="${light(col, 0.45)}" stroke-width="6" fill="none"/>`).join('');
      if (shape === 'b') more = `<path d="M-100-14Q-60-36-10-24" stroke="#fff" stroke-width="12" stroke-linecap="round" fill="none" opacity=".45"/>`;
      return `<g transform="translate(${x} ${y}) rotate(${r}) scale(${k})"><path d="${d}" transform="translate(3 10)" fill="${dark(col, 0.4)}"/><path d="${d}" fill="#${col}" stroke="${dark(col, 0.25)}" stroke-width="3"/>${more}<path d="M${shape === 'b' ? 114 : shape === 'p' ? 108 : 122}-2q18-2 24-16" stroke="#6f7f35" stroke-width="10" fill="none" stroke-linecap="round"/></g>`;
    };
    return shape === 'p' ? one(150, 92, -14, 0.92) + one(166, 168, 10, 0.92) + one(148, 242, -8, 0.92) : one(152, 112, -22, 1) + one(164, 216, -14, 1);
  },
  round(col) {
    return [[108, 118], [214, 122], [160, 216]].map(([x, y]) => c(x + 3, y + 8, 60, dark(col, 0.4)) + c(x, y, 60, '#' + col, `stroke="${dark(col, 0.2)}" stroke-width="3"`) +
      [-30, 0, 30].map((q) => `<path d="M${x} ${y - 58}Q${x + q * 2} ${y} ${x} ${y + 58}" stroke="${light(col, 0.28)}" stroke-width="4" fill="none" opacity=".7"/>`).join('') +
      c(x, y - 50, 8, '#6f6a35') + `<ellipse cx="${x - 22}" cy="${y - 22}" rx="16" ry="11" fill="#fff" opacity=".35" transform="rotate(-30 ${x - 22} ${y - 22})"/>`).join('');
  },
  root(col, smooth) {
    return [[106, 112, -26], [214, 128, 18], [150, 216, -6]].map(([x, y, r]) => `<g transform="translate(${x} ${y}) rotate(${r})"><ellipse cx="3" cy="9" rx="64" ry="50" fill="${dark(col, 0.4)}"/><ellipse rx="64" ry="50" fill="#${col}" stroke="${dark(col, 0.2)}" stroke-width="3"/>` +
      (smooth ? `<ellipse cx="-20" cy="-18" rx="26" ry="13" fill="#fff" opacity=".4"/>` : [-34, -14, 8, 30].map((q) => `<path d="M${q}-${44 - Math.abs(q) * 0.3}Q${q + 12} 0 ${q} ${44 - Math.abs(q) * 0.3}" stroke="${dark(col, 0.35)}" stroke-width="4" fill="none"/>`).join('')) + `</g>`).join('');
  },
  jack(col, green) {
    const rind = green ? '7f9a42' : '9a8a35';
    const d = 'M160 22C232 22 288 88 288 164S232 300 160 300S32 240 32 164S88 22 160 22Z';
    return `<path d="${d}" transform="translate(3 8)" fill="${dark(rind, 0.4)}"/><path d="${d}" fill="#${rind}" stroke="${dark(rind, 0.3)}" stroke-width="10" stroke-dasharray="10 7"/>` +
      `<path d="${d}" transform="translate(160 162) scale(.84) translate(-160 -162)" fill="${light(col, 0.5)}"/><rect x="146" y="74" width="28" height="176" rx="14" fill="${light(col, 0.75)}"/>` +
      ring(9, 74, (x, y, a) => `<g transform="translate(${x} ${y}) rotate(${a * 57.3})"><ellipse rx="34" ry="20" fill="#${col}" stroke="${dark(col, 0.2)}" stroke-width="3"/><ellipse cx="4" rx="15" ry="9" fill="${green ? '#fbf6e2' : '#9a6a35'}"/></g>`);
  },
  sticks(col) {
    return [[-26, 96], [-14, 150], [-32, 206], [-18, 246]].map(([r, y], i) => `<g transform="translate(160 ${y}) rotate(${r + i * 3})"><rect x="-140" y="-6" width="284" height="24" rx="12" fill="${dark(col, 0.4)}"/><rect x="-142" y="-13" width="284" height="24" rx="12" fill="${i % 2 ? '#' + col : light(col, 0.12)}"/><path d="M-132-5H132M-132 4H132" stroke="${dark(col, 0.25)}" stroke-width="3"/></g>`).join('');
  },
  coco(col) {
    const d = 'M160 74C236 74 276 126 270 190C264 256 220 296 160 296S56 256 50 190C44 126 84 74 160 74Z';
    return `<path d="${d}" transform="translate(3 8)" fill="#3f5f24"/><path d="${d}" fill="#7fae47"/><path d="M92 210q8 44 46 62" stroke="#b7d884" stroke-width="12" stroke-linecap="round" fill="none"/><ellipse cx="160" cy="102" rx="78" ry="34" fill="#f8f5ea"/><ellipse cx="160" cy="104" rx="58" ry="23" fill="#${col}"/><path d="M176 106L222 14" stroke="#e2574c" stroke-width="13" stroke-linecap="round"/>`;
  },
  pizza(col, veg) {
    let s = c(164, 170, 142, '#8a5522') + c(160, 162, 142, '#d9953f') + c(160, 162, 128, '#efb865') + c(160, 162, 114, '#c0392b') + `<path d="${blob(160, 162, 102, 0.09, 18)}" fill="#${col}"/>`;
    s += scatter(14, 84, (x, y) => c(x, y, 8 + rnd() * 9, light(col, 0.45), 'opacity=".9"')) + scatter(9, 88, (x, y) => c(x, y, 5 + rnd() * 6, '#d99a2b', 'opacity=".7"'));
    if (veg) {
      s += ring(6, 66, (x, y, a) => `<g transform="translate(${x} ${y}) rotate(${a * 57.3 + 20})"><path d="M-20 0C-20-24 18-24 20-2C22 20-20 24-20 0Z" fill="none" stroke="#2f8a35" stroke-width="10"/></g>`);
      s += [[160, 108], [112, 190], [208, 190], [160, 176]].map(([x, y]) => c(x, y, 15, '#d8362a', 'stroke="#8f1c14" stroke-width="3"') + c(x - 4, y - 4, 4, '#f59a8c')).join('');
      s += [[122, 128], [200, 132], [160, 220], [216, 160]].map(([x, y]) => c(x, y, 9, 'none', 'stroke="#2b2b2b" stroke-width="8"')).join('');
    } else {
      s += [[132, 112], [208, 150], [120, 190], [184, 214]].map(([x, y]) => leaf(x, y, '#3f8a34', 1.7)).join('');
    }
    return s + [0, 60, 120].map((a) => `<g transform="rotate(${a + 15} 160 162)"><path d="M24 162H296" stroke="#9a5a1e" stroke-width="7" stroke-linecap="round"/><path d="M40 166H280" stroke="#ffe9b0" stroke-width="2" opacity=".8"/></g>`).join('');
  },
  salad(col, cubed) {
    const cube = (x, y, f, edge) => `<g transform="translate(${x} ${y}) rotate(${rnd() * 90})"><rect x="-15" y="-14" width="30" height="30" rx="5" fill="${edge}"/><rect x="-15" y="-16" width="28" height="27" rx="5" fill="${f}"/></g>`;
    if (cubed) {
      const kinds = [['#cfe9a6', '#4d8a38'], ['#e0432f', '#8f1c14'], ['#b96a9c', '#70305c'], ['#cfe9a6', '#4d8a38'], ['#e0432f', '#8f1c14']];
      const spots = [...ring(11, 82, (x, y) => `${x},${y};`).split(';'), ...ring(6, 46, (x, y) => `${x},${y};`).split(';'), '160,160'].filter((v) => v).map((v) => v.split(',').map(Number));
      return katori(c(160, 164, 112, '#' + col) + spots.map(([x, y], i) => cube(x + rnd() * 10 - 5, y + rnd() * 10 - 5, ...kinds[i % 5])).join('') +
        [[128, 116], [206, 150], [140, 214], [180, 108], [108, 172], [190, 208]].map(([x, y]) => leaf(x, y, '#3f9a34', 1.3)).join(''));
    }
    const lettuce = (x, y, r) => `<path d="${blob(x, y, r, 0.32, 13)}" fill="#${col}" stroke="${dark(col, 0.25)}" stroke-width="4"/><path d="M${x - r * 0.6} ${y + r * 0.3}Q${x} ${y} ${x + r * 0.5} ${y - r * 0.4}" stroke="${light(col, 0.5)}" stroke-width="5" fill="none" stroke-linecap="round"/>`;
    const cucumber = (x, y) => c(x + 2, y + 5, 33, '#2f5a22') + c(x, y, 33, '#3f7a2e') + c(x, y, 27, '#dcf0b8') + c(x, y, 13, '#c4e096') + ring(6, 9, (a, b) => `<ellipse cx="${a - 160 + x}" cy="${b - 160 + y}" rx="2.6" ry="4" fill="#f7fbe8"/>`);
    const tomato = (x, y) => c(x + 2, y + 5, 30, '#8f1c14') + c(x, y, 30, '#e0432f') + c(x, y, 22, '#f0705c') + [0, 120, 240].map((a) => `<path transform="rotate(${a} ${x} ${y})" d="M${x} ${y}L${x} ${y - 22}" stroke="#e0432f" stroke-width="5"/>`).join('') + [60, 180, 300].map((a) => `<ellipse transform="rotate(${a} ${x} ${y})" cx="${x}" cy="${y - 12}" rx="4" ry="6" fill="#fbd9a0"/>`).join('');
    const onion = (x, y) => c(x, y, 27, 'none', 'stroke="#9c4a86" stroke-width="9"') + c(x, y, 27, 'none', 'stroke="#f4e3ef" stroke-width="3"') + c(x + 3, y + 2, 13, 'none', 'stroke="#9c4a86" stroke-width="6"');
    return dish(lettuce(108, 112, 50) + lettuce(218, 196, 52) + lettuce(108, 212, 40) + lettuce(214, 106, 40) +
      cucumber(128, 134) + cucumber(98, 176) + cucumber(186, 214) + tomato(206, 130) + tomato(142, 204) + tomato(176, 108) + onion(160, 164) + onion(216, 170));
  },
  omelette(col) {
    const d = 'M24 196C28 96 88 62 160 62S292 96 296 196Q300 226 270 228Q160 240 50 228Q20 226 24 196Z';
    return `<g transform="rotate(-12 160 160)"><path d="${d}" transform="translate(5 22)" fill="${dark(col, 0.42)}"/><path d="${d}" transform="translate(2 12)" fill="${dark(col, 0.12)}"/><path d="${d}" fill="#${col}" stroke="${dark(col, 0.28)}" stroke-width="5"/>` +
      `<path d="M46 214Q160 232 274 214" stroke="${dark(col, 0.35)}" stroke-width="7" fill="none" stroke-linecap="round"/><path d="M62 160C78 112 112 92 150 88" stroke="${light(col, 0.55)}" stroke-width="14" fill="none" stroke-linecap="round" opacity=".8"/>` +
      [[206, 128, 22], [116, 180, 18], [240, 186, 16]].map(([x, y, r]) => `<ellipse cx="${x}" cy="${y}" rx="${r}" ry="${r * 0.6}" fill="#c77f23" opacity=".5"/>`).join('') +
      [[150, 130], [188, 172], [96, 148], [232, 150], [142, 196], [176, 104], [80, 196], [210, 204]].map(([x, y]) => leaf(x, y, '#3f8a34', 1.25)).join('') +
      [[122, 122], [164, 164], [216, 176], [90, 176]].map(([x, y]) => c(x, y, 5.5, '#d8362a')).join('') + '</g>';
  },
  soda(col, lemon) {
    const ice = (x, y, r) => `<rect x="${x - 23}" y="${y - 23}" width="46" height="46" rx="11" fill="#fff" opacity=".42" stroke="#fff" stroke-width="4" transform="rotate(${r} ${x} ${y})"/>`;
    const bubble = (x, y, r) => c(x, y, r, 'none', 'stroke="#fff" stroke-width="3.5" opacity=".85"');
    return `<path d="M76 24H244L224 278Q222 298 200 298H120Q98 298 96 278Z" fill="#d7e3f1" opacity=".75"/><path d="M84 74H236L220 272Q218 288 200 288H120Q102 288 100 272Z" fill="#${col}"/><ellipse cx="160" cy="74" rx="76" ry="16" fill="${light(col, 0.55)}"/>` +
      ice(136, 98, -16) + ice(188, 118, 22) + ice(152, 152, 12) +
      [[132, 206, 9], [190, 232, 7], [164, 254, 11], [196, 180, 5], [140, 246, 5], [176, 208, 4]].map((p) => bubble(...p)).join('') +
      `<path d="M106 104L118 258" stroke="#fff" stroke-width="12" stroke-linecap="round" opacity=".55"/>` +
      (lemon ? `<g transform="translate(232 62)">` + c(0, 0, 46, '#e9b31f') + c(0, 0, 37, '#fff6c2') + [0, 60, 120, 180, 240, 300].map((a) => `<path transform="rotate(${a})" d="M0-5L-14-31Q0-37 14-31Z" fill="#f5cf35"/>`).join('') + '</g>' : '');
  },
  shaker(col) {
    return `<rect x="166" y="14" width="52" height="34" rx="12" fill="#2b3446"/><rect x="80" y="40" width="160" height="50" rx="16" fill="#3b4660"/><rect x="92" y="50" width="136" height="10" rx="5" fill="#fff" opacity=".18"/>` +
      `<path d="M84 90H236L224 278Q222 300 200 300H120Q98 300 96 278Z" fill="#d7e3f1" opacity=".85"/><path d="M90 134H230L218 274Q216 290 200 290H120Q104 290 102 274Z" fill="#${col}" stroke="${dark(col, 0.18)}" stroke-width="3"/><ellipse cx="160" cy="134" rx="70" ry="10" fill="${light(col, 0.5)}"/>` +
      [166, 194, 222, 250].map((y, i) => `<path d="M${218 - i * 2} ${y}h-${i % 2 ? 22 : 34}" stroke="#4a5570" stroke-width="6" stroke-linecap="round"/>`).join('') +
      `<path d="M112 108L124 268" stroke="#fff" stroke-width="13" stroke-linecap="round" opacity=".65"/>`;
  },
  pickle(col, lemon) {
    return katori(c(160, 164, 112, '#' + col) + scatter(26, 98, (x, y) => c(x, y, 3 + rnd() * 3, rnd() > 0.5 ? '#3a2214' : '#e8c14a')) +
      ring(6, 58, (x, y, a) => `<g transform="translate(${x} ${y}) rotate(${a * 57.3})">` + (lemon ? `<path d="M-32 8A33 33 0 0 1 32 8Z" fill="#e9b93a" stroke="${dark(col, 0.35)}" stroke-width="4"/><path d="M-22 4A22 22 0 0 1 22 4Z" fill="#f6dc8a"/>` : `<rect x="-28" y="-18" width="56" height="36" rx="9" fill="#c9862c" stroke="${dark(col, 0.4)}" stroke-width="4"/><path d="M-18 12H18" stroke="#5e7a2c" stroke-width="7" stroke-linecap="round"/>`) + `</g>`) +
      `<path d="M84 122A92 92 0 0 1 150 74" stroke="#fff" stroke-width="7" stroke-linecap="round" fill="none" opacity=".45"/>`);
  },
  snack(col, mixed) {
    const line = (x, y) => `<path d="M${x - 22} ${y}q11 ${-16 + rnd() * 10} 22 0t22 ${rnd() * 8}" transform="rotate(${rnd() * 180} ${x} ${y})" stroke="${rnd() > 0.5 ? '#' + col : dark(col, 0.16)}" stroke-width="7" stroke-linecap="round" fill="none"/>`;
    return katori(c(160, 164, 112, dark(col, 0.32)) + scatter(130, 98, line) + (mixed ? scatter(15, 88, (x, y) => c(x, y, 11, '#c98a52', 'stroke="#7d4a22" stroke-width="3"')) + scatter(13, 88, (x, y) => c(x, y, 9, '#7fa045', 'stroke="#4c6a22" stroke-width="3"')) : ''));
  },
  sandwich(col, fill) {
    const one = (x, y, r) => `<g transform="translate(${x} ${y}) rotate(${r})"><path d="M-112 62L0-72L112 62Z" transform="translate(4 24)" fill="${dark(col, 0.35)}" stroke="${dark(col, 0.35)}" stroke-width="18" stroke-linejoin="round"/><path d="M-112 62L0-72L112 62Z" transform="translate(0 12)" fill="#${fill}" stroke="#${fill}" stroke-width="18" stroke-linejoin="round"/><path d="M-112 62L0-72L112 62Z" fill="#${col}" stroke="${dark(col, 0.2)}" stroke-width="14" stroke-linejoin="round"/><path d="M-70 42L0-42L70 42Z" fill="${light(col, 0.3)}"/></g>`;
    return one(140, 108, -10) + one(178, 214, 12);
  },
  strips(col) {
    return [[76, -16], [128, 6], [182, -6], [236, 14]].map(([x, r]) => `<g transform="rotate(${r} ${x} 160)"><rect x="${x - 21}" y="40" width="46" height="250" rx="20" fill="${dark(col, 0.35)}"/><rect x="${x - 24}" y="30" width="46" height="250" rx="20" fill="#${col}" stroke="${dark(col, 0.2)}" stroke-width="3"/>` + [...Array(14)].map(() => c(x - 14 + rnd() * 28, 48 + rnd() * 212, 2 + rnd() * 3, dark(col, 0.4), 'opacity=".55"')).join('') + `</g>`).join('');
  },
  chips(col) {
    return [[108, 112, -30], [214, 106, 20], [224, 208, 60], [100, 212, 15], [162, 164, -12]].map(([x, y, r]) => `<g transform="translate(${x} ${y}) rotate(${r})"><ellipse cx="3" cy="9" rx="66" ry="50" fill="${dark(col, 0.35)}"/><ellipse rx="66" ry="50" fill="#${col}" stroke="${dark(col, 0.15)}" stroke-width="4"/><path d="M-36-10Q0-34 38-6" stroke="${light(col, 0.5)}" stroke-width="9" fill="none" stroke-linecap="round"/></g>`).join('');
  },
  rusk(col) {
    return [[132, 132, -12], [186, 200, 9]].map(([x, y, r]) => `<g transform="translate(${x} ${y}) rotate(${r})"><rect x="-108" y="-52" width="222" height="122" rx="34" fill="${dark(col, 0.42)}"/><rect x="-111" y="-62" width="222" height="122" rx="34" fill="${dark(col, 0.18)}"/><rect x="-97" y="-49" width="194" height="96" rx="24" fill="#${col}"/>` +
      [...Array(26)].map(() => `<ellipse cx="${-82 + rnd() * 164}" cy="${-38 + rnd() * 74}" rx="${3 + rnd() * 5}" ry="${2 + rnd() * 3}" fill="${dark(col, 0.28)}" opacity=".6"/>`).join('') + `</g>`).join('');
  },
  scales(col) {
    const bump = (x, y, r) => c(x + 1, y + 4, r, dark(col, 0.42)) + c(x, y, r, '#' + col, `stroke="${dark(col, 0.25)}" stroke-width="3"`) + `<ellipse cx="${x - r * 0.3}" cy="${y - r * 0.35}" rx="${r * 0.36}" ry="${r * 0.22}" fill="#fff" opacity=".35"/>`;
    let s = c(163, 176, 122, dark(col, 0.45));
    for (const [n, R, r] of [[15, 104, 27], [11, 70, 27], [6, 35, 26]]) s += ring(n, R, (x, y) => bump(x, y + 6, r));
    return s + bump(160, 166, 26) + `<path d="M160 60q2-24 20-34" stroke="#6b5a2c" stroke-width="12" stroke-linecap="round" fill="none"/>`;
  },
  mace(col) {
    const one = (x, y, r, k) => `<g transform="translate(${x} ${y}) rotate(${r}) scale(${k})">` + [-64, -40, -18, 4, 26, 50].map((q, i) => `<path d="M0 60Q${q * 1.5} ${10 - i % 2 * 12} ${q} -${70 + (i % 3) * 14}Q${q * 0.4 + 14} ${-14} 0 60Z" fill="${i % 2 ? '#' + col : light(col, 0.18)}" stroke="${dark(col, 0.3)}" stroke-width="4"/>`).join('') + `</g>`;
    return one(112, 130, -16, 1.05) + one(216, 142, 20, 0.95) + one(164, 240, 4, 0.9);
  },
  egg(col) {
    const d = 'M0-84C46-84 70-26 70 12C70 54 40 80 0 80S-70 54-70 12C-70-26-46-84 0-84Z';
    const half = `<g transform="translate(214 196) rotate(16)"><path d="${d}" transform="translate(3 9)" fill="${dark(col, 0.3)}"/><path d="${d}" fill="#fffdf6" stroke="${dark(col, 0.12)}" stroke-width="3"/>` + c(0, 16, 38, '#f3b431') + c(-10, 6, 12, '#f9d06f') + `</g>`;
    return `<g transform="translate(116 124) rotate(-14)"><path d="${d}" transform="translate(3 9)" fill="${dark(col, 0.3)}"/><path d="${d}" fill="#${col}" stroke="${dark(col, 0.12)}" stroke-width="3"/><ellipse cx="-24" cy="-26" rx="14" ry="24" fill="#fff" opacity=".9"/></g>` + half;
  },
  fillet(col) {
    const d = 'M44 190C30 128 88 66 168 58C238 52 290 92 284 152C278 214 220 262 142 262C88 262 54 236 44 190Z';
    return `<path d="${d}" transform="translate(3 10)" fill="${dark(col, 0.42)}"/><path d="${d}" fill="#${col}" stroke="${dark(col, 0.2)}" stroke-width="4"/>` +
      [0, 1, 2, 3].map((i) => `<path d="M${84 + i * 46} ${218 - i * 8}L${128 + i * 40} ${96 - i * 3}" stroke="${dark(col, 0.5)}" stroke-width="12" stroke-linecap="round" opacity=".75"/>`).join('') + scatter(9, 84, (x, y) => leaf(x, y, '#5a9a3c'));
  },
  pasta(col) {
    const tube = (x, y) => `<g transform="translate(${x} ${y}) rotate(${rnd() * 180})"><rect x="-26" y="-10" width="52" height="22" rx="7" fill="${rnd() > 0.5 ? '#' + col : light(col, 0.18)}" stroke="${dark(col, 0.28)}" stroke-width="3"/><path d="M-16-3H16M-16 5H16" stroke="${dark(col, 0.16)}" stroke-width="2.5"/></g>`;
    return katori(c(160, 164, 112, dark(col, 0.2)) + scatter(46, 86, tube) + scatter(6, 70, (x, y) => leaf(x, y, '#4d9a3c', 1.1)));
  },
  beans(col) {
    return katori(c(160, 164, 112, dark(col, 0.35)) + scatter(70, 94, (x, y) => `<ellipse cx="${x}" cy="${y}" rx="16" ry="12" fill="${rnd() > 0.5 ? '#' + col : light(col, 0.14)}" stroke="${dark(col, 0.32)}" stroke-width="3" transform="rotate(${rnd() * 180} ${x} ${y})"/>` + c(x - 4, y - 4, 3, '#fff', 'opacity=".5"')));
  },
};

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'dishes-'));
const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 320, height: 320 } });
for (const d of dishes) {
  seed = 7919 * (all.indexOf(d) + 1);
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
