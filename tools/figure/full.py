"""full.py: one moment of an exercise -> outline, thin lines, main muscle, helping muscles, fibres. The hands are drawn from a close-up of their own."""
import numpy as np,cv2; from refine import *; from lines import finer,straight; from draw import scene
_h={}
def hands(f):
    """per corner of the body: which hand (1 left, 2 right) and which finger (0 palm)"""
    if id(f) in _h: return _h[id(f)]
    r=f.r; M,ix=r.M,r.ix; out=np.zeros((len(r.V),2,7))
    for k,d in enumerate(('.L','.R')):
        out[:,k,0]=M[:,ix['hand'+d]]
        for i in range(1,6): out[:,k,i]=sum(M[:,ix['f%d-%d%s'%(i,q,d)]] for q in(1,2,3))
        out[:,k,6]=out[:,k,:6].sum(1)
    _,_,u=finer(r.V,f.F); out=np.vstack([out,(out[u[:,0]]+out[u[:,1]])/2]); _h[id(f)]=out; return out
def picture(e,full,work,least=26):
    f=e.f; V=f.r.pose(e.p); F=f.F; Vb,Fb,u=finer(V,F); nF=len(F); Ab=np.vstack([f.A,(f.A[u[:,0]]+f.A[u[:,1]])/2]); Vs=[Vb];Fs=[Fb];Ls=[np.zeros(len(Fb),int)];S=[np.ones(len(Fb),bool)]; off=len(Vb); k=10; tail=[ponytail(f)+(HAIR+1,)] if f.sex=='female' else []; pr=list(e.props(f))+tail   # hair first: some gear moves the rig
    wires=[q[1] for q in pr if isinstance(q[0],str)]; pr=[q for q in pr if not isinstance(q[0],str)]
    for q in pr:
        v,g,sm=q[:3]; lb=q[3] if len(q)>3 else k; k+=1; Vs.append(v);Fs.append(np.asarray(g)+off);off+=len(v);Ls.append(np.full(len(g),lb));S.append(np.full(len(g),bool(sm)))
    q_=full.px(np.vstack(Vs+[np.asarray(w,float) for w in wires])); lo=np.clip(np.floor(q_.min(0)).astype(int)-8,0,[full.W-40,full.H-40]); hi=np.clip(np.ceil(q_.max(0)).astype(int)+8,lo+40,[full.W,full.H]); cam=full.window(lo[0],lo[1],hi[0],hi[1])
    VV,FF,LL,SS=np.vstack(Vs),np.vstack(Fs),np.concatenate(Ls),np.concatenate(S); sc3=scene(VV,FF); NN=vnorm(VV,FF); b=cast(cam,VV,FF,LL,SS,sc3,NN); on=b['hit']&(b['tri']<len(Fb)); f_=Fb[b['tri'][on]]; u_,v_=b['u'][on][:,None],b['v'][on][:,None]; A=Ab[f_[:,0]]*(1-u_-v_)+Ab[f_[:,1]]*u_+Ab[f_[:,2]]*v_
    lab=f.labels(A); b['L'][on]=lab; b['rest']=np.zeros(on.shape+(3,)); b['rest'][on]=A[:,:3]; b['headw']=np.zeros(on.shape); b['headw'][on]=A[:,6+f.cn.index('head')]; b['on']=on
    HW=hands(f); hw=HW[f_[:,0],:,6]*(1-u_-v_)+HW[f_[:,1],:,6]*u_+HW[f_[:,2],:,6]*v_; b['mute']=np.zeros(on.shape,int); b['mute'][on]=np.where(hw.max(1)>.55,hw.argmax(1)+1,0)
    if f.sex=='male': b['L'][on]=np.where(lab==HAIR,0,lab)
    sc=1000/full.H; org=np.array([cam.x0-full.x0,cam.y0-full.y0],float)*sc
    E=clean(edges(b),least); E=cv2.morphologyEx(E.astype(np.uint8),cv2.MORPH_CLOSE,np.ones((3,3),np.uint8))>0; L=[l for l in join(trace(skeletonize(E))) if len(l)>=11]
    gearm=b['hit']&~on; gearm=cv2.dilate(gearm.astype(np.uint8),np.ones((3,3)))>0; bodyp=cv2.dilate(on.astype(np.uint8),np.ones((3,3)))>0
    def isgear(l): i=l.round().astype(int); return (gearm[i[:,1],i[:,0]]&~bodyp[i[:,1],i[:,0]]).mean()>.6
    def inhand(l): i=l.round().astype(int); return (b['mute'][i[:,1],i[:,0]]>0).mean()>.5
    L=[l for l in L if not(np.ptp(l,axis=0).max()<15 and inhand(l))]
    main=[rdp(straight(l) if isgear(l) else smooth(l,2.4 if inhand(l) else 4.6),.35)*sc+org for l in L]
    for w in wires:
        P=np.asarray(w,float); P=np.vstack([P[i]+(P[i+1]-P[i])*np.linspace(0,1,160,endpoint=i==len(P)-2)[:,None] for i in range(len(P)-1)]); q=cam.px(P); z=np.linalg.norm(P-cam.eye,axis=1); ok=(q[:,0]>-40)&(q[:,1]>-40)&(q[:,0]<cam.W+40)&(q[:,1]<cam.H+40); xi=np.clip(q.round().astype(int),0,[cam.W-1,cam.H-1]); ok&=b['z'][xi[:,1],xi[:,0]]>z-.12; run=[]
        for i in range(len(q)+1):
            if i<len(q) and ok[i]: run.append(q[i])
            else:
                if len(run)>3: main.append(rdp(np.array(run),.25)*sc+org)
                run=[]
    # thin muscle lines, face, hair
    thin=[]; face=[]
    for w_,(t,uu,vv) in enumerate(f.marks):
        g=F[t]; P=V[g[:,0]]*(1-uu-vv)[:,None]+V[g[:,1]]*uu[:,None]+V[g[:,2]]*vv[:,None]; q=cam.px(P); z=np.linalg.norm(P-cam.eye,axis=1); xi=np.clip(q.round().astype(int),1,[cam.W-2,cam.H-2]); vis=np.array([b['z'][y-1:y+2,x-1:x+2].max() for x,y in xi])>z-.12; vis&=on[xi[:,1],xi[:,0]]; nn=nrm(np.cross(V[g[:,1]]-V[g[:,0]],V[g[:,2]]-V[g[:,0]])); vis&=(nn@cam.f)<-.25; run=[]
        for i in range(len(q)+1):
            if i<len(q) and vis[i]: run.append(q[i])
            else:
                if len(run)>5: (face if w_>=f.fixed else thin).append(rdp(smooth(np.array(run),1.5),.3)*sc+org)
                run=[]
    near=np.abs(b['z']-cv2.blur(b['z'].astype(np.float32),(3,3)))<.05
    if f.sex=='male':
        h=np.zeros(on.shape,bool); h[on]=lab==HAIR
        if h.any(): face+=strokes(rim(h,on)&near,sc,org,14,4.)
    fing=[]; Z=3
    for k in(1,2):
        m=b['mute']==k
        if m.sum()<60: continue
        ys,xs=np.where(m); x0,x1,y0,y1=xs.min()-3,xs.max()+4,ys.min()-3,ys.max()+4; big=Cam(0,0,(0,0,0),1.,4,4); big.__dict__.update({q:getattr(full,q) for q in('f','r','u','c','h','dist','eye')}); big.k0=full.k0/Z; big.cx,big.cy=full.cx*Z,full.cy*Z; big.x0,big.y0=(cam.x0+x0)*Z,(cam.y0+y0)*Z; big.W,big.H=int((x1-x0)*Z),int((y1-y0)*Z)
        c=cast(big,VV,FF,LL,SS,sc3,NN); o2=c['hit']&(c['tri']<len(Fb)); g=Fb[c['tri'][o2]]; uu,vv=c['u'][o2][:,None],c['v'][o2][:,None]; w=HW[g[:,0],k-1]*(1-uu-vv)+HW[g[:,1],k-1]*uu+HW[g[:,2],k-1]*vv; I=np.zeros(o2.shape,int); I[o2]=np.where(w[:,6]>.5,w[:,:6].argmax(1)+1,0); E2=np.zeros(o2.shape,bool); n_,P_=c['n'],c['P']
        for dy,dx in((0,1),(1,0)):
            A_=(slice(0,o2.shape[0]-dy),slice(0,o2.shape[1]-dx)); B_=(slice(dy,None),slice(dx,None)); a,b2=I[A_],I[B_]; both=(a>0)&(b2>0); dp=P_[B_]-P_[A_]; gap=np.minimum(np.abs((dp*n_[A_]).sum(-1)),np.abs((dp*n_[B_]).sum(-1)))>.035; fold=(n_[A_]*n_[B_]).sum(-1)<.55; e_=both&(gap|(a!=b2)&(a>1)&(b2>1)&fold); near_=c['z'][A_]<=c['z'][B_]; E2[A_]|=e_&near_; E2[B_]|=e_&~near_
        E2=clean(E2,16); E2=cv2.morphologyEx(E2.astype(np.uint8),cv2.MORPH_CLOSE,np.ones((3,3),np.uint8))>0; org2=np.array([big.x0,big.y0],float)*sc/Z-np.array([full.x0,full.y0],float)*sc
        for l in join(trace(skeletonize(E2))):
            if len(l)>=7*Z/sc*1.0: fing.append(rdp(smooth(l,4.),.45)*sc/Z+org2)
    ms=[]
    for names in work:
        a=np.zeros(len(A),bool); m=np.zeros(on.shape,bool)
        for n in names: a|=anat.part(f,A,n,f.only)
        m[on]=a; ms.append(SOFT(m,on))
    helps=np.where(ms[0]>.5,0,ms[1]); fib=[]; inner=cv2.erode((ms[0]>.5).astype(np.uint8),np.ones((7,7)))>0
    for n in work[0]:
        if n=='absFront': continue
        m=np.zeros(on.shape,bool); m[on]=anat.part(f,A,n,f.only); r=np.zeros(on.shape); r[on]=np.floor(anat.fibre(f,A,n)); fib+=strokes(rim(r,m)&inner&near,sc,org,22,6.)
    return main,free(thin,main)+free(face,main,2.2,5.)+free(fing,main,1.6,4.),rings(ms[0],sc,org),rings(helps,sc,org),fib
