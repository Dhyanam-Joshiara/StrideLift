import json,numpy as np,collections
from arms import over,SIDE,TURN,BACK
O={}
import os
for k in range(4): O.update(json.load(open('all_%d.json'%k)))
for k in range(4):
    if os.path.exists('few_%d.json'%k): O.update(json.load(open('few_%d.json'%k)))
ex=lambda v:[over(v[0],*BACK),over(v[1],*SIDE),over(v[2],*TURN)]
c=collections.Counter(q['kind'] for r in O.values() for q in r.values()); print(len(O),c)
for w in('was','now'):
    n=[sum(max(ex(q[w])[i] for q in r.values())>8 for r in O.values() if r) for i in range(3)]; print(w,'too far: back %d, side %d, turn %d'%tuple(n))
L=[]
for n,r in O.items():
    for d,q in r.items():
        e=ex(q['now']); 
        if max(e[1:])>8 or q['miss']>.12 or q['body'][1]>.3 or (e[0]>8 and q['kind']!='flat'): L.append((max(e[1]*1.2,e[2],q['miss']*80,q['body'][1]*30),n+d,q['kind'],[round(v) for v in q['now']],round(q['miss'],2),[round(v,1) for v in q['body']]))
print('arm in body: was',sum(any(q['body'][0]>.3 for q in r.values()) for r in O.values()),'now',sum(any(q['body'][1]>.3 for q in r.values()) for r in O.values()));print(len({x[1][:-2] for x in L})); 
for x in sorted(L,reverse=True):
    if x[1].endswith('.L') or x[1][:-2]+'.L' not in [y[1] for y in L]: print(*x[1:],end=' | ')
