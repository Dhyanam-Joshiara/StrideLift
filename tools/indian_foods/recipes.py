"""Home recipes behind the Indian foods in the app. See README.md.

name | hindi | portion kind | portion grams | cooked batch grams | art | ingredients in grams
Ingredients are slugs from assets/data/foods.tsv, or =slug for another dish in this file.
"""

DISHES = """
roti | Roti (Chapati) | रोटी (चपाती) | unit | 40 | 40 | flat:e2b877:1 | whole-grain-wheat-flour:30
roti-ghee | Roti with Ghee | घी वाली रोटी | unit | 44 | 44 | flat:e8c07f:1 | whole-grain-wheat-flour:30 ghee:4
phulka | Phulka | फुल्का | unit | 30 | 30 | flat:ecc98f:1 | whole-grain-wheat-flour:22
tandoori-roti | Tandoori Roti | तंदूरी रोटी | unit | 65 | 65 | flat:d3a05f:1 | whole-grain-wheat-flour:48 salt:0.4
rumali-roti | Rumali Roti | रुमाली रोटी | unit | 60 | 60 | flat:f0dcb4:1 | flour:32 whole-grain-wheat-flour:12 vegetable-oil:2 salt:0.4
bajra-roti | Bajra Roti | बाजरे की रोटी | unit | 60 | 60 | flat:a8906a:1 | +bajra:43 salt:0.3
jowar-roti | Jowar Roti (Bhakri) | ज्वार की रोटी (भाकरी) | unit | 60 | 60 | flat:d9c8a6:1 | +jowar:43 salt:0.3
missi-roti | Missi Roti | मिस्सी रोटी | unit | 60 | 60 | flat:d9a545:1 | whole-grain-wheat-flour:24 chickpea-flour:18 onion:8 vegetable-oil:3 salt:0.5
butter-naan | Butter Naan | बटर नान | unit | 100 | 100 | naan:e9bd6c | flour:60 plain-yogurt:12 butter:8 sugar:1 salt:0.8
garlic-naan | Garlic Naan | लहसुन नान | unit | 100 | 100 | naan:e6c27f:g | flour:60 plain-yogurt:12 butter:7 garlic:4 sugar:1 salt:0.8
kulcha | Kulcha | कुलचा | unit | 80 | 80 | naan:f1dcb0 | flour:52 plain-yogurt:10 vegetable-oil:3 sugar:1 salt:0.7
paratha | Plain Paratha | सादा पराठा | unit | 60 | 60 | flat:d8a354:2 | whole-grain-wheat-flour:40 ghee:7 salt:0.4
aloo-paratha | Aloo Paratha | आलू पराठा | unit | 120 | 120 | flat:d79d4b:2 | whole-grain-wheat-flour:45 potato:55 onion:8 ghee:9 salt:0.9
gobi-paratha | Gobi Paratha | गोभी पराठा | unit | 120 | 120 | flat:dba95a:2 | whole-grain-wheat-flour:45 cauliflower:55 ghee:9 salt:0.9
paneer-paratha | Paneer Paratha | पनीर पराठा | unit | 125 | 125 | flat:dfad5e:2 | whole-grain-wheat-flour:45 =paneer:40 onion:8 ghee:8 salt:0.9
methi-thepla | Thepla | थेपला | unit | 45 | 45 | flat:b9a14c:2 | whole-grain-wheat-flour:26 chickpea-flour:4 spinach:8 plain-yogurt:5 vegetable-oil:4 salt:0.4
puri | Puri | पूरी | unit | 25 | 25 | puff:e0a445 | whole-grain-wheat-flour:17 vegetable-oil:5 salt:0.2
bhatura | Bhatura | भटूरा | unit | 90 | 90 | puff:e6b765 | flour:52 plain-yogurt:12 vegetable-oil:12 sugar:1 salt:0.6
steamed-rice | Steamed Rice (Chawal) | चावल (भात) | bowl | 150 | 280 | rice:ffffff | rice:100
steamed-brown-rice | Steamed Brown Rice | ब्राउन राइस | bowl | 150 | 270 | rice:d8b98a | brown-long-grain-rice:100
jeera-rice | Jeera Rice | जीरा राइस | bowl | 150 | 285 | rice:fbf3dc:5b3a1c | rice:100 ghee:10 salt:1.5
veg-pulao | Veg Pulao | वेज पुलाव | bowl | 150 | 360 | rice:f7e8b8:5a9a3c,e8862e | rice:100 pea:40 carrot:35 onion:30 ghee:12 salt:2.5
veg-fried-rice | Veg Fried Rice | वेज फ्राइड राइस | bowl | 150 | 330 | rice:e8cf8a:5a9a3c | rice:100 carrot:40 cabbage:40 green-bean:25 spring-onion:15 vegetable-oil:14 soy-sauce:12 salt:1
lemon-rice | Lemon Rice | लेमन राइस | bowl | 150 | 310 | rice:f6d44b:9c5a24 | rice:100 peanuts:15 vegetable-oil:12 salt:2.2
curd-rice | Curd Rice | दही चावल | bowl | 150 | 430 | rice:fdfbf4:5a9a3c | rice:80 plain-yogurt:180 vegetable-oil:6 salt:2.5
veg-biryani | Veg Biryani | वेज बिरयानी | bowl | 200 | 430 | rice:efb94c:5a9a3c,d9662b,8b3f1f | rice:100 potato:50 carrot:40 pea:30 onion:50 plain-yogurt:40 ghee:16 salt:3.2
chicken-biryani | Chicken Biryani | चिकन बिरयानी | bowl | 200 | 520 | rice:eab04a:8b4a22,a65a2a | rice:100 chicken-thighs:180 onion:60 plain-yogurt:50 ghee:18 salt:4
mutton-biryani | Mutton Biryani | मटन बिरयानी | bowl | 200 | 520 | rice:e3a03e:6d3219,6d3219 | rice:100 lamb:190 onion:60 plain-yogurt:50 ghee:18 salt:4
egg-biryani | Egg Biryani | एग बिरयानी | bowl | 200 | 480 | rice:edb650:fff6dc,f3b62c | rice:100 egg:150 onion:60 plain-yogurt:40 ghee:16 salt:3.6
khichdi | Khichdi | खिचड़ी | bowl | 200 | 420 | bowl:efc75a | rice:55 yellow-lentils:35 ghee:8 salt:2.5
pongal | Ven Pongal | पोंगल | bowl | 200 | 400 | bowl:f3dd98:5b3a1c | rice:65 yellow-lentils:30 ghee:16 cashew:8 salt:2.4
dal-tadka | Dal Tadka | दाल तड़का | bowl | 150 | 400 | bowl:eab02f:c0392b,5a9a3c | yellow-lentils:65 onion:30 tomato:40 ghee:11 salt:3
plain-dal | Plain Dal | सादी दाल | bowl | 150 | 400 | bowl:efc24a | yellow-lentils:65 ghee:4 salt:3
masoor-dal | Masoor Dal | मसूर दाल | bowl | 150 | 390 | bowl:d98b3a:5a9a3c | brown-lentils:65 onion:25 tomato:40 vegetable-oil:9 salt:3
dal-makhani | Dal Makhani | दाल मखनी | bowl | 150 | 430 | bowl:7a3f24:fff3df | black-beans:65 kidney-bean:15 tomato:80 butter:22 heavy-cream:30 salt:3.4
sambar | Sambar | सांभर | bowl | 150 | 520 | bowl:c8702c:5a9a3c,e8862e | yellow-lentils:45 carrot:40 eggplant:40 tomato:50 onion:30 vegetable-oil:8 salt:4
rasam | Rasam | रसम | bowl | 150 | 500 | bowl:b5472a:5a9a3c | yellow-lentils:12 tomato:120 vegetable-oil:5 salt:3.5
rajma | Rajma | राजमा | bowl | 150 | 420 | bowl:8f3b22:6b2417,6b2417 | kidney-bean:80 onion:50 tomato:90 vegetable-oil:13 salt:3.4
chole | Chole (Chana Masala) | छोले (चना मसाला) | bowl | 150 | 420 | bowl:9a5a2a:d9a457,d9a457 | chickpeas:80 onion:50 tomato:90 vegetable-oil:14 salt:3.4
kadhi | Kadhi Pakora | कढ़ी पकोड़ा | bowl | 150 | 480 | bowl:f0cf55:c98a2c,c98a2c | plain-yogurt:220 chickpea-flour:50 onion:25 vegetable-oil:18 salt:3.6
paneer | Paneer | पनीर | unit | 25 | 200 | cubes:fbf3df | whole-milk:1400
paneer-butter-masala | Paneer Butter Masala | पनीर बटर मसाला | bowl | 150 | 430 | bowl:e06a28:fbf0d8,fbf0d8 | =paneer:150 tomato:180 onion:50 butter:20 heavy-cream:35 cashew:15 sugar:4 salt:3.2
palak-paneer | Palak Paneer | पालक पनीर | bowl | 150 | 400 | bowl:4f7a32:fbf0d8,fbf0d8 | spinach:250 =paneer:120 onion:40 vegetable-oil:14 heavy-cream:12 salt:3
matar-paneer | Matar Paneer | मटर पनीर | bowl | 150 | 410 | bowl:cf6a2e:fbf0d8,5a9a3c | pea:120 =paneer:110 tomato:100 onion:40 vegetable-oil:15 salt:3
shahi-paneer | Shahi Paneer | शाही पनीर | bowl | 150 | 400 | bowl:efb878:fbf0d8,fbf0d8 | =paneer:150 onion:70 plain-yogurt:50 heavy-cream:40 cashew:20 ghee:12 sugar:4 salt:3
kadai-paneer | Kadai Paneer | कड़ाही पनीर | bowl | 150 | 390 | bowl:b9502a:fbf0d8,4d8a38 | =paneer:140 green-bell-pepper:70 tomato:110 onion:60 vegetable-oil:16 salt:3
paneer-bhurji | Paneer Bhurji | पनीर भुर्जी | bowl | 120 | 300 | bowl:f0cf7e:c0392b,5a9a3c | =paneer:180 onion:60 tomato:60 vegetable-oil:11 salt:2.4
paneer-tikka | Paneer Tikka | पनीर टिक्का | unit | 30 | 290 | skewer:e8872e:4d8a38 | =paneer:200 plain-yogurt:50 green-bell-pepper:50 onion:40 vegetable-oil:10 salt:2.6
soya-chunks | Soya Chunks Curry | सोया चंक्स करी | bowl | 150 | 400 | bowl:a85a2c:c99a5c,c99a5c | +soya:60 onion:50 tomato:90 vegetable-oil:13 salt:3
sprouts-salad | Moong Sprouts Salad | अंकुरित मूंग सलाद | bowl | 120 | 220 | bowl:d3dba0:5a9a3c,c0392b | bean-sprouts:140 onion:30 tomato:40 cucumber:20 salt:1.2
green-salad | Green Salad | हरा सलाद | bowl | 120 | 260 | salad:7fb23e | cucumber:100 tomato:70 onion:30 carrot:40 lettuce:12 lemon-juice:8 salt:0.8
kachumber | Kachumber Salad | कचूमर | bowl | 120 | 250 | salad:e8dcc0:k | cucumber:100 tomato:80 onion:60 lemon-juice:10 salt:1
lauki-sabzi | Lauki Sabzi | लौकी की सब्ज़ी | bowl | 150 | 320 | bowl:bcd07a:e8efc8,c0392b | bottle-gourd:300 onion:40 tomato:50 vegetable-oil:12 salt:2.5
karela-sabzi | Karela Sabzi | करेले की सब्ज़ी | bowl | 100 | 220 | bowl:6f7a2c:4d6a1c,c98a24 | bitter-gourd:260 onion:60 vegetable-oil:16 salt:2.5
aloo-methi | Aloo Methi | आलू मेथी | bowl | 120 | 280 | bowl:8a8a2c:f2d488,4d6a1c | potato:200 fenugreek-leaves:120 vegetable-oil:14 salt:2.5
palak-sabzi | Palak Sabzi | पालक की सब्ज़ी | bowl | 120 | 230 | bowl:3f6b2a:2f5520,f4ead0 | spinach:300 onion:40 garlic:6 vegetable-oil:12 salt:2
tinda-sabzi | Tinda Sabzi | टिंडे की सब्ज़ी | bowl | 150 | 320 | bowl:c2b45a:a2bf74,c0392b | tinda:300 onion:40 tomato:60 vegetable-oil:13 salt:2.5
turai-sabzi | Turai Sabzi | तोरी की सब्ज़ी | bowl | 150 | 290 | bowl:a9b85a:dbe4a8,c0392b | ridge-gourd:300 onion:40 tomato:50 vegetable-oil:12 salt:2.5
shimla-mirch-sabzi | Shimla Mirch Sabzi | शिमला मिर्च की सब्ज़ी | bowl | 120 | 310 | bowl:5f8a2c:f2d488,3f7f35 | green-bell-pepper:220 potato:100 onion:40 vegetable-oil:14 salt:2.5
gajar-matar | Gajar Matar | गाजर मटर | bowl | 120 | 290 | bowl:d8752a:e8641c,5a9a3c | carrot:220 pea:100 vegetable-oil:12 salt:2.3
kaddu-sabzi | Kaddu Sabzi | कद्दू की सब्ज़ी | bowl | 150 | 270 | bowl:e08a22:f0a830,4d8a38 | pumpkin:300 vegetable-oil:12 sugar:6 salt:2.3
arbi-sabzi | Arbi Sabzi | अरबी की सब्ज़ी | bowl | 120 | 270 | bowl:9a6b3c:d8c0a0,4d6a1c | taro-root:280 vegetable-oil:16 salt:2.5
chana-saag | Chana Saag | चना साग | bowl | 150 | 380 | bowl:456b28:e3bd77,e3bd77 | spinach:200 boiled-chickpeas:150 onion:40 tomato:50 vegetable-oil:14 salt:3
sarson-saag | Sarson ka Saag | सरसों का साग | bowl | 150 | 300 | bowl:4a7030:2f5520,f4ead0 | kale:220 spinach:120 onion:40 ghee:16 salt:2.5
cold-coffee | Cold Coffee | कोल्ड कॉफ़ी | glass | 250 | 260 | glass:b98a5e | whole-milk:200 sugar:15 instant-espresso-powder:2 water:43
protein-shake-milk | Protein Shake with Milk | प्रोटीन शेक दूध | glass | 280 | 280 | shaker:e2cfa8 | whole-milk:250 whey-protein:30
protein-shake-water | Protein Shake with Water | प्रोटीन शेक पानी | glass | 280 | 280 | shaker:ece0c4 | water:250 whey-protein:30
omelette | Omelette | ऑमलेट | unit | 110 | 110 | omelette:f2c43c | egg:100 onion:15 vegetable-oil:6 salt:0.8
cheese-pizza | Cheese Pizza | चीज़ पिज़्ज़ा | slice | 95 | 95 | pizza:f7d265 | pizza-dough:60 tomato-sauce:15 mozzarella-cheese:28 olive-oil:2
veg-pizza | Veg Pizza | वेज पिज़्ज़ा | slice | 110 | 110 | pizza:f7d265:v | pizza-dough:60 tomato-sauce:15 mozzarella-cheese:22 onion:10 green-bell-pepper:12 tomato:12 olive-oil:2
roasted-chana | Roasted Chana | भुना चना | bowl | 30 | 100 | bowl:c99548:a8722e,a8722e | chickpeas:106 salt:0.8
aloo-sabzi | Aloo Sabzi | आलू की सब्जी | bowl | 120 | 330 | bowl:e2a93c:f2d488,f2d488 | potato:260 onion:40 tomato:40 vegetable-oil:14 salt:2.6
aloo-gobi | Aloo Gobi | आलू गोभी | bowl | 120 | 340 | bowl:dca63a:fbf3df,f2d488 | cauliflower:200 potato:130 onion:40 vegetable-oil:14 salt:2.6
aloo-matar | Aloo Matar | आलू मटर | bowl | 150 | 400 | bowl:c96b2c:f2d488,5a9a3c | potato:160 pea:100 tomato:90 onion:40 vegetable-oil:14 salt:3
bhindi-masala | Bhindi Masala | भिंडी मसाला | bowl | 120 | 290 | bowl:7e9440:4d7a2c,4d7a2c | okra:260 onion:70 tomato:30 vegetable-oil:16 salt:2.3
baingan-bharta | Baingan Bharta | बैंगन का भरता | bowl | 150 | 340 | bowl:8a5a34:5a9a3c,c0392b | eggplant:330 onion:60 tomato:80 vegetable-oil:15 salt:2.6
cabbage-sabzi | Cabbage Sabzi | पत्ता गोभी की सब्जी | bowl | 120 | 290 | bowl:d9d38c:5a9a3c,e8c14a | cabbage:280 pea:30 onion:30 vegetable-oil:12 salt:2.2
mixed-veg | Mixed Vegetable Curry | मिक्स वेज | bowl | 150 | 380 | bowl:cc7a30:5a9a3c,e8862e | potato:80 carrot:70 green-bean:60 cauliflower:60 pea:40 tomato:60 onion:40 vegetable-oil:15 salt:2.9
poriyal | Beans Poriyal | बीन्स पोरियल | bowl | 120 | 260 | bowl:76a04a:fdfdf6,fdfdf6 | green-bean:240 coconut:25 onion:20 vegetable-oil:8 salt:2
pav-bhaji | Pav Bhaji | पाव भाजी | unit | 350 | 350 | thali:c8452a:e8b566 | potato:120 cauliflower:40 pea:30 tomato:70 onion:30 butter:18 bread:90 salt:2.6
chicken-curry | Chicken Curry | चिकन करी | bowl | 150 | 430 | bowl:b5562a:e6b684,e6b684 | chicken-thighs:220 onion:80 tomato:90 plain-yogurt:40 vegetable-oil:16 salt:3.4
butter-chicken | Butter Chicken | बटर चिकन | bowl | 150 | 470 | bowl:e2702c:f0c08a,f0c08a | chicken-thighs:230 tomato:170 plain-yogurt:40 butter:25 heavy-cream:40 cashew:15 sugar:4 salt:3.6
chicken-tikka | Chicken Tikka | चिकन टिक्का | unit | 30 | 230 | skewer:d9552a | chicken-breast:280 plain-yogurt:50 vegetable-oil:8 salt:2.6
tandoori-chicken | Tandoori Chicken | तंदूरी चिकन | unit | 100 | 260 | drum:c8421f | chicken-drumstick:320 plain-yogurt:60 vegetable-oil:9 salt:3
mutton-curry | Mutton Curry | मटन करी | bowl | 150 | 430 | bowl:7c3218:b5764a,b5764a | lamb:250 onion:90 tomato:80 plain-yogurt:40 vegetable-oil:16 salt:3.4
keema | Keema | कीमा | bowl | 150 | 360 | bowl:8f4a26:5a9a3c,6d3219 | lamb:250 onion:80 tomato:70 pea:40 vegetable-oil:10 salt:3
fish-curry | Fish Curry | मछली करी | bowl | 150 | 450 | bowl:d47a2c:fbe9cf,fbe9cf | grouper-mixed-specy-fish:240 onion:60 tomato:90 coconut:25 vegetable-oil:15 salt:3.4
prawn-masala | Prawn Masala | झींगा मसाला | bowl | 150 | 360 | bowl:c9542a:f6a07a,f6a07a | shrimp:240 onion:70 tomato:90 coconut:15 vegetable-oil:14 salt:2.6
egg-curry | Egg Curry | अंडा करी | bowl | 150 | 400 | bowl:c5622b:fff8e6,f5b82e | egg:200 onion:70 tomato:100 vegetable-oil:14 salt:3
egg-bhurji | Egg Bhurji | अंडा भुर्जी | bowl | 120 | 230 | bowl:f2c53c:c0392b,5a9a3c | egg:180 onion:45 tomato:35 vegetable-oil:9 salt:1.8
idli | Idli | इडली | unit | 40 | 280 | idli:fdfbf4 | parboiled-rice:60 +urad:22 salt:1.6
rava-idli | Rava Idli | रवा इडली | unit | 45 | 290 | idli:f7ecc8 | semolina-flour:80 plain-yogurt:90 vegetable-oil:6 salt:1.8
plain-dosa | Plain Dosa | सादा डोसा | unit | 90 | 90 | dosa:d99a45 | rice:34 +urad:11 vegetable-oil:5 salt:0.8
masala-dosa | Masala Dosa | मसाला डोसा | unit | 180 | 180 | dosa:d08c38:f0c84e | rice:36 +urad:12 potato:80 onion:20 vegetable-oil:11 salt:1.8
rava-dosa | Rava Dosa | रवा डोसा | unit | 100 | 100 | dosa:dfae62 | semolina-flour:28 rice:18 onion:10 vegetable-oil:8 salt:0.9
uttapam | Uttapam | उत्तपम | unit | 140 | 140 | flat:ecd49c:3 | rice:42 +urad:14 onion:25 tomato:20 vegetable-oil:7 salt:1.1
medu-vada | Medu Vada | मेदु वड़ा | unit | 50 | 50 | donut:c98434 | +urad:21 onion:5 vegetable-oil:8 salt:0.5
upma | Upma | उपमा | bowl | 200 | 330 | bowl:f1deaa:5a9a3c,e8862e | semolina-flour:75 onion:35 carrot:20 pea:20 vegetable-oil:13 salt:2.4
poha | Poha | पोहा | bowl | 150 | 260 | bowl:f4d44c:5a9a3c,9c5a24 | rice:70 potato:40 onion:35 peanuts:12 vegetable-oil:10 salt:1.9
sabudana-khichdi | Sabudana Khichdi | साबूदाना खिचड़ी | bowl | 150 | 260 | bowl:f6edda:9c5a24,5a9a3c | +sago:85 potato:60 peanuts:28 ghee:13 salt:1.6
besan-chilla | Besan Chilla | बेसन चीला | unit | 70 | 70 | flat:e8b23a:3 | chickpea-flour:30 onion:10 tomato:8 vegetable-oil:5 salt:0.6
moong-chilla | Moong Dal Chilla | मूंग दाल चीला | unit | 80 | 80 | flat:cdb64c:3 | yellow-lentils:32 onion:10 vegetable-oil:5 salt:0.6
dhokla | Dhokla | ढोकला | unit | 40 | 330 | squares:f3cf3f:5a9a3c | chickpea-flour:110 plain-yogurt:70 sugar:14 vegetable-oil:13 salt:2.8
samosa | Samosa | समोसा | unit | 100 | 100 | samosa:d1913f | flour:32 potato:50 pea:10 vegetable-oil:15 salt:0.9
kachori | Kachori | कचौड़ी | unit | 60 | 60 | puff:c98a3c | flour:28 yellow-lentils:9 vegetable-oil:14 salt:0.6
onion-pakora | Onion Pakora | प्याज पकोड़ा | unit | 20 | 200 | pakora:c97f2e | chickpea-flour:70 onion:110 vegetable-oil:36 salt:2.2
batata-vada | Batata Vada | बटाटा वड़ा | unit | 60 | 60 | pakora:d9a03a | potato:38 chickpea-flour:12 vegetable-oil:7 salt:0.6
vada-pav | Vada Pav | वड़ा पाव | unit | 140 | 140 | bun:d9a03a | bread:60 potato:48 chickpea-flour:14 vegetable-oil:11 salt:0.8
pani-puri | Pani Puri (Golgappa) | पानी पूरी (गोलगप्पा) | unit | 22 | 132 | puff:dba44a | semolina-flour:26 potato:42 chickpeas:7 vegetable-oil:9 salt:1.2
bhel-puri | Bhel Puri | भेल पूरी | bowl | 120 | 240 | bowl:e6bd6e:c0392b,5a9a3c | rice:42 chickpea-flour:22 onion:35 tomato:35 potato:40 dried-dates:10 vegetable-oil:10 salt:1.6
papad | Papad (Roasted) | पापड़ (भुना) | unit | 12 | 12 | flat:edd9a0:1 | yellow-lentils:12.5 salt:0.6
momos-veg | Veg Momos | वेज मोमोज | unit | 25 | 250 | momo:faf3e4 | flour:85 cabbage:80 carrot:35 onion:20 vegetable-oil:6 salt:1.8
momos-chicken | Chicken Momos | चिकन मोमोज | unit | 28 | 280 | momo:f8ecd6 | flour:85 ground-chicken:130 onion:35 vegetable-oil:5 salt:2.1
raita | Raita | रायता | bowl | 120 | 250 | bowl:fbfaf2:5a9a3c,c0392b | plain-yogurt:190 cucumber:40 onion:20 salt:1.2
dahi | Dahi (Curd) | दही | bowl | 150 | 100 | bowl:fefdf8 | plain-yogurt:100
coconut-chutney | Coconut Chutney | नारियल की चटनी | tbsp | 20 | 130 | bowl:f8f5ea:5b3a1c,5a9a3c | coconut:65 chickpea-flour:8 vegetable-oil:4 salt:1.1
mint-chutney | Green Chutney | हरी चटनी | tbsp | 15 | 110 | bowl:5c8f34 | cilantro:55 fresh-mint:30 onion:15 salt:1.2
masala-chai | Masala Chai | मसाला चाय | cup | 150 | 150 | cup:c58a55 | whole-milk:80 sugar:8
chai-no-sugar | Chai without Sugar | बिना चीनी की चाय | cup | 150 | 150 | cup:b97a48 | whole-milk:80
filter-coffee | Filter Coffee | फिल्टर कॉफी | cup | 150 | 150 | cup:8a5530 | whole-milk:100 sugar:8
sweet-lassi | Sweet Lassi | मीठी लस्सी | glass | 250 | 250 | glass:fdf8e6 | plain-yogurt:165 sugar:22
mango-lassi | Mango Lassi | मैंगो लस्सी | glass | 250 | 260 | glass:f7bd3c | plain-yogurt:130 mango:85 sugar:14
chaas | Chaas (Buttermilk) | छाछ | glass | 250 | 250 | glass:fbfaf2 | plain-yogurt:65 salt:1
nimbu-pani | Nimbu Pani | नींबू पानी | glass | 250 | 250 | glass:f2efb0 | sugar:18 salt:0.6
kheer | Kheer | खीर | bowl | 120 | 420 | bowl:fbf0d2:9fb35a,d9a457 | whole-milk:600 rice:35 sugar:45 almonds:8
gajar-halwa | Gajar Halwa | गाजर का हलवा | bowl | 100 | 300 | bowl:e0602a:fbe9cf,9fb35a | carrot:300 whole-milk:250 sugar:55 ghee:22 cashew:12
sooji-halwa | Sooji Halwa | सूजी का हलवा | bowl | 100 | 290 | bowl:e0b25c:d9a457,9fb35a | semolina-flour:65 sugar:60 ghee:36 cashew:8
gulab-jamun | Gulab Jamun | गुलाब जामुन | unit | 45 | 270 | balls:8a3e1c | whole-milk:480 flour:22 sugar:78 vegetable-oil:16
rasgulla | Rasgulla | रसगुल्ला | unit | 45 | 270 | balls:fdfaf2 | =paneer:85 sugar:95
jalebi | Jalebi | जलेबी | unit | 30 | 210 | jalebi:ee8a1c | flour:65 plain-yogurt:15 sugar:92 vegetable-oil:22
besan-ladoo | Besan Ladoo | बेसन लड्डू | unit | 35 | 210 | balls:e2a53a | chickpea-flour:90 ghee:46 sugar:72
kaju-katli | Kaju Katli | काजू कतली | unit | 15 | 180 | squares:f4ead2 | cashew:105 sugar:68
barfi | Milk Barfi | मिल्क बर्फी | unit | 30 | 210 | squares:fbf1dc:9fb35a | whole-milk:750 sugar:58 ghee:6
aloo-tikki | Aloo Tikki | आलू टिक्की | unit | 60 | 60 | pakora:c98a2c | potato:58 cornstarch:4 vegetable-oil:6 green-chili:1 cilantro:1 salt:0.8
veg-sandwich | Veg Sandwich | वेज सैंडविच | unit | 185 | 185 | sandwich:f2d9a0:4d9a3c | white-bread:56 butter:8 potato:40 cucumber:35 tomato:30 onion:10 =mint-chutney:8 salt:0.6
grilled-cheese-sandwich | Grilled Cheese Sandwich | ग्रिल्ड चीज़ सैंडविच | unit | 100 | 100 | sandwich:d99a45:f6c83c | white-bread:56 thin-sliced-cheese:40 butter:10
veg-burger | Veg Burger | वेज बर्गर | unit | 195 | 195 | bun:c98a2c | hamburger-bun:55 =aloo-tikki:70 tomato:25 onion:15 lettuce:10 mayonnaise:12 ketchup:10
daliya-sweet | Daliya with Milk (Sweet) | मीठा दलिया | bowl | 200 | 320 | bowl:e8cf9a:c9963f | bulgur:40 whole-milk:250 sugar:15
daliya-veg | Vegetable Daliya (Salted) | नमकीन दलिया | bowl | 200 | 350 | bowl:d6a94c:5a9a3c,e8862e | bulgur:50 onion:30 carrot:25 pea:20 tomato:30 ghee:7 salt:2.5
tomato-soup | Tomato Soup | टमाटर सूप | bowl | 200 | 300 | bowl:d8492a:fbe9cf | tomato:250 onion:20 carrot:20 butter:7 sugar:6 cornstarch:4 salt:2.5
sweet-corn-soup | Sweet Corn Soup | स्वीट कॉर्न सूप | bowl | 200 | 400 | bowl:efdc8a:e8c14a | corn:70 carrot:20 green-bean:15 spring-onion:10 cornstarch:12 vegetable-oil:3 sugar:4 salt:3
mixed-veg-soup | Mixed Vegetable Soup | मिक्स वेज सूप | bowl | 200 | 400 | bowl:d99a4c:5a9a3c | carrot:40 cabbage:30 green-bean:25 pea:25 tomato:50 onion:20 cornstarch:5 butter:5 salt:3
khakhra | Khakhra | खाखरा | unit | 20 | 21 | flat:d9b06a:1 | whole-grain-wheat-flour:20 vegetable-oil:2.5 cumin:0.3 salt:0.4
fafda | Fafda | फाफड़ा | unit | 12 | 128 | strips:e8b23a | chickpea-flour:100 vegetable-oil:30 ajwain:1 black-pepper:1 salt:2.5
dahi-vada | Dahi Vada | दही वड़ा | unit | 130 | 130 | bowl:fbf8ee:d9a457,d9a457 | =medu-vada:40 plain-yogurt:70 sugar:3 tamarind:4 cumin:0.5 salt:0.6
veg-chowmein | Veg Chowmein | वेज चाउमीन | bowl | 150 | 300 | snack:e8c060 | udon-noodles:60 cabbage:50 carrot:30 green-bell-pepper:25 onion:30 spring-onion:10 vegetable-oil:14 soy-sauce:12 salt:1.5
veg-spring-roll | Veg Spring Roll | वेज स्प्रिंग रोल | unit | 55 | 55 | dosa:d9a045:7fae47 | flour:18 cabbage:25 carrot:10 onion:6 spring-onion:4 vegetable-oil:7 soy-sauce:2 salt:0.4
veg-manchurian-dry | Veg Manchurian (Dry) | ड्राई वेज मंचूरियन | bowl | 120 | 200 | balls:9a4a1c | cabbage:100 carrot:40 spring-onion:15 flour:20 cornstarch:20 vegetable-oil:24 soy-sauce:14 ketchup:20 garlic:6 ginger-root:5 salt:1
veg-manchurian-gravy | Veg Manchurian Gravy | वेज मंचूरियन ग्रेवी | bowl | 150 | 380 | bowl:7c3a18:b5632a,b5632a | =veg-manchurian-dry:200 onion:20 cornstarch:10 soy-sauce:8 vegetable-oil:5
makhana-roasted | Roasted Makhana | भुना मखाना | handful | 10 | 100 | bowl:cbbd9c:fbf7ec,fbf7ec | +makhana:100 ghee:8 salt:1
mixed-dry-fruits | Mixed Dry Fruits | मिक्स ड्राई फ्रूट्स | handful | 30 | 100 | snack:b9793f:m | almonds:30 cashew:25 raisins:25 walnuts:10 pistachio:10
rasmalai | Rasmalai | रसमलाई | unit | 80 | 80 | bowl:f5e3a0:fffaf0,fffaf0 | =paneer:22 whole-milk:90 sugar:11 pistachio:1
mango-shake | Mango Shake | मैंगो शेक | glass | 250 | 260 | glass:f9a825 | mango:100 whole-milk:150 sugar:10
banana-shake | Banana Shake | बनाना शेक | glass | 250 | 280 | glass:f3df9a | banana:100 whole-milk:170 sugar:10
strawberry-shake | Strawberry Shake | स्ट्रॉबेरी शेक | glass | 250 | 278 | glass:f29cae | strawberry:100 whole-milk:160 sugar:18
badam-milk | Badam Milk | बादाम दूध | glass | 200 | 245 | glass:f4dc8c | whole-milk:230 almonds:10 sugar:15 green-cardamom:0.3
lemon-tea | Lemon Tea | लेमन टी | cup | 150 | 160 | cup:c87a2a | black-tea:150 sugar:8 lemon-juice:6
sabudana-vada | Sabudana Vada | साबूदाना वड़ा | unit | 60 | 60 | pakora:e8c77a | +sago:20 potato:25 peanuts:8 vegetable-oil:8 cumin:0.5 green-chili:1 pink-himalayan-salt:0.7
sabudana-kheer | Sabudana Kheer | साबूदाना खीर | bowl | 150 | 400 | bowl:fbf6e8:ffffff,d9a457 | +sago:25 whole-milk:400 sugar:35
kuttu-roti | Kuttu Roti | कुट्टू की रोटी | unit | 60 | 60 | flat:8a6a4a:1 | kuttu-atta:35 potato:15 ghee:4 pink-himalayan-salt:0.5
kuttu-puri | Kuttu Puri | कुट्टू की पूरी | unit | 28 | 28 | puff:8f6440 | kuttu-atta:16 potato:7 vegetable-oil:6 pink-himalayan-salt:0.3
kuttu-cheela | Kuttu Cheela | कुट्टू का चीला | unit | 80 | 80 | flat:9c764e:3 | kuttu-atta:30 plain-yogurt:20 vegetable-oil:5 pink-himalayan-salt:0.6
singhara-roti | Singhara Roti | सिंघाड़े की रोटी | unit | 60 | 65 | flat:b99a70:1 | singhara-atta:35 potato:20 ghee:5 pink-himalayan-salt:0.5
singhara-halwa | Singhara Halwa | सिंघाड़े का हलवा | bowl | 100 | 300 | bowl:8a4f2a:f4ead0,9fb35a | singhara-atta:60 sugar:60 ghee:35
rajgira-roti | Rajgira Roti | राजगिरा रोटी | unit | 60 | 60 | flat:c9a266:1 | rajgira:35 potato:20 ghee:4 pink-himalayan-salt:0.5
rajgira-laddu | Rajgira Laddu | राजगिरा लड्डू | unit | 25 | 27 | balls:d9b878 | rajgira:15 jaggery:12 ghee:1
samak-rice | Samak Rice (Vrat ke Chawal) | समा के चावल | bowl | 150 | 300 | rice:f4ecd6 | samak:100
samak-khichdi | Samak Khichdi | समा की खिचड़ी | bowl | 200 | 330 | rice:ead9a8:5a9a3c,9c5a24 | samak:60 potato:60 peanuts:15 ghee:10 pink-himalayan-salt:2
vrat-aloo | Vrat ke Aloo (Jeera Aloo) | व्रत के आलू | bowl | 150 | 240 | bowl:e2b04a:f2d488,f2d488 | potato:250 ghee:12 cumin:2 green-chili:4 cilantro:4 pink-himalayan-salt:3
fruit-chaat | Fruit Chaat | फ्रूट चाट | bowl | 150 | 236 | salad:f2b84a:k | apple:60 banana:60 american-type-grape:30 pomegranate:30 orange:50 lemon-juice:5 pink-himalayan-salt:0.5
fruit-bowl | Fruit Bowl | फ्रूट बाउल | bowl | 200 | 200 | salad:f2d27a:k | apple:50 banana:40 papaya:50 american-type-grape:30 pomegranate:30
makhana-kheer | Makhana Kheer | मखाना खीर | bowl | 120 | 400 | bowl:fbf0d2:fffaf0,d9a457 | +makhana:25 whole-milk:500 sugar:35 almonds:8 green-cardamom:0.5
lauki-halwa | Lauki Halwa | लौकी का हलवा | bowl | 100 | 260 | bowl:b9cf6a:f4ead0,d9a457 | bottle-gourd:300 whole-milk:150 sugar:45 ghee:20 almonds:6
peanut-chikki | Peanut Chikki | मूंगफली चिक्की | unit | 20 | 100 | squares:b9772f:e0b070 | peanuts:55 jaggery:45 ghee:2
curd-sugar | Curd with Sugar (Dahi Cheeni) | दही चीनी | bowl | 150 | 158 | bowl:fefcf2:f4ead0 | plain-yogurt:150 sugar:8
"""

EXTRA = {
    # USDA FoodData Central, per 100 g raw: kcal, protein, carbs, fat, fibre, sugar, sodium mg, sat, mono, poly
    'bajra': (378, 11.0, 72.8, 4.2, 8.5, 0.0, 5, 0.7, 0.8, 2.1),
    'jowar': (329, 10.6, 72.1, 3.5, 6.7, 2.5, 2, 0.6, 1.1, 1.6),
    'urad': (341, 25.2, 59.0, 1.6, 18.3, 0.0, 38, 0.1, 0.1, 1.1),
    'soya': (327, 51.5, 33.9, 1.2, 17.5, 16.4, 3, 0.1, 0.2, 0.5),
    'sago': (358, 0.2, 88.7, 0.0, 0.9, 3.4, 1, 0.0, 0.0, 0.0),
    # Popped makhana (fox nut), Gopalan et al. 1987 as quoted in PMC3551101; fibre, sugar and sodium not listed
    'makhana': (347, 9.7, 76.9, 0.1, None, None, 0, 0.0, 0.0, 0.0),
}

WHEY = {'p': 0.8, 'an': 0.8, 'c': 0.08, 'su': 0.08, 'f': 0.93, 'sa': 0.93, 'mu': 0.93, 'po': 0.93, 'na': 0.4}
