"""better camera angles, so the working muscle can be seen: name -> (from the side, from above)"""
from moves import ALL
A={'incline-bench':(36,36),'db-incline':(36,36),'smith-incline-bench-press':(48,34),'incline-dumbbell-fly':(30,36),'incline-cable-fly':(58,34),'incline-dumbbell-hammer-press':(44,36),'incline-chest-press-machine':(58,24),'hip-abduction-machine':(66,20),'banded-seated-hip-abduction':(68,24),'barbell-floor-press':(62,36),'cable-low-to-high-press':(20,12),'cable-press':(46,20),'dumbbell-pullover':(68,34),'flat-cable-fly':(56,38),'neutral-grip-floor-press':(62,38),'machine-crunch':(42,10),'dumbbell-romanian-deadlift':(70,9),'hip-airplane':(60,12),'db-bench':(38,38),'drag-curl':(28,8)}
WHOLE={'human-flag-hold','tuck-human-flag','smith-shoulder-press','doorway-chest-stretch','adv-tuck-planche','tuck-planche','full-planche','skierg','smith-hack-squat','barbell-seated-overhead-triceps-extension','barbell-wide-bench-press','ring-bicep-curl','smith-bulgarian-split-squat','smith-machine-split-squat','cable-internal-rotation','ring-row','kettlebell-clean-and-press'}  # these show all of their equipment
def apply():
    for n,(y,p) in A.items():
        if n in ALL: c=ALL[n].cam if isinstance(ALL[n].cam,tuple) else ALL[n](__import__('m_legs').fig('male')).cam; ALL[n].cam=(y,p)+tuple(c[2:])
