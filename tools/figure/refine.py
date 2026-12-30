"""refine.py k n [names]: keeps outline, camera and movement of every drawing, computes thin lines, main muscle, helping muscles and fibres again -> lf2/"""
import sys,json,glob,os,pickle,importlib,numpy as np,cv2,time
from m_legs import *; from moves import ALL; import lines,cams,anat,shares
from lines import smooth,rdp,trace,join; from draw import cast,Cam; from fit import ease; from skimage.morphology import skeletonize
from figure import HAIR
SOFT=lambda m,on,s=2.5: cv2.GaussianBlur(cv2.morphologyEx(m.astype(np.float32),cv2.MORPH_CLOSE,np.ones((7,7))),(0,0),s)*on
def rings(m,sc,org,least=120):
    out=[]; cs_,_=cv2.findContours((m>.5).astype(np.uint8),cv2.RETR_CCOMP,cv2.CHAIN_APPROX_NONE)
    for q in cs_:
        if cv2.contourArea(q)>least: l=q[:,0].astype(float); l=np.vstack([l,l[:1]]); out.append(rdp(smooth(l,2.5),.6)*sc+org)
    return out
def strokes(E,sc,org,least,sig): return [rdp(smooth(l,sig),.4)*sc+org for l in join(trace(skeletonize(E))) if len(l)>=least]
def rim(L,on):
    """border between two neighbouring areas"""
    E=np.zeros(on.shape,bool); E[:,1:]|=(L[:,1:]!=L[:,:-1])&on[:,1:]&on[:,:-1]; E[1:]|=(L[1:]!=L[:-1])&on[1:]&on[:-1]; return E
def free(L,out,gap=6.,least=16.):
    """thin lines keep a small distance from the outline, so nothing looks doubled"""
    from scipy.spatial import cKDTree
    def dense(l):
        l=np.asarray(l,float); d=np.diff(l,axis=0); n=np.maximum(2,(np.sqrt((d*d).sum(1))/2).astype(int)+1); k=np.repeat(np.arange(len(d)),n); u=np.arange(n.sum())-np.repeat(np.cumsum(n)-n,n); return l[k]+d[k]*(u/(n[k]-1))[:,None]
    if not out: return L
    T=cKDTree(np.vstack([dense(np.asarray(l)) for l in out if len(l)>1])); R=[]
    for l in L:
        p=dense(np.asarray(l)); ok=T.query(p)[0]>=gap; run=[]
        for i in range(len(p)+1):
            if i<len(p) and ok[i]: run.append(p[i])
            else:
                if len(run)>1:
                    q=np.array(run); n=np.linalg.norm(np.diff(q,axis=0),axis=1).sum(); whole=np.linalg.norm(np.diff(p,axis=0),axis=1).sum()
                    if n>=min(least,whole*.7): R.append(rdp(q,.35))
                run=[]
    return R
def moment(e,cam_full,work,out=()):
    f=e.f; V=f.r.pose(e.p); F=f.F; Vs=[V];Fs=[F];o=len(V); full=cam_full; pr=list(e.props(f))
    if f.sex=='female': pr.append(ponytail(f))
    for q in pr:
        if not isinstance(q[0],str): Vs.append(q[0]);Fs.append(q[1]+o);o+=len(q[0])
    A0=f.A; q_=full.px(V); lo=np.clip(np.floor(q_.min(0)).astype(int)-8,0,[full.W-40,full.H-40]); hi=np.clip(np.ceil(q_.max(0)).astype(int)+8,lo+40,[full.W,full.H]); cam=full.window(lo[0],lo[1],hi[0],hi[1]); FF=np.vstack(Fs)
    b=cast(cam,np.vstack(Vs),FF,np.zeros(len(FF),int),np.ones(len(FF),bool)); on=b['hit']&(b['tri']<len(F)); f_=F[b['tri'][on]]; u,v=b['u'][on][:,None],b['v'][on][:,None]; A=A0[f_[:,0]]*(1-u-v)+A0[f_[:,1]]*u+A0[f_[:,2]]*v
    sc=1000/full.H; org=np.array([cam.x0-full.x0,cam.y0-full.y0],float)*sc; thin=[]; face=[]
    for w_,(t,uu,vv) in enumerate(f.marks):
        g=F[t]; P=V[g[:,0]]*(1-uu-vv)[:,None]+V[g[:,1]]*uu[:,None]+V[g[:,2]]*vv[:,None]; q=cam.px(P); z=np.linalg.norm(P-cam.eye,axis=1); xi=np.clip(q.round().astype(int),1,[cam.W-2,cam.H-2]); vis=np.array([b['z'][y-1:y+2,x-1:x+2].max() for x,y in xi])>z-.12; vis&=b['tri'][xi[:,1],xi[:,0]]<len(F); nn=nrm(np.cross(V[g[:,1]]-V[g[:,0]],V[g[:,2]]-V[g[:,0]])); vis&=(nn@cam.f)<-.25; run=[]
        for i in range(len(q)+1):
            if i<len(q) and vis[i]: run.append(q[i])
            else:
                if len(run)>5: (face if w_>=f.fixed else thin).append(rdp(smooth(np.array(run),1.5),.3)*sc+org)
                run=[]
    if f.sex=='male':
        h=np.zeros(on.shape,bool); h[on]=f.labels(A)==HAIR
        if h.any(): near=np.abs(b['z']-cv2.blur(b['z'].astype(np.float32),(3,3)))<.05; face+=strokes(rim(h,on)&near,sc,org,14,4.)
    lay=[]; ms=[]
    for names in work:
        m=np.zeros(on.shape,bool); a=np.zeros(len(A),bool)
        for n in names: a|=anat.part(f,A,n,f.only)
        m[on]=a; m=SOFT(m,on); ms.append(m); 
    helps=np.where(ms[0]>.5,0,ms[1]); lay=[rings(ms[0],sc,org),rings(helps,sc,org)]; fib=[]
    inner=cv2.erode((ms[0]>.5).astype(np.uint8),np.ones((7,7)))>0
    for n in work[0]:
        if n=='absFront': continue
        m=np.zeros(on.shape,bool); m[on]=anat.part(f,A,n,f.only); r=np.zeros(on.shape); r[on]=np.floor(anat.fibre(f,A,n)); near=np.abs(b['z']-cv2.blur(b['z'].astype(np.float32),(3,3)))<.05
        fib+=strokes(rim(r,m)&inner&near,sc,org,22,6.)
    return free(thin,out)+free(face,out,2.2,5.),lay[0],lay[1],fib
def refine(nm,sx,some=None):
    d=pickle.load(open('lf/%s.%s.pkl'%(nm,sx),'rb')); e=ALL[nm](fig(sx)); e.f.only=cams.SIDE.get(nm); y,pi,c,h,W,H=d.get('cam') or e.cam; full=Cam(y,pi,c,h,int(W*1.25),int(H*1.25)); N=len(d['frames']); fr=[]; w=shares.of(nm); e.f.aim='up' if 'chestUpper' in w[0] and 'chestMiddle' not in w[0] else 'low' if 'chestLower' in w[0] and 'chestMiddle' not in w[0] else None
    for i in (range(N) if some is None else some): e.p=e.pose(i/N if d.get('cyclic') else ease(i/(N-1))); fr.append((d['frames'][i][0],)+moment(e,full,w,d['frames'][i][0]))
    d['frames']=fr; return d
def load():
    G={}
    for f in sorted(glob.glob('group_*.json')):
        for r in json.load(open(f)):
            q=r['art'] or r['id']
            if q not in G or 'fix' in f: G[q]='g_'+f[6:-5]
    G['yuris-shoulder-band-warmup']='g_mobility_cardio'; G['cable-romanian-deadlift']='g_cable_band'
    for m in sorted(set(G.values())): importlib.import_module(m)
    for m in('g_fix','g_fix2','g_out'): importlib.import_module(m)
if __name__=='__main__':
    load(); k,n=int(sys.argv[1]),int(sys.argv[2]); os.makedirs('lf2',exist_ok=True)
    J=[(a,s) for a in sorted(ALL) for s in('male','female') if os.path.exists('lf/%s.%s.pkl'%(a,s)) and (len(sys.argv)<4 or a in sys.argv[3:])][k::n]; t=time.time()
    for i,(nm,sx) in enumerate(J):
        p='lf2/%s.%s.pkl'%(nm,sx)
        if os.path.exists(p) and len(sys.argv)<4: continue
        try: d=refine(nm,sx)
        except Exception as x: print('FAIL',nm,sx,repr(x),flush=True); continue
        pickle.dump(d,open(p+'.t','wb')); os.replace(p+'.t',p); print(i+1,len(J),nm,sx,'%.0f'%(time.time()-t),flush=True)
