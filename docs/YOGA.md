# Yoga: guided flows

Home, More, **Yoga**. It is also linked from Breathing, Recovery, Sleep and mood, and from "Log a sport" when you choose Yoga or Surya Namaskar.

The flows are in `lib/models/yoga.dart`, the page and the player in `lib/screens/yoga_screen.dart`, the tests in `test/yoga_test.dart`. The poses are normal exercises in `lib/catalog/exercise_catalog.dart`, so you can also search for them or put them into a workout.

## The flows

| Flow | Length | What for |
|---|---|---|
| Sun salutation | 1, 3 or 6 rounds, 2 minutes each, then a minute of rest | Surya Namaskar, 12 steps |
| Wake up | 5 min | A stiff back in the morning |
| Strength | 7 min | Legs, core, shoulders |
| After lifting | 7 min | Hips, back, shoulders |
| After a run | 6 min | Calves, hamstrings, hips |
| Balance | 5 min | Ankles and a calm head |
| Before sleep | 7 min | Slow, mostly on the floor |

## How the player works

- A large picture of the pose, its name, one line on how to do it, the time left and the next pose.
- **Breathing:** in the sun salutation each step is one breath. In all other poses it is 4 seconds in and 6 seconds out.
- **A voice** names each pose and says when to change sides, and soft tones mark the breath. Both can be switched off.
- **Both sides** always get the same time. A test checks it.
- Pause, one pose back, one pose on, stop.
- From one minute on the flow is saved as Yoga or Surya Namaskar, with the calories of a gentle practice, and counts as mobility for the day. Shorter ones are not saved.

## The sun salutation

One round is the flow on both sides: first the right leg goes back, and it is the right foot that comes forward again, then the same with the left.

| Step | Pose | Breath |
|---|---|---|
| 1 | Prayer | out |
| 2 | Raised arms | in |
| 3 | Standing forward fold | out |
| 4 | Low lunge | in |
| 5 | High plank | hold for a moment |
| 6 | Eight-limb | out |
| 7 | Cobra | in |
| 8 | Downward dog | out |
| 9 | Low lunge | in |
| 10 | Standing forward fold | out |
| 11 | Raised arms | in |
| 12 | Prayer | out |

Schools differ in small things. This is the common form with 12 steps.

## Safety

- **Glaucoma:** head-down poses raise the pressure in the eye within a minute, downward dog the most. The page says so and names a doctor.
- **Pregnancy:** who told the app about it sees only flows that do not lie on the belly or flat on the back, and the advice to take a prenatal class.
- No headstand and no shoulder stand. Most reported yoga injuries of the eyes come from upside-down poses.

## Where this comes from

| Point | Source | Read |
|---|---|---|
| Eye pressure rose within a minute in four head-down poses, most in downward dog | [PMC4689525](https://pmc.ncbi.nlm.nih.gov/articles/PMC4689525/) | Summary only |
| Reported harms of yoga, and the advice to avoid upside-down poses with glaucoma | Cramer and others, 2013, [PMC3797727](https://pmc.ncbi.nlm.nih.gov/articles/PMC3797727/) | Summary only |
| Yoga may help balance in healthy people, the studies are mixed | [PMC3995122](https://pmc.ncbi.nlm.nih.gov/articles/PMC3995122/) | Summary only |
| Better balance and flexibility in older people than without exercise | [PMC6451238](https://pmc.ncbi.nlm.nih.gov/articles/PMC6451238/) | Summary only |
| The effort of a sun salutation depends on the pace, about 3 to 7 times sitting still | [PubMed 27433961](https://pubmed.ncbi.nlm.nih.gov/27433961/) | Summary only |
| Pregnancy: not flat on the back for longer | [NHS](https://www.nhs.uk/pregnancy/keeping-well/exercise/), [ACOG](https://www.acog.org/womens-health/faqs/exercise-during-pregnancy) | Summary only |

The flows were put together for this app from common poses. No yoga teacher has checked them yet.
