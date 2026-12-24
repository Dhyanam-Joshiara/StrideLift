# Scanning food packs

Tap the barcode button next to the food search, hold the barcode of a packet inside the frame, and the food page opens with the numbers of that pack. This page says what happens behind it, what is sent, and why numbers can be wrong.

## Where the button is

- Food page, next to "What did you eat?"
- "Add to a meal", next to the search. The same page is used to add an ingredient to a dish.
- The "+" sheet: "Scan a food pack".
- Shopping list: puts the name of the pack on the list.

There are always three ways: the camera, **Type the number** (the digits under the bars) and **Choose a photo**. On a computer or an iPhone only typing works for now.

## What happens, step by step

1. The first time, one sentence explains the camera. Android asks for permission only after you tap "Open the camera".
2. The camera page reads the code. The code must be seen twice in a row, so one blurry picture cannot give a wrong number. The phone buzzes and the page closes.
3. The last digit of every barcode is a check digit. StrideLift calculates it, and tells you when a typed number does not fit together.
4. The app looks for the pack in this order:
   1. your own numbers for this barcode,
   2. packs already saved on your phone,
   3. the internet (Open Food Facts), if you allowed it.
5. The normal portion page opens. Nothing is logged until you tap the button. Then you can scan another.

A pack found once is saved on the phone. The second scan needs no internet.

## Which codes work

EAN-13, EAN-8, UPC-A and UPC-E, the striped codes on nearly all food. QR codes work only when they carry a product number (a "GS1 Digital Link"). Other QR codes, such as offers, are ignored with a short note.

Codes that a shop prints itself, for example for loose vegetables or meat by weight, are not in any public list. Add those yourself.

## What is sent, and what is not

- The camera picture stays in the phone's memory for a moment, is never saved and never sent.
- Only the **barcode number** goes to Open Food Facts, together with the name, version and public web address of the app, as they ask every app to do. As with any website, they see the internet address of your connection. No name, no account, no food diary.
- The very first time, the app asks before it goes online. "No, stay offline" is respected.
- The switch is in Settings and in Food, Customize: **Look up products on the internet**. With it off, scanning still works for packs you saved or typed yourself.
- At most 10 questions a minute are sent. Open Food Facts allows 15.

## When there is no internet

The app says so, keeps the barcode, and offers "Add it yourself" with the barcode already attached. Saved barcodes wait under "Scanned packs" in the food search. When you open that page again, up to five of them are tried again, at most every five minutes. You can remove one with the cross.

A very slow connection stops after 12 seconds and is treated the same way.

## Where the numbers come from

[Open Food Facts](https://world.openfoodfacts.org) is a free food list made by volunteers. Its data is under the [Open Database License (ODbL)](https://opendatacommons.org/licenses/odbl/1-0/). The portion page shows "Data from Open Food Facts"; tap it to see the pack there.

What the app does with an answer:

| On the list | In StrideLift |
|---|---|
| Energy only in kJ | divided by 4.184 to get kcal |
| Salt, but no sodium | 1 g salt = 400 mg sodium |
| Numbers only for one serving, weight known | converted to 100 g or 100 ml |
| Numbers only for one serving, weight not known | counted in servings |
| Serving "3 biscuits (18.8 g)" | portion "1 biscuit", 6.3 g |
| Pack up to 600 g or 1 litre | portion "Pack", so half a pack is one tap |
| "6 x 330 ml" | portion "Single pack", 330 ml |
| Sold in ml or litres | counted as a drink, in ml |
| A number that is not there | **not known**, never 0. It is not counted, and the page says so |

The English name is used when there is one, with the brand after it.

## Why numbers can be wrong

People type them in from packs. They can slip, the recipe can change, and the same brand can differ between countries. So the app checks each pack and says **"These numbers look odd. Check the pack."** when:

- protein, carbs or fat is above 100 g in 100 g, or together above 106 g,
- there are more than 930 kcal in 100 g (pure fat has about 900),
- sugar is higher than carbs, or saturated fat is higher than fat,
- the calories do not fit protein, carbs and fat. Protein and carbs count 4 kcal per gram, fat 9. Fibre, sugar alcohols and alcohol are allowed for. A difference of up to 20%, or 30 kcal if that is more, is fine.

The check only warns. It never changes a number, and it cannot find every mistake. For allergies always read the pack itself: StrideLift does not show allergens.

## How to correct a pack

Tap **Wrong numbers?** on the portion page, copy the numbers from the pack and save. Your numbers now belong to this barcode and always win over the list. They are in My foods, where you can change or delete them. After deleting, the list counts again.

Corrections stay on your phone. They are not sent to Open Food Facts. If you want to fix a pack for everybody, tap "Data from Open Food Facts" and correct it there.

Meals that you logged before a correction keep the numbers they had.

## Backups

Scanned packs, your corrections, waiting barcodes and the switch are part of every backup. An older version of the app can read such a backup. It keeps your own foods and everything you logged, but forgets the saved packs.

## For developers

- Codes and check digits: `lib/models/barcode.dart`. Reading an answer and the odd-number check: `lib/models/food_pack.dart`. Asking: `lib/services/pack_lookup.dart`. Saved packs: `lib/state/pack_state.dart`. Pages: `lib/screens/nutrition/pack.dart`.
- Camera page: `ScanActivity.kt`, `ScanBridge.kt`, `CodeReader.kt`, with CameraX (Apache-2.0) and ZXing core (Apache-2.0). No Google Play services and no ML Kit.
- The address is `https://world.openfoodfacts.org/api/v2/product/<code>.json`. Version 2 is marked as deprecated but supported. If it ends, version 3.5 and later has a new `nutrition` structure and `readPack` must learn it.
- The answers in `test/pack_scan_test.dart` are **built by hand** from the Open Food Facts documentation and its own test files. The lookup has not been tested against the live service yet.
