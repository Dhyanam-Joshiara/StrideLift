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
def held(props,c):
    """the handle in this hand: (gap, point, direction, thickness)"""
    best=None
    for q in props:
        if getattr(q,'line',None) is None or q.thick>.6: continue
        m,pt,u=nearest(q.line,c); g=m-q.thick
        if pt is not None and (best is None or g<best[0]): best=(g,pt,u,q.thick)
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
