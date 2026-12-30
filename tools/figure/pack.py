"""lf2/*.pkl -> assets/lines/<slug>.<m|f>.bin
header: 'L2', width u16, frames u8, flags u8 (1: effort goes from first to last frame), arrows u8
then arrow lines, then for each frame five groups (outline, thin, main muscle, helping muscles, fibres): count varint, each line: points varint, first point and steps as zigzag varints in quarter units"""
import pickle,sys,os,numpy as np,glob
MAP={'bench':'bench-press','close-bench':'close-grip-bench-press','db-bench':'dumbbell-bench-press','db-incline':'incline-dumbbell-press','db-fly':'flat-dumbbell-fly','incline-bench':'incline-bench-press','high-to-low-fly':'cable-high-to-low-fly','low-to-high-fly':'cable-low-to-high-fly','crossover':'cable-fly','high-to-low-press':'cable-high-to-low-press','cable-press':'cable-chest-press','push-up':'push-up','chest-dip':'chest-dip','pec-deck':'pec-deck','chest-press-machine':'machine-chest-press','barbell-curl':'ez-bar-curl','db-curl':'bicep-curl','hammer-curl':'hammer-curl','cable-curl':'cable-curl','incline-curl':'incline-dumbbell-curl','preacher-curl':'preacher-curl','bar-pushdown':'tricep-pushdown','rope-pushdown':'rope-tricep-pushdown','overhead-rope':'overhead-tricep-extension','skull-crusher':'skull-crusher','bench-dip':'bench-dip','barbell-row':'barbell-row','db-row':'one-arm-dumbbell-row','db-row-two':'dumbbell-bent-over-row','cable-row':'seated-row','pull-up':'pull-up','chin-up':'chin-up','straight-arm-pulldown':'straight-arm-pulldown','face-pull':'face-pull','overhead-press':'overhead-press','db-shoulder-press':'seated-dumbbell-press','lateral-raise':'lateral-raise','front-raise':'front-raise','rear-raise':'rear-delt-fly','squat':'squat','front-squat':'front-squat','goblet-squat':'goblet-squat','romanian-deadlift':'romanian-deadlift','deadlift':'deadlift','lunge':'walking-lunge','bulgarian-squat':'split-squat','leg-press':'leg-press','leg-extension':'leg-extension','leg-curl':'leg-curl','hip-thrust':'hip-thrust','glute-bridge':'glute-bridge','calf-raise':'calf-raise','plank':'plank','crunch':'crunch','hanging-leg-raise':'hanging-leg-raise','russian-twist':'russian-twist','lat-pulldown':'lat-pulldown'}
def vi(o,n):
    while n>127: o.append(n&127|128); n>>=7
    o.append(n)
zz=lambda n:(n<<1)^(n>>31)
def line(o,l):
    q=np.round(np.asarray(l)*4).astype(int); k=np.r_[True,np.any(np.diff(q,axis=0)!=0,axis=1)]; q=q[k]; vi(o,len(q)); px=py=0
    for x,y in q: vi(o,zz(int(x-px))&0xffffffff); vi(o,zz(int(y-py))&0xffffffff); px,py=x,y
def smooth(a,n=25,g=3.2):
    """an arrow without a kink: even steps, softened, same start and end"""
    a=np.asarray(a,float); k=np.r_[True,np.linalg.norm(np.diff(a,axis=0),axis=1)>1e-6]; a=a[k]
    if len(a)<3: return a
    t=np.r_[0,np.cumsum(np.linalg.norm(np.diff(a,axis=0),axis=1))]; u=np.linspace(0,t[-1],n); q=np.stack([np.interp(u,t,a[:,i]) for i in(0,1)],-1)
    r=int(3*g); w=np.exp(-.5*(np.arange(-r,r+1)/g)**2); w/=w.sum(); e=np.vstack([2*q[0]-q[r:0:-1],q,2*q[-1]-q[-2:-r-2:-1]]); return np.stack([np.convolve(e[:,i],w,'valid') for i in(0,1)],-1)
def pack(d,arrows=True):
    o=bytearray(b'L2'); w=int(round(d['w'])); o+=bytes([w&255,w>>8,len(d['frames']),(1 if d['up'] else 0)|(2 if d.get('cyclic') else 0)]); A=[a for a in d['arrow'] if np.abs(a).max()<3000] if arrows else []; o.append(len(A))
    for a in A: line(o,smooth(a))
    for f in d['frames']:
        for g in f:
            g=[l for l in g if len(l)>1]; vi(o,len(g))
            for l in g: line(o,l)
    return bytes(o)
def dense(L): return np.vstack([np.vstack([np.linspace(a,b,max(2,int(np.linalg.norm(b-a)/4)+1)) for a,b in zip(l[:-1],l[1:])]) for l in L]) if L else np.zeros((0,2))
def calm(d):
    """takes out fine lines and fibres that would show for a single picture only"""
    from scipy.spatial import cKDTree
    F=[list(f) for f in d['frames']]; N=len(F); cyc=d.get('cyclic'); far=lambda T,q: np.median(T.query(q)[0]) if T is not None else 99.; out=0
    tree=lambda L: cKDTree(dense(L)) if L else None
    M=[tree(f[0]) for f in F]; move=[far(M[i-1],dense(F[i][0])) if i or cyc else 0 for i in range(N)]
    for g in(1,4):
        T=[tree(f[g]) for f in F]; keep=[]
        for i in range(N):
            a,c=(i-1)%N,(i+1)%N
            if not cyc and i in(0,N-1): keep.append(F[i][g]); continue
            if max(move[i],move[c])>7: keep.append(F[i][g]); continue
            K=[l for l in F[i][g] if not(far(T[a],dense([l]))>12 and far(T[c],dense([l]))>12)]; out+=len(F[i][g])-len(K); keep.append(K)
        for i in range(N): F[i][g]=keep[i]
    d['frames']=[tuple(f) for f in F]; return d,out
if __name__=='__main__':
    out=os.environ.get('GYM','/home/user/Gym')+'/assets/lines/'; os.makedirs(out,exist_ok=True); T=0; cut=0
    for p in sorted(glob.glob('lf2/*.pkl')):
        n,s=os.path.basename(p)[:-4].rsplit('.',1)
        n=MAP.get(n,n); d,q=calm(pickle.load(open(p,'rb'))); cut+=q; b=pack(d); T+=len(b); open(out+n+'.'+s[0]+'.bin','wb').write(b)
    print(len(glob.glob(out+'*')),'files',T//1024,'KB','single-picture lines taken out',cut)
