"""angle.py part of: finds the nearest camera angle that shows the working muscle well; writes angles_<part>.json"""
import sys,json,importlib,numpy as np,glob,os,pickle
from m_legs import *; from moves import ALL; from draw import cast; import lines
k,n=int(sys.argv[1]),int(sys.argv[2]); T=json.load(open('dim.json'))[k::n]; O={}
def seen(e,ts,cam):
    out=[]
    for V,F,pr,A0 in ts:
        Vs=[V];Fs=[F];L=[np.zeros(len(F),int)];S=[np.ones(len(F),bool)];o=len(V)
        for q in pr: Vs.append(q[0]);Fs.append(q[1]+o);o+=len(q[0]);L.append(np.full(len(q[1]),9));S.append(np.ones(len(q[1]),bool))
        b=cast(cam,np.vstack(Vs),np.vstack(Fs),np.concatenate(L),np.concatenate(S)); on=b['hit']&(b['tri']<len(F)); f_=F[b['tri'][on]]; u,v=b['u'][on][:,None],b['v'][on][:,None]; A=A0[f_[:,0]]*(1-u-v)+A0[f_[:,1]]*u+A0[f_[:,2]]*v; out.append(e.f.region(A,e.work).sum()/(cam.W*cam.H)*100)
    return np.array(out)
for m,nm in T:
    if m!='m_legs': importlib.import_module(m)
    E=[ALL[nm](fig(s)) for s in('male','female')]; TS=[]
    for e in E:
        r=[]
        for t in(.05,.5,.95): e.p=e.pose(t); V=e.f.r.pose(e.p).copy(); r.append((V,e.f.F,[q for q in e.props(e.f) if not isinstance(q[0],str)],e.f.A))
        TS.append(r)
    y,p,c,h,W,H=E[0].cam; best=None; base=None
    for dy in(0,-15,15,-30,30):
        for pp in sorted({p,26,34,42}):
            if pp<p-1 and dy!=0: continue
            cam=Cam(y+dy,pp,c,h*1.05,W//4,H//4); a=np.concatenate([seen(e,ts,cam) for e,ts in zip(E,TS)]); s=min(a.mean(),1.6)+.7*min(a.min(),.8)-.011*abs(dy)-.016*max(0,pp-p)
            if dy==0 and pp==p: base=(s,a)
            if best is None or s>best[0]: best=(s,a,y+dy,pp)
    O[nm]=[m,best[2],best[3]]; print(nm,'cam',(y,p),'->',(best[2],best[3]),'seen %.2f/%.2f -> %.2f/%.2f'%(base[1].mean(),base[1].min(),best[1].mean(),best[1].min()),flush=True)
json.dump(O,open('angles_%d.json'%k,'w'))
