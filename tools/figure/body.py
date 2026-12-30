import os
for _k in ("OMP_NUM_THREADS","OPENBLAS_NUM_THREADS","MKL_NUM_THREADS"): os.environ.setdefault(_k,"1")
import json, numpy as np, os
D='/tmp/claude-0/s/812647208220/scratchpad/art112/mh/makehuman/data/'
def load_obj():
    V=[];F=[];G=[];g=''
    for l in open(D+'3dobjs/base.obj'):
        if l[:2]=='v ': V.append([float(x) for x in l.split()[1:4]])
        elif l[:2]=='g ': g=l.split()[1]
        elif l[:2]=='f ': F.append([int(x.split('/')[0])-1 for x in l.split()[1:]]); G.append(g)
    return np.array(V),F,G
def target(name,n):
    d=np.zeros((n,3))
    for l in open(D+'targets/macrodetails/%s.target'%name):
        if l[0]=='#' or not l.strip(): continue
        a=l.split(); d[int(a[0])]=[float(x) for x in a[1:4]]
    return d
_c={}
def body(sex):
    if sex in _c: return _c[sex]
    V,F,G=load_obj(); n=len(V)
    eth=['caucasian','asian','african']
    for e in eth: V=V+target('%s-%s-young'%(e,sex),n)/3
    mix={'male':[('maxmuscle-averageweight',.62),('averagemuscle-averageweight',.38)],'female':[('averagemuscle-averageweight',.62),('maxmuscle-averageweight',.28),('averagemuscle-minweight',.10)]}[sex]
    for m,w in mix: V=V+w*target('universal-%s-young-%s'%(sex,m),n)
    sk=json.load(open(D+'rigs/default.mhskel')); W=json.load(open(D+'rigs/default_weights.mhw'))['weights']
    J={k:V[i].mean(0) for k,i in sk['joints'].items()}
    B=sk['bones']; _c[sex]=(V,F,G,B,J,W); return _c[sex]
if __name__=='__main__':
    for s in ('male','female'):
        V,F,G,B,J,W=body(s); b=set(i for f,g in zip(F,G) if g=='body' for i in f); X=V[list(b)]
        print(s,X.min(0),X.max(0),{k:J[k].round(2).tolist() for k in ['upperarm01.L____head','lowerarm01.L____head','wrist.L____head','upperleg01.L____head','lowerleg01.L____head','foot.L____head','head____head']})
