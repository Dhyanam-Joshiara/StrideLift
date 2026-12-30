"""which muscles are yellow (main) and blue (helping) in a drawing: the same as the 2D body in the app. shares.json is written by the app itself"""
import json,os
from pack import MAP
D=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'shares.json')))
WHOLE={'chest':['chestMiddle','chestUpper','chestLower'],'shoulders':['shoulderFront','shoulderSide','shoulderBack'],'back':['backSides','backMiddle'],'trapezius':['backTop'],'lowerback':['backLower'],'biceps':['bicepsFront','bicepsSide'],'forearm':['forearm'],'triceps':['tricepsOuter','tricepsLong'],'quads':['thighFront'],'hamstrings':['thighBack'],'glutes':['glutes'],'calves':['calf','calfDeep'],'abdomen':['absFront'],'obliques':['absSide']}
def of(name):
    a=MAP.get(name,name); l=D[a]; e=next((x for x in l if x['id']==a),l[0]); s=e['shares']
    if s: return [p for p in s if s[p]>=1],[p for p in s if s[p]<1]
    m=WHOLE[e['primary']]; return m,[p for q in e['sec'] if q!=e['primary'] for p in WHOLE[q]]
