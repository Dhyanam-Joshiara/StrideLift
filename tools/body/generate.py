import re
import sys
from pathlib import Path

import man
import woman
from draft import figure
from shapes import *

CATALOG = Path(__file__).resolve().parents[2] / 'lib' / 'catalog'

AREAS = {
    'chest': ('chestMiddle', 'chestUpper', 'chestLower'),
    'shoulders': ('shoulderFront', 'shoulderSide', 'shoulderBack'),
    'back': ('backSides', 'backMiddle'),
    'biceps': ('bicepsFront', 'bicepsSide'),
    'triceps': ('tricepsOuter', 'tricepsInner', 'tricepsLong'),
    'quads': ('thighMid', 'thighOut', 'thighIn', 'thighInner'),
    'hamstrings': ('backThighOut', 'backThighIn'),
    'glutes': ('glutes', 'hipSide'),
    'calves': ('calfIn', 'shin', 'calfOut', 'calfDeep'),
}


def usual(muscle, x):
    return 'shoulderBack' if muscle == 'shoulders' and x == BACK_X else AREAS[muscle][0]


def split(fills, plan):
    areas = {n: [] for names in AREAS.values() for n in names}
    for muscle, names in AREAS.items():
        for shape in fills[muscle]:
            x = FRONT_X if shape.centroid.x < SPLIT_X else BACK_X
            whole = plan.WHOLE_FRONT if x == FRONT_X else plan.WHOLE_BACK
            masks = plan.MASKS_FRONT if x == FRONT_X else plan.MASKS_BACK
            local = place(shape, -x)
            owner = next((n for n in names for u, y in whole.get(n, []) if local.intersects(both(Point(u, y).buffer(0.6)))), None)
            if owner:
                areas[owner] += polygons(shape)
                continue
            rest = local
            for name in names:
                if name not in masks:
                    continue
                points = masks[name]
                mask = both(blob([(*p, 'c') if p[0] >= 45 or p[0] < 0 or i in (0, len(points) - 1) else p for i, p in enumerate(points)]))
                areas[name] += [place(p, x) for p in polygons(rest.intersection(mask))]
                rest = rest.difference(mask)
            areas[usual(muscle, x)] += [place(p, x) for p in polygons(rest)]
    del areas['shin']
    return areas


def hits(fills):
    out = {}
    for muscle, shapes in fills.items():
        others = unary_union([s for m, v in fills.items() if m != muscle for s in v])
        near = unary_union(shapes).buffer(1.6).difference(others)
        out[muscle] = [p.simplify(0.4) for p in polygons(near)]
    return out


def listing(name, shapes):
    rows = ''.join(f"  '{path(s)}',\n" for s in shapes)
    return f'const List<String> {name} = [\n{rows}];\n'


def table(name, groups, tolerance=0.03):
    rows = ''
    for key, shapes in groups.items():
        rows += f"  '{key}': [\n" + ''.join(f"    '{path(s, tolerance)}',\n" for s in shapes) + '  ],\n'
    return f'const Map<String, List<String>> {name} = {{\n{rows}}};\n'


def read_man():
    text = (CATALOG / 'body_svg.dart').read_text()
    block = re.search(r'muscleFills = \{(.*?)^\};', text, re.S | re.M)[1]
    return {
        k: [parse(d) for d in re.findall(r"r?'(M[^']*)'", v)]
        for k, v in re.findall(r"'(\w+)': \[(.*?)\n  \],", block, re.S)
    }


def main():
    base, hair, fills = figure()
    his = read_man()
    fills = {k: fills[k] for k in his}
    hers = split(fills, woman)
    (CATALOG / 'body_svg_female.dart').write_text('\n'.join([
        listing('femaleBaseLite', base),
        listing('femaleHair', hair),
        table('femaleFills', fills),
        table('femaleHits', hits(fills), 0.3),
    ]))
    (CATALOG / 'body_areas_svg.dart').write_text('\n'.join([
        table('maleAreas', split(his, man)),
        table('femaleAreas', hers),
    ]))
    print({k: len(v) for k, v in hers.items()})


if __name__ == '__main__':
    sys.exit(main())
