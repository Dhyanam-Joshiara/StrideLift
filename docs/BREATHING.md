# Breathing: for training, to calm down, for mindfulness

Home, More, **Breathing**. It is also linked from Recovery, from Sleep and mood, and from the menu of a running workout.

The rhythms are in `lib/models/breathing.dart`, the page and the player in `lib/screens/breathing_screen.dart`, the sounds in `lib/services/breath_sound.dart`, the tests in `test/breathing_test.dart`.

## The exercises

Numbers are seconds: in, hold, out, rest.

| Name | Rhythm | What for |
|---|---|---|
| **For your workout** | | |
| Focus before a set | 4-2-4 | One calm minute, then lift |
| Between sets | 3-5 | Breath back sooner |
| After the workout | 4-6 | Come down |
| **To calm down** | | |
| Long sigh | 3, a short sip of 1, out 7 | The strongest effect on mood in a study of 5 minutes a day |
| Even | 5-5 | Six breaths a minute |
| Box | 4-4-4-4 | Steady and clear |
| Relax | 4-7-8 | Before sleep |
| **Mindfulness** | | |
| Just watch | free | Notice the breath, change nothing |
| Alternate nostrils | in left 4, out right 6, in right 4, out left 6 | Nadi Shodhana |
| Humming bee | 4, hum 8 | Bhramari |
| Ocean breath | 5-7 | Ujjayi, the breath of yoga |
| Deep breaths and pause | 30 deep breaths, pause with empty lungs, hold 15, three times | Strong |
| Shamanic rhythm | 2-2 without a pause, with a drum, 3 to 8 minutes | Strong |

Both strong ones end with two calm minutes that start by themselves. Everything can be stopped at any time. From 30 seconds on it is saved in Recovery.

## A breathing line for every exercise

Each exercise says in one line how to breathe: out on the push, out on the pull, tighten the belly before a deadlift, keep breathing in a plank. The line comes from the movement of the exercise (`breathCue`). If the steps already say it, the line stays away.

## The shamanic breath, and what the app does not do

People who ask for "psychedelic" breathing mean connected breathing: fast, deep, without a pause, with music or a drum. Long sessions (holotropic breathwork, conscious connected breathing) can bring strong pictures and feelings. They last from half an hour to several hours, with a trained person beside you.

The app gives a **short and gentle** version of it on purpose:

- At most 15 breaths a minute and 8 minutes, then two calm minutes.
- A list of reasons not to do it has to be confirmed each time.
- It is hidden for people under 18, in pregnancy, and for everyone who told the app about a heart problem or high blood pressure.
- It promises no visions and heals nothing.

The drum is calculated on the phone: 210 beats a minute, a pace often used for shamanic drumming. No recording, no download.

## Where this comes from

| Point | Source | Read |
|---|---|---|
| 5 minutes a day for a month: breathing lifted mood more than meditation, the long sigh most. People with heart disease, glaucoma, seizures, pregnancy, psychosis or bipolar disorder were left out | Balban and others, 2023, [PMC9873947](https://pmc.ncbi.nlm.nih.gov/articles/PMC9873947/) | In full |
| Who should not do fast connected breathing: heart and vessel disease, high blood pressure, aneurysm, glaucoma, retina problems, weak bones, seizures, severe mental illness, strong medicine, recent surgery or injury, pregnancy | Study on holotropic breathwork, [PMC4677109](https://pmc.ncbi.nlm.nih.gov/articles/PMC4677109/) | In full |
| Fast breathing with music can bring bliss and a changed state of mind in healthy people | Kartar and others, 2025, [PMC12385377](https://pmc.ncbi.nlm.nih.gov/articles/PMC12385377/) | Summary only |
| About six breaths a minute calms the heart | Laborde and others, 2022 | Summary only |
| Holding the breath while lifting raises blood pressure a lot | [PubMed 7741618](https://pubmed.ncbi.nlm.nih.gov/7741618/), [23222073](https://pubmed.ncbi.nlm.nih.gov/23222073/) | Summary only |
| Yoga breathing, humming | [PMC7336946](https://pmc.ncbi.nlm.nih.gov/articles/PMC7336946/), [PMC5755957](https://pmc.ncbi.nlm.nih.gov/articles/PMC5755957/) | Summary only |

"Breath back sooner" between sets is what the exercise is for. No study shows that it makes you lift more. This is no medical treatment.
