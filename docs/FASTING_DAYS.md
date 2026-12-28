# Fasting days: one meal, fruits, Ekadashi

For people who fast on some days, for example every Monday or on Ekadashi. This is not the fasting timer (16 hours and so on) and not Ramadan mode. Both still work as before.

The code: `lib/models/fast_day.dart` (what is saved and planned), `lib/models/tithi.dart` (Ekadashi dates), `lib/models/vrat_foods.dart` (fasting foods), `lib/state/fast_day_state.dart`, `lib/widgets/fast_day_card.dart`, tests in `test/fasting_days_test.dart`.

## The three kinds

| Kind | Means |
|---|---|
| One meal | You eat once, until you are full |
| Fruits and fasting food | Fruit, milk, nuts, sabudana, makhana and the like, through the day |
| One meal of fasting food | One full meal without grains and dal |

There is no kind for eating nothing or drinking no water. The app does not track or praise that.

## Switching it on

- **Today:** Food, the three dots, "Fasting today?", then the kind. The same row is under the fasting timer and in the window of a day in the calendar, also for other days. Changing it or "Not a fasting day" is in the same place, with Undo.
- **Every week:** "Fasting days", then tap the weekdays. Each has its own kind.
- **Ekadashi:** one switch, with a fixed kind or "Ask me each time". "Ask me" starts with what you chose the last time.
- **Several days:** first and last day, for example Navratri, at most 31 days.

**A day with a fixed kind counts by itself.** Every Monday, Ekadashi with a kind you chose, or several days: from the start of the day it is a fasting day, and nobody asks. Food says "Fasting day, one meal" with "Change" for another kind or "Not a fasting day", with Undo. Home says nothing extra.

**Only "Ask me each time" asks.** Then Home and Food show "Ekadashi today" with Yes, Change and Not today. Until you answer, the day does not count, but nobody asks about missing meals. After two logged meals the question goes away. If it is also one of your fixed days, the app asks once, starting with the kind of that day. Without an answer the fixed day counts as always.

**The past stays as it was.** A plan counts from the day you switch it on, never backwards. Switching it off or changing it does not touch earlier days. If you logged breakfast, lunch and dinner on such a day, the app sees a normal day and does not count it. With the two kinds of fasting food, only meals with food that is usually left out count for that. A day you answered yourself always stays what you said.

If two plans meet, Ekadashi comes first, then the several days, then the weekday.

"Remind me the evening before" is off until you switch it on. It is one quiet note at 7 in the evening, and none for a day you already answered.

## How Ekadashi is worked out

Ekadashi is the 11th tithi (lunar day) of both halves of the lunar month. A tithi is the time in which the moon gains 12 degrees on the sun, so the 11th runs from 120 to 132 degrees, and in the dark half from 300 to 312. The phone works out where the sun and the moon stand. No internet is needed.

The fast day is then found with the sunrise:

1. It is the day whose sunrise lies inside the 11th tithi.
2. If two sunrises lie inside, it is the second day.
3. If no sunrise lies inside, it is the day on which the tithi begins.

**Place.** Sunrise and date depend on where you are. In India the app uses New Delhi for the whole country. In other time zones it uses one large city of that zone (London, New York, Dubai, Singapore and so on), and for a zone it does not know a point in the middle of it at 25 degrees north. Outside India you can choose "Use the dates for India". The app does not ask for your location.

**How exact it is.** We compared the start and end of all 396 Ekadashis from 2025 to 2040 with a second astronomy program (PyEphem). The largest difference was a little over 2 minutes. The published New Delhi times we checked for 2026 differ by 3 minutes at most. The fast day was the same for 395 of 396. On 12 November 2028 the tithi starts almost exactly at sunrise, so calendars can differ there. There are 24 or 25 days a year, 13 to 16 days apart.

**Why your calendar can say another day.**

- Some Vaishnava calendars, such as ISKCON, want the 11th tithi to have begun 96 minutes before sunrise. If it has not, they fast one day later. "My calendar is often one day later" uses this rule. It moves only the days it concerns, for example 10 July 2026 to 11 July.
- Your town has another sunrise than the city we use.
- Some families follow a printed panchang or their temple.

So each date can be moved by one day with a tap. When in doubt, your own calendar is right. The names of the Ekadashis are left out on purpose, because leap months make them easy to get wrong.

## What changes on a fasting day

- **Food:** "Fasting day, one meal" in place of the empty meal. No "usual lunch?", no fuel line for a run, and no question about a missing meal in the evening or on Home. The calorie bar says "Today may be lower, that is fine". It is neither a success nor a failure.
- **Water** is still offered and reminded, also while the fasting timer runs.
- **Averages and reports** keep the day in the average and add a line: "Without 2 fasting days: 2,050 kcal a day". It does not count for or against "days on target". The CSV file gets a column for it. Shared pictures and progress reports do not mention it.
- **Goals:** other days keep their normal goal. My plan never answers a time with fasting days by suggesting less food. If weight falls faster than planned, it may still suggest more.
- **Weight hints, "What we noticed" and patterns** leave the day out.
- **Missions, medals, challenges:** nothing is won for eating little. Missions about breakfast and full days of meals are not chosen for a week near a fasting day. For a challenge about logging food the day counts as logged.
- **Training:** one sentence in the ready line, "Go lighter today, eat first if you train hard", only when nothing more important is there: pain, illness, bad sleep, sore muscles and a light week come first. The ready number does not change.

## Fasting foods

With the two kinds of fasting food, usual foods come first in search and in "Often". Grains, dal, soya, onion, garlic, meat, fish and eggs come last and carry the words "Usually not on Ekadashi". Nothing is blocked. "Fine for me" takes the mark off that food for good.

The foods of the app have a fixed list (`lib/catalog/fasting_foods.dart`, written by `tools/indian_foods/fasting.py`). Your own foods are recognised by their words (`lib/models/vrat_foods.dart`), your own dishes by what is in them. A food in neither list carries no mark. Customs differ: some families drink tea and eat paneer or samak rice, some do not.

## Safety

- Not offered under 18, after an eating disorder answer, or in pregnancy and breastfeeding. Without a known age the app asks for the birthday first.
- With diabetes, high blood pressure or regular medicines in My plan, the app asks "Have you asked your doctor?" and needs a clear yes before the first day and before a plan.
- The first explanation says once: if you feel dizzy, weak or ill, stop and eat.
- In Ramadan mode the fasting days rest. While any of these rules hold, planned days do not count.
- The app never praises several fasting days in a row.

These are careful choices of this app, the same as for the [fasting timer](CALORIE_PLAN.md#safety). They are not medical advice.

## Your data

Fasting days are saved on the phone and in your backups. They do not go to the watch. Old backups still load. Resetting the app removes them.

## Sources

- Jean Meeus, Astronomical Algorithms: formulas for sun and moon, shortened to the 35 largest terms for the moon.
- Drik Panchang, New Delhi: tithi times and fast days for 2026 and 2027, from the values given to us and from search results on 28 December 2026. We could not open the full lists.
