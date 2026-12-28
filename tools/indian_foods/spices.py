"""Writes the spices and kitchen basics into assets/data/foods.tsv. Safe to run again: old rows are replaced."""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TSV = ROOT / 'assets/data/foods.tsv'
SOURCES = Path(__file__).with_name('spices_sources.tsv')
KEYS = ['k', 'p', 'c', 'f', 'fi', 'su', 'na', 'sa', 'mu', 'po']

# USDA National Nutrient Database SR28, per 100 g: k p c f fi su na(mg) sa mu po
SR = {
    '08020': ("CEREALS RTE,KELLOGG'S CORN FLAKES", 357, 7.5, 84.1, 0.4, 3.3, 9.5, 729, 0.116, 0.067, 0.196),
    '11510': ('SWEET POTATO,CKD,BLD,WO/ SKN', 76, 1.37, 17.72, 0.14, 2.5, 5.74, 27, 0.031, 0, 0.061),
    '19411': ('POTATO CHIPS,PLAIN,SALTED', 542, 6.56, 50.81, 36.4, 4.4, 0.37, 480, 4.014, 15.999, 15.998),
    '20001': ('AMARANTH,UNCKD', 371, 13.56, 65.25, 7.02, 6.7, 1.69, 4, 1.459, 1.685, 2.778),
    '20011': ('BUCKWHEAT FLR,WHOLE-GROAT', 335, 12.62, 70.59, 3.1, 10, 2.6, 11, 0.677, 0.949, 0.949),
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
    '02022': ('MACE,GROUND', 475, 6.71, 50.5, 32.38, 20.2, 0, 80, 9.51, 11.17, 4.39),
    '09144': ('JACKFRUIT,RAW', 95, 1.72, 23.25, 0.64, 1.5, 19.08, 2, 0.195, 0.155, 0.094),
    '09313': ('SAPODILLA,RAW', 83, 0.44, 19.96, 1.1, 5.3, 0, 12, 0.194, 0.521, 0.011),
    '09321': ('SUGAR-APPLES,(SWEETSOP),RAW', 94, 2.06, 23.64, 0.29, 4.4, 0, 9, 0.048, 0.114, 0.04),
    '11024': ('BALSAM-PEAR (BITTER GOURD),PODS,RAW', 17, 1, 3.7, 0.17, 2.8, 0, 5, 0, 0, 0),
    '11218': ('GOURD,WHITE-FLOWERED (CALABASH),RAW', 14, 0.62, 3.39, 0.02, 0.5, 0, 2, 0.002, 0.004, 0.009),
    '11220': ('GOURD,DISHCLOTH (TOWELGOURD),RAW', 20, 1.2, 4.35, 0.2, 1.1, 2.02, 3, 0.016, 0.037, 0.087),
    '11222': ('DRUMSTICK LEAVES,RAW', 64, 9.4, 8.28, 1.4, 2, 0, 9, 0, 0, 0),
    '11518': ('TARO,RAW', 112, 1.5, 26.46, 0.2, 4.1, 0.4, 11, 0.041, 0.016, 0.083),
    '11620': ('DRUMSTICK PODS,RAW', 37, 2.1, 8.53, 0.2, 3.2, 0, 42, 0.033, 0.102, 0.003),
    '12119': ('COCONUT H2O (LIQ FROM COCONUTS)', 19, 0.72, 3.71, 0.2, 1.1, 2.61, 105, 0.176, 0.008, 0.002),
    '01129': ('EGG,WHL,CKD,HARD-BOILED', 155, 12.58, 1.12, 10.61, 0, 1.12, 124, 3.267, 4.077, 1.414),
    '05064': ('CHICKEN,BROILERS OR FRYERS,BREAST,MEAT ONLY,CKD,RSTD', 165, 31.02, 0, 3.57, 0, 0, 74, 1.01, 1.24, 0.77),
    '08121': ('CEREALS,OATS,REG & QUICK,UNENR,CKD W/ H2O,WO/ SALT', 71, 2.54, 12, 1.52, 1.7, 0.27, 4, 0.31, 0.435, 0.559),
    '11367': ('POTATOES,BLD,CKD WO/ SKN,FLESH,WO/ SALT', 86, 1.71, 20.01, 0.1, 1.8, 0.89, 5, 0.026, 0.002, 0.043),
    '16028': ('BEANS,KIDNEY,ALL TYPES,MATURE SEEDS,CKD,BLD,WO/SALT', 127, 8.67, 22.8, 0.5, 6.4, 0.32, 1, 0.073, 0.039, 0.278),
    '16057': ('CHICKPEAS,MATURE SEEDS,CKD,BLD,WO/SALT', 164, 8.86, 27.42, 2.59, 7.6, 4.8, 7, 0.269, 0.583, 1.156),
    '16070': ('LENTILS,MATURE SEEDS,CKD,BLD,WO/SALT', 116, 9.02, 20.13, 0.38, 7.9, 1.8, 2, 0.053, 0.064, 0.175),
    '20121': ('PASTA,CKD,ENR,WO/ ADDED SALT', 158, 5.8, 30.86, 0.93, 1.8, 0.56, 1, 0.176, 0.131, 0.326),
    '20137': ('QUINOA,CKD', 120, 4.4, 21.3, 1.92, 2.8, 0.87, 7, 0.231, 0.528, 1.078),
    '20061': ('RICE FLR,WHITE,UNENR', 366, 5.95, 80.13, 1.42, 2.4, 0.12, 0, 0.386, 0.442, 0.379),
}

# Published values that SR28 does not have: k p c(with fibre) f fi su na, and where they were read.
# IFCT 2017 lists carbohydrate without fibre, so fibre is added back.
OTHER = {
    'pmc-singhara': (347, 4.18, 81.25, 0.52, 0, 0, 0, 'Water chestnut flour, Table 1 of PMC5223262; energy from protein, carbohydrate and fat; dietary fibre, sugar and sodium not listed'),
    'pmc-samak': (339, 10.5, 72.3, 3.7, 12.6, 0, 0, 'Barnyard millet grain, PMC10497464: protein, fat and dietary fibre as stated, carbohydrate by difference from its moisture 8.7, ash about 4.8; sugar not listed'),
    'ifct-jaggery': (354, 1.85, 84.87, 0.16, 0, 84, 0, 'IFCT 2017 I001 jaggery, cane, as quoted by nnwa.in and beyourowncoach.in; its carbohydrate is counted as sugar, because jaggery is boiled-down cane juice; sodium not listed'),
    'ifct-poha': (354, 7.44, 80.21, 1.14, 3.46, 0, 0, 'IFCT 2017 A011 rice flakes, as quoted by nnwa.in and nyus.in; sodium not listed'),
    'ifct-chana-dal': (329, 21.55, 61.87, 5.31, 15.15, 0, 0, 'IFCT 2017 B001 Bengal gram dal, as quoted by organicmandya.com and nyus.in; sodium not listed'),
    'ifct-curry-leaves': (64, 7.41, 21.34, 1.06, 16.83, 0, 0, 'IFCT 2017 curry leaves, as quoted by nnwa.in and cowberry.com; sodium not listed'),
    'ifct-ajwain': (357, 15.9, 45.13, 21.1, 20.6, 0, 29, 'IFCT 2017 ajowan seeds, as quoted by nnwa.in'),
    'ifct-hing': (332, 6.34, 77.08, 1.26, 5.13, 0, 0, 'IFCT 2017 asafoetida, as quoted by clinicwala.com and nnwa.in; sodium not listed'),
    'label-amchur': (340, 2.8, 64, 8, 0, 0, 0, 'Pack label of MDH and TRS amchur, as listed by worldfoodshop.com; fibre and sodium not listed'),
    'label-black-salt': (0, 0, 0, 0, 0, 0, 36250, 'Pack label of kala namak sold by sabziwala.se: 36250 mg sodium per 100 g'),
    'uk-tinda': (21, 1.4, 5.2, 0.2, 1.6, 2.8, 0, "McCance and Widdowson 2021 tinda gourd raw, as quoted by patient.info; fibre from foodnutrify.com; sodium not listed"),
    'clearcals-parwal': (22, 1.4, 6.1, 0.3, 2.6, 0, 0, 'Pointed gourd raw, as listed by clearcals.com; sodium not listed'),
    'uk-methi-leaves': (35, 4.6, 4.8, 0.2, 0, 0, 0, "McCance and Widdowson 2021 fenugreek leaves raw, as quoted by patient.info; fibre and sodium not listed"),
    'review-green-jackfruit': (48, 2.3, 10.5, 0.4, 3.1, 0, 0, 'Middle of the ranges for young jackfruit in the review PMC6339770; energy calculated; sodium not listed'),
    'uk-amla': (58, 0.5, 17.1, 0.1, 3.4, 0, 0, 'Amla raw, as quoted by patient.info; fibre from organicmandya.com; sodium not listed'),
    'label-toned-milk': (58, 3, 4.8, 3, 0, 4.8, 37, 'Pack label of Amul Taaza toned milk, as listed by amul.com and spencers.in; per 100 ml'),
    'calc-tea-leaves': (80, 0, 20, 0, 0, 0, 0, 'What brewing takes out of the leaves: USDA SR28 14355 brewed black tea (0.3 g carbohydrate per 100 g), 15 g leaves per litre. The leaves themselves are strained'),
    'uk-mango-pickle': (177, 1.8, 9.4, 15, 0, 0, 3280, "McCance and Widdowson 2021 mango pickle, oily, as quoted by patient.info; fibre not listed"),
    'uk-lime-pickle': (178, 1.9, 8.3, 16, 0, 0, 3280, "McCance and Widdowson 2021 lime pickle, oily, as quoted by patient.info; sodium taken from mango pickle, because the quoted 1.3 g salt cannot be right for a pickle"),
    'uk-bombay-mix': (503, 19, 43.8, 33, 8.8, 2.3, 640, "McCance and Widdowson 2021 Bombay mix, as quoted by patient.info"),
    'label-bhujia': (572, 12.5, 42.3, 39.2, 0, 3.6, 754, "Pack label of Haldiram's Bhujia, as listed by bigbasket.com; sodium from zepto.com; fibre not listed"),
    'label-rusk': (432, 9.2, 81.3, 8, 0, 21.7, 0, 'Pack label of Britannia Toastea Premium Bake Rusk, as listed by bigbasket.com and fatsecret.co.in; fibre and sodium not listed'),
    'study-sabja': (328, 8.55, 58.3, 19.6, 28.85, 0, 0, 'Sweet basil seeds, University of Agricultural Sciences Bangalore 2023 (mail.uasbangalore.edu.in); other studies differ a lot; sodium not listed'),
    'usda-whey': (352, 78.13, 6.25, 1.56, 3.1, 0, 0, 'USDA SR Legacy FDC 173180, Beverages, Protein powder whey based, as quoted by nutrition sites (the USDA page could not be opened); sugar, sodium and fat types not taken; scoop of 30 g is a usual size, brands differ'),
    'label-marie': (445, 8.4, 78.9, 10.7, 0, 21.9, 320, 'Label of Britannia Marie Gold as listed on world.openfoodfacts.org product 8901063162426 and nearby packs; other listings differ, above all for sugar; fibre not listed; 6 g a biscuit is an estimate'),
    'usda-cola': (42, 0, 10.6, 0, 0, 10.6, 4, 'USDA SR Legacy FDC 174852 cola, regular, as quoted by nutrition sites (the USDA page could not be opened)'),
    'usda-diet-cola': (1, 0, 0.1, 0, 0, 0, 0, 'USDA FoodData Central survey entry for diet cola, about 1 kcal per 100 g, as quoted by search results; sodium not taken'),
    'usda-lemon-soda': (41, 0, 10.2, 0, 0, 10.2, 0, 'USDA SR Legacy FDC 173205 lemon-lime soda, energy 41 kcal as quoted by search results; carbohydrate and sugar worked out from the energy; sodium not taken'),
    'usda-orange-soda': (48, 0, 12.3, 0, 0, 12.3, 12, 'USDA SR Legacy FDC 174854 carbonated orange, as quoted by nutritionfactlabel.com and soba-app.com; sodium from fatsecret'),
    'label-energy': (45, 0, 11, 0, 0, 11, 40, 'Red Bull nutrition declaration per 100 ml on redbull.com; other energy drinks differ'),
    'label-mango-drink': (63, 0, 15.8, 0, 0, 14.9, 22, 'Maaza per 100 ml on coca-cola.com/in; other mango drinks differ'),
}
SATURATED = {'label-marie': 5.2, 'label-toned-milk': 2, 'uk-bombay-mix': 4, 'label-bhujia': 12.2, 'label-rusk': 3.7}
LIQUID = {'cola', 'diet-cola', 'lemon-soda', 'orange-soda', 'energy-drink', 'mango-drink', 'coconut-water', 'toned-milk'}

# slug: (name, category, portion, grams, source, art, search words)
FOODS = {
    'cornflakes': ('Cornflakes', 'grain', 'bowl', 30, '08020', 'snack:e8a830', 'corn flakes,corn flake,cornflake,कॉर्न फ्लेक्स'),
    'kuttu-atta': ('Kuttu Atta (Buckwheat Flour)', 'grain', 'tbsp', 10, '20011', 'powder:8a6a4a', 'kuttu,kuttu ka atta,buckwheat flour,कुट्टू का आटा'),
    'rajgira': ('Rajgira (Amaranth), uncooked', 'grain', 'tbsp', 12, '20001', 'seeds:d9b878:r', 'rajgira atta,amaranth,ramdana,राजगिरा,रामदाना'),
    'singhara-atta': ('Singhara Atta (Water Chestnut Flour)', 'grain', 'tbsp', 10, 'pmc-singhara', 'powder:c9b394', 'singhara,singhare ka atta,water chestnut flour,सिंघाड़े का आटा'),
    'samak': ('Samak (Barnyard Millet), uncooked', 'grain', 'bowl', 50, 'pmc-samak', 'seeds:e8dcb0:r', 'sama,samvat,vrat ke chawal uncooked,barnyard millet,सांवा'),
    'boiled-sweet-potato': ('Shakarkandi (Boiled Sweet Potato)', 'veg', 'unit', 130, '11510', 'root:a8502c', 'shakarkandi,shakarkand,boiled shakarkandi,sweet potato boiled,शकरकंद,शकरकंदी'),
    'potato-chips': ('Potato Chips (Salted)', 'pantry', 'handful', 20, '19411', 'chips:f2cf63', 'aloo chips,wafers,vrat chips,fasting chips,potato wafers,आलू चिप्स'),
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
    'flattened-rice': ('Poha (Flattened Rice), uncooked', 'grain', 'cup', 70, 'ifct-poha', 'seeds:f1ead2:l', 'aval,avalakki,chivda,पोहा'),
    'mustard-oil': ('Mustard Oil', 'oil', 'tsp', 4.7, '04583', 'oil:d9a514', 'oil,cooking oil,tel,sarson ka tel,सरसों का तेल'),
    'groundnut-oil': ('Groundnut Oil', 'oil', 'tsp', 4.5, '04042', 'oil:e8cf6a', 'oil,cooking oil,tel,peanut oil,moongfali tel,मूंगफली का तेल'),
    'toor-dal': ('Toor Dal, uncooked', 'legume', 'cup', 205, '16101', 'seeds:e9b93a:r', 'arhar dal,tuvar dal,तूर दाल,अरहर दाल'),
    'moong-dal': ('Moong Dal, uncooked', 'legume', 'cup', 207, '16080', 'seeds:8a9a3a:r', 'mung beans,green gram,मूंग दाल'),
    'urad-dal': ('Urad Dal, uncooked', 'legume', 'cup', 207, '16083', 'seeds:ded6c2:r', 'black gram,उड़द दाल'),
    'red-masoor-dal': ('Masoor Dal, uncooked', 'legume', 'cup', 192, '16144', 'seeds:e07a3a:r', 'red lentils,मसूर दाल'),
    'chana-dal': ('Chana Dal, uncooked', 'legume', 'cup', 200, 'ifct-chana-dal', 'seeds:e5a92f:a', 'bengal gram,split chickpeas,चना दाल'),
    'bottle-gourd': ('Bottle Gourd (Lauki)', 'veg', 'cup', 116, '11218', 'gourd:9cc46a:b', 'lauki,ghiya,doodhi,dudhi,sorakaya,lau,लौकी,घीया'),
    'bitter-gourd': ('Bitter Gourd (Karela)', 'veg', 'unit', 100, '11024', 'gourd:5e9a3c:k', 'karela,bitter melon,pavakkai,करेला'),
    'ridge-gourd': ('Ridge Gourd (Turai)', 'veg', 'cup', 95, '11220', 'gourd:4f8a3a:r', 'turai,tori,turiya,luffa,sponge gourd,peerkangai,तुरई,तोरी'),
    'tinda': ('Tinda (Round Gourd)', 'veg', 'unit', 50, 'uk-tinda', 'round:a5c86a', 'tinde,apple gourd,indian squash,टिंडा'),
    'pointed-gourd': ('Pointed Gourd (Parwal)', 'veg', 'unit', 25, 'clearcals-parwal', 'gourd:6aa545:p', 'parwal,parval,potol,patal,परवल'),
    'taro-root': ('Taro Root (Arbi)', 'veg', 'cup', 104, '11518', 'root:7a5638', 'arbi,arvi,colocasia,ghuiya,अरबी'),
    'jackfruit': ('Ripe Jackfruit', 'fruit', 'cup', 150, '09144', 'jack:f2b632', 'jackfruit,phanas,chakka,पका कटहल'),
    'green-jackfruit': ('Green Jackfruit (Kathal)', 'veg', 'cup', 150, 'review-green-jackfruit', 'jack:efe3bd:g', 'kathal,raw jackfruit,unripe jackfruit,kathal sabzi,कटहल'),
    'fenugreek-leaves': ('Fenugreek Leaves (Methi)', 'veg', 'cup', 30, 'uk-methi-leaves', 'sprig:4d9a3c', 'methi,methi leaves,methi patta,fresh methi,मेथी'),
    'moringa-leaves': ('Moringa Leaves', 'veg', 'cup', 21, '11222', 'sprig:3f7f35', 'moringa,drumstick leaves,sahjan patta,munagaku,murungai keerai,सहजन पत्ता'),
    'moringa-pods': ('Drumstick Pods (Moringa)', 'veg', 'unit', 11, '11620', 'sticks:5c8a3a', 'drumstick,drumsticks,sahjan,saijan,shevga,murungakkai,सहजन'),
    'coconut-water': ('Coconut Water', 'drink', 'glass', 250, '12119', 'coco:e9f0ea', 'nariyal pani,tender coconut,elaneer,नारियल पानी'),
    'toned-milk': ('Toned Milk', 'dairy', 'glass', 250, 'label-toned-milk', 'glass:f8f6ef', 'doodh,low fat milk,taaza,packet milk,टोंड दूध'),
    'tea-leaves': ('Tea Leaves (Chai Patti)', 'drink', 'tsp', 2, 'calc-tea-leaves', 'seeds:2d1c14:l', 'chai patti,tea powder,chai patta,tea dust,चाय पत्ती'),
    'mango-pickle': ('Mango Pickle (Achar)', 'sauce', 'tsp', 7, 'uk-mango-pickle', 'pickle:b5541c', 'achar,aachar,pickle,aam ka achar,avakaya,अचार,आम का अचार'),
    'lemon-pickle': ('Lemon Pickle', 'sauce', 'tsp', 7, 'uk-lime-pickle', 'pickle:c98a24:y', 'nimbu achar,nimbu ka achar,lime pickle,achar,pickle,नींबू का अचार'),
    'namkeen-mix': ('Namkeen Mix', 'pantry', 'handful', 30, 'uk-bombay-mix', 'snack:e0a63c:m', 'namkeen,bombay mix,mixture,chivda mix,chevda,नमकीन'),
    'bhujia': ('Bhujia', 'pantry', 'handful', 30, 'label-bhujia', 'snack:e3b04a', 'sev,bikaneri bhujia,bhujiya,भुजिया'),
    'rusk': ('Rusk', 'bakery', 'unit', 10, 'label-rusk', 'rusk:d99a4e', 'toast biscuit,suji rusk,tea rusk,रस्क'),
    'amla': ('Amla (Indian Gooseberry)', 'fruit', 'unit', 40, 'uk-amla', 'round:c3d15a', 'awla,aonla,nellikai,आंवला'),
    'chikoo': ('Chikoo (Sapodilla)', 'fruit', 'unit', 100, '09313', 'round:9a6b42', 'chiku,cheeku,sapota,चीकू'),
    'custard-apple': ('Custard Apple (Sitaphal)', 'fruit', 'unit', 155, '09321', 'scales:8fb25a', 'sitaphal,sharifa,sugar apple,sitafal,सीताफल,शरीफा'),
    'sabja-seeds': ('Sabja Seeds', 'spice', 'tsp', 3, 'study-sabja', 'seeds:23262e:r', 'sabja,basil seeds,tukmaria,falooda seeds,सब्जा'),
    'mace': ('Mace (Javitri)', 'spice', 'tsp', 1.7, '02022', 'mace:c8541f', 'javitri,javantri,जावित्री'),
    'boiled-egg': ('Boiled Egg', 'egg', 'unit', 50, '01129', 'egg:f4f0e6', 'egg,eggs,anda,boiled eggs,cooked egg,ubla anda,उबला अंडा,अंडा'),
    'boiled-potato': ('Boiled Potato', 'veg', 'unit', 130, '11367', 'root:e2c478:s', 'potato,potatoes,aloo,cooked potato,boiled aloo,ubla aloo,उबला आलू,आलू'),
    'cooked-chicken-breast': ('Cooked Chicken Breast', 'meat', 'unit', 120, '05064', 'fillet:d59a55', 'chicken,chicken breast,cooked chicken,boiled chicken,grilled chicken,roast chicken,चिकन'),
    'cooked-pasta': ('Cooked Pasta', 'grain', 'bowl', 150, '20121', 'pasta:efcf7a', 'pasta,boiled pasta,cooked macaroni,cooked spaghetti,पास्ता'),
    'cooked-oats': ('Cooked Oats (Oatmeal)', 'grain', 'bowl', 200, '08121', 'bowl:e6d7b8', 'oats,oat porridge,porridge,boiled oats,ओट्स'),
    'cooked-quinoa': ('Cooked Quinoa', 'grain', 'bowl', 150, '20137', 'rice:ead9ae', 'quinoa,boiled quinoa'),
    'boiled-chickpeas': ('Boiled Chickpeas', 'legume', 'bowl', 150, '16057', 'beans:e3bd77', 'chickpeas,chickpea,cooked chickpeas,boiled chana,kabuli chana,chana,उबले छोले'),
    'boiled-kidney-beans': ('Boiled Kidney Beans', 'legume', 'bowl', 150, '16028', 'beans:8c2f28', 'kidney beans,kidney bean,cooked kidney beans,boiled rajma,उबला राजमा'),
    'boiled-lentils': ('Boiled Lentils', 'legume', 'bowl', 150, '16070', 'bowl:b98a4a', 'lentils,lentil,cooked lentils,boiled dal,उबली दाल'),
    'whey-protein': ('Whey Protein Powder', 'dairy', 'scoop', 30, 'usda-whey', 'powder:e9dcc0', 'whey,whey protein,protein powder,protein shake powder'),
    'marie-biscuit': ('Marie Biscuit', 'bakery', 'unit', 6, 'label-marie', 'rusk:e3b877', 'marie,marie biscuits,marie gold,biscuit,मारी बिस्कुट'),
    'cola': ('Cola', 'drink', 'glass', 250, 'usda-cola', 'soda:3a1a10', 'coke,coca cola,pepsi,thums up,cold drink,soft drink,कोल्ड ड्रिंक'),
    'diet-cola': ('Diet Cola', 'drink', 'glass', 250, 'usda-diet-cola', 'soda:4a2a1c', 'diet coke,coke zero,pepsi black,zero sugar cola'),
    'lemon-soda': ('Lemon Soda', 'drink', 'glass', 250, 'usda-lemon-soda', 'soda:e4ecb0:l', 'sprite,7up,7 up,limca,lemonade soda'),
    'orange-soda': ('Orange Soda', 'drink', 'glass', 250, 'usda-orange-soda', 'soda:f39a2b', 'fanta,mirinda,orange cold drink'),
    'energy-drink': ('Energy Drink', 'drink', 'glass', 250, 'label-energy', 'soda:d9c23a', 'red bull,redbull,monster,sting'),
    'mango-drink': ('Packaged Mango Drink', 'drink', 'glass', 200, 'label-mango-drink', 'glass:f5b822', 'mango drink,frooti,maaza,slice mango,mango juice packet'),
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
    'aloo-tikki': ('', 'alu tikki,potato tikki,potato patty,आलू टिक्की', '', 0),
    'veg-sandwich': ('', 'vegetable sandwich,sandwich veg,वेज सैंडविच', '', 0),
    'grilled-cheese-sandwich': ('', 'cheese sandwich,cheese toast sandwich,grilled sandwich,grilled cheese,चीज़ सैंडविच', '', 0),
    'veg-burger': ('', 'vegetable burger,aloo tikki burger,वेज बर्गर', '', 0),
    'daliya-sweet': ('', 'sweet daliya,meetha dalia,milk daliya,daliya with milk,doodh daliya,broken wheat porridge,मीठा दलिया', '', 0),
    'daliya-veg': ('', 'veg daliya,namkeen dalia,salted daliya,vegetable dalia,broken wheat upma,नमकीन दलिया', '', 0),
    'tomato-soup': ('', 'tamatar soup,tamatar ka soup,टमाटर सूप', '', 0),
    'sweet-corn-soup': ('', 'corn soup,sweetcorn soup,स्वीट कॉर्न सूप', '', 0),
    'mixed-veg-soup': ('', 'veg soup,vegetable soup,mix veg soup,वेज सूप', '', 0),
    'khakhra': ('', 'khakra,khakhara,खाखरा', '', 0),
    'fafda': ('', 'fafada,phaphda,fafra,फाफड़ा', '', 0),
    'dahi-vada': ('', 'dahi bhalla,dahi bhalle,thayir vadai,दही भल्ला', '', 0),
    'veg-chowmein': ('', 'chowmein,chow mein,chowmin,hakka noodles,veg noodles,चाउमीन', '', 0),
    'veg-spring-roll': ('', 'spring roll,स्प्रिंग रोल', '', 0),
    'veg-manchurian-dry': ('', 'dry manchurian,manchurian dry,ड्राई मंचूरियन', '', 0),
    'veg-manchurian-gravy': ('', 'manchurian,veg manchurian,manchurian gravy,gravy manchurian,मंचूरियन', '', 0),
    'makhana-roasted': ('', 'makhana,makhane,phool makhana,fox nuts,fox nut,roasted makhana,मखाना', '', 0),
    'mixed-dry-fruits': ('', 'dry fruits,dry fruit,dryfruit,dry fruit mix,mewa,ड्राई फ्रूट्स,मेवा', '', 0),
    'rasmalai': ('', 'ras malai,rossomalai,रस मलाई', '', 0),
    'mango-shake': ('', 'mango milkshake,mango milk shake,aam shake,मैंगो शेक', '', 0),
    'banana-shake': ('', 'banana milkshake,banana milk shake,kela shake,केला शेक', '', 0),
    'strawberry-shake': ('', 'strawberry milkshake,strawberry milk shake,स्ट्रॉबेरी शेक', '', 0),
    'badam-milk': ('', 'badam doodh,badam dudh,बादाम दूध', '', 0),
    'lemon-tea': ('', 'nimbu chai,lemon chai,नींबू चाय', '', 0),
    'sabudana-vada': ('', 'sago vada,साबूदाना वड़ा', '', 0),
    'sabudana-kheer': ('', 'sago kheer,साबूदाना खीर', '', 0),
    'kuttu-roti': ('', 'kuttu ki roti,buckwheat roti,कुट्टू रोटी', '', 0),
    'kuttu-puri': ('', 'kuttu ki puri,kuttu poori,कुट्टू पूरी', '', 0),
    'kuttu-cheela': ('', 'kuttu chilla,kuttu ka cheela,kuttu cheela,कुट्टू चीला', '', 0),
    'singhara-roti': ('', 'singhare ki roti,singhada roti,सिंघाड़ा रोटी', '', 0),
    'singhara-halwa': ('', 'singhare ka halwa,singhada halwa,सिंघाड़ा हलवा', '', 0),
    'rajgira-roti': ('', 'rajgira ki roti,amaranth roti,ramdana roti', '', 0),
    'rajgira-laddu': ('', 'rajgira ladoo,ramdana laddu,amaranth laddu,राजगिरा लड्डू', '', 0),
    'samak-rice': ('', 'samak,samak chawal,vrat ke chawal,vrat rice,sama rice,samo,moraiyo,व्रत के चावल', '', 0),
    'samak-khichdi': ('', 'sama khichdi,samo khichdi,moraiyo khichdi,vrat khichdi,समा खिचड़ी', '', 0),
    'vrat-aloo': ('', 'vrat aloo,vrat wale aloo,jeera aloo,falahari aloo,जीरा आलू', '', 0),
    'fruit-chaat': ('', 'fruit chat,fruit salad,फ्रूट चाट', '', 0),
    'fruit-bowl': ('', 'fruit plate,fruits,mixed fruit,फल', '', 0),
    'makhana-kheer': ('', 'makhane ki kheer,मखाने की खीर', '', 0),
    'lauki-halwa': ('', 'lauki ka halwa,doodhi halwa,ghiya halwa,लौकी हलवा', '', 0),
    'peanut-chikki': ('', 'chikki,moongfali chikki,singdana chikki,चिक्की', '', 0),
    'curd-sugar': ('', 'dahi cheeni,dahi chini,curd and sugar,sweet curd,meetha dahi,मीठा दही', '', 0),
    'sweet-lassi': ('', 'lassi,meethi lassi,लस्सी', '', 0),
    'salt': ('', 'namak,table salt,नमक', '', 0),
    'pink-himalayan-salt': ('', 'rock salt,sendha namak,saindhava,सेंधा नमक', '', 0),
    'cumin': ('', 'jeera,zeera,jira,cumin powder,jeera powder,जीरा', '', 0),
    'turmeric': ('', 'haldi,haldee,haldhi,manjal,हल्दी', '', 0),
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
    'sesame-oil': ('', 'til oil,gingelly oil', 'tsp', 4.5),
    'coconut-oil': ('', 'oil,cooking oil,nariyal tel', 'tsp', 4.5),
    'sunflower-oil': ('', 'oil,cooking oil,tel,surajmukhi tel', 'tsp', 4.7),
    'vegetable-oil': ('', 'oil,cooking oil,tel,refined oil', 'tsp', 4.5),
    'olive-oil': ('', '', 'tsp', 4.5),
    'avocado-oil': ('', '', 'tsp', 4.7),
    'mct-oil': ('', '', 'tsp', 4.7),
    'sugar': ('', 'cheeni,shakkar,चीनी', '', 0),
    'flour': ('', 'maida,मैदा', '', 0),
    'whole-grain-wheat-flour': ('', 'atta,wheat flour,gehu,आटा', '', 0),
    'chickpea-flour': ('', 'besan,gram flour,बेसन', '', 0),
    'semolina-flour': ('Semolina (Sooji), uncooked', 'sooji,suji,rava,सूजी', '', 0),
    'cornstarch': ('', 'corn flour,cornflour', '', 0),
    'heavy-cream': ('', 'fresh cream,malai,मलाई', '', 0),
    'plain-yogurt': ('', 'curd,dahi,दही', 'bowl', 150),
    'yogurt': ('', '', 'bowl', 150),
    'greek-yogurt': ('', 'hung curd', 'bowl', 150),
    'plain-skim-milk-yogurt': ('', 'low fat curd', 'bowl', 150),
    'chickpeas': ('Chickpeas, uncooked', 'kabuli chana,chole,काबुली चना', '', 0),
    'puffed-rice': ('Puffed Rice (Murmura)', 'murmura,mamra,muri,laiya,kurmura,pori,मुरमुरा', 'cup', 14),
    'whole-milk': ('', 'milk,doodh,full cream milk,दूध', '', 0),
    'green-bell-pepper': ('', 'capsicum,shimla mirch,green capsicum,शिमला मिर्च', '', 0),
    'red-bell-pepper': ('', 'capsicum,shimla mirch,red capsicum,लाल शिमला मिर्च', '', 0),
    'yellow-bell-pepper': ('', 'capsicum,shimla mirch,yellow capsicum,पीली शिमला मिर्च', '', 0),
    'steamed-rice': ('', 'rice,cooked rice,plain rice,boiled rice,white rice,steam rice,bhaat', '', 0),
    'steamed-brown-rice': ('', 'brown rice,cooked brown rice', '', 0),
    'plain-dal': ('', 'dal,daal,cooked dal,yellow dal,toor dal,arhar dal', '', 0),
    'masoor-dal': ('', 'cooked masoor dal,red lentil dal', '', 0),
    'upma': ('', 'sooji upma,rava upma', '', 0),
    'lauki-sabzi': ('', 'lauki ki sabzi,ghiya sabzi,dudhi sabzi,लौकी की सब्ज़ी', '', 0),
    'karela-sabzi': ('', 'karela fry,karele ki sabzi,bitter gourd fry,करेले की सब्ज़ी', '', 0),
    'aloo-methi': ('', 'methi aloo,methi sabzi,methi ki sabzi,आलू मेथी', '', 0),
    'palak-sabzi': ('', 'palak ki sabzi,spinach sabzi,पालक की सब्ज़ी', '', 0),
    'tinda-sabzi': ('', 'tinde ki sabzi,tinda curry,टिंडे की सब्ज़ी', '', 0),
    'turai-sabzi': ('', 'tori sabzi,turai ki sabzi,तोरी की सब्ज़ी', '', 0),
    'shimla-mirch-sabzi': ('', 'capsicum sabzi,capsicum curry,aloo shimla mirch,शिमला मिर्च की सब्ज़ी', '', 0),
    'gajar-matar': ('', 'carrot peas sabzi,गाजर मटर', '', 0),
    'kaddu-sabzi': ('', 'pumpkin sabzi,kaddu ki sabzi,sitaphal sabzi,कद्दू की सब्ज़ी', '', 0),
    'arbi-sabzi': ('', 'arbi ki sabzi,arvi sabzi,colocasia fry,अरबी की सब्ज़ी', '', 0),
    'chana-saag': ('', 'chana palak,chickpea spinach curry,चना साग', '', 0),
    'sarson-saag': ('', 'sarson ka saag,saag,सरसों का साग', '', 0),
    'cabbage-sabzi': ('', 'patta gobi,patta gobhi,band gobi,पत्ता गोभी', '', 0),
    'poriyal': ('', 'beans sabzi,french beans sabzi,beans ki sabzi', '', 0),
    'omelette': ('', 'omelet,omlet,amlet,anda omelette,ऑमलेट', '', 0),
    'cheese-pizza': ('', 'चीज़ पिज़्ज़ा', '', 0),
    'veg-pizza': ('', 'vegetable pizza,वेज पिज़्ज़ा', '', 0),
    'sparkling-water': ('', 'soda water,soda,club soda,plain soda,सोडा', '', 0),
    'ramen-noodles': ('', 'instant noodles,maggi,maggie noodles', '', 0),
    'whole-wheat-bread': ('', 'brown bread,atta bread,wheat bread', '', 0),
    'masala-chai': ('', 'chai,tea,milk tea', '', 0),
}

# Foods whose values are for the dry or raw state. The name has to say so.
UNCOOKED = {
    'rice': 'Rice', 'brown-long-grain-rice': 'Brown Rice', 'parboiled-rice': 'Parboiled Rice', 'arborio-rice': 'Arborio Rice',
    'sushi-rice': 'Sushi Rice', 'lentils': 'Lentils', 'brown-lentils': 'Brown Lentils', 'yellow-lentils': 'Yellow Lentils',
    'white-beans': 'White Beans', 'kidney-bean': 'Kidney Beans (Rajma)', 'black-beans': 'Black Beans', 'butter-bean': 'Butter Beans',
    'lupini-bean': 'Lupini Beans', 'mature-seed-pinto-bean': 'Pinto Beans', 'cannellini-bean': 'Cannellini Beans',
    'rolled-oats': 'Rolled Oats', 'oats': 'Oats', 'quinoa': 'Quinoa', 'dry-couscous': 'Couscous', 'bulgur': 'Bulgur',
    'buckwheat': 'Buckwheat', 'spelt': 'Spelt', 'pasta': 'Pasta', 'spaghetti': 'Spaghetti', 'elbow-macaroni': 'Elbow Macaroni',
    'penne': 'Penne', 'fusilli': 'Fusilli', 'farfalle': 'Farfalle', 'tagliatelle': 'Tagliatelle', 'linguine': 'Linguine',
    'rigatoni': 'Rigatoni', 'egg-noodle': 'Egg Noodles', 'ramen-noodles': 'Instant Noodles', 'vermicelli-noodles': 'Vermicelli',
    'udon-noodles': 'Udon Noodles', 'dry-japanese-soba-noodle': 'Soba Noodles', 'dry-whole-wheat-pasta': 'Whole-wheat Pasta',
    'corn-dry-gluten-free-pasta': 'Gluten-free Corn Pasta', 'potato': 'Potato', 'egg': 'Egg', 'chicken-breast': 'Chicken Breast',
    'chicken-thighs': 'Chicken Thighs', 'chicken-drumstick': 'Chicken Drumstick', 'chicken-wing': 'Chicken Wing',
    'whole-chicken': 'Whole Chicken', 'ground-chicken': 'Ground Chicken',
}


def num(text):
    return float(text) if text else 0.0


def fixed(slug, source):
    if source in SR:
        row = SR[source]
        return dict(zip(KEYS, row[1:])), f'USDA SR28 {source} {row[0]}'
    k, p, c, f, fi, su, na, note = OTHER[source]
    return dict(zip(KEYS, (k, p, c, f, fi, su, na, SATURATED.get(source, 0), 0, 0))), note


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
    for slug, name in UNCOOKED.items():
        by_slug[slug]['en'] = f'{name}, uncooked'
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
        row.update(id='a:' + slug, kind=kind, g=f'{grams:g}', cat=cat, also=words, ml='1' if slug in LIQUID else '',
                   ax='' if source in SR and slug not in ('black-cardamom', 'star-anise', 'kashmiri-chili-powder') else '1',
                   an=f"{round(values[slug]['p'], 1):g}" if cat in ('dairy', 'egg', 'meat') else '')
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
