"""camera that keeps the whole body in the picture, and enough pictures for a smooth movement"""
import numpy as np
from draw import Cam
def ease(x): return x*x*x*(x*(6*x-15)+10)
def plan(e,m=.018,step=2.2,gear=False):
    cyc=getattr(e,'cyclic',False); n=36 if cyc else 25; T=[i/n if cyc else ease(i/(n-1)) for i in range(n)]; V=[]; B=[]
    for t in T: e.p=e.pose(t); b_=e.f.r.pose(e.p).copy(); V.append(b_); B.append(np.vstack([b_]+[q[0] for q in (e.props(e.f) if gear else []) if not isinstance(q[0],str) and (gear=='all' or q[0][:,1].min()>e.floor+1.6)]))
    y,p,c,h,W,H=e.cam; c=np.array(c,float); a=W/H; cut=False
    for _ in range(4):
        cam=Cam(y,p,tuple(c),h,W,H); Q=[cam.px(v)/H for v in V]; Z=[cam.px(v)/H for v in B] if gear else Q; lo=np.min([q.min(0) for q in Z],0); hi=np.max([q.max(0) for q in Z],0); S=np.array([a,1.])
        over=np.maximum(np.maximum(m-lo,hi-(S-m)),0)
        if over.max()<=1e-3: break
        if _==0 and max(-lo.min(),(hi-S).max())<-.004: break
        cut=True; g=max(1.,((hi-lo)/(S-2*m)).max()); ctr=S/2; lo=(lo-ctr)/g+ctr; hi=(hi-ctr)/g+ctr; h=h*g
        d=np.minimum(lo-m,0)+np.maximum(hi-(S-m),0); c=c+cam.r*d[0]*h-cam.u*d[1]*h
    P=list(zip(Q,Q[1:]+Q[:1] if cyc else Q[1:])); big=max(np.percentile(np.linalg.norm(b-a_,axis=1),97) for a_,b in P)*100
    N=int(np.clip(np.ceil(n*big/step/4)*4,48,72)) if cyc else int(np.clip(np.ceil((n-1)*big/step/4)*4+1,25,61))
    return (y,p,tuple(c),h,W,H),N,cut,big
