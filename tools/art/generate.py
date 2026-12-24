import os

import incline_bench_press
import lateral_raise
import squat
from ink import ART

for slug, pose in (("lateral-raise", lateral_raise), ("squat", squat), ("incline-bench-press", incline_bench_press)):
    with open(os.path.join(ART, slug + ".f.txt"), "w") as f:
        f.writelines(pose.frame(i).trace() + "\n" for i in range(3))
