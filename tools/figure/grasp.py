"""a real closed grip: every finger bends until it touches the handle, the thumb closes from the other side.
Worked out once for each body and handle thickness, in the space of the resting hand."""
import numpy as np
from rig import nrm,rot
_c={}
def frame0(j,d):
    W=j['wrist'+d]; H=j['finger3-1'+d]; sg=1 if d=='.L' else -1; fd=nrm(H-W); pn=nrm(np.cross(j['finger2-1'+d]-W,j['finger5-1'+d]-W))*sg; pn=nrm(pn-pn@fd*fd); return W,H,fd,pn
def seg(a,b,o,x):
    """smallest distance between the piece a-b and the handle axis through o along x"""
    A=a-o-((a-o)@x)*x; B=b-o-((b-o)@x)*x; t=np.clip(-(A@(B-A))/((B-A)@(B-A)+1e-9),0,1); return np.linalg.norm(A+(B-A)*t)
def solve(j,d,r=.15,tilt=14.):
    """-> rotations of the finger joints (in the hand's own space), handle centre c0 and handle direction x0 (towards the thumb)"""
    key=(id(j),d,round(r,3),tilt)
    if key in _c: return _c[key]
    W,H,fd,pn=frame0(j,d); K=[j['finger%d-1%s'%(i,d)] for i in(2,3,4,5)]; side=nrm(K[0]-K[3]); side=nrm(side-side@pn*pn); x=nrm(side-side@fd*fd); th=.055; palm=.09
    # the handle runs across the palm a little slanted, closer to the wrist under the little finger
    m=np.mean(K,0); x0=nrm(np.cos(np.radians(tilt))*x+np.sin(np.radians(tilt))*fd); c0=m-fd*.10+pn*(palm+r); ROT={}; DEG={}
    for i in(2,3,4,5):
        P=[j['finger%d-%d%s'%(i,k,d)] for k in(1,2,3)]+[j['finger%d-3^%s'%(i,d)] if 'finger%d-3^%s'%(i,d) in j else None]
        if P[3] is None: P[3]=P[2]+(P[2]-P[1])*.85
        l0=nrm(P[1]-P[0]); spread=np.degrees(np.arctan2(l0@x,l0@fd)); adj=rot(np.cross(fd,x),-.75*spread); axl=nrm(np.cross(l0,pn)); R=adj; at=P[0]
        for k in(0,1,2):
            L=P[k+1]-P[k]; mx=(92,112,78)[k]; best=0
            for a in np.arange(0,mx+1,1.5):
                Q=R@rot(axl,a); e=at+Q@L
                if seg(at,e,c0,x0)<r+th-(.02 if k else .0) and a>best: break
                best=a
            loc=rot(axl,best); ROT[(i,k+1)]=adj@loc if k==0 else loc; R=R@loc; at=at+R@L; DEG[(i,k+1)]=best
    # thumb: try joint angles, the tip should lie on the far side of the handle, over the fore- and middle finger
    from scipy.optimize import minimize
    T=[j['finger1-%d%s'%(k,d)] for k in(1,2,3)]; e3='finger1-3^'+d; T.append(j[e3] if e3 in j else T[2]+(T[2]-T[1])*.85); ref=j['finger2-1'+d]; u=x0
    ax2=nrm(np.cross(T[2]-T[1],pn)); ax2=ax2 if d=='.L' else ax2
    def chain(q):
        R1=rot(fd,q[0])@rot(pn,q[1])@rot(u,q[2]); a1=T[0]+R1@(T[1]-T[0]); R2=R1@rot(fd,q[3])@rot(pn,q[4])@rot(u,q[5]); a2=a1+R2@(T[2]-T[1]); hinge=nrm(np.cross(R2@(T[2]-T[1]),c0-a1)); R3=rot(hinge,q[6])@R2; a3=a2+R3@(T[3]-T[2]); return (R1,R2,R3),(a1,a2,a3)
    f=nrm(fd-fd@u*u); at_=(ref-c0)@u
    goal2=c0+u*(at_+.10)-f*(r+.10)*.78+pn*(r+.10)*.62; goal3=c0+u*(at_-.22)+f*.02+pn*(r+.235)
    def cost(q):
        _,(a1,a2,a3)=chain(q); s=0
        for a,b in((a1,a2),(a2,a3)): s+=80*max(0,r+.085-seg(a,b,c0,u))**2
        return s+1.5*((a2-goal2)@(a2-goal2))+4*((a3-goal3)@(a3-goal3))+2e-5*(q[:3]@q[:3])+3e-5*(q[3:6]@q[3:6])+.002*(max(0,-q[6])+max(0,q[6]-80))+.001*sum(max(0,abs(v)-45) for v in q[:6])
    b=min((minimize(cost,np.array(s0,float),method='L-BFGS-B',options=dict(maxiter=600)) for s0 in([0]*6+[20],[30,0,0,0,0,0,30],[-30,0,0,0,0,0,30],[0,30,0,0,0,0,30],[0,-30,0,0,0,0,30],[0,0,30,0,0,20,30],[0,0,-30,0,0,-20,30])),key=lambda z:z.fun); Rt,(a1,a2,a3)=chain(b.x); 
    _c[key]=dict(curl=ROT,deg=DEG,thumb=Rt,c0=c0,x0=x0,fd=fd,pn=pn,cost=float(b.fun),q=b.x); return _c[key]
