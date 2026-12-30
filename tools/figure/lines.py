"""outlines as smooth strokes: one frame -> list of polylines + filled muscle areas, in units of 1/1000 of the picture height"""
import numpy as np, cv2, json, struct
from figure import *
from skimage.morphology import skeletonize
_top={}
def finer(V,F):
    N=vnorm(V,F)
    if id(F) not in _top: e=np.sort(np.vstack([F[:,[0,1]],F[:,[1,2]],F[:,[2,0]]]),1); _top[id(F)]=np.unique(e,axis=0,return_inverse=True)+(F,)
    u,inv,_=_top[id(F)]; a,b=u[:,0],u[:,1]; m=(V[a]+V[b])/2
    pa=m-((m-V[a])*N[a]).sum(1,keepdims=True)*N[a]; pb=m-((m-V[b])*N[b]).sum(1,keepdims=True)*N[b]; M=m*.3+.35*(pa+pb); n=len(F); i=len(V)+inv.reshape(3,n); 
    G=np.vstack([np.stack([F[:,0],i[0],i[2]],1),np.stack([i[0],F[:,1],i[1]],1),np.stack([i[2],i[1],F[:,2]],1),np.stack([i[0],i[1],i[2]],1)]); return np.vstack([V,M]),G,u
def trace(S):
    H,W=S.shape; S=np.pad(S,1); P=set(map(tuple,np.argwhere(S))); nb=lambda p:[q for q in((p[0]-1,p[1]),(p[0]+1,p[1]),(p[0],p[1]-1),(p[0],p[1]+1),(p[0]-1,p[1]-1),(p[0]-1,p[1]+1),(p[0]+1,p[1]-1),(p[0]+1,p[1]+1)) if q in P]
    def nbs(p):
        n=nb(p); four=[q for q in n if q[0]==p[0] or q[1]==p[1]]; return four+[q for q in n if q not in four and not any(abs(q[0]-r[0])+abs(q[1]-r[1])==1 for r in four)]
    deg={p:len(nbs(p)) for p in P}; used=set(); out=[]
    def walk(p,q):
        L=[p,q]; used.add((p,q)); used.add((q,p))
        while deg[L[-1]]==2:
            n=[r for r in nbs(L[-1]) if (L[-1],r) not in used]
            if not n: break
            used.add((L[-1],n[0])); used.add((n[0],L[-1])); L.append(n[0])
        return L
    for p in P:
        if deg[p]!=2:
            for q in nbs(p):
                if (p,q) not in used: out.append(walk(p,q))
    for p in P:
        for q in nbs(p):
            if (p,q) not in used: out.append(walk(p,q))
    return [np.array(l,float)[:,::-1]-1 for l in out]
def join(L,cos=.55):
    """lines that meet and go straight on become one"""
    L=[l for l in L if len(l)>1]; W={}
    def way(l,s):
        k=(id(l),s)
        if k not in W: v=(l[min(9,len(l)-1)]-l[0]) if s==0 else (l[-min(10,len(l))]-l[-1]); n=(v[0]*v[0]+v[1]*v[1])**.5+1e-12; W[k]=(float(v[0]/n),float(v[1]/n),l)
        return W[k]
    while True:
        ends={}
        for i,l in enumerate(L):
            for s in(0,1): ends.setdefault(tuple(l[0] if s==0 else l[-1]),[]).append((i,s))
        best=None
        for k,v in ends.items():
            for a in range(len(v)):
                for b in range(a+1,len(v)):
                    (i,s),(j,t)=v[a],v[b]
                    if i==j: continue
                    p_,q_=way(L[i],s),way(L[j],t); c=-(p_[0]*q_[0]+p_[1]*q_[1])
                    if c>cos and (best is None or c>best[0]): best=(c,i,s,j,t)
        if best is None: return L
        _,i,s,j,t=best; A=L[i][::-1] if s==0 else L[i]; B=L[j] if t==0 else L[j][::-1]; N=np.vstack([A,B[1:]]); L=[l for k,l in enumerate(L) if k not in(i,j)]+[N]
def smooth(l,sig):
    from scipy.ndimage import gaussian_filter1d
    closed=np.allclose(l[0],l[-1]) and len(l)>8
    if closed: q=gaussian_filter1d(l[:-1],sig,axis=0,mode='wrap'); return np.vstack([q,q[:1]])
    if len(l)<5: return l
    s=min(sig,len(l)/6); e=np.vstack([2*l[0]-l[1:][::-1],l,2*l[-1]-l[:-1][::-1]]); q=gaussian_filter1d(e,s,axis=0)[len(l)-1:2*len(l)-1]; q[0]=l[0]; q[-1]=l[-1]; return q
def rdp(l,eps):
    if len(l)<3: return l
    l=np.asarray(l,float); X,Y=l[:,0],l[:,1]; keep=np.zeros(len(l),bool); keep[0]=keep[-1]=True; todo=[(0,len(l)-1)]
    while todo:
        a,b=todo.pop()
        if b-a<2: continue
        x,y=X[a:b+1]-X[a],Y[a:b+1]-Y[a]; dx,dy=x[-1],y[-1]; n=(dx*dx+dy*dy)**.5; q=np.abs(dx*y-dy*x)/n if n>1e-6 else np.sqrt(x*x+y*y); i=int(q.argmax())
        if q[i]>eps: keep[a+i]=True; todo+=[(a,a+i),(a+i,b)]
    return l[keep]
def straight(l,eps=1.5,least=34):
    """equipment: long nearly straight stretches become exactly straight"""
    k=[0]; 
    def cut(a,b):
        d=l[b]-l[a]; n=np.linalg.norm(d); s=l[a:b+1]-l[a]; q=np.abs(s[:,0]*d[1]-s[:,1]*d[0])/n if n>1e-6 else np.linalg.norm(s,axis=1); i=int(q.argmax())
        if q[i]>eps and b-a>4: cut(a,a+i); cut(a+i,b)
        else: k.append(b)
    cut(0,len(l)-1); out=[]
    for a,b in zip(k[:-1],k[1:]):
        if np.linalg.norm(l[b]-l[a])>=least: out.append(np.array([l[a],l[b]]))
        else: out.append(l[a:b+1])
    if len(out)==1: return out[0]
    r=[out[0]]
    for q in out[1:]:
        if len(r[-1])>2 and len(q)>2: r[-1]=np.vstack([r[-1],q[1:]])
        else: r.append(q)
    r=[x if len(x)==2 else smooth(x,4.2) for x in r]; return np.vstack([r[0]]+[x[1:] for x in r[1:]])
def frame(fig,pose,props,cam,work,least=26):
    V=fig.r.pose(pose); F=fig.F; Vb,Fb,u=finer(V,F); Ab=np.vstack([fig.A,(fig.A[u[:,0]]+fig.A[u[:,1]])/2]); Vs=[Vb];Fs=[Fb];Ls=[np.zeros(len(Fb),int)];S=[np.ones(len(Fb),bool)]; off=len(Vb); k=10; pr=list(props(fig))
    if fig.sex=='female': pr.append(ponytail(fig)+(HAIR+1,))
    wires=[q[1] for q in pr if isinstance(q[0],str)]; pr=[q for q in pr if not isinstance(q[0],str)]
    for q in pr:
        v,f,sm=q[:3]; lb=q[3] if len(q)>3 else k; k+=1; Vs.append(v);Fs.append(f+off);off+=len(v);Ls.append(np.full(len(f),lb));S.append(np.full(len(f),sm))
    full=cam; q_=cam.px(np.vstack(Vs+[np.asarray(w,float) for w in wires])); lo=np.clip(np.floor(q_.min(0)).astype(int)-8,0,[cam.W-40,cam.H-40]); hi=np.clip(np.ceil(q_.max(0)).astype(int)+8,lo+40,[cam.W,cam.H]); cam=cam.window(lo[0],lo[1],hi[0],hi[1])
    b=cast(cam,np.vstack(Vs),np.vstack(Fs),np.concatenate(Ls),np.concatenate(S)); on=b['hit']&(b['tri']<len(Fb)); f_=Fb[b['tri'][on]]; u_,v_=b['u'][on][:,None],b['v'][on][:,None]; A=Ab[f_[:,0]]*(1-u_-v_)+Ab[f_[:,1]]*u_+Ab[f_[:,2]]*v_; b['L'][on]=fig.labels(A)
    b['rest']=np.zeros(on.shape+(3,)); b['rest'][on]=A[:,:3]; b['headw']=np.zeros(on.shape); b['headw'][on]=A[:,6+fig.cn.index('head')]; b['on']=on
    sc=1000/full.H; org=np.array([cam.x0-full.x0,cam.y0-full.y0],float)*sc
    E=clean(edges(b),least); E=cv2.morphologyEx(E.astype(np.uint8),cv2.MORPH_CLOSE,np.ones((3,3),np.uint8))>0; L=[l for l in join(trace(skeletonize(E))) if len(l)>=11]
    gear=b['hit']&~on; gear=cv2.dilate(gear.astype(np.uint8),np.ones((3,3)))>0; bodyp=cv2.dilate(on.astype(np.uint8),np.ones((3,3)))>0
    def isgear(l): i=l.round().astype(int); return (gear[i[:,1],i[:,0]]&~bodyp[i[:,1],i[:,0]]).mean()>.6
    main=[rdp(straight(l) if isgear(l) else smooth(l,4.6),.35)*sc for l in L]; thin=[]
    for w in wires:
        P=np.asarray(w,float); P=np.vstack([P[i]+(P[i+1]-P[i])*np.linspace(0,1,160,endpoint=i==len(P)-2)[:,None] for i in range(len(P)-1)]); q=cam.px(P); z=np.linalg.norm(P-cam.eye,axis=1); ok=(q[:,0]>-40)&(q[:,1]>-40)&(q[:,0]<cam.W+40)&(q[:,1]<cam.H+40); xi=np.clip(q.round().astype(int),0,[cam.W-1,cam.H-1]); ok&=b['z'][xi[:,1],xi[:,0]]>z-.12; run=[]
        for i in range(len(q)+1):
            if i<len(q) and ok[i]: run.append(q[i])
            else:
                if len(run)>3: main.append(rdp(np.array(run),.25)*sc)
                run=[]
    for t,uu,vv in fig.marks:
        f=F[t]; P=V[f[:,0]]*(1-uu-vv)[:,None]+V[f[:,1]]*uu[:,None]+V[f[:,2]]*vv[:,None]; q=cam.px(P); z=np.linalg.norm(P-cam.eye,axis=1); xi=np.clip(q.round().astype(int),1,[cam.W-2,cam.H-2]); vis=np.array([b['z'][y-1:y+2,x-1:x+2].max() for x,y in xi])>z-.12; vis&=b['tri'][xi[:,1],xi[:,0]]<len(Fb); nn=nrm(np.cross(V[f[:,1]]-V[f[:,0]],V[f[:,2]]-V[f[:,0]])); vis&=(nn@cam.f)<-.25
        run=[]
        for i in range(len(q)+1):
            if i<len(q) and vis[i]: run.append(q[i])
            else:
                if len(run)>5: thin.append(rdp(smooth(np.array(run),1.5),.3)*sc)
                run=[]
    fill=[]
    if work:
        m=np.zeros(on.shape,np.float32); m[on]=fig.region(A,work); m=cv2.GaussianBlur(cv2.morphologyEx(m,cv2.MORPH_CLOSE,np.ones((7,7))),(0,0),2.5)*on; c,_=cv2.findContours((m>.5).astype(np.uint8),cv2.RETR_CCOMP,cv2.CHAIN_APPROX_NONE)
        for q in c:
            if cv2.contourArea(q)>120: l=q[:,0].astype(float); l=np.vstack([l,l[:1]]); fill.append(rdp(smooth(l,2.5),.6)*sc)
    return [q+org for q in main],[q+org for q in thin],[q+org for q in fill]
def curve(l,n=6,corner=.62):
    """round line through the points, sharp only at real corners"""
    l=np.asarray(l,float)
    if len(l)<3: return l
    d=np.diff(l,axis=0); L=np.linalg.norm(d,axis=1)+1e-9; u=d/L[:,None]; closed=np.allclose(l[0],l[-1]); m=len(l); T0=np.zeros_like(l); T1=np.zeros_like(l)
    for i in range(m):
        a=i-1 if i>0 else (m-2 if closed else None); b=i if i<m-1 else (0 if closed else None)
        if a is None or b is None or u[a]@u[b]<corner: T0[i]=u[a] if a is not None else u[b]; T1[i]=u[b] if b is not None else u[a]
        else: t=u[a]*L[b]+u[b]*L[a]; t/=np.linalg.norm(t)+1e-9; T0[i]=T1[i]=t
    s=np.linspace(0,1,n,endpoint=False)[:,None]; out=[]
    for i in range(m-1): p,q=l[i],l[i+1]; a,b=T1[i]*L[i],T0[i+1]*L[i]; H=(2*s**3-3*s**2+1)*p+(s**3-2*s**2+s)*a+(-2*s**3+3*s**2)*q+(s**3-s**2)*b; Z_=p+(q-p)*s; f=min(1,.55/(np.linalg.norm(H-Z_,axis=1).max()+1e-9)); out.append(Z_+(H-Z_)*f)
    return np.vstack(out+[l[-1:]])
def paint(fr,W,H,w=3.6,amount=.62,ss=2,bg=(26,36,56),ink_=(238,242,251),acc=(255,200,50)):
    k=H/1000*ss; im=np.zeros((H*ss,W*ss,3),np.uint8); im[:]=bg; q=lambda l:(curve(l)*k*16).round().astype(np.int32).reshape(-1,1,2); m=np.zeros(im.shape[:2],np.uint8)
    if fr[2]: cv2.fillPoly(m,[q(l) for l in fr[2]],255,cv2.LINE_AA,4)
    a=(m/255.*amount)[...,None]; im=im*(1-a)+np.array(acc)*a; im=im.astype(np.uint8)
    for L,ww in((fr[1],w*.6),(fr[0],w)): cv2.polylines(im,[q(l) for l in L],False,ink_,max(1,round(ww*k)),cv2.LINE_AA,4)
    return cv2.resize(im,(W,H),interpolation=cv2.INTER_AREA)
