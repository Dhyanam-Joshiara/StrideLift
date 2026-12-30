import numpy as np, cv2, subprocess, os; cv2.setNumThreads(1)
from embreex import rtcore_scene as rs; from embreex.mesh_construction import TriangleMesh
class Cam:
    def __init__(s,yaw,pitch,center,height,W=720,H=720,dist=60):
        y,p=np.radians(yaw),np.radians(pitch); f=-np.array([np.sin(y)*np.cos(p),np.sin(p),np.cos(y)*np.cos(p)]); r=np.cross(f,[0,1,0]); r/=np.linalg.norm(r); u=np.cross(r,f)
        s.f,s.r,s.u,s.c=f,r,u,np.asarray(center,float); s.h=height; s.W,s.H=W,H; s.dist=dist
        s.eye=s.c-f*dist; s.k0=s.h/s.H; s.cx,s.cy=s.W/2,s.H/2; s.x0=s.y0=0
    def window(s,x0,y0,x1,y1):
        """the same view, only this part of the picture"""
        import copy; q=copy.copy(s); q.x0,q.y0=s.x0+x0,s.y0+y0; q.W,q.H=x1-x0,y1-y0; return q
    def rays(s):
        k=s.k0; x=(np.arange(s.W)+s.x0-s.cx+.5)*k; y=-(np.arange(s.H)+s.y0-s.cy+.5)*k; X,Y=np.meshgrid(x,y)
        P=s.c+X[...,None]*s.r+Y[...,None]*s.u; d=P-s.eye; d/=np.linalg.norm(d,axis=-1,keepdims=True); return np.broadcast_to(s.eye,P.shape).reshape(-1,3).astype(np.float32),d.reshape(-1,3).astype(np.float32)
    def px(s,P):
        v=np.asarray(P)-s.eye; z=v@s.f; k=s.k0; return np.stack([(v@s.r)*s.dist/z/k+s.cx-s.x0,-(v@s.u)*s.dist/z/k+s.cy-s.y0],-1)
def vnorm(V,F):
    n=np.cross(V[F[:,1]]-V[F[:,0]],V[F[:,2]]-V[F[:,0]]); N=np.zeros_like(V)
    for i in range(3):
        for k in range(3): N[:,k]+=np.bincount(F[:,i],n[:,k],len(V))
    return N/(np.linalg.norm(N,axis=1,keepdims=True)+1e-12)
def scene(V,F): sc=rs.EmbreeScene(); TriangleMesh(sc,V[F].astype(np.float32)); return sc
def cast(cam,V,F,lab,smooth,sc=None,N=None):
    """lab: label per face; smooth: per face true = interpolated normals"""
    sc=scene(V,F) if sc is None else sc; o,d=cam.rays(); r=sc.run(o,d,output=1)
    H,W=cam.H,cam.W; t=r['primID'].reshape(H,W); z=r['tfar'].reshape(H,W).astype(float); u=r['u'].reshape(H,W); v=r['v'].reshape(H,W); hit=t>=0
    z[~hit]=1e3; tt=np.where(hit,t,0); N=vnorm(V,F) if N is None else N
    th=t[hit]; f_=F[th]; fn=np.cross(V[f_[:,1]]-V[f_[:,0]],V[f_[:,2]]-V[f_[:,0]]); fn/=np.linalg.norm(fn,axis=1,keepdims=True)+1e-12; uh,vh=u[hit][:,None],v[hit][:,None]; nh=N[f_[:,0]]*(1-uh-vh)+N[f_[:,1]]*uh+N[f_[:,2]]*vh; sh=smooth[th]; nh[~sh]=fn[~sh]; nh/=np.linalg.norm(nh,axis=-1,keepdims=True)+1e-12; n=np.zeros(t.shape+(3,),nh.dtype); n[hit]=nh
    P=o.reshape(H,W,3)+d.reshape(H,W,3)*z[...,None]; L=np.where(hit,lab[tt],-1); return dict(z=z,n=n,P=P,L=L,hit=hit,tri=t,u=u,v=v,sm=smooth[tt]&hit)
def edges(b,gap=.16,crease=.62,quiet=(),jump=.5):
    P,n,L,hit=b['P'],b['n'],b['L'],b['hit']; E=np.zeros(L.shape,bool)
    for dy,dx in((0,1),(1,0)):
        A=(slice(0,L.shape[0]-dy),slice(0,L.shape[1]-dx)); B=(slice(dy,None),slice(dx,None))
        la,lb=L[A],L[B]; e=la!=lb
        for q in quiet:
            e&=~(np.isin(la,list(q))&np.isin(lb,list(q)))
        both=hit[A]&hit[B]
        if 'rest' in b:
            body=b['on'][A]&b['on'][B]; far=np.linalg.norm(b['rest'][A]-b['rest'][B],axis=-1)>jump; calm=body&(b['headw'][A]>.8)&(b['headw'][B]>.8); e|=body&far&~calm
        else: calm=np.False_
        if 'mute' in b: same=(b['mute'][A]>0)&(b['mute'][A]==b['mute'][B]); e&=~same; calm=calm|same; both=both&~same
        dp=P[B]-P[A]; r1=np.abs((dp*n[A]).sum(-1)); r2=np.abs((dp*n[B]).sum(-1)); e|=both&~calm&(np.minimum(r1,r2)>gap)
        e|=both&~b['sm'][A]&~b['sm'][B]&((n[A]*n[B]).sum(-1)<crease)
        near=np.where(b['z'][A]<=b['z'][B],0,1); E[A]|=e&(near==0); E[B]|=e&(near==1)
    return E
def clean(E,least=14):
    k,l,s,_=cv2.connectedComponentsWithStats(E.astype(np.uint8),connectivity=8); keep=np.ones(k,bool); keep[1:]=s[1:,4]>=least; return E&keep[l]
def ink(E,width): 
    d=cv2.distanceTransform((~E).astype(np.uint8),cv2.DIST_L2,5); a=np.clip(width/2+.5-d,0,1); return cv2.GaussianBlur(a.astype(np.float32),(0,0),.8)
