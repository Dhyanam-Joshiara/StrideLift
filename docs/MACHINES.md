# Machines: the same exercise on different equipment

One cable tower shows 13.75 kg and another one needs 26 kg for the same effort. Both are right. The second machine passes the rope over more **moving** wheels, or its labels are made differently. If both go into one history, "last time", the hints and the records are wrong.

So StrideLift lets you name a machine. Each machine keeps its own weights. You never have to: if you train on one machine, nothing changes.

## What you see

- **In the menu of a cable or machine exercise** (the three dots, or "How to, swap"): **Machine**.
- **One offer**, when a set is about 1.6 times heavier than your heaviest usual set, or that much lighter than your lightest one: "Another machine today?". The x closes it for this exercise today. Sets you did and weights you typed stay when you choose a machine this way. The sets after them follow: on a new machine they take the weight of your last set, on a known one what you did there. In a lighter week, after a "go lighter" tip or with pain, a light weight does not ask.
- **A line under the exercise**, "Machine: Tall tower by the mirror · Change", but only for exercises you have already done on a named machine.

A new machine needs a name ("Machine 1" is suggested). The question about the wheels is optional.

A machine is offered for all exercises with the same equipment (Cable, or Machine). If you use [Places](../lib/models/place.dart), a new machine belongs to the current place and is offered there, and for the exercises you have already done on it.

At the start of a workout the app takes the machine you used last for this exercise at this place.

## What is kept apart

For each machine, on its own: last time, the previous-set line, weight hints, warm-up steps, lighter parts, personal records and the record line during the workout.

The sets without a machine are the **usual machine**. They stay exactly as they were.

The all-time record of the exercise, the graphs, goals, strength levels and the numbers compared between exercises come from the **usual machine only**. An easier machine cannot make your record jump. The records of the other machines are listed below, with their names. If an exercise has never been done without a machine, the machine you used first counts as the usual one.

A routine's planned weight and your own progression rules belong to the usual machine. On another machine the app uses what you did there.

## The wheels

- A wheel that **stays in place** only turns the rope. It does not change the weight.
- A wheel that **travels with the weights** shares the load. With one, the handle feels like about half of the number on the stack. With two, about a quarter. The handle also travels two or four times as far.

So only the moving wheels count, not all of them.

If the app knows the wheels of the usual machine and of the new one, and you have never used the new one, it says for example "About 27.5 kg here, an estimate from the wheels." and fills that in, rounded to your weight step. It is never counted as a record. If it does not know, the new machine starts with 0 kg and your usual reps, and without a hint.

**It is only an estimate.** Ropes and wheels have friction. Some machines print the felt weight on the stack already, and then the wheels must not be counted again. Cams and levers on machines change the feel too. Your first set on the machine is the real answer.

A wheel fixed to your **handle** (not to the weights) works the other way round and makes the handle feel heavier. This is rare. The question does not cover it: answer "I don't know".

## Total volume

Volume ("kg lifted") uses the number you typed. Only when the wheels of both the usual machine and the other machine are known, the sets of the other machine are counted at their felt weight (for example 26 kg with one moving wheel against a usual machine with none counts as 13 kg). Otherwise there is no honest way to convert, and the typed number counts.

## Typing and plus and minus

Any weight can be typed exactly, such as 13.75 or 26. On cable and machine exercises the plus and minus buttons keep the machine's own numbers: from 13.75 they go to 16.25, not to 17.5. If you have used three or more weights on a machine, the smallest difference between them is its step. The ruler moves in 0.25 kg. A list of plates you entered for the exercise belongs to the usual machine, and a heavier typed weight is no longer pulled back to it.

## Moving, renaming, removing

- **Old sets**: open the history of the exercise and tap "Machine: ..." under a workout. One workout at a time.
- **Rename or change the wheels**: the pencil in the list of machines.
- **Remove**: the machine is no longer offered. Its sets stay apart under its name, so they do not mix into your records. Undo is in the message.

## Data

Machines and the wheels of the usual machines are saved with your other data, in backups and in the sync. Each logged exercise remembers its machine. An older version of the app ignores this and shows all sets together.

## Limits

- The CSV export does not say which machine was used.
- If you change the machine in the middle of an exercise, all its sets of that day move to the new machine.
- Exercises with a bar (Smith machine, leg press with a typed sled weight) can have a machine too; the bar or sled weight stays one per exercise.

## Source

The pulley rules are school physics for ideal ropes and wheels (mechanical advantage). We did not measure any gym machine.
