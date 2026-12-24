import woman
from shapes import *


def half(outline):
    return blob(outline).intersection(box(0, -10, 300, 500))


def muscles(outline, shapes):
    inner = both(half(outline)).buffer(-EDGE)
    right = inner.intersection(box(-0.01, -10, 300, 500))
    taken, out = Polygon(), []
    for name, points, *whole in shapes:
        s = blob(points).intersection(right).difference(taken.buffer(GAP))
        joined = bool(whole)
        s = soften(both(s) if joined else s, 0.7)
        for p in polygons(s):
            out.append((name, p, joined))
        taken = unary_union([taken, s])
    return out


def figure():
    base, hair, fills = [], [], {}
    for x, outline, shapes, locks in (
        (FRONT_X, woman.BODY_FRONT, woman.FRONT, woman.HAIR_FRONT),
        (BACK_X, woman.BODY_BACK, woman.BACK, woman.HAIR_BACK),
    ):
        body = unary_union([both(half(outline)), both(blob(woman.FACE))])
        base += [place(p, x) for p in polygons(body)]
        locks = both(blob(locks))
        hair += [place(p, x) for p in polygons(locks)]
        found = muscles(outline, shapes)
        if x == BACK_X:
            wide = max((f for f in found if f[0] == 'trapezius' and not f[2]), key=lambda f: f[1].area)
            top, middle = halves(wide[1], woman.TRAP_LINE)
            at = found.index(wide)
            found[at:at + 1] = [('trapezius', soften(p, 0.6), False) for p in polygons(top)] + [('back', soften(p, 0.6), False) for p in polygons(middle)]
        for name, whole, joined in found:
            p = max(polygons(whole.difference(locks.buffer(GAP))), key=lambda g: g.area)
            fills.setdefault(name, [])
            fills[name] += [place(p, x)] if joined else [place(mirror(p), x), place(p, x)]
    return base, hair, fills
