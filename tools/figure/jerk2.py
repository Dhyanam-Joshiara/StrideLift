"""jerk2.py k n [names] : steps of elbows and hands over the finished frames (new arms), and how far the pose moved against arms_v1"""
import sys; from make2 import *; from armscan import held
load(); cams.apply(); k,n=int(sys.argv[1]),int(sys.argv[2]); O={}; NAMES=sys.argv[3:] or json.load(open('names.json'))
def track(e,N,cyc,raw=None):
    P=[]
    for i in range(N): e.p=(raw or e.pose)(i/N if cyc else ease(i/(N-1))); e.f.r.pose(e.p); P.append(np.concatenate([e.f.r.info[q+d] for q in('elbow','wrist') for d in('.L','.R')]))
    P=np.array(P).reshape(N,4,3); return P
def jumps(P,cyc):
    Q=np.vstack([P,P[:2]]) if cyc else P; a=np.linalg.norm(np.diff(Q,2,axis=0),axis=2); return float(a.max()),int(a.max(1).argmax())
for nm in NAMES[k::n]:
    for sx in('male',):
        try:
            N=31; e,w=ready(nm,sx); cyc=getattr(e,'cyclic',False); P=track(e,N,cyc); a,i=jumps(P,cyc); b,_=jumps(track(e,N,cyc,e.pose.__self__.raw),cyc); f=e.f; V0=f.r.V; ED=np.vstack([f.F[:,[0,1]],f.F[:,[1,2]]]); L0=np.linalg.norm(V0[ED[:,0]]-V0[ED[:,1]],axis=1)+1e-6; tear=0; A=e.pose.__self__; bend=miss=0.
            for t in np.linspace(0,1,9):
                e.p=e.pose(t); V=e.f.r.pose(e.p); L=np.linalg.norm(V[ED[:,0]]-V[ED[:,1]],axis=1); tear=max(tear,float((np.maximum(0,L-.62)*(L/L0>2.2)).sum()))
                for d in('.L','.R'): I=e.f.r.info; u,v=nrm(I['elbow'+d]-I['shoulder'+d]),nrm(I['wrist'+d]-I['elbow'+d]); bend=max(bend,float(np.degrees(np.arccos(np.clip(u@v,-1,1)))))
                miss=max(miss,float(getattr(e.f.r,'miss',0) or 0))
            O[nm+'.'+sx]=dict(jump=a,at=i,raw=b,bend=bend,miss=miss,tear=tear)
            if a>max(.6,1.5*b) or bend>156 or miss>.1 or tear>7: print(nm,'jump %.2f (pose %.2f) at %d, bend %.0f, miss %.2f, skin %.1f'%(a,b,i,bend,miss,tear),flush=True)
        except Exception as x: print('FAIL',nm,sx,repr(x),flush=True)
    json.dump(O,open('jerk_%d.json'%k,'w'))
print('done',k)
