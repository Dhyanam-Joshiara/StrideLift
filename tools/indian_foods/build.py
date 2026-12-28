"""Writes the Indian foods into assets/data/foods.tsv. Safe to run again: old rows are replaced."""

import sys
from pathlib import Path

from recipes import DISHES, EXTRA, WHEY

ROOT = Path(__file__).resolve().parents[2]
TSV = ROOT / 'assets/data/foods.tsv'
KEYS = ['p', 'c', 'f', 'fi', 'su', 'na', 'sa', 'mu', 'po', 'an']
DRINKS = {'cup', 'glass'}


def parse():
    for line in DISHES.strip().splitlines():
        slug, name, hindi, kind, grams, cooked, art, items = [x.strip() for x in line.split(' | ')]
        yield dict(slug=slug, name=name, hindi=hindi, kind=kind, grams=float(grams), cooked=float(cooked),
                   art=art, items=[(k, float(v)) for k, v in (i.rsplit(':', 1) for i in items.split())])


def num(text):
    return float(text) if text else 0.0


def compose(dish, base, done):
    total = dict.fromkeys(KEYS, 0.0)
    unknown = set()
    for name, grams in dish['items']:
        if name[0] == '+':
            _, p, c, f, fi, su, na, sa, mu, po = EXTRA[name[1:]]
            source = dict(p=p, c=c, f=f, fi=fi, su=su, na=na, sa=sa, mu=mu, po=po, an=0)
        else:
            source = done[name[1:]] if name[0] == '=' else base[name]
        unknown |= {k for k in KEYS if source[k] is None} | source.get('unknown', set())
        for k in KEYS:
            total[k] += (source[k] or 0) * grams / 100 * (WHEY.get(k, 1) if dish['slug'] == 'paneer' else 1)
    per = {k: v * 100 / dish['cooked'] for k, v in total.items()}
    per['k'] = 4 * per['p'] + 4 * max(0, per['c'] - per['fi']) + 2 * per['fi'] + 9 * per['f']
    per['unknown'] = unknown
    return per


def main():
    lines = TSV.read_text(encoding='utf8').rstrip('\n').split('\n')
    head = lines[0].split('\t')
    rows = [dict(zip(head, line.split('\t'))) for line in lines[1:]]
    if 'hi' not in head:
        head.insert(head.index('k'), 'hi')
    dishes = list(parse())
    ours = {'a:' + d['slug'] for d in dishes}
    rows = [r for r in rows if r.get('cat') != 'indian']
    clash = ours & {r['id'] for r in rows}
    if clash:
        sys.exit(f'already in the library: {sorted(clash)}')
    base = {r['id'][2:]: {k: num(r.get(k, '')) for k in KEYS} for r in rows}
    order = sorted(dishes, key=lambda d: any(n[0] == '=' for n, _ in d['items']))
    done = {}
    for d in order:
        done[d['slug']] = compose(d, base, done)
    langs = head[1:head.index('k')]
    for d in dishes:
        per = done[d['slug']]
        row = {l: d['name'].split(' (')[0] for l in langs}
        row.update(id='a:' + d['slug'], en=d['name'], hi=d['hindi'], kind=d['kind'], g=f"{d['grams']:g}", cat='indian',
                   ax='1', ml='1' if d['kind'] in DRINKS else '')
        for k in KEYS + ['k']:
            row[k] = '' if k in per['unknown'] else f'{round(per[k], 0 if k in ("k", "na") else 1):g}'
        rows.append(row)
    TSV.write_text('\n'.join(['\t'.join(head)] + ['\t'.join(r.get(h, '') for h in head) for r in rows]) + '\n',
                   encoding='utf8')
    for d in dishes:
        v = done[d['slug']]
        print(f"{d['name'][:26]:26} per 100 g {v['k']:4.0f} kcal P{v['p']:5.1f} C{v['c']:5.1f} F{v['f']:5.1f}"
              f" | {d['grams']:g} g = {v['k'] * d['grams'] / 100:4.0f} kcal")


if __name__ == '__main__':
    main()
