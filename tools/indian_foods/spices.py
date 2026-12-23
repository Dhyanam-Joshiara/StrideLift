"""Writes the spices and kitchen basics into assets/data/foods.tsv. Safe to run again: old rows are replaced."""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TSV = ROOT / 'assets/data/foods.tsv'
SOURCES = Path(__file__).with_name('spices_sources.tsv')
KEYS = ['k', 'p', 'c', 'f', 'fi', 'su', 'na', 'sa', 'mu', 'po']

# USDA National Nutrient Database SR28, per 100 g: k p c f fi su na(mg) sa mu po
SR = {
    '02002': ('ANISE SEED', 337, 17.6, 50.02, 15.9, 14.6, 0, 16, 0.586, 9.78, 3.15),
    '02006': ('SPICES,CARDAMOM', 311, 10.76, 68.47, 6.7, 28, 0, 18, 0.68, 0.87, 0.43),
    '02013': ('CORIANDER SEED', 298, 12.37, 54.99, 17.77, 41.9, 0, 35, 0.99, 13.58, 1.75),
    '02018': ('FENNEL SEED', 345, 15.8, 52.29, 14.87, 39.8, 0, 88, 0.48, 9.91, 1.69),
    '02019': ('FENUGREEK SEED', 323, 23, 58.35, 6.41, 24.6, 0, 67, 1.46, 0, 0),
    '02024': ('SPICES,MUSTARD SD,GROUND', 508, 26.08, 28.09, 36.24, 12.2, 6.79, 13, 1.989, 22.518, 10.088),
    '02028': ('PAPRIKA', 282, 14.14, 53.99, 12.89, 34.9, 10.34, 68, 2.14, 1.695, 7.766),
    '02033': ('POPPY SEED', 525, 17.99, 28.13, 41.56, 19.5, 2.99, 26, 4.517, 5.982, 28.569),
    '04042': ('OIL,PNUT,SALAD OR COOKING', 884, 0, 0, 100, 0, 0, 0, 16.9, 46.2, 32),
    '04583': ('OIL,MUSTARD', 884, 0, 0, 100, 0, 0, 0, 11.582, 59.187, 21.23),
    '09322': ('TAMARINDS,RAW', 239, 2.8, 62.5, 0.6, 5.1, 38.8, 28, 0.272, 0.181, 0.059),
    '11670': ('PEPPERS,HOT CHILI,GRN,RAW', 40, 2, 9.46, 0.2, 1.5, 5.1, 7, 0.021, 0.011, 0.109),
    '11962': ('PEPPERS,HOT CHILE,SUN-DRIED', 324, 10.58, 69.86, 5.81, 28.7, 41.06, 91, 0.813, 0.468, 3.079),
    '16080': ('MUNG BNS,MATURE SEEDS,RAW', 347, 23.86, 62.62, 1.15, 16.3, 6.6, 15, 0.348, 0.161, 0.384),
    '16083': ('MUNGO BNS,MATURE SEEDS,RAW', 341, 25.21, 58.99, 1.64, 18.3, 0, 38, 0.114, 0.085, 1.071),
    '16101': ('PIGEON PEAS (RED GM),MATURE SEEDS,RAW', 343, 21.7, 62.78, 1.49, 15, 0, 17, 0.33, 0.012, 0.814),
    '16144': ('LENTILS,PINK OR RED,RAW', 358, 23.91, 63.1, 2.17, 10.8, 0, 7, 0.379, 0.5, 1.137),
    '20061': ('RICE FLR,WHITE,UNENR', 366, 5.95, 80.13, 1.42, 2.4, 0.12, 0, 0.386, 0.442, 0.379),
}

# Published values that SR28 does not have: k p c(with fibre) f fi su na, and where they were read.
# IFCT 2017 lists carbohydrate without fibre, so fibre is added back.
OTHER = {
    'ifct-jaggery': (354, 1.85, 84.87, 0.16, 0, 0, 0, 'IFCT 2017 I001 jaggery, cane, as quoted by nnwa.in and beyourowncoach.in; sodium not listed'),
    'ifct-poha': (354, 7.44, 80.21, 1.14, 3.46, 0, 0, 'IFCT 2017 A011 rice flakes, as quoted by nnwa.in and nyus.in; sodium not listed'),
    'ifct-chana-dal': (329, 21.55, 61.87, 5.31, 15.15, 0, 0, 'IFCT 2017 B001 Bengal gram dal, as quoted by organicmandya.com and nyus.in; sodium not listed'),
    'ifct-curry-leaves': (64, 7.41, 21.34, 1.06, 16.83, 0, 0, 'IFCT 2017 curry leaves, as quoted by nnwa.in and cowberry.com; sodium not listed'),
    'ifct-ajwain': (357, 15.9, 45.13, 21.1, 20.6, 0, 29, 'IFCT 2017 ajowan seeds, as quoted by nnwa.in'),
    'ifct-hing': (332, 6.34, 77.08, 1.26, 5.13, 0, 0, 'IFCT 2017 asafoetida, as quoted by clinicwala.com and nnwa.in; sodium not listed'),
    'label-amchur': (340, 2.8, 64, 8, 0, 0, 0, 'Pack label of MDH and TRS amchur, as listed by worldfoodshop.com; fibre and sodium not listed'),
    'label-black-salt': (0, 0, 0, 0, 0, 0, 36250, 'Pack label of kala namak sold by sabziwala.se: 36250 mg sodium per 100 g'),
}

# slug: (name, category, portion, grams, source, art, search words)
FOODS = {
    'green-chili': ('Green Chili', 'veg', 'unit', 5, '11670', 'chili:3f8f2f', 'hari mirch,green chilli,mirchi,हरी मिर्च'),
    'curry-leaves': ('Curry Leaves', 'spice', 'handful', 5, 'ifct-curry-leaves', 'sprig:2f6b2a', 'kadi patta,curry patta,karuveppilai,करी पत्ता'),
    'ginger-garlic-paste': ('Ginger Garlic Paste', 'spice', 'tsp', 5, 'mix', 'paste:e3d3a0', 'adrak lehsun paste,lahsun,अदरक लहसुन पेस्ट'),
    'tamarind': ('Tamarind', 'fruit', 'tbsp', 7.5, '09322', 'tamarind:7a4524', 'imli,इमली'),
    'mustard-seeds': ('Mustard Seeds', 'spice', 'tsp', 3, '02024', 'seeds:33241c:r', 'rai,sarson,राई,सरसों'),
    'coriander-powder': ('Coriander Powder', 'spice', 'tsp', 1.8, '02013', 'powder:a58a4c', 'dhania powder,coriander seeds,sabut dhania,धनिया पाउडर'),
    'green-cardamom': ('Green Cardamom', 'spice', 'unit', 0.3, '02006', 'pods:8fae62', 'elaichi,choti elaichi,इलायची'),
    'black-cardamom': ('Black Cardamom', 'spice', 'unit', 1.5, '02006', 'pods:5a4334', 'badi elaichi,moti elaichi,बड़ी इलायची'),
    'star-anise': ('Star Anise', 'spice', 'unit', 1.5, '02002', 'star:8a4a26', 'chakri phool,चक्र फूल'),
    'fennel-seeds': ('Fennel Seeds', 'spice', 'tsp', 2, '02018', 'seeds:9aad5a:l', 'saunf,sonf,सौंफ'),
    'fenugreek-seeds': ('Fenugreek Seeds', 'spice', 'tsp', 3.7, '02019', 'seeds:c99a3a:a', 'methi dana,methi seeds,मेथी दाना'),
    'ajwain': ('Ajwain', 'spice', 'tsp', 2, 'ifct-ajwain', 'seeds:8d7c4e:l', 'carom seeds,ajowan,अजवाइन'),
    'dry-red-chili': ('Dry Red Chili', 'spice', 'unit', 0.5, '11962', 'chili:a5231c', 'sukhi lal mirch,dried red chilli,सूखी लाल मिर्च'),
    'poppy-seeds': ('Poppy Seeds', 'spice', 'tsp', 2.8, '02033', 'seeds:e6dcc0:r', 'khus khus,posto,खसखस'),
    'garam-masala': ('Garam Masala', 'spice', 'tsp', 2, 'mix', 'powder:6e3f22:a', 'गरम मसाला'),
    'kashmiri-chili-powder': ('Kashmiri Chili Powder', 'spice', 'tsp', 2.3, '02028', 'powder:b8261a', 'kashmiri mirch,lal mirch,kashmiri chilli,कश्मीरी मिर्च'),
    'amchur': ('Amchur (Dry Mango Powder)', 'spice', 'tsp', 2, 'label-amchur', 'powder:c2a06a', 'aamchur,mango powder,अमचूर'),
    'hing': ('Hing (Asafoetida)', 'spice', 'pinch', 0.3, 'ifct-hing', 'powder:e0c060', 'heeng,asafetida,हींग'),
    'black-salt': ('Black Salt', 'spice', 'pinch', 0.5, 'label-black-salt', 'salt:b8939a', 'kala namak,काला नमक'),
    'chaat-masala': ('Chaat Masala', 'spice', 'tsp', 2, 'mix', 'powder:8a6a44:i', 'चाट मसाला'),
    'sambar-powder': ('Sambar Powder', 'spice', 'tsp', 2.5, 'mix', 'powder:b4571f:g', 'sambar masala,sambhar,सांभर मसाला'),
    'rasam-powder': ('Rasam Powder', 'spice', 'tsp', 2.5, 'mix', 'powder:a8471d:i', 'rasam masala,रसम पाउडर'),
    'pav-bhaji-masala': ('Pav Bhaji Masala', 'spice', 'tsp', 2, 'mix', 'powder:9c3a1e:h', 'पाव भाजी मसाला'),
    'chole-masala': ('Chole Masala', 'spice', 'tsp', 2, 'mix', 'powder:5c3320:b', 'chana masala powder,छोले मसाला'),
    'biryani-masala': ('Biryani Masala', 'spice', 'tsp', 2, 'mix', 'powder:8c4a26:j', 'pulao masala,बिरयानी मसाला'),
    'meat-masala': ('Meat Masala', 'spice', 'tsp', 2, 'mix', 'powder:8f3318:c', 'chicken masala,mutton masala,मीट मसाला,चिकन मसाला'),
    'tandoori-masala': ('Tandoori Masala', 'spice', 'tsp', 2.5, 'mix', 'powder:c8431f:d', 'तंदूरी मसाला'),
    'all-purpose-masala': ('All Purpose Curry Masala', 'spice', 'tsp', 2, 'mix', 'powder:a9621f:f', 'kitchen king,sabzi masala,सब्ज़ी मसाला'),
    'pani-puri-masala': ('Pani Puri Masala', 'spice', 'tsp', 2, 'mix', 'powder:6f7338:e', 'jaljeera,golgappa masala,पानी पूरी मसाला'),
    'tea-masala': ('Tea Masala', 'spice', 'pinch', 0.5, 'mix', 'powder:9a7348:f', 'chai masala,चाय मसाला'),
    'jaggery': ('Jaggery', 'pantry', 'tbsp', 15, 'ifct-jaggery', 'blocks:b9741f', 'gur,gud,bellam,vellam,गुड़'),
    'rice-flour': ('Rice Flour', 'grain', 'cup', 158, '20061', 'powder:f7f4ea', 'chawal atta,चावल का आटा'),
    'flattened-rice': ('Poha (Dry Flattened Rice)', 'grain', 'cup', 70, 'ifct-poha', 'seeds:f1ead2:l', 'aval,avalakki,chivda,पोहा'),
    'mustard-oil': ('Mustard Oil', 'oil', 'tbsp', 14, '04583', 'oil:d9a514', 'sarson ka tel,सरसों का तेल'),
    'groundnut-oil': ('Groundnut Oil', 'oil', 'tbsp', 13.5, '04042', 'oil:e8cf6a', 'peanut oil,moongfali tel,मूंगफली का तेल'),
    'toor-dal': ('Raw Toor Dal', 'legume', 'cup', 205, '16101', 'seeds:e9b93a:r', 'arhar dal,tuvar dal,तूर दाल,अरहर दाल'),
    'moong-dal': ('Raw Moong Dal', 'legume', 'cup', 207, '16080', 'seeds:8a9a3a:r', 'mung beans,green gram,मूंग दाल'),
    'urad-dal': ('Raw Urad Dal', 'legume', 'cup', 207, '16083', 'seeds:ded6c2:r', 'black gram,उड़द दाल'),
    'red-masoor-dal': ('Raw Masoor Dal', 'legume', 'cup', 192, '16144', 'seeds:e07a3a:r', 'red lentils,मसूर दाल'),
    'chana-dal': ('Raw Chana Dal', 'legume', 'cup', 200, 'ifct-chana-dal', 'seeds:e5a92f:a', 'bengal gram,split chickpeas,चना दाल'),
    'khoya': ('Khoya (Mawa)', 'dairy', 'tbsp', 15, 'mix', 'salt:f0dcae', 'mawa,khoa,खोया,मावा'),
}

# Calculated foods: what goes in (grams, using foods above or already in the list) and what it weighs after.
MIXES = {
    'ginger-garlic-paste': ('ginger-root:50 garlic:50', 100),
    'garam-masala': ('coriander-powder:30 cumin:20 black-pepper:15 green-cardamom:12 cinnamon:10 whole-cloves:8 bay-leaf:3 ground-nutmeg:2', 100),
    'chaat-masala': ('cumin:30 coriander-powder:20 amchur:20 black-salt:18 black-pepper:6 cayenne-pepper:4 salt:2', 100),
    'sambar-powder': ('coriander-powder:40 cayenne-pepper:20 chana-dal:12 toor-dal:8 cumin:8 fenugreek-seeds:5 black-pepper:4 turmeric:2 hing:1', 100),
    'rasam-powder': ('coriander-powder:38 cayenne-pepper:18 black-pepper:16 cumin:16 toor-dal:8 turmeric:3 hing:1', 100),
    'pav-bhaji-masala': ('coriander-powder:30 cumin:18 cayenne-pepper:18 fennel-seeds:8 amchur:8 black-pepper:6 cinnamon:4 whole-cloves:3 green-cardamom:2 turmeric:3', 100),
    'chole-masala': ('coriander-powder:30 cumin:18 amchur:14 cayenne-pepper:10 black-salt:8 salt:6 black-pepper:6 cinnamon:4 whole-cloves:2 black-cardamom:2', 100),
    'biryani-masala': ('coriander-powder:30 cumin:18 cayenne-pepper:14 fennel-seeds:10 black-pepper:8 green-cardamom:6 cinnamon:6 whole-cloves:4 bay-leaf:2 ground-nutmeg:2', 100),
    'meat-masala': ('coriander-powder:35 cayenne-pepper:18 cumin:15 black-pepper:8 turmeric:6 salt:8 cinnamon:4 black-cardamom:3 whole-cloves:3', 100),
    'tandoori-masala': ('cayenne-pepper:25 coriander-powder:20 cumin:15 garlic-powder:10 ground-ginger:10 salt:10 amchur:6 black-pepper:4', 100),
    'all-purpose-masala': ('coriander-powder:38 cumin:15 cayenne-pepper:12 turmeric:8 salt:8 fennel-seeds:7 amchur:6 black-pepper:3 cinnamon:3', 100),
    'pani-puri-masala': ('cumin:30 amchur:25 black-salt:22 fresh-mint:8 salt:5 black-pepper:5 cayenne-pepper:5', 100),
    'tea-masala': ('ground-ginger:40 green-cardamom:30 black-pepper:15 cinnamon:10 whole-cloves:5', 100),
    'khoya': ('whole-milk:500', 100),
}

# Foods already in the list: (new English name or '', search words, portion, grams)
KNOWN = {
    'salt': ('', 'namak,table salt,नमक', '', 0),
    'pink-himalayan-salt': ('', 'rock salt,sendha namak,saindhava,सेंधा नमक', '', 0),
    'cumin': ('', 'jeera,zeera,jira,cumin powder,jeera powder,जीरा', '', 0),
    'turmeric': ('', 'haldi,manjal,हल्दी', '', 0),
    'cayenne-pepper': ('Red Chili Powder', 'lal mirch,red chilli powder,cayenne pepper,मिर्च पाउडर,लाल मिर्च', '', 0),
    'chili-powder': ('Chili Powder Blend', 'chilli powder blend', '', 0),
    'black-pepper': ('', 'kali mirch,काली मिर्च', '', 0),
    'whole-cloves': ('Cloves', 'laung,lavang,लौंग', 'unit', 0.1),
    'cinnamon': ('', 'dalchini,दालचीनी', '', 0),
    'cinnamon-stick': ('', 'dalchini,दालचीनी', '', 0),
    'bay-leaf': ('', 'tej patta,tejpatta,तेज पत्ता', 'unit', 0.2),
    'ground-nutmeg': ('Nutmeg', 'jaiphal,jayphal,जायफल', '', 0),
    'saffron': ('', 'kesar,zafran,केसर', 'pinch', 0.1),
    'sesame-seed': ('', 'til,gingelly,तिल', '', 0),
    'ginger-root': ('', 'adrak,अदरक', '', 0),
    'ground-ginger': ('', 'sonth,dry ginger,सोंठ', '', 0),
    'garlic': ('', 'lehsun,lahsun,lasan,लहसुन', '', 0),
    'cilantro': ('Coriander Leaves', 'cilantro,dhania patta,hara dhania,kothimbir,धनिया पत्ता', 'handful', 10),
    'fresh-mint': ('', 'pudina,पुदीना', '', 0),
    'lemon-juice': ('', 'nimbu ras,nimbu juice,नींबू का रस', '', 0),
    'lemon': ('', 'nimbu,नींबू', '', 0),
    'coconut': ('', 'nariyal,fresh coconut,grated coconut,नारियल', '', 0),
    'ghee': ('', 'desi ghee,घी', '', 0),
    'sesame-oil': ('', 'til oil,gingelly oil', '', 0),
    'coconut-oil': ('', 'nariyal tel', '', 0),
    'sugar': ('', 'cheeni,shakkar,चीनी', '', 0),
    'flour': ('', 'maida,मैदा', '', 0),
    'whole-grain-wheat-flour': ('', 'atta,wheat flour,gehu,आटा', '', 0),
    'chickpea-flour': ('', 'besan,gram flour,बेसन', '', 0),
    'semolina-flour': ('', 'sooji,suji,rava,सूजी', '', 0),
    'cornstarch': ('', 'corn flour,cornflour', '', 0),
    'heavy-cream': ('', 'fresh cream,malai,मलाई', '', 0),
    'plain-yogurt': ('', 'curd,dahi,दही', '', 0),
    'chickpeas': ('', 'kabuli chana,chole,काबुली चना', '', 0),
}


def num(text):
    return float(text) if text else 0.0


def fixed(slug, source):
    if source in SR:
        row = SR[source]
        return dict(zip(KEYS, row[1:])), f'USDA SR28 {source} {row[0]}'
    k, p, c, f, fi, su, na, note = OTHER[source]
    return dict(zip(KEYS, (k, p, c, f, fi, su, na, 0, 0, 0))), note


def mix(slug, values):
    items, weight = MIXES[slug]
    total = dict.fromkeys(KEYS, 0.0)
    for part in items.split():
        name, grams = part.rsplit(':', 1)
        if name not in values:
            values[name] = mix(name, values)
        for k in KEYS[1:]:
            total[k] += values[name][k] * float(grams) / 100
    per = {k: v * 100 / weight for k, v in total.items()}
    per['k'] = 4 * per['p'] + 4 * max(0, per['c'] - per['fi']) + 2 * per['fi'] + 9 * per['f']
    return per


def main():
    lines = TSV.read_text(encoding='utf8').rstrip('\n').split('\n')
    head = lines[0].split('\t')
    rows = [dict(zip(head, line.split('\t'))) for line in lines[1:]]
    if 'also' not in head:
        head.append('also')
    taken = SOURCES.read_text(encoding='utf8') if SOURCES.exists() else ''
    ours = {line.split('\t')[0][2:] for line in taken.splitlines()[1:]}
    rows = [r for r in rows if r['id'][2:] not in ours]
    clash = set(FOODS) & {r['id'][2:] for r in rows}
    if clash:
        sys.exit(f'already in the library: {sorted(clash)}')
    langs = [h for h in head[1:head.index('k')] if h != 'hi']
    by_slug = {r['id'][2:]: r for r in rows}
    for slug, (name, words, kind, grams) in KNOWN.items():
        row = by_slug[slug]
        row['also'] = words
        if name:
            row['en'] = name
        if kind:
            row['kind'], row['g'] = kind, f'{grams:g}'
    values = {s: {k: num(r.get(k, '')) for k in KEYS} for s, r in by_slug.items()}
    notes = {}
    for slug, food in FOODS.items():
        if food[4] != 'mix':
            values[slug], notes[slug] = fixed(slug, food[4])
    for slug, food in FOODS.items():
        if food[4] == 'mix':
            values[slug] = values.get(slug) or mix(slug, values)
            items, weight = MIXES[slug]
            notes[slug] = f'Calculated from a typical recipe: {items} = {weight} g'
    table = ['id\tname\tsource']
    for slug, (name, cat, kind, grams, source, _, words) in FOODS.items():
        row = dict.fromkeys(langs, name)
        row.update(id='a:' + slug, kind=kind, g=f'{grams:g}', cat=cat, also=words,
                   ax='' if source in SR and slug not in ('black-cardamom', 'star-anise', 'kashmiri-chili-powder') else '1',
                   an=f"{round(values[slug]['p'], 1):g}" if cat == 'dairy' else '')
        for k in KEYS:
            v = round(values[slug][k], 0 if k in ('k', 'na') else 1)
            row[k] = f'{v:g}' if v or k == 'k' else ''
        rows.append(row)
        stand_in = {'black-cardamom': ' (stand-in: values for cardamom)', 'star-anise': ' (stand-in: values for anise seed)',
                    'kashmiri-chili-powder': ' (stand-in: values for paprika)'}.get(slug, '')
        table.append(f'a:{slug}\t{name}\t{notes[slug]}{stand_in}')
    TSV.write_text('\n'.join(['\t'.join(head)] + ['\t'.join(r.get(h, '') for h in head) for r in rows]) + '\n',
                   encoding='utf8')
    SOURCES.write_text('\n'.join(table) + '\n', encoding='utf8')
    for slug, food in FOODS.items():
        v = values[slug]
        print(f"{food[0][:26]:26} {v['k']:4.0f} kcal P{v['p']:5.1f} C{v['c']:5.1f} F{v['f']:5.1f} fi{v['fi']:5.1f} na{v['na']:6.0f}")


if __name__ == '__main__':
    main()
