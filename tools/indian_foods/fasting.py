"""Writes lib/catalog/fasting_foods.dart: foods usual on a fruit or vrat day, and foods usually left out. See README.md."""

from pathlib import Path

from recipes import DISHES

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'lib/catalog/fasting_foods.dart'

FASTING = """
whole-milk 2-milk skim-milk toned-milk plain-yogurt greek-yogurt plain-skim-milk-yogurt yogurt cottage-cheese
butter ghee heavy-cream khoya condensed-milk
potato boiled-potato sweet-potato boiled-sweet-potato bottle-gourd pumpkin cucumber taro-root
buckwheat kuttu-atta rajgira singhara-atta samak
almonds walnuts peanuts pistachio roasted-pistachios cashew roasted-almonds sliced-almonds almond-butter
mixed-nuts chestnut roasted-chestnuts desiccated-coconut peanut-butter
sugar brown-sugar powdered-sugar jaggery honey potato-chips pink-himalayan-salt cumin black-pepper
water coconut-water orange-juice apple-juice pineapple-juice espresso instant-espresso-powder cold-brew-coffee
black-tea green-tea tea-leaves
""".split()

LEFT_OUT = """
onion red-onion spring-onion green-onion shallot leek garlic garlic-powder onion-powder ginger-garlic-paste salt
beer red-wine white-wine rose-wine vermouth rum vodka gin whiskey brandy
""".split()

LEFT_OUT_CATS = {'grain', 'bakery', 'legume', 'meat', 'fish', 'egg'}

NEUTRAL = set("""
vegetable-oil groundnut-oil coconut-oil salt water green-chili cilantro ginger-root green-cardamom saffron lemon-juice
""".split())

MANY = """
samak kuttu-atta buckwheat cottage-cheese =paneer tomato black-tea green-tea tea-leaves espresso
instant-espresso-powder cold-brew-coffee masala-chai chai-no-sugar lemon-tea filter-coffee cold-coffee
""".split()

EXTRA_OK = {'sago', 'makhana'}


def main():
    lines = (ROOT / 'assets/data/foods.tsv').read_text(encoding='utf8').rstrip('\n').split('\n')
    head = lines[0].split('\t')
    cats = {r['id'][2:]: r['cat'] for r in (dict(zip(head, line.split('\t'))) for line in lines[1:])}
    recipes = {}
    for line in DISHES.strip().splitlines():
        parts = [x.strip() for x in line.split(' | ')]
        recipes[parts[0]] = [i.rsplit(':', 1)[0] for i in parts[7].split()]

    def leaves(slug):
        for name in recipes[slug]:
            if name[0] == '=':
                yield name[1:]
                yield from leaves(name[1:])
            else:
                yield name

    missing = (set(FASTING) | set(LEFT_OUT) | NEUTRAL) - set(cats)
    if missing:
        raise SystemExit(f'not in the food table: {sorted(missing)}')
    fasting = set(FASTING) | {s for s, c in cats.items() if c == 'fruit'}
    left = set(LEFT_OUT) | {s for s, c in cats.items() if c in LEFT_OUT_CATS and s not in fasting}
    many = {m for m in MANY if m[0] != '='}

    for slug in recipes:
        parts = [n for n in leaves(slug) if n not in recipes]
        names = {n.lstrip('+') for n in parts}
        if any((n in left and n != 'salt') or (n.startswith('+') and n[1:] not in EXTRA_OK) for n in names | set(parts)):
            left.add(slug)
        elif names <= fasting | NEUTRAL | EXTRA_OK:
            fasting.add(slug)
            used = set(leaves(slug)) | {slug}
            if used & {m.lstrip('=') for m in MANY}:
                many.add(slug)

    ids = {'a:' + s for s in fasting}
    out = {'a:' + s for s in left}
    dishes = (ROOT / 'assets/data/dishes.tsv').read_text(encoding='utf8').strip().split('\n')[1:]
    for line in dishes:
        cells = line.split('\t')
        slugs = {i.split(':')[0] for i in cells[-1].split()}
        if slugs & left:
            out.add('d:' + cells[0])
        elif slugs <= fasting:
            ids.add('d:' + cells[0])

    def block(name, values):
        return f'const {name} = <String>{{\n' + ''.join(f"  '{v}',\n" for v in sorted(values)) + '};\n'

    OUT.write_text('\n'.join([
        block('kFastingFoods', ids),
        block('kNotOnFast', out),
        block('kFastingForMany', {'a:' + s for s in many if s in fasting}),
        'bool isFastingFood(String id) => kFastingFoods.contains(id);\n',
        'bool notOnFast(String id) => kNotOnFast.contains(id);\n',
        'bool usualForManyOnly(String id) => kFastingForMany.contains(id);\n',
    ]), encoding='utf8')
    print(len(ids), 'usual,', len(out), 'left out,', len(many), 'for many')


if __name__ == '__main__':
    main()
