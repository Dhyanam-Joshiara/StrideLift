import math
import re

from shapely.affinity import scale, translate
from shapely.geometry import Point, Polygon, box
from shapely.ops import unary_union

FRONT_X, BACK_X = 129.5, 397
VIEW_W, VIEW_H = 535, 462
SPLIT_X = 258.5
EDGE = 2.7
GAP = 1.7


def curve(points, closed=True, steps=12):
    n = len(points)
    xy = [p[:2] for p in points]
    corner = [len(p) > 2 for p in points]
    out = []
    for i in range(n if closed else n - 1):
        a, b = xy[i], xy[(i + 1) % n]
        before = a if corner[i] or (not closed and i == 0) else xy[i - 1]
        after = b if corner[(i + 1) % n] or (not closed and i + 2 >= n) else xy[(i + 2) % n]
        ta = [(b[k] - before[k]) / 2 for k in (0, 1)]
        tb = [(after[k] - a[k]) / 2 for k in (0, 1)]
        span = math.dist(a, b)
        for t in (ta, tb):
            size = math.hypot(*t)
            if size > span * 1.15:
                t[0] *= span * 1.15 / size
                t[1] *= span * 1.15 / size
        for s in range(steps):
            u = s / steps
            h = (2 * u**3 - 3 * u**2 + 1, u**3 - 2 * u**2 + u, -2 * u**3 + 3 * u**2, u**3 - u**2)
            out.append(tuple(h[0] * a[k] + h[1] * ta[k] + h[2] * b[k] + h[3] * tb[k] for k in (0, 1)))
    return out


def blob(points):
    return Polygon(curve(points)).buffer(0)


def soften(shape, r=0.9):
    return shape.buffer(-r).buffer(r).buffer(r).buffer(-r)


def polygons(shape):
    if shape.is_empty:
        return []
    parts = shape.geoms if hasattr(shape, 'geoms') else [shape]
    return [p for p in parts if isinstance(p, Polygon) and p.area > 0.8]


def mirror(shape):
    return scale(shape, -1, 1, origin=(0, 0))


def both(shape):
    return unary_union([shape, mirror(shape)])


def place(shape, x):
    return translate(shape, x, 0)


def path(poly, tolerance=0.03):
    poly = poly.simplify(tolerance)
    rings = [poly.exterior, *poly.interiors]
    text = []
    for ring in rings:
        pts = [f'{x:.2f},{y:.2f}' for x, y in ring.coords[:-1]]
        text.append(f'M {pts[0]} L {" ".join(pts[1:])} Z')
    return ' '.join(text)


NUMBER = re.compile(r'[MCLZz]|-?\d+(?:\.\d+)?')


def parse(d, steps=10):
    tokens = NUMBER.findall(d)
    rings, ring, at, i, mode = [], [], (0, 0), 0, 'M'
    while i < len(tokens):
        if tokens[i].isalpha():
            mode = tokens[i]
            i += 1
            if mode in 'Zz':
                continue
        if mode in 'ML':
            at = (float(tokens[i]), float(tokens[i + 1]))
            i += 2
            if mode == 'M':
                if len(ring) > 2:
                    rings.append(ring)
                ring = [at]
                mode = 'L'
            else:
                ring.append(at)
        else:
            c = [float(v) for v in tokens[i:i + 6]]
            i += 6
            for s in range(1, steps + 1):
                u = s / steps
                w = ((1 - u)**3, 3 * u * (1 - u)**2, 3 * u * u * (1 - u), u**3)
                ring.append(tuple(w[0] * at[k] + w[1] * c[k] + w[2] * c[2 + k] + w[3] * c[4 + k] for k in (0, 1)))
            at = (c[4], c[5])
    if len(ring) > 2:
        rings.append(ring)
    out = Polygon()
    for r in rings:
        out = out.symmetric_difference(Polygon(r).buffer(0))
    return out


def halves(shape, line):
    cut = Polygon([*curve([(*line[0], 'c'), *line[1:-1], (*line[-1], 'c')], closed=False), line[-1], (line[-1][0], -20), (line[0][0], -20)]).buffer(0)
    edge = GAP / 2
    return shape.intersection(cut.buffer(-edge)), shape.difference(cut.buffer(edge))
