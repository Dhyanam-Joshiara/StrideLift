import numpy as np, cv2
from rig import *; from draw import *
import scipy.sparse as sp
SKIN,CLOTH,SHOE,TOP,HAIR=0,1,2,3,4
def smooth_verts(V,F,mask,it,lam=.6):
    n=len(V); e=np.vstack([F[:,[0,1]],F[:,[1,2]],F[:,[2,0]]]); A=sp.coo_matrix((np.ones(len(e)*2),(np.r_[e[:,0],e[:,1]],np.r_[e[:,1],e[:,0]])),(n,n)).tocsr(); A.data[:]=1
    D=np.maximum(np.asarray(A.sum(1)).ravel(),1); V=V.copy(); m=mask[:,None]
    for _ in range(it): V+=lam*m*((A@V)/D[:,None]-V)
    return V
def ramp(x,a,b): return np.clip((x-a)/(b-a),0,1)
class Figure:
    def __init__(s,sex):
        r=s.r=Rig(sex); s.sex=sex; j=r.j; V=r.V.copy()
        F=s.F=np.array([[f[a],f[b],f[c]] for f,g in zip(r.F,r.G) if g=='body' for a,b,c in ((0,1,2),(0,2,3))])
        used=np.zeros(len(V)); used[np.unique(F)]=1; M=r.M; ix=r.ix; w=lambda *k:sum(M[:,ix[x]] for x in k)
        both=lambda n:w(n+'.L',n+'.R'); y=V[:,1]
        hy=j['head'][1]; head=w('head')
        # face without details, no ears, feet without toes
        V=smooth_verts(V,F,used*head*ramp(y,hy-.6,hy-.1),10 if sex=='male' else 14)
        ear=(np.abs(V[:,0])>.62)&(head>.9); V=smooth_verts(V,F,used*ear,40)
        foot=both('foot')+both('toe'); V=smooth_verts(V,F,used*ramp(foot,.5,.9)*ramp(V[:,2],.3,1.2),26)
        N=vnorm(V,F); Y0=V.copy(); ay=j['foot.L'][1]; hip=j['upperleg01.L'][1]; knee=j['lowerleg01.L'][1]; wy=hip+(1.12 if sex=='male' else 1.25)
        leg=both('uleg')+w('root')+w('s5')+w('s4'); arms=both('uarm')+both('farm')+both('ftw')+both('hand')+sum(both('f%d-%d'%(i_,k_)) for i_ in range(1,6) for k_ in(1,2,3))
        s.wy=wy
        hem=knee+(hip-knee)*(.36 if sex=='male' else 0)
        if sex=='male':
            cl=(y<wy)&(y>hem)&(arms<.3)&(both('hand')<.1); V+=N*(cl*(.07+.24*ramp(y,hip-.6,hem)*1))[:,None]
        else:
            hem=ay+.75; cl=(y<wy)&(y>hem)&(arms<.3); V+=N*(cl*.035)[:,None]
        sh=(y<ay+(.12 if sex=='male' else .2)); V+=N*(sh*.09)[:,None]
        s.V=V; r.V=V; s.N=N
        s.L=np.zeros(len(F),int); s.hem=hem; s.ay=ay
        if sex=='female':
            hc=j['head']; line=s.hairline(Y0,hc); hv=ramp(Y0[:,1]-line,-.05,.12)*(head>.6); V+=N*(hv*.09)[:,None]
        s.V=V; r.V=V
        W=lambda *k:sum(M[:,ix[x]] for x in k); u=nrm
        cols=dict(arm=arms,head=head,trunk=W('s1','s2','s3','clav.L','clav.R','uarm.L','uarm.R'),leg=W('uleg.L','uleg.R'),hipw=W('root','uleg.L','uleg.R','s5'),back=W('s1','s2','s3','s4','clav.L','clav.R'),uaL=W('uarm.L'),uaR=W('uarm.R'),faL=W('farm.L','ftw.L'),faR=W('farm.R','ftw.R'),shL=W('uarm.L','clav.L'),shR=W('uarm.R','clav.R'))
        s.cn=list(cols); s.A=np.c_[Y0,N,np.stack([cols[k] for k in s.cn],1)]; s.marks=[]
    def hairline(s,P,hc):
        z=-(P[...,2]-hc[2]); return hc[1]+1.0-.95*ramp(z,-.75,.35)-.35*ramp(z,.3,1.0)
    def labels(s,A):
        P=A[...,:3]; w={k:A[...,6+i] for i,k in enumerate(s.cn)}; y=P[...,1]; ax=np.abs(P[...,0]); z=P[...,2]; j=s.r.j; L=np.zeros(y.shape,int); male=s.sex=='male'
        L[(y<s.wy)&(y>s.hem)&(w['arm']<.3)]=CLOTH; L[y<s.ay+(.12 if male else .2)+.06*(z<0)]=SHOE
        if male: L[(w['head']>.6)&(y>s.hairline(P,j['head'])+.05)]=HAIR
        if not male:
            sy=j['upperarm01.L'][1]; front=z>j['spine01'][2]; low=sy-2.45; ab=(w['arm']<.5)&(y>low)
            top=np.where(front,sy-.5-.28*np.cos(np.clip(ax/.6,0,1)*np.pi/2),sy-.62); cut=.62-.1*ramp(y,sy-.4,sy+.6); out=1.18-.12*ramp(y,sy-.6,sy+.5)
            L[ab&((y<top)|((ax>cut)&(ax<out)&(y<sy+1.4)))]=TOP
            under=ab&(y>sy-.62)&(ax>out)&(y<sy+1.4); L[under]=SKIN
            L[(w['head']>.6)&(y>s.hairline(P,j['head']))]=HAIR
        return L
    only=None  # '.L' or '.R': colour the muscles of this arm only
    def region(s,A,names):
        c=A[...,:3]; n=nrm(A[...,3:6]); w={k:A[...,6+i] for i,k in enumerate(s.cn)}; j=s.r.j; out=np.zeros(c.shape[:-1],bool); ax=np.abs(c[...,0]); y=c[...,1]; sy=j['upperarm01.L'][1]; k=1 if s.sex=='male' else .84; hip=j['upperleg01.L'][1]; kn=j['lowerleg01.L'][1]
        for q in names:
            if q in('triceps','biceps','delts'):
                for d,sg in(('.L',1),('.R',-1)):
                    if s.only and d!=s.only: continue
                    S,B,C=j['upperarm01'+d],j['lowerarm01'+d],j['wrist'+d]; a=nrm(B-S); f=nrm((C-B)-np.dot(C-B,a)*a); h=((c-S)@a)/np.linalg.norm(B-S); f=n@f; ua=w['ua'+d[1]]
                    if q=='triceps': out|=(ua>.5)&(f<.22)&(h>.2+.3*np.clip(.3+f,0,1))&(h<.92)
                    elif q=='biceps': out|=(ua>.5)&(f>.25)&(h>.32)&(h<.93)
                    else: out|=(w['sh'+d[1]]>.45)&(h>-.24)&(h<.42-.25*np.abs(f)**2)&(ax>1.15*k)&(n@nrm(np.array([sg,.55,.1]))>.08)
            elif q in('chest','upchest','lowchest'):
                if s.sex=='male': low=sy-1.28*k+.26*np.clip(ax-.7,0,9)**2+.1*np.exp(-(ax/.18)**2); face=.12 if q=='chest' else .05
                else: low=sy-1.74+.55*np.clip(np.abs(ax-.62)-.18,0,9)**2+.3*np.exp(-(ax/.2)**2); face=-.12
                base=(n[...,2]>face)&(y<sy+(.38 if q=='chest' else .42)*k-.1*ax)&(y>low)&(ax<1.7*k)&(c[...,2]>.3)&(w['trunk']>.5); cut_=sy-(.56 if s.sex=='male' else .72)+.12*ax
                out|=base if q=='chest' else base&((y>cut_) if q=='upchest' else (y<cut_))
            elif q=='abs': out|=(n[...,2]>.35)&(y<sy-1.45*k)&(y>s.wy-.15)&(ax<.82*k)&(w['trunk']+w['back']<1.99)&(w['arm']<.2)
            elif q=='obliques': out|=(y<sy-1.7*k)&(y>s.wy-.05)&(ax>.78*k)&(n[...,2]>-.55)&(w['arm']<.2)
            elif q=='erectors': out|=(n[...,2]<-.3)&(y<sy-1.7*k)&(y>s.wy-.5)&(ax<.72*k)&(ax>.07)&(w['arm']<.2)
            elif q=='traps': out|=(n[...,2]<.55)&(y>sy-1.5*k+1.0*ramp(ax,.2,1.25))&(y<sy+1.75*k-1.05*ramp(ax,.25,1.35))&(ax<1.45*k)&(c[...,2]<j['spine01'][2]+.75)&(w['head']<.4)
            elif q=='rear': out|=(((w['shL']>.45)&(s.only!='.R'))|((w['shR']>.45)&(s.only!='.L')))&(n[...,2]<-.12)&(y>sy-1.0*k)&(y<sy+.75)&(ax>1.25*k)&(ax<2.75*k)
            elif q=='calves': out|=(n[...,2]<.1)&(y<kn-.45)&(y>kn-2.5)
            elif q=='forearms':
                for d,sg in(('.L',1),('.R',-1)):
                    if s.only and d!=s.only: continue
                    E_,W_=j['lowerarm01'+d],j['wrist'+d]; h=((c-E_)@nrm(W_-E_))/np.linalg.norm(W_-E_); out|=(w['fa'+d[1]]>.5)&(h>.05)&(h<.8)
            elif q=='adductors': out|=(w['leg']>.45)&(n[...,0]*np.sign(c[...,0])<-.25)&(y<hip-.55)&(y>kn+1.0)
            elif q=='abductors': out|=(n[...,0]*np.sign(c[...,0])>.45)&(y<hip+.95)&(y>hip-1.5)&(w['hipw']>.6)
            elif q=='hipflexors': out|=(n[...,2]>.15)&(y<hip+.75)&(y>hip-1.0)&(ax>.35)&(w['hipw']>.55)
            elif q=='tibialis': out|=(n[...,2]>.1)&(y<kn-.55)&(y>kn-3.2)
            elif q=='neck': out|=(w['head']<.95)&(y>sy+.95*k)&(y<j['head'][1]+.1)&(ax<.75)
            elif q=='quads': out|=(w['leg']>.45)&(n[...,2]>.02)&(y<hip-.15-.55*ramp(-ax,-1.0,-.2))&(y>kn+.42)
            elif q=='hams': out|=(w['leg']>.5)&(n[...,2]<-.12)&(y<hip-1.05)&(y>kn+.3)
            elif q=='glutes': out|=(n[...,2]<-.05)&(y<hip+.8-.35*ramp(ax,.9,1.6))&(y>hip-.95)&(w['hipw']>.6)&(ax>.07)
            elif q=='lats': out|=(n[...,2]<.35)&(y<sy-.35)&(y>s.wy+.45-.4*ramp(-ax,-.9,-.2))&(ax>.12+.35*ramp(y,s.wy,sy))&(w['back']>.45)
        return out
    def surf(s,pts,side):
        """points (x,y) seen from front (side=1) or back (-1), (z,y) seen from the left ('L') or right ('R') -> (tri,bary)"""
        sc=rs.EmbreeScene(); TriangleMesh(sc,s.V[s.F].astype(np.float32)); p=np.asarray(pts,float); m=len(p)
        if side in('L','R'): g=1. if side=='L' else -1.; o=np.c_[np.full(m,20.*g),p[:,1],p[:,0]]; d=np.tile([-g,0,0],(m,1))
        else: o=np.c_[p[:,0],p[:,1],np.full(m,20.*side)]; d=np.tile([0,0,-1.*side],(m,1))
        r=sc.run(o.astype(np.float32),d.astype(np.float32),output=1); ok=r['primID']>=0; return r['primID'][ok],r['u'][ok],r['v'][ok]
    def finer_lines(s):
        import anat; from rig import Rig
        jm=s.r.j if s.sex=='male' else Rig('male').j; T=(lambda q:q) if s.sex=='male' else (lambda q:[anat.to_woman(p,jm,s.r.j) for p in q])
        skip=(lambda q:s.sex=='female' and q[0][1]>2.2 and abs(q[0][0])<1.5)
        for q in anat.FRONT: 
            if not skip(q): s.mark(T(q))
        for q in anat.BACK:
            s.mark(T(q),-1)
        if s.sex=='male':
            for q in anat.SHORTS_F: s.mark(q,mirror=q[0][0]!=0)
            for q in anat.SHORTS_B: s.mark(q,-1,mirror=q[0][0]!=0)
        else:
            j=s.r.j; hy=j['upperleg01.L'][1]
            for q in ([(0,s.wy-.02),(0,hy-.35)],): s.mark(q,mirror=False); s.mark(q,-1,mirror=False)
        s.fixed=len(s.marks)
        if s.sex=='male':
            for q in anat.FACE: s.mark(q,mirror=q[0][0]>0)
            for q in anat.EAR: s.mark(q,'L')
        else:
            hm,hw=jm['head'],s.r.j['head']; T=lambda q:[(x*.93,hw[1]+(y-hm[1])*.93) for x,y in q]
            for q in anat.FACE: s.mark(T(q),mirror=q[0][0]>0)
            for q in anat.EAR: s.mark([(hw[2]+(z-hm[2])*.93,hw[1]+(y-hm[1])*.93) for z,y in q],'L')
        return s
    def mark(s,pts,side=1,mirror=True):
        from scipy.interpolate import splprep,splev
        p=np.asarray(pts,float)
        if len(p)>2: tck,_=splprep(p.T,s=0,k=min(3,len(p)-1)); p=np.array(splev(np.linspace(0,1,36),tck)).T
        else: p=p[0]+(p[1]-p[0])*np.linspace(0,1,24)[:,None]
        s.marks.append(s.surf(p,side))
        if side=='L': s.marks.append(s.surf(p,'R'))
        elif mirror: s.marks.append(s.surf(p*[-1,1],side))
    def anatomy(s):
        j=s.r.j; sy=j['upperarm01.L'][1]; hip=j['upperleg01.L'][1]; kn=j['lowerleg01.L'][1]; wy=s.wy; kx=j['lowerleg01.L'][0]
        if s.sex=='male':
            s.mark([(.12,sy-1.18),(.7,sy-1.34),(1.25,sy-1.05),(1.5,sy-.65)]); s.mark([(0,sy-.45),(0,sy-1.15)],mirror=False)
            s.mark([(.25,sy+.55),(.8,sy+.68),(1.4,sy+.62)])
            s.mark([(0,sy-1.7),(0,wy+.75)],mirror=False); s.mark([(.62,sy-1.75),(.78,sy-2.3),(.7,wy+.6)])
            s.mark([(.22,sy-2.2),(.48,sy-2.17)]); s.mark([(.22,sy-2.8),(.46,sy-2.77)])
            s.mark([(0,sy+.2),(0,wy+.3)],-1,False)
        else:
            s.mark([(.12,sy+.36),(.3,sy+.42),(.46,sy+.45)]); s.mark([(.25,sy-1.62),(.62,sy-1.72),(.95,sy-1.5)])
            s.mark([(0,sy-2.75),(0,wy+.35)],mirror=False); s.mark([(0,sy-2.6),(0,wy+.2)],-1,False)
        s.mark([(kx-.28,kn+.32),(kx-.02,kn+.5),(kx+.26,kn+.34)]); s.mark([(kx-.2,kn-.28),(kx+.02,kn-.4),(kx+.22,kn-.26)])
        s.mark([(kx+.12,kn-1.0),(kx+.2,kn-1.7),(kx+.17,kn-2.3)]); s.mark([(kx+.05,kn-.9),(kx+.05,kn-1.9)],-1)
        return s
class Gear(tuple):
    """a piece of equipment that remembers its middle line, so a hand can close around it"""
    line=None; thick=0
def gear(t,line,thick): g=Gear(t); g.line=np.asarray(line,float); g.thick=float(thick); return g
def cyl(a,b,r,n=20,r2=None):
    a,b=np.asarray(a,float),np.asarray(b,float); r2=r if r2 is None else r2; d=nrm(b-a); u=nrm(np.cross(d,[0,1,0] if abs(d[1])<.9 else [1,0,0])); w=np.cross(d,u); t=np.linspace(0,2*np.pi,n,endpoint=False); c=np.cos(t)[:,None]*u+np.sin(t)[:,None]*w
    V=np.vstack([a+r*c,b+r2*c,a[None],b[None]]); F=[]
    for i in range(n):
        k=(i+1)%n; F+=[(i,k,n+k),(i,n+k,n+i),(2*n,k,i),(2*n+1,n+i,n+k)]
    return gear((V,np.array(F),True),[a,b],max(r,r2))
def box(c,s,R=np.eye(3)):
    q=np.array([[x,y,z] for x in(-1,1) for y in(-1,1) for z in(-1,1)])*np.asarray(s)/2; F=[(0,1,3),(0,3,2),(4,6,7),(4,7,5),(0,4,5),(0,5,1),(2,3,7),(2,7,6),(0,2,6),(0,6,4),(1,5,7),(1,7,3)]
    return q@R.T+np.asarray(c),np.array(F),False
def tube(P,r,n=12):
    from scipy.interpolate import splprep,splev
    P=np.asarray(P,float); tck,_=splprep(P.T,s=0,k=min(3,len(P)-1)); Q=np.array(splev(np.linspace(0,1,26),tck)).T; r=np.interp(np.linspace(0,1,26),np.linspace(0,1,len(np.atleast_1d(r))),np.atleast_1d(r)) if np.ndim(r) else np.full(26,r)
    d=nrm(np.gradient(Q,axis=0)); u=nrm(np.cross(d,[.13,.31,.94])); w=np.cross(d,u); t=np.linspace(0,2*np.pi,n,endpoint=False); V=(Q[:,None]+r[:,None,None]*(np.cos(t)[None,:,None]*u[:,None]+np.sin(t)[None,:,None]*w[:,None])).reshape(-1,3); F=[]
    for i in range(25):
        for k in range(n): a=i*n+k;b=i*n+(k+1)%n; F+=[(a,b,b+n),(a,b+n,a+n)]
    for k in range(1,n-1): F+=[(0,k+1,k),(25*n,25*n+k,25*n+k+1)]
    return gear((V,np.array(F),True),Q,r.mean())
def ball(c,r,n=14):
    c=np.asarray(c,float); th=np.linspace(0,np.pi,n); ph=np.linspace(0,2*np.pi,2*n,endpoint=False); V=np.array([[np.sin(a)*np.cos(b),np.cos(a),np.sin(a)*np.sin(b)] for a in th for b in ph])*r+c; F=[]; m=2*n
    for i in range(n-1):
        for k in range(m): a=i*m+k;b=i*m+(k+1)%m; F+=[(a,b,b+m),(a,b+m,a+m)]
    return V,np.array(F),True
def hang(fig,P):
    """the ponytail with weight: it falls towards the ground and rests on head, neck, back and floor"""
    from scipy.interpolate import splprep,splev
    T,J=fig.r.T,fig.r.j; R,t=T['head']; at=lambda b,p:T[b][0]@np.asarray(p,float)+T[b][1]
    up,back=R@np.array([0,1.,0]),R@np.array([0,0,-1.]); tilt=np.clip((.9-up[1])/.28,0,1)*(1-np.clip((-back[1]-.3)/.35,0,1)); old=P@R.T+t
    if tilt<=0: return old
    tck,_=splprep(old.T,s=0,k=3); n=10; old=np.array(splev(np.linspace(0,1,n),tck)).T; step=np.linalg.norm(np.diff(old,axis=0),axis=1).mean()
    h=J['head']; caps=[(at('head',h+[0,.55,.1]),at('head',h+[0,.3,.1]),.96),(at('neck01',J['neck01']),at('head',h),.66),(at('s1',J['spine01']),at('neck01',J['neck01']),.98)]; rad=np.interp(np.linspace(0,1,n),np.linspace(0,1,5),[.12,.3,.34,.24,.04]); fl=getattr(fig,'ground',None)
    goal=nrm(np.array([0,-1.,0])-.5*up); d=nrm(.62*back+goal); Q=[at('head',h+[0,.98,-.58])]
    for i in range(1,n):
        d=nrm(d*.62+goal*.38) if i>1 else d; p=Q[-1]+d*step
        for _ in range(3):
            for a,b,r in caps:
                ab=b-a; u=np.clip((p-a)@ab/(ab@ab),0,1); c=a+ab*u; v=p-c; l=np.linalg.norm(v); m=r+rad[i]*.45
                if l<m: p=c+v/max(l,1e-6)*m
            if fl is not None and p[1]<fl+rad[i]: p=np.array([p[0],fl+rad[i],p[2]])
        d=nrm(p-Q[-1]); Q.append(p)
    w=tilt*tilt*(3-2*tilt); return old*(1-w)+np.array(Q)*w
def ponytail(fig):
    h=fig.r.j['head']; P=np.array([[0,1.02,-.78],[0,1.12,-1.25],[0,.55,-1.62],[0,-.15,-1.55],[0,-.65,-1.3]])+h; return tube(hang(fig,P),[.12,.3,.34,.24,.04])
def render(fig,pose,props,cam,work=(),width=3.4,marks=True,least=30):
    V=fig.r.pose(pose); F=fig.F; Vs=[V];Fs=[F];Ls=[fig.L];S=[np.ones(len(F),bool)]; off=len(V); k=10; pr=list(props(fig) if callable(props) else props)
    if fig.sex=='female': pr.append(ponytail(fig)+(HAIR+1,))
    for q in pr:
        v,f,sm=q[:3]; lb=q[3] if len(q)>3 else k; k+=1
        Vs.append(v);Fs.append(f+off);off+=len(v);Ls.append(np.full(len(f),lb));S.append(np.full(len(f),sm))
    VV,FF,LL,SS=np.vstack(Vs),np.vstack(Fs),np.concatenate(Ls),np.concatenate(S); b=cast(cam,VV,FF,LL,SS)
    on=b['hit']&(b['tri']<len(F)); A=fig.A[F[np.where(on,b['tri'],0)]]; A=A[:,:,0]*(1-b['u']-b['v'])[...,None]+A[:,:,1]*b['u'][...,None]+A[:,:,2]*b['v'][...,None]
    b['L']=np.where(on,fig.labels(A),b['L'])
    E=clean(edges(b),least); a=ink(E,width)
    if marks:
        m=np.zeros(b['L'].shape,np.uint8)
        for t,u,v in fig.marks:
            f=F[t]; P=V[f[:,0]]*(1-u-v)[:,None]+V[f[:,1]]*u[:,None]+V[f[:,2]]*v[:,None]; q=cam.px(P); z=np.linalg.norm(P-cam.eye,axis=1); xi=np.clip(q.round().astype(int),1,[cam.W-2,cam.H-2]); vis=np.array([b['z'][max(0,y-1):y+2,max(0,x-1):x+2].max() for x,y in xi])>z-.12; vis&=(b['tri'][xi[:,1],xi[:,0]]<len(F))
            nn=nrm(np.cross(V[f[:,1]]-V[f[:,0]],V[f[:,2]]-V[f[:,0]])); vis&=(nn@cam.f)<-.22
            for i in range(len(q)-1):
                if vis[i] and vis[i+1]: cv2.line(m,tuple((q[i]*16).astype(int)),tuple((q[i+1]*16).astype(int)),255,max(1,int(round(width*.55))),cv2.LINE_AA,4)
        a=np.maximum(a,cv2.GaussianBlur(m.astype(np.float32)/255,(0,0),.7)*.95)
    fill=np.zeros(b['L'].shape,np.float32)
    if len(work):
        fill=(on&fig.region(A,work)).astype(np.float32); fill=cv2.GaussianBlur(cv2.morphologyEx(fill,cv2.MORPH_CLOSE,np.ones((5,5))),(0,0),1.6); fill=np.clip((fill-.5)*3+.5,0,1)*on
    return a.clip(0,1),fill
def compose(a,f,bg=(26,36,56),ink_=(238,242,251),acc=(255,200,50),amount=.62):
    bg,ink_,acc=[np.array(c,np.float32) for c in(bg,ink_,acc)]; im=bg+(acc-bg)*(f*amount)[...,None]; return (im+(ink_-im)*a[...,None]).clip(0,255).astype(np.uint8)
