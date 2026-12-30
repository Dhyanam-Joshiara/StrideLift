"""arms.py: natural arms for every exercise. Finds the handle each hand holds, closes the hand round it, lets the wrist follow the forearm
and turns the elbow where wrist or forearm would go further than a real arm can. The same for the whole movement, so nothing jumps."""
import numpy as np, warnings, json, os; warnings.filterwarnings('ignore')
import grasp; from rig import nrm,rot; from armscan import held,look,gaps,nearest
SIDE=(-16.,28.); TURN=(-12.,178.); BACK=(-10.,24.); N=15; GRID=np.arange(-64,65,8.)
OWN={'towel-pull-up':dict(hand={'*':'fist'},th=.33),'standing-calf-raise':dict(keep=True,hand={'*':'flat'}),**{k:dict(stiff=12.,side=(-16.,44.)) for k in('upright-row','smith-upright-row','band-upright-row','cable-upright-row','dumbbell-upright-row','kettlebell-high-pull')},**{k:dict(stiff=40.) for k in('kettlebell-two-arm-military-press','kettlebell-seated-military-press','kettlebell-one-arm-military-press','kettlebell-push-press','kettlebell-clean-and-press','kettlebell-front-squat','kettlebell-snatch','kettlebell-arnold-press')}}   # name -> dict(back=(lo,hi), free='.L.R', side=...) for exercises that move the wrist itself
def over(v,lo,hi): return max(0,lo-v)+max(0,v-hi)
_b={}
def shell(f):
    """the resting trunk as a stack of ovals: height -> half width, middle and half depth"""
    if f.sex in _b: return _b[f.sex]
    V=f.r.V; M,ix=f.r.M,f.r.ix; t=sum(M[:,ix[n]] for n in('root','s5','s4','s3','s2','s1')); arm=sum(M[:,ix[n+d]] for n in('uarm','clav') for d in('.L','.R')); P=V[np.intersect1d(np.unique(f.F),np.where((t>.6)&(arm<.35))[0])]; ys=np.arange(f.r.j['root'][1]-.6,f.r.j['upperarm01.L'][1]+.25,.35); R=[]
    for y in ys: q=P[np.abs(P[:,1]-y)<.3]; R.append((np.abs(q[:,0]).max(),(q[:,2].max()+q[:,2].min())/2,(q[:,2].max()-q[:,2].min())/2))
    h=f.r.j['head']; _b[f.sex]=(ys,np.array(R),np.array([0,h[1]+.35,h[2]+.12]),.78 if f.sex=='male' else .72); return _b[f.sex]
def sunk(f,T,P):
    """how deep points are inside trunk or head (0 outside, 1 at the middle)"""
    ys,R,hc,hr=shell(f); j=f.r.j; out=np.zeros(len(P)); mid=(j['spine02'][1]+j['spine04'][1])/2
    for n,lo,hi in(('s2',mid,99),('s4',-99,mid)):
        q=(P-T[n][1])@T[n][0]; ok=(q[:,1]>=lo)&(q[:,1]<hi)&(q[:,1]>ys[0])&(q[:,1]<ys[-1]); w,c,d=(np.interp(q[:,1],ys,R[:,k]) for k in range(3)); s_=np.sqrt((q[:,0]/w)**2+((q[:,2]-c)/d)**2); out=np.maximum(out,np.where(ok,1-s_,0))
    q=(P-T['head'][1])@T['head'][0]; return np.maximum(out,1-np.linalg.norm(q-hc,axis=1)/hr).clip(0,1)
class Arms:
    def __init__(s,e,name,ask=False,fresh=False):
        s.e=e; s.name=name; s.raw=e.pose; s.own=OWN.get(name,{}); s.G={}; s.hold={}; s.psi={}; s.kind={}; s.cost=0.; s.load(fresh) if not ask else s.scan(); e.pose=s.pose
    def load(s,fresh):
        """the result is kept in armc/, delete a file there to work it out again"""
        p='armc2/%s.%s.json'%(s.name,s.e.f.sex); os.makedirs('armc2',exist_ok=True); j=s.e.f.r.j
        if os.path.exists(p) and not fresh:
            q=json.load(open(p)); s.idx=q['idx']; s.xs={d:(None if v is None else np.array(v)) for d,v in q['xs'].items()}; s.kind=q['kind']; s.hold={d:s.kind[d]!='flat' for d in s.kind}; s.psi={d:np.array(v) for d,v in q['psi'].items()}; s.G={d:grasp.solve(j,d,*q['G'][d]) if q['G'][d] else None for d in s.kind}; return
        s.scan(); json.dump(dict(idx=s.idx,xs={d:(None if v is None else np.asarray(v).tolist()) for d,v in s.xs.items()},kind=s.kind,psi={d:np.asarray(v).tolist() for d,v in s.psi.items()},G=s.Gk),open(p+'.t','w')); os.replace(p+'.t',p)
    def gear(s):
        """the equipment; some of it works out other poses of the same body, so the body is put back afterwards"""
        r=s.e.f.r; T,I=dict(r.T),dict(r.info); o=list(s.e.props(s.e.f)); r.T,r.info=T,I; return o
    def base(s,t):
        e=s.e; p=s.raw(t); e.p=p; e.f.r.pose(p); return p
    def which(s,T):
        """the piece of equipment a hand is nearest to over the whole movement"""
        e=s.e; G={'.L':None,'.R':None}; S={'.L':[],'.R':[]}
        for t in T:
            p=s.base(t); pr=s.gear()
            for d in S:
                x=p.get('grip'+d); x=None if x is None else nrm(np.cross(x[0],x[1])); S[d].append([g+(0 if x is None or g>8 else .8*max(0,.62-abs(float(x@nearest(q.line,e.f.r.info['palm'+d])[2])))) for q,g in zip(pr,gaps(pr,e.f.r.info['palm'+d]))])
        for d in S:
            if len({len(x) for x in S[d]})==1 and S[d][0]: m=np.minimum(np.array(S[d]),9.); m=m.max(0)*.5+m.mean(0)*.5; G[d]=int(m.argmin()) if m.min()<.65 else None
        return G
    def scan(s):
        e=s.e; r=e.f.r; s.Gk={}; s.xs={'.L':None,'.R':None}; T=np.linspace(0,1,N); s.idx=s.which(T); K={'.L':[],'.R':[]}; s.sig={}
        for t in T:
            p=s.base(t); pr=s.gear()
            for d in('.L','.R'):
                g=p.get('grip'+d); h=held(pr,r.info['palm'+d],s.idx.get(d)) if g is not None else None; an=None
                if h is not None: ax=nrm(np.cross(g[0],g[1])); an=np.degrees(np.arccos(np.clip(abs(ax@h[2]),0,1)))
                K[d].append((p,h,an,{k:np.array(r.info[k+d]) for k in('shoulder','wrist','elbow','palm')},r.T['hand'+d][0].copy(),{n:r.T[n] for n in('s2','s4','head')},t))
        s.K=K
        for d in('.L','.R'):
            cu=[p.get('curl'+d,p.get('curl',75)) for p,*_ in K[d]]; ok=[h is not None and h[0]<(.65 if c_>=70 else .3) and an<50 and c_>=45 for (p,h,an,*_),c_ in zip(K[d],cu)]; way=s.own.get('hand',{}).get(d,s.own.get('hand',{}).get('*'))
            s.kind[d]=way or ('gear' if np.mean(ok)>.99 else 'fist' if K[d][0][0].get('grip'+d) is not None and min(cu)>=60 else 'flat'); s.hold[d]=s.kind[d]!='flat'; s.G[d]=None; s.Gk[d]=None
            if s.hold[d]:
                s.G[d]=grasp.solve(r.j,d,.15); s.xs[d]=None; s.xs[d]=s.line(d)
                th=float(np.clip(np.median([k[1][3] for k in K[d]]),.11,.42)) if s.kind[d]=='gear' else s.own.get('th',.11); best=None
                for tilt in((14.,) if s.kind[d]=='fist' else (14.,5.,28.,42.)):
                    if tilt>20 and best[0]<4: break
                    s.G[d]=grasp.solve(r.j,d,th,tilt); v=s.best(d); q=(s.cost,-tilt)
                    if best is None or q[0]+.02*abs(tilt-14)<best[0]-.5: best=(s.cost+.02*abs(tilt-14),s.G[d],tilt)
                s.G[d]=best[1]; s.Gk[d]=[th,best[2]]
                s.xs[d]=s.line(d)
            s.psi[d]=s.best(d)
    def give(s,d): return s.own.get('loose',70 if s.kind[d]=='fist' else 0)
    def way(s,d,p,h): return h[2] if s.kind[d]=='gear' else nrm(np.cross(p['grip'+d][0],p['grip'+d][1]))
    def line(s,d):
        """direction of the handle at every step, without a flip"""
        X=[s.way(d,k[0],k[1]) for k in s.K[d]]; X=[np.asarray(x,float) for x in X]
        for i in range(1,len(X)):
            if X[i]@X[i-1]<0: X[i]=-X[i]
        v=sum(float((k[4]@s.G[d]['x0'])@x) for k,x in zip(s.K[d],X)); return np.array(X)*(1 if v>=0 else -1)
    def grab(s,d,p,h,R,palm=None,t=0.):
        """point and direction of what the hand is closed around"""
        x=s.way(d,p,h); u=t*(N-1); i=min(N-2,int(u)); m=s.xs[d][i]*(1-u+i)+s.xs[d][i+1]*(u-i); return h[1] if s.kind[d]=='gear' else palm,(x if m@x>=0 else -x)
    def state(s,d,k,psi,pole=None):
        """elbow, wrist, hand for one elbow angle, without the skin"""
        p,h,an,I,R,sp,t_=k; r=s.e.f.r; j=r.j; a=r.L('upperarm01'+d,'lowerarm01'+d); b=r.L('lowerarm01'+d,'wrist'+d); S=I['shoulder']; pole=np.asarray(p['elbow'+d] if pole is None else pole,float); miss=0.
        if s.hold[d]: E,W,R,miss=r.reach(S,I['wrist'],a,b,pole,psi,(*s.grab(d,p,h,R,I['palm'],t_),*s.own.get('back',BACK),s.give(d)),s.G[d],p['grip'+d],d)
        else: E,W=r.ik(S,I['wrist'],a,b,r.swing(S,I['wrist'],pole,psi))
        return E,W,R,miss
    def feel(s,d,S,E,W,R):
        class Q: pass
        q=Q(); q.f=Q(); q.f.r=Q(); q.f.r.j=s.e.f.r.j; q.f.r.T={'hand'+d:(R,0)}; q.f.r.info={'shoulder'+d:S,'elbow'+d:E,'wrist'+d:W}; return look(q,d)
    def inside(s,k,E,W):
        S=k[3]['shoulder']; u=np.linspace(.62,1,3)[:,None]; v=np.linspace(.2,1.12,6)[:,None]; z=sunk(s.e.f,k[5],np.vstack([S+(E-S)*u,E+(W-E)*v])); return float((np.maximum(0,z-.06)).sum())
    def soft(s,A,g=1.2):
        """values over the movement without corners; loops close"""
        A=np.asarray(A,float); cyc=getattr(s.e,'cyclic',False); m=5; w=np.exp(-.5*(np.arange(-m,m+1)/g)**2); w/=w.sum(); B=np.concatenate([A[-m-1:-1],A,A[1:m+1]]) if cyc else np.concatenate([np.repeat(A[:1],m,0),A,np.repeat(A[-1:],m,0)]); return np.array([(w[:,None]*B[q:q+2*m+1]).sum(0) for q in range(len(A))])
    def flat(s,V,U): V=V-(V*U).sum(1,keepdims=True)*U; n=np.linalg.norm(V,axis=1,keepdims=True); return V/np.maximum(n,1e-6)
    def best(s,d):
        """the way the elbow points at every step (a direction, so nothing can flip)"""
        K=s.K[d]; free=K[0][0].get('grip'+d) is None; sg=1 if d=='.L' else -1; S=np.array([k[3]['shoulder'] for k in K]); U=np.array([nrm(k[3]['wrist']-k[3]['shoulder']) for k in K]); P=np.array([nrm(k[0]['elbow'+d]) for k in K]); P=P-(P*U).sum(1,keepdims=True)*U
        ref=s.flat(s.soft(P),U); s.cost=0.
        if free or s.own.get('keep'): return ref
        C=np.zeros((N,len(GRID))); EL=np.zeros((N,len(GRID),3)); mid=len(GRID)//2
        for i,k in enumerate(K):
            for m in sorted(range(len(GRID)),key=lambda q:abs(q-mid)):
                ps=GRID[m]; E,W,R,miss=s.state(d,k,ps*sg,ref[i]); EL[i,m]=E; ba,si,tu,be=s.feel(d,k[3]['shoulder'],E,W,R); off=np.linalg.norm(E-EL[i,mid]); body=s.inside(k,E,W)
                C[i,m]=(over(si,*s.own.get('side',SIDE))/9)**2+.35*(si/30)**2+(over(tu,*TURN)/14)**2*(1 if be>8 else .4)+s.own.get('stiff',1.1 if s.kind[d]=='gear' else 2.6)*off**2+.0001*ps**2+22*body+30*miss**2
        cyc=getattr(s.e,'cyclic',False); I=list(range(N)); I=I[:-1]*3 if cyc else I; B=C[I[0]].copy(); Q_=[]
        for a,b in zip(I[:-1],I[1:]): D=((EL[b][:,None]-EL[a][None])**2).sum(2)*1.2+((GRID[:,None]-GRID[None])/8.)**2*.12; Q=B[None]+D; Q_.append(Q.argmin(1)); B=C[b]+Q.min(1)
        m=int(B.argmin()); path=[m]
        for q in Q_[::-1]: m=int(q[m]); path.append(m)
        path=path[::-1]; path=(path[N-1:2*N-2]+[path[N-1]]) if cyc else path; s.cost=float(sum(C[i,m] for i,m in enumerate(path)))
        V=np.array([rot(U[i],GRID[m]*sg)@ref[i] for i,m in enumerate(path)]); return s.flat(s.soft(V,.9),U)
    def pose(s,t):
        p=s.raw(t); e=s.e; r=e.f.r; need=[d for d in('.L','.R') if s.hold[d]]
        for d in('.L','.R'): p['psi'+d]=0.; u=t*(N-1); i=min(N-2,int(u)); p['elbow'+d]=s.psi[d][i]*(1-u+i)+s.psi[d][i+1]*(u-i)
        if need:
            e.p=p; r.pose(p); pr=s.gear(); H={d:(held(pr,r.info['palm'+d],s.idx.get(d)),r.T['hand'+d][0].copy(),np.array(r.info['palm'+d]),t) for d in need}
            for d in need: p['hold'+d]=(*s.grab(d,p,*H[d]),*s.own.get('back',BACK),s.give(d)); p['G_'+d]=s.G[d]
        return p
    def report(s):
        """worst wrist and forearm over the movement: before -> now"""
        out={}
        for d in('.L','.R'):
            if s.K[d][0][0].get('grip'+d) is None: continue
            a=[];b=[]
            for i,k in enumerate(s.K[d]):
                a.append((*s.feel(d,k[3]['shoulder'],k[3]['elbow'],k[3]['wrist'],k[4]),s.inside(k,k[3]['elbow'],k[3]['wrist']))); E,W,R,miss=s.state(d,k,0.,s.psi[d][i]); b.append((*s.feel(d,k[3]['shoulder'],E,W,R),miss,np.linalg.norm(E-k[3]['elbow']),s.inside(k,E,W)))
            a=np.array(a); b=np.array(b); w=lambda v,lo,hi:v[np.argmax([over(x,lo,hi)+1e-3*abs(x-(lo+hi)/2) for x in v])]
            out[d]=dict(kind=s.kind[d],hold=bool(s.hold[d]),was=[float(w(a[:,0],*BACK)),float(w(a[:,1],*SIDE)),float(w(a[:,2],*TURN))],now=[float(w(b[:,0],*BACK)),float(w(b[:,1],*SIDE)),float(w(b[:,2],*TURN))],miss=float(b[:,4].max()),body=[float(a[:,4].max()),float(b[:,6].max())],elbow=float(b[:,5].max()))
        return out
