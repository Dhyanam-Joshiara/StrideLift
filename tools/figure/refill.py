"""refill.py part of: computes only the coloured muscle again, with the same camera and pictures"""
import sys,json,glob,os,pickle,importlib,numpy as np,cv2
from m_legs import *; from moves import ALL; import lines,cams
from lines import finer,smooth,rdp; from draw import cast,Cam; from fit import ease
MINE=set(ALL); k,n=int(sys.argv[1]),int(sys.argv[2]); G={}
for f in sorted(glob.glob('group_*.json')):
    for r in json.load(open(f)):
        q=r['art'] or r['id']
        if q not in G or 'fix' in f: G[q]='g_'+f[6:-5]
G['yuris-shoulder-band-warmup']='g_mobility_cardio'; G['cable-romanian-deadlift']='g_cable_band'
for m in set(G.values()): importlib.import_module(m)
C=('chest','upchest','lowchest'); skip=set(json.load(open('newcam.json'))) if os.path.exists('newcam.json') else set(); done=0
J=[(a,s) for a in sorted(ALL) for s in('male','female') if os.path.exists('lf/%s.%s.pkl'%(a,s)) and a not in skip and any(q in C for q in (ALL[a].work or ())) and (s=='female' or any(q in C[1:] for q in ALL[a].work))][k::n]
side=len(sys.argv)>3
if side: J=[(a,x) for a in sorted(cams.SIDE) for x in('male','female') if a!='cable-cross-body-triceps-extension'][k::n]
for nm,sx in J:
    p='lf/%s.%s.pkl'%(nm,sx); d=pickle.load(open(p,'rb'))
    if d.get('refilled') and not side: continue
    e=ALL[nm](fig(sx)); e.f.only=cams.SIDE.get(nm); y,pi,c,h,W,H=d.get('cam') or e.cam; full=Cam(y,pi,c,h,int(W*1.25),int(H*1.25)); N=len(d['frames']); fr=[]
    for i in range(N):
        e.p=e.pose(i/N if d.get('cyclic') else ease(i/(N-1))); V=e.f.r.pose(e.p); F=e.f.F; Vs=[V];Fs=[F];o=len(V)
        for q in e.props(e.f):
            if not isinstance(q[0],str): Vs.append(q[0]);Fs.append(q[1]+o);o+=len(q[0])
        A0=e.f.A; q_=full.px(V); lo=np.clip(np.floor(q_.min(0)).astype(int)-8,0,[full.W-40,full.H-40]); hi=np.clip(np.ceil(q_.max(0)).astype(int)+8,lo+40,[full.W,full.H]); cam=full.window(lo[0],lo[1],hi[0],hi[1]); FF=np.vstack(Fs)
        b=cast(cam,np.vstack(Vs),FF,np.zeros(len(FF),int),np.ones(len(FF),bool)); on=b['hit']&(b['tri']<len(F)); f_=F[b['tri'][on]]; u,v=b['u'][on][:,None],b['v'][on][:,None]; A=A0[f_[:,0]]*(1-u-v)+A0[f_[:,1]]*u+A0[f_[:,2]]*v
        m=np.zeros(on.shape,np.float32); m[on]=e.f.region(A,e.work); m=cv2.GaussianBlur(cv2.morphologyEx(m,cv2.MORPH_CLOSE,np.ones((7,7))),(0,0),2.5)*on; cs_,_=cv2.findContours((m>.5).astype(np.uint8),cv2.RETR_CCOMP,cv2.CHAIN_APPROX_NONE); sc=1000/full.H; org=np.array([cam.x0-full.x0,cam.y0-full.y0],float)*sc; fill=[]
        for q in cs_:
            if cv2.contourArea(q)>120: l=q[:,0].astype(float); l=np.vstack([l,l[:1]]); fill.append(rdp(smooth(l,2.5),.6)*sc+org)
        a=d['frames'][i]; fr.append((a[0],a[1],fill))
    d['frames']=fr; d['refilled']=1; pickle.dump(d,open(p+'.t','wb')); os.replace(p+'.t',p); done+=1
print('done',done,'of',len(J))
