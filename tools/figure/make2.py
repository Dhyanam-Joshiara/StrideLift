"""make2.py <drawing>:<male|female> [frames] : the finished drawing with natural arms, new camera, thin lines, yellow and blue muscles -> lf2/"""
import sys,warnings; warnings.filterwarnings('ignore'); from full import *; import arms,json; from fit import plan; from moves import path
ANG={}
for k in range(4):
    p='ang_%d.json'%k
    if os.path.exists(p): ANG.update(json.load(open(p)))
for _n,_a in ANG.items():
    y0,p0,v0=_a['was']
    if v0>=.0055: _a['now']=[y0,p0,v0]            # was easy to see already: stays
    elif p0<15 and _a['now'][1]>20: _a['now'][1]=20.   # standing: not too much from above
if os.path.exists('ang_fix.json'):
    for _n,_v in json.load(open('ang_fix.json')).items(): ANG[_n]=dict(was=ANG[_n]['was'],now=(ANG[_n]['was'][:2] if _v is None else [float(x) for x in _v])+[0.])
def low(e,name,a):
    """belly turned away from the camera: then the front half of the side wall is yellow too"""
    return name in CORE
CORE=set(json.load(open('core.json'))) if os.path.exists('core.json') else set()
def ready(name,sx):
    """exercise with arms, aim and camera set"""
    base=ALL[name]; c=base(fig(sx)).cam; e=type(base.__name__,(base,),{'cam':None})(fig(sx)); f=e.f; f.only=cams.SIDE.get(name); f.leg={'standing-quad-stretch':'.L'}.get(name); w=shares.of(name); f.aim='up' if 'chestUpper' in w[0] and 'chestMiddle' not in w[0] else 'low' if 'chestLower' in w[0] and 'chestMiddle' not in w[0] else None
    a=ANG.get(name); f.core='absFront' in w[0] and low(e,name,a)
    y,p=(a['now'][0],a['now'][1]) if a else c[:2]; e.cam=(y,p)+tuple(c[2:]); f.ground=getattr(e,"floor",None); arms.Arms(e,name); return e,w
def make(name,sx,some=None):
    e,w=ready(name,sx); cyc=getattr(e,'cyclic',False); c_,N,cut,big=plan(e,gear='all' if name in cams.WHOLE else name in cams.A or (name in ANG and ANG[name]['now'][:2]!=ANG[name]['was'][:2])); y,p,c,h,W,H=c_; cam=Cam(y,p,c,h,int(W*1.25),int(H*1.25)); fr=[]
    for i in (range(N) if some is None else some(N)): e.p=e.pose(i/N if cyc else ease(i/(N-1))); fr.append(picture(e,cam,w))
    P=[]
    if some is None and not cyc and getattr(e,'arrow',None) is not None:
        old=ALL[name].cam; ALL[name].cam=c_; P=[q*1000/H for q in path(name,sx,1.)]; ALL[name].cam=old
    return dict(w=1000*W/H,frames=fr,arrow=P,up=True if cyc else (e.arrow[2] if getattr(e,'arrow',None) else 1),cyclic=cyc,cam=c_,big=big)
if __name__=='__main__':
    import time; load(); cams.apply(); os.makedirs('lf2',exist_ok=True)
    if sys.argv[1]=='all':
        k,n=int(sys.argv[2]),int(sys.argv[3]); J=[(q,s) for q in json.load(open('names.json')) for s in('male','female')][k::n]
    else: J=[a.split(':') for a in sys.argv[1:]]
    for i,(q,s) in enumerate(J):
        p='lf2/%s.%s.pkl'%(q,s)
        if sys.argv[1]=='all' and os.path.exists(p): continue
        t=time.time()
        try: d=make(q,s)
        except Exception as x: print('FAIL',q,s,repr(x),flush=True); continue
        pickle.dump(d,open(p+'.t','wb')); os.replace(p+'.t',p); print(i+1,len(J),q,s,len(d['frames']),'%.0fs'%(time.time()-t),flush=True)
