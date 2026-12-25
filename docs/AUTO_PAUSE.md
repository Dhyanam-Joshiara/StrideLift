# Automatic pause

The clock stops when you stand still, for example at a traffic light, and goes on when you move again.

## What you see

- The run page says "Paused" at the top and "Paused by itself. Move to go on." under the distance. The dot on the line shows the pause sign.
- The notification of the run says the same.
- A short buzz. If the workout voice is on, it says "Paused" and "Going on". There is no other sound.
- "Go on" starts the clock again at once. It then stays on until you have really moved and stopped again.
- The Pause button still works. A pause made with the button stays until you press Resume.
- The first time, a short note explains it and leads to the switches. "Go on" is in the same note.
- After 30 minutes standing still it asks once: "Still running?" with Finish or Go on.
- At the end of the result page, "Moving 31:20, total 34:05" appears when the two times differ.

## Where to switch it

On for runs and rides, off for walks and hikes. Each has its own switch: under Start on the run page, and in Settings, Training, Automatic pause. The choice is kept in backups.

Planned easy, long and recovery runs pause like any other run. Their minutes are moving time, so standing at a traffic light does not use them up.

In a run with intervals (fast parts and rests, or running and walking in turn) it is off while a step is running by time, warm-up and cool-down included, because standing is part of the rest. During a step measured by distance it works as usual. In a session with stations it is off.

## The rules and numbers

Positions with a GPS error over 35 m are ignored. A lost or weak signal is never read as standing still: nothing happens until good positions come back.

| Activity | Standing below | Moving again from |
|---|---|---|
| Run | 2.5 km/h | 4 km/h |
| Walk | 1.3 km/h | 1.7 km/h |
| Hike | 0.9 km/h | 1.3 km/h |
| Ride | 3.6 km/h | 6.5 km/h |

The two numbers differ so that the clock does not flicker on and off.

**When the phone gives a speed** (most Android phones do): the clock stops when three quarters of the last 9 seconds were below the standing speed and the positions are not clearly travelling. It goes on after 2 fast positions in a row (3 for walks and hikes).

**When there is no speed**: only the positions are used. This takes longer: 12 to 60 seconds for runs and rides, a full 60 seconds for walks and hikes, and for walks and hikes the positions must also stay within a few metres.

Either way the pause is counted from the moment you really stopped, so the standing seconds are taken back out of the time. The metres of the first steps after the stop are kept, and the time is counted from the first of them. Positions that jump around while you stand add no distance.

## What the times mean

- Moving time: the clock you see. Used for pace, kilometre splits and records from a run.
- Total time: from start to finish, with every pause.
- The "fastest 1 km, 5 km" figures still use real time, pauses included, as before.
- FIT files carry both times. GPX files carry the real time of each point.
- Old runs are not changed.

## Tested with made-up tracks

Nothing here was tried with a real phone or real GPS. These are the results on simulated tracks, with the phone's speed (without it in brackets).

| Track | Distance error | Moving time error |
|---|---|---|
| Run with a 40 s traffic light, 1.8 km | +12 m (+11 m) | 0 s (-3 s) |
| Run with five lights, 3.6 km | +26 m (+22 m) | 0 s (-7 s) |
| 10 minutes standing, positions jumping 5 m | +5 m (0 m) | +1 s (-1 s) |
| The same, jumping 10 m | +13 m (-10 m) | +1 s (-3 s) |
| The same, jumping 20 m | +5 m (-15 m) | +1 s (-6 s) |
| Walk at 2 km/h, 15 minutes, no stop | not paused | 0 s |
| Hike at 1.5 km/h with a 3 minute rest | +35 m (+84 m) | 0 s (+10 s) |
| Ride with 4 stops of 7 s and 4 of 30 s | +21 m (+36 m) | +28 s, the 7 s stops are too short to count |
| 3 hours with 18 stops, 30.8 km | +0.8% | +1 s |

## Limits

- A stop shorter than about 9 seconds is not noticed, and neither are the last seconds of a stop if you finish inside them.
- Without a speed from the phone and with very jumpy positions (20 m), single runs were off by up to 130 m and 18 s.
- Very slow movement under half the standing speed counts as standing, for example queuing at a crowded start.
- Updating the notification, the buzz with the screen off and the spoken words have not been checked on a device.
