"""armscan.py k n : what does each hand hold, and how are wrist, forearm and grip (start, middle, end)"""
import sys,warnings; warnings.filterwarnings('ignore'); from refine import *; import grasp
def nearest(line,c):
    best=(9e9,None,None)
    for a,b in zip(line[:-1],line[1:]):
        d=b-a; L=np.linalg.norm(d)
        if L<1e-6: continue
        u=d/L; t=np.clip((c-a)@u,0,L); q=a+u*t; m=np.linalg.norm(c-q)
        if m<best[0]: best=(m,q,u)
    return best
def gaps(props,c):
    """distance of the palm to every piece"""
    return [9. if getattr(q,'line',None) is None or q.thick>.6 else nearest(q.line,c)[0]-q.thick for q in props]
def along(line,c):
    """point and direction on a curved handle, changing evenly when the hand moves (no hopping on a ring)"""
    L=np.asarray(line,float); d=np.linalg.norm(np.diff(L,axis=0),axis=1); s=np.r_[0,np.cumsum(d)]; m,pt,u=nearest(L,c)
    if len(L)<4: return pt,u
    q=np.linspace(0,s[-1],240); X=np.stack([np.interp(q,s,L[:,i]) for i in range(3)],1); T=np.gradient(X,axis=0); T/=np.linalg.norm(T,axis=1,keepdims=True)+1e-9; r=np.linalg.norm(X-c,axis=1); w=np.exp(-.5*((r-r.min())/.11)**2)*(r<r.min()+.45); w/=w.sum(); T=T*np.sign(T@u)[:,None]; g=(w[:,None]*T).sum(0); return (w[:,None]*X).sum(0),g/(np.linalg.norm(g)+1e-9)
def held(props,c,only=None):
    """the handle in this hand: (gap, point, direction, thickness)"""
    best=None
    for q in (props if only is None else [props[only]]):
        if getattr(q,'line',None) is None or q.thick>.6: continue
        m,pt,u=nearest(q.line,c); g=m-q.thick
        if pt is not None and (best is None or g<best[0]): best=(g,pt,u,q.thick)
    if best is not None and only is not None: pt,u=along(props[only].line,c); best=(best[0],pt,u,best[3])
    return best
def look(e,d):
    """bend of the wrist: (back +/ in -, sideways to little finger +/ thumb -, turn of the forearm 0 palm to biceps .. 90 thumb up .. 180 palm away)"""
    r=e.f.r; j=r.j; R=r.T['hand'+d][0]; W,H,fd,pn=grasp.frame0(j,d); fd,pn=R@fd,R@pn; sg=1 if d=='.L' else -1; K=nrm(j['finger2-1'+d]-j['finger5-1'+d]); x=R@K; x=nrm(x-x@fd*fd-x@pn*pn); S,E_,Wp=r.info['shoulder'+d],r.info['elbow'+d],r.info['wrist'+d]; a=nrm(Wp-E_); back=np.degrees(np.arctan2(-(-pn@a) if False else (pn@a),fd@a)); side=np.degrees(np.arcsin(np.clip(-(x@a),-1,1))); g=S-E_; g=nrm(g-g@a*a); m=np.cross(g,a)*sg; q=pn-pn@a*a; turn=(np.degrees(np.arctan2(-(q@m),q@g))+90)%360-90; bend=np.degrees(np.arccos(np.clip(nrm(S-E_)@a,-1,1))); return back,side,turn,bend
if __name__=='__main__':
    load(); cams.apply(); k,n=int(sys.argv[1]),int(sys.argv[2]); O={}
    for nm in sorted(set(os.path.basename(p).rsplit('.',2)[0] for p in glob.glob('lf/*.pkl')))[k::n]:
        e=ALL[nm](fig('male')); O[nm]=[]
        try:
            for t in(0,.25,.5,.75,1.):
                e.p=e.pose(t); e.f.r.pose(e.p); pr=list(e.props(e.f))
                for d in('.L','.R'):
                    c=e.f.r.info['palm'+d]; h=held(pr,c); b=look(e,d); gr=e.p.get('grip'+d); an=None
                    if h and gr is not None: ax=nrm(np.cross(gr[0],gr[1])); an=float(np.degrees(np.arccos(np.clip(abs(ax@h[2]),0,1))))
                    O[nm].append(dict(t=t,d=d,curl=float(e.p.get('curl'+d,e.p.get('curl',75))),gap=None if h is None else float(h[0]),r=None if h is None else h[3],an=an,back=float(b[0]),side=float(b[1]),turn=float(b[2]),bend=float(b[3]),free=gr is None))
        except Exception as x: print('FAIL',nm,repr(x),flush=True)
    json.dump(O,open('arms_%d.json'%k,'w'))
