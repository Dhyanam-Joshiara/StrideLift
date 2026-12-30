# Drawing exercises for StrideLift

The owner loves this style ("so much better"): thin white lines, a real man and woman, smooth movement, the working muscle in yellow, a small arrow. Every exercise must be **clear at first sight and correct**: a beginner copies what he sees. You write poses, the program draws.

Folder: `/tmp/claude-0/s/812647208220/scratchpad/art112` (short: A). Python: `cd A && v/bin/python`. No git, no app code, do not edit shared files (`rig, draw, figure, lines, moves, m_chest, m_upper, m_legs, props, sheet, make, pack`). If a shared file has a bug, tell it in your report.
Your work: `group_<g>.json` (id, name, muscle, equipment, art, steps). Your file: `g_<g>.py`, starting with `from props import *`. Register every exercise under its **drawing name**: `ALL.update({'<art>': Class})` (field `art`; if it is empty use the `id`). Two exercises with the same `art` need one drawing.

## How a drawing works
Units are decimetres. x: the figure's left is +x. y: up. z: forward (the face looks to +z). Origin is near the hips of the standing figure. Read `m_chest.py`, `m_upper.py`, `m_legs.py` first: 58 finished exercises, almost every pose family is there (Lying bench, SeatMachine, CableStand, Curl, Row, Hinge, Lunge, SquatBase, PullUp, PushUp, Plank, HipThrust, Crunch, HangRaise ...). **Subclass or copy the nearest one**; many exercises are 3 to 8 lines.
```python
class DbSumoSquat(SquatBase):
    work=('quads','glutes','adductors'); w=2.6; out=38
    cam=(24,9,(0,-.3,.3),20,860,720)      # yaw, pitch, centre, height of the view, width px, height px (720)
    arrow=(('hip',),(150,0),0)             # points followed, shift in px, 1: effort is t 0->1, 0: effort is t 1->0; None for none
    def pose(s,t): p={'curl':85}; s.base(p,t); ...; return p      # t 0..1 = start to end
    def props(s,f): return dumbbell(...)
```
`pose` returns: `root` (place of the pelvis; `s.root` standing), `rootR` (`rot(X,deg)`: + leans forward, -90 lies on the back, +90 on the belly, `rot(Y,..)` turns), `spine` (+ bends forward), `twist`, `side`, `neck` (+ looks down), `look`, `clav`/`clav.L` (raise, forward), and for each side `.L` `.R`: `hand` (WRIST point), `elbow` (direction the elbow points to), `grip` (finger direction, palm direction), `foot` (ankle point), `footR`, `toe`, `knee` (direction the knee points to), `curl` (fingers: 85 fist, 10 open).
Helpers: `s.grip(p,'.L',point,fingers,palm)` puts the fist around a point; `s.stand(p,width,z,out)`; `s.ua s.fa s.leg s.shin` lengths of upper arm, forearm, thigh, shin; `s.sh s.hip s.ank s.floor s.k` (k scales for the woman); `f.r.info['palm.L']`, `knee`, `ankle`, `elbow`, `shoulder`; `ang(a,b,t)`, `mix(p,q,t)`, `key(t,(0,a),(.5,b),(1,c))` for movements with several moments.
Equipment: `barbell dumbbell plate` and everything in `props.py` (kettlebell, ezbar, band, loopband, handle+pulley+post for cables, ring, bench, crate, exball, wall, smith, trapbar, landmine, bars, highbar, disc) and `cyl box tube ball ('wire',[points])`. Machines: simple but recognisable, few parts.
Muscles for `work`: chest upchest lowchest triceps biceps forearms delts rear traps lats erectors abs obliques glutes hams quads adductors abductors hipflexors calves tibialis neck. Main muscle first, at most three; use the catalogue's muscle.
Movements that go round (running, cycling, rope, climbing, crawling): `cyclic=True`, `arrow=None`, `pose(t)` with pose(0)==pose(1) (use sin/cos). Holds and stretches: move slowly into the position and stay near it (small breathing movement for holds).

## Rules
1. Follow the exercise's own `steps`, name and equipment exactly. Bodyweight means no weights. One-armed means one arm works. If name, steps and equipment disagree, draw the common gym version of the name and report it.
2. Hands really hold the thing, both feet stand on the floor (or box, pad), nothing goes through the body, joints never bend the wrong way, bars do not pass through heads or thighs. Knees follow the toes. Cables run to their pulley, bands to their anchor.
3. Choose the view that explains it best: usually 25 to 60 degrees from the front, from behind for back exercises, from the side for pushdowns, hinges, floor work. The working muscle must be visible. Head and feet, weights and arrow stay inside the picture in all moments, figure as big as possible.
4. Neighbours must look different: decline is not flat, close grip is not wide, single-arm is not both.
5. The same class must work for man and woman (use s.k and the lengths, not fixed numbers, where bodies differ).

## Check
`v/bin/python sheet.py g_<g> name1,name2,name3,name4 out_<g>1.png male` (then `female`) shows start, middle with arrow, end; two exercises in a row; 6 to 8 exercises per sheet (about 20 to 40 seconds). **Look at every sheet with the Read tool, zoom where unsure, and fix until you would teach a beginner with it.** Look at every exercise as man AND woman. Read images sparingly: 6 to 8 exercises per image.
Do not run `make2.py`; the computing is done later for all.
Work in batches of 8, save after each batch. The computer is shared: at most one sheet at a time.
Report in under 250 words: number done, names left out with reason, exercises you are unsure about, catalogue mistakes you noticed (name, steps, equipment), bugs in shared files.
