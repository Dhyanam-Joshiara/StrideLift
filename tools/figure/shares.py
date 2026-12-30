"""which muscles are yellow (main) and blue (helping) in a drawing: the same as the 2D body in the app. shares.json is written by the app itself"""
import json,os
from pack import MAP
D=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'shares.json')))
WHOLE={'chest':['chestMiddle','chestUpper','chestLower'],'shoulders':['shoulderFront','shoulderSide','shoulderBack'],'back':['backSides','backMiddle'],'trapezius':['backTop'],'lowerback':['backLower'],'biceps':['bicepsFront','bicepsSide'],'forearm':['forearm'],'triceps':['tricepsOuter','tricepsLong'],'quads':['thighFront'],'hamstrings':['thighBack'],'glutes':['glutes'],'calves':['calf','calfDeep'],'abdomen':['absFront'],'obliques':['absSide']}
OF={p:m for m,l in WHOLE.items() for p in l}; OF.update(thighInner='quads',hipSide='glutes')
def of(name):
    a=MAP.get(name,name); l=D[a]; e=next((x for x in l if x['id']==a),l[0]); s=e['shares']
    if s:
        have={OF[p] for p in s}; more=[p for q in e['sec'] if q!=e['primary'] and q not in have for p in WHOLE[q]]   # helper muscles without parts of their own are blue as a whole
        top=[p for p in WHOLE[e['primary']] if p not in s] if e['primary'] not in have else []   # the main muscle always shows, like on the 2D body
        return [p for p in s if s[p]>=1]+top,[p for p in s if s[p]<1]+[p for p in more if p not in top]
    m=WHOLE[e['primary']]; return m,[p for q in e['sec'] if q!=e['primary'] for p in WHOLE[q]]
