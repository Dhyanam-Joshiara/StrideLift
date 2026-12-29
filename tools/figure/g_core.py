from props import *
from kit_gc import *
def plate_(c,ax,r=1.25,th=.34): ax=nrm(ax); return [cyl(np.asarray(c)-ax*th/2,np.asarray(c)+ax*th/2,r,36),cyl(np.asarray(c)-ax*(th/2+.06),np.asarray(c)+ax*(th/2+.06),r*.22,20)]

# ---------- lying on the back: head to the right of the picture
def soft_(a):
    """0 to 1 and back with a gentle start and a short stop at the end"""
    x=min(1.,max(0.,a)*1.18); return x*x*(3-2*x)
class Sup(Kit):
    work=('abs',); cam=(68,27,(0,-5.4,0),14.0,1120,720); arrow=None
    def base(s,p,a=0,y=None):
        """a: the whole trunk raised from the floor, degrees"""
        p['rootR']=rot(X,-90+a); p['root']=np.array([0,s.floor+1.22*s.k if y is None else y,0]); p.setdefault('neck',4); p.setdefault('curl',12)
    def legs(s,p,d,a,knee=0,toe=None):
        """thigh raised a degrees from the floor, knee bent"""
        t=np.radians(a); b=np.radians(a-knee); s.leg2(p,d,[0,np.sin(t),np.cos(t)],[0,np.sin(b),np.cos(b)],toe=toe if toe is not None else [0,np.cos(b),-np.sin(b)],pole=[0,np.cos(t),-np.sin(t)])
    def bent(s,p,x=1.05,dz=.72):
        """feet flat, knees up"""
        for d,q in SIDES: H=s.hipw(p,d); s.legto(p,d,np.array([q*x*s.k,s.ank,H[2]+s.leg*dz+.3]),[q*.06,1,.25]); p['footR'+d]=rot(Y,q*6)
    def arms(s,p,ud,fd=None,out=0,o=None,palm=(0,1,0)):
        o=o or s.probe(p)
        for d,q in SIDES: u=np.array([q*out,ud[1],ud[2]]); s.arm2(p,d,o[d],u,u if fd is None else np.array([q*fd[0],fd[1],fd[2]]),palm,pole=[q,0,0])
        return o
    def props(s,f): return []
def dirz(a,head=False):
    a=np.radians(a); return np.array([0,np.sin(a),-np.cos(a) if head else np.cos(a)])
def cross_arms(s,p,o,front=1.35):
    """hands crossed on the chest"""
    R,t=o['s1R'],o['s1t']; k=s.k
    for d,q in SIDES:
        c=R@np.array([-q*.75*k,s.sh[1]-.65*k-(q>0)*.25,front*k+(q>0)*.2])+t; el=R@np.array([q*1.55*k,s.sh[1]-2.5*k,1.4*k])+t; S=o[d]; s.reach(p,d,c,el-(S+c)/2,c-el,R@np.array([0,0,-1])); p['curl']=30
class SitUp(Sup):
    cam=(64,26,(0,-4.6,.4),14.6,1080,720); arrow=(('head',),(20,-60),1)
    def pose(s,t):
        p={'spine':ang(0,32,t),'neck':ang(4,10,t)}; s.base(p,ang(1,58,t)); s.bent(p); o=s.probe(p); cross_arms(s,p,o); s.head=o['head']; return p
class VUp(Sup):
    cam=(70,24,(0,-3.8,0),17.4,1140,720); arrow=(('ankle.L',),(36,-30),1)
    def pose(s,t):
        p={'spine':ang(0,18,t),'neck':ang(0,8,t)}; s.base(p,ang(1,50,t))
        for d,q in SIDES: s.legs(p,d,ang(2,58,t),toe=None)
        dr=dirz(ang(4,118,t),head=True); s.arms(p,dr,out=.05,palm=(0,0,1)); p['curl']=10; return p
class Hollow(Sup):
    cam=(68,26,(0,-5.6,0),13.6,1180,640)
    def shape(s,p,u,tip=0):
        p['spine']=ang(0,22,u); p['neck']=ang(2,14,u); s.base(p,ang(0,5,u)+tip,y=s.floor+1.22*s.k)
        for d,q in SIDES: s.legs(p,d,ang(1,17,u)-tip)
        s.arms(p,dirz(ang(3,12,u)+tip,head=True),out=.06,palm=(0,0,1)); p['curl']=10
    def pose(s,t):
        u=min(1,t*1.8); u=u*u*(3-2*u); p={}; s.shape(p,u+(.02*np.sin(t*14) if t>.6 else 0)); return p
class Rock(Hollow):
    cyclic=True; cam=(68,26,(0,-5.2,0),14.4,1180,640)
    def pose(s,t):
        p={}; s.shape(p,1,9*np.sin(2*np.pi*t)); p['root']=p['root']+Y*.3*abs(np.sin(2*np.pi*t)); return p
class LegRaise(Sup):
    cam=(68,24,(0,-3.8,1.0),16.4,1100,720); arrow=(('ankle.L',),(30,-30),1)
    def pose(s,t):
        p={}; s.base(p)
        for d,q in SIDES: s.legs(p,d,ang(3,90,t))
        o=s.probe(p)
        for d,q in SIDES: S=o[d]; W=np.array([q*(abs(S[0])+.55),s.floor+.4,S[2]+(s.ua+s.fa)*.95]); s.reach(p,d,W,[q,.2,0],[0,-.1,1],[0,-1,0])
        return p
class Flutter(Sup):
    cyclic=True; cam=(66,27,(0,-5.6,1.0),13.0,1180,640)
    def pose(s,t):
        p={}; s.base(p); a=np.sin(2*np.pi*t)
        for d,q in SIDES: s.legs(p,d,15+q*10*a)
        o=s.probe(p)
        for d,q in SIDES: H=s.hipw(p,d); W=np.array([q*1.5*s.k,s.floor+.35,H[2]-.5]); S=o[d]; s.reach(p,d,W,[q,.2,0],[-q*.25,-.05,1],[0,-1,0])
        return p
class HeelTap(Sup):
    cyclic=True; cam=(46,46,(0,-5.6,.4),13.8,1040,720); work=('obliques','abs')
    def pose(s,t):
        a=np.sin(2*np.pi*t); p={'spine':26,'neck':16,'side':22*a}; s.base(p); s.bent(p,x=1.15,dz=.6); o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; F=p['foot'+d]; u=max(0,-q*a) ; W0=S+nrm(np.array([q*.28,-.3,1]))*(s.ua+s.fa)*.97; W1=np.array([F[0]+q*.6,s.floor+.7,F[2]-.4]); W=mix(W0,W1,u*.8); v=W-S; L=np.linalg.norm(v); A=(s.ua+s.fa)*.985; s.reach(p,d,S+v*min(1,A/L),[q,.2,0],nrm(v),[-q,0,0])
        p['curl']=10; return p
class DeadBug(Sup):
    cyclic=True; cam=(64,28,(0,-4.0,0),15.6,1080,720)
    def pose(s,t):
        p={'neck':6}; s.base(p); a=np.sin(2*np.pi*t); ua_=soft_(a); ub=soft_(-a)
        for d,q in SIDES:
            u=ua_ if q>0 else ub  # left leg with right arm
            s.legs(p,d,ang(90,13,u),ang(90,4,u))
        o=s.probe(p)
        for d,q in SIDES:
            u=ua_ if q<0 else ub; dr=dirz(ang(90,9,u),head=True); s.arm2(p,d,o[d],dr,dr,[0,0,1],pole=[q,0,0])
        p['curl']=10; return p
class BenchLegRaise(Sup):
    cam=(68,22,(0,-1.4,1.0),18.4,1100,720); arrow=(('ankle.L',),(30,-30),1)
    def pose(s,t):
        p={}; y=s.floor+4.2; s.y=y; s.base(p,y=y+1.2*s.k)
        for d,q in SIDES: s.legs(p,d,ang(4,86,t))
        o=s.probe(p)
        for d,q in SIDES: S=o[d]; W=np.array([q*1.55*s.k,y-.15,S[2]-1.4*s.k]); s.reach(p,d,W,[q,.35,-.3],[0,-.5,-.4],[-q,0,0])
        p['curl']=80; s.hz=s.hipw(p,'.L')[2]; return p
    def props(s,f): fl=s.floor; y=s.y; z1=s.hz+s.leg*.55; z0=z1-12.5; return [box([0,y-.28,(z0+z1)/2],[2.5,.55,z1-z0])]+[q for z in(z0+1,z1-1) for q in(box([0,(y-.5+fl)/2,z],[.6,y-.5-fl,.6]),box([0,fl+.2,z],[3.2,.4,.7]))]
class DeclineSitUp(Sup):
    cam=(66,22,(0,-2.8,0),17.0,1080,720); arrow=(('head',),(20,-60),1)
    def pose(s,t):
        k=s.k; inc=17; p={'spine':ang(0,24,t),'neck':ang(4,10,t)}; s.H=np.array([0,s.floor+4.6,.6]); p['rootR']=rot(X,-90-inc+ang(1,86,t)); p['root']=s.H
        for d,q in SIDES:
            H=s.hipw(p,d); K=H+np.array([0,.72,.7])*s.leg; s.legto(p,d,np.array([q*.95*k,K[1]-s.shin*.86,K[2]+s.shin*.5]),[0,1,.3]); p['footR'+d]=rot(X,30)
        o=s.probe(p); R,t_=o['s1R'],o['s1t']; s.pl=R@np.array([0,s.sh[1]-1.05*k,2.45*k])+t_; s.pn=R@Z; s.head=o['head']
        for d,q in SIDES:
            c=R@np.array([q*1.42*k,s.sh[1]-1.15*k,2.42*k])+t_; el=R@np.array([q*2.6*k,s.sh[1]-2.2*k,.5*k])+t_; S=o[d]; s.reach(p,d,c-R@np.array([-q*.75,.1,0])*k,el-(S+c)/2,R@np.array([-q,.1,.1]),R@np.array([0,0,-1])); p['curl']=35
        return p
    def props(s,f):
        fl=s.floor; k=s.k; H=s.H; u=dirz(-17,head=False); u=np.array([0,np.sin(np.radians(17)),np.cos(np.radians(17))]); n=np.array([0,u[2],-u[1]]); R=rot(X,-17)
        a=H-u*7.2-n*(1.25*k+.25); b=H+u*.9-n*(1.25*k+.25); o=[box((a+b)/2,[2.4,.5,np.linalg.norm(b-a)],R)]
        o+=[box([0,(a[1]+fl)/2+.1*0,a[2]+1],[.6,max(.3,a[1]-fl),.6]),box([0,fl+.2,a[2]+1],[3.2,.4,.7]),box([0,(b[1]+fl)/2,b[2]],[.6,b[1]-fl,.6]),box([0,fl+.2,b[2]+.8],[3.2,.4,2.6])]
        K=(f.r.info['knee.L']+f.r.info['knee.R'])/2; A=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; r1=A+np.array([0,.45,.95]); r2=K+np.array([0,-1.25*k,-.25])
        for r in(r1,r2): o+=[cyl(r-X*2.0,r+X*2.0,.45,24)]
        o+=[cyl(r2,r1,.18),cyl([0,r2[1],r2[2]],b,.2)]
        return o+plate_(s.pl,s.pn,1.6*k,.6)
# ---------- sitting
class WTwist(Kit,Twist):
    cam=(32,26,(0,-3.8,0),16.0,900,720); arrow=(('bar',),(0,110),1)
    def pose(s,t):
        p=Twist.pose(s,t); k=s.k
        for d,q in SIDES: H=s.hipw(p,d); s.legto(p,d,np.array([q*.75,s.ank,H[2]+s.leg*.72+.3]),[q*.1,1,.2]); p['footR'+d]=rot(X,-6)
        ax=s.ax; n=nrm(np.cross(ax,Y))
        for d,q in SIDES: p['hand'+d]=s.bar+ax*q*1.05-nrm(np.array([ax[2]*-1,0,ax[0]]))*-.0+np.array([0,.0,0]); 
        fw=nrm(np.array([-ax[2],0,ax[0]])); 
        for d,q in SIDES: s.grip(p,d,s.bar+ax*q*1.15*k,fw,-ax*q)
        s.fw=fw; return p
    def props(s,f): return plate_(s.bar,s.fw,1.2*s.k,.45)
class KneeTuck(Kit):
    work=('abs','hipflexors'); cam=(76,11,(0,-3.0,1.2),15.6,1040,720); arrow=(('ankle.L',),(30,60),1)
    def pose(s,t):
        k=s.k; y=s.floor+4.0; s.y=y; p={'rootR':rot(X,ang(-40,-14,t)),'spine':ang(0,22,t),'neck':ang(8,6,t),'curl':80,'clav':(-6,-6)}; s.put_hip(p,[0,y+1.0*k,-.6])
        for d,q in SIDES:
            td=nrm(mix([0,.12,1],[0,.82,.58],t)); sd=nrm(mix([0,-.02,1],[0,-.72,.7],t)); s.leg2(p,d,td,sd,toe=[0,1,.5],pole=[0,1,-.1])
        o=s.probe(p)
        for d,q in SIDES: c=np.array([q*1.55*k,y-.12,-2.5*k]); s.grip(p,d,c,[0,-.45,1],[-q,-.4,0]); p['elbow'+d]=np.array([q*.3,0,-1])
        return p
    def props(s,f): fl=s.floor; y=s.y; z0,z1=-7.4,.5; return [box([0,y-.28,(z0+z1)/2],[2.6,.55,z1-z0])]+[q for z in(z0+1,z1-.8) for q in(box([0,(y-.5+fl)/2,z],[.6,y-.5-fl,.6]),box([0,fl+.2,z],[3.2,.4,.7]))]
class DbSideBend(Kit):
    work=('obliques',); cam=(20,8,(0,.4,.2),20.6,860,720); arrow=(('head',),(0,-56),1); a=-32
    def pose(s,t):
        k=s.k; p={'side':ang(0,s.a,t),'curl':85}; s.stand(p,1.35*k,0,10); p['root']=s.root+np.array([0,-.1,0]); o=s.probe(p)
        S=o['.R']; v=nrm(np.array([-.17,-1,0])); s.reach(p,'.R',S+v*(s.ua+s.fa)*.985,[0,0,-1],v,[1,0,0]); s.hip_hand(p,o,'.L'); s.head=o['head']; return p
    def hip_hand(s,p,o,d):
        q=1 if d=='.L' else -1; H=s.hipw(p,d); c=H+np.array([q*.85,1.25,0])*s.k; s.reach(p,d,c,[q,0,-.4],[-q*.6,-.55,.55],[-q,0,0])
    def props(s,f): return dumbbell(f.r.info['palm.R'],Z,L=.66,r=.66)
class BallBend(DbSideBend):
    cam=(12,10,(0,-1.0,.6),18.0,860,720); a=30
    def pose(s,t):
        k=s.k; y=s.floor+s.shin+1.05*k; p={'side':ang(0,s.a,t),'curl':85,'rootR':rot(X,-2)}; s.put_hip(p,[0,y,-1.6]); s.r_=(y-.95*k-s.floor)/2; s.c=np.array([0,s.floor+s.r_,-1.8])
        for d,q in SIDES: s.legto(p,d,np.array([q*1.75*k,s.ank,-1.6+s.leg*.98]),[q*.35,.5,1],toe=q*14)
        o=s.probe(p); S=o['.R']; v=nrm(np.array([-.34,-1,0])); s.reach(p,'.R',S+v*(s.ua+s.fa)*.985,[0,0,-1],v,[1,0,0]); s.hip_hand(p,o,'.L'); s.head=o['head']; return p
    def props(s,f): return [ball(s.c,s.r_,24)]+dumbbell(f.r.info['palm.R'],Z,L=.6,r=.62)
# ---------- hanging and support
class KneeRaise(Kit,HangRaise):
    cam=(46,8,(0,1.6,.6),24.5,820,720); arrow=(('knee.L',),(40,-30),1)
    def pose(s,t):
        p=HangRaise.pose(s,0); k=s.k; p['rootR']=rot(X,ang(2,-16,t)); p['spine']=ang(0,18,t)
        for d,q in SIDES:
            a=np.radians(ang(6,108,t)); td=np.array([0,-np.cos(a),np.sin(a)]); sd=nrm(mix([0,-1,-.12],[0,-1,.05],t)); s.leg2(p,d,td,sd,toe=[0,.0,1],pole=[0,.3,1])
        return p
class Captain(Kit):
    work=('abs','hipflexors'); cam=(40,9,(0,.2,.3),21.0,860,720); arrow=(('knee.L',),(42,-20),1)
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,ang(0,-12,t)),'spine':ang(0,16,t),'curl':85,'neck':0,'clav':(16,0)}; s.put_hip(p,[0,.6,ang(0,.2,t)])
        for d,q in SIDES:
            a=np.radians(ang(4,106,t)); s.leg2(p,d,[q*.02,-np.cos(a),np.sin(a)],[0,-1,ang(-.06,.1,t)],toe=[0,0,1],pole=[0,.3,1]); p['footR'+d]=rot(X,18)
        s.put_hip(p,[0,.6,ang(0,.2,t)]); o=s.probe(dict(p,rootR=np.eye(3),spine=0,root=np.array([0,.6-s.hip[1]+s.root[1],s.root[2]-s.hip[2]])))
        s.S=o['.L']; ey=s.S[1]-s.ua*.97; ez=s.S[2]; s.ey=ey; s.ez=ez; x=s.S[0]+.35
        for d,q in SIDES: c=np.array([q*x,ey+.05,ez+s.fa+.55*k]); s.grip(p,d,c,[0,.15,1],[-q,0,0]); p['elbow'+d]=np.array([q*.12,-.5,-1])
        s.x=x; return p
    def props(s,f):
        fl=s.floor; ey=s.ey; ez=s.ez; x=s.x; zb=ez-1.55*s.k; o=[box([0,ey-.6,zb-.1],[2.2,4.6,.45])]
        for q in(1,-1):
            c=f.r.info['palm'+('.L' if q>0 else '.R')]; o+=[box([q*x,ey-.62*s.k,(zb+ez+s.fa*.7)/2],[.95,.4,ez+s.fa*.7-zb]),cyl(c-Y*.55,c+Y*.55,.17),cyl([q*x,ey-.8,c[2]],c,.14),cyl([q*x,ey-.8,c[2]],[q*x,ey-.8,zb],.18),box([q*(x+.3),(ey+2+fl)/2,zb-.6],[.45,ey+2-fl,.45]),box([q*(x+.3),fl+.2,zb+1.2],[.7,.4,5.4])]
        return o
# ---------- on all fours
class BirdDog(Kit):
    work=('abs','erectors','glutes'); cam=(72,14,(0,-4.6,0),14.4,1180,640); arrow=None; cyclic=True
    def pose(s,t):
        p={}; o=fours(s,p); a=np.sin(2*np.pi*t)
        for d,q in SIDES:
            u=soft_(q*a)  # left leg
            if u>0:
                td=nrm(mix([q*.03,-1,0],[0,.04,-1],u)); sd=nrm(mix([0,-.03,-1],[0,.03,-1],u)); s.leg2(p,d,td,sd,toe=[0,-1,0]); p['footR'+d]=rot(X,ang(160,100,u))
            v=soft_(-q*a)  # opposite arm
            if v>0:
                S=o[d]; W0=p['hand'+d]; W1=S+nrm(np.array([q*.02,.06,1]))*(s.ua+s.fa)*.985; W=mix(W0,W1,v)+Y*np.sin(np.pi*v)*.3; fd=nrm(mix(Z,[0,.02,1],v)); pn=nrm(mix(-Y,[-q,0,0],v)); s.reach(p,d,W,mix(nrm([q*.3,0,-1]),nrm([q*.3,-1,-.5]),v),fd,pn)
        return p
    def props(s,f): return []
class BearPlank(Kit):
    work=('abs','quads','delts'); cam=(74,11,(0,-5.0,-.6),13.6,1080,720); arrow=(('knee.L',),(-40,0),1)
    def pose(s,t):
        k=s.k; u=min(1,t*2.2); u=u*u*(3-2*u); br=.04*np.sin(t*12) if t>.55 else 0; p={}; h=ang(.55,1.4,u)+br; fours(s,p,knee=h)
        for d,q in SIDES:
            H=s.hipw(p,d); K=H-Y*s.leg*.998; ay=s.floor+1.2*k; dz=np.sqrt(max(.1,s.shin**2-(K[1]-ay)**2)); s.legto(p,d,np.array([H[0],ay,K[2]-dz]),[0,-1,.5]); p['knee'+d]=np.array([0,-.6,1]); p['footR'+d]=rot(X,62); p['toe'+d]=-52
        return p
    def props(s,f): return [box([0,s.floor-.1,-1.2],[4.6,.2,12.0])]
# ---------- planks
class WPlank(Plank):
    work=('abs','obliques'); cam=(68,13,(0,-5.6,.4),13.6,1120,720); arrow=None
    def pose(s,t):
        p=Plank.pose(s,t); R=p['rootR']; k=s.k; s.pl=R@(np.array([0,s.sh[1]-2.4*k,-1.55*k])-s.root)+p['root']; s.pn=R@Z; return p
    def props(s,f): return plate_(s.pl,s.pn,1.55,.45)
class ShoulderTap(Kit,PushUp):
    work=('abs','obliques','delts'); cyclic=True; arrow=None; cam=(30,20,(0,-5.0,.6),14.8,1080,720)
    def pose(s,t):
        k=s.k; p=PushUp.pose(s,1); a=np.sin(2*np.pi*t)
        for d,q in SIDES: p['foot'+d]=p['foot'+d]+X*q*.65*k
        o=s.probe(p)
        for d,q in SIDES:
            u=soft_(q*a)
            if u<=0: continue
            T=o['.R' if d=='.L' else '.L']; W0=p['hand'+d].copy(); W1=T+np.array([q*1.0*k,-.35,.95*k]); W=mix(W0,W1,u)+Z*np.sin(np.pi*u)*.5
            fd0,pn0=p['grip'+d]; s.reach(p,d,W,mix(nrm(p['elbow'+d]),nrm([q*1,-.5,-.3]),u),nrm(mix(fd0,[-q,.35,-.2],u)),nrm(mix(pn0,[0,0,-1],u)))
        return p
    def props(s,f): return []
class SquatThrust(Kit):
    work=('abs','quads'); cyclic=True; arrow=None; cam=(74,11,(0,-.8,-2.6),20.4,1120,720)
    def pose(s,t):
        k=s.k; hz=2.9*k; h=(s.ua+s.fa)*.975+.45; T=s.sh[1]-s.ank; a0=np.array([0,s.floor+1.28,0]); th=np.arcsin((s.floor+h-a0[1])/T); zb=hz+.2-np.sqrt(T*T-(s.floor+h-a0[1])**2); a0[2]=zb
        R1=rot(X,90-np.degrees(th)); plank=a0+R1@np.array([0,s.root[1]-s.ank,0])
        Kt=[(0,0),(.08,0),(.26,1),(.44,2),(.58,2),(.76,1),(.94,0),(1,0)]
        ph=key(t,*Kt)   # 0 standing, 1 squat, 2 plank
        u=min(1,ph); v=max(0,ph-1)
        lean=ang(ang(0,62,u),90-np.degrees(th),v); p={'rootR':rot(X,lean),'neck':ang(ang(0,-30,u),-14,v),'curl':ang(60,8,u)}
        stand=s.root+np.array([0,-.05,0]); sq=np.array([0,s.floor+3.5*k+(s.root[1]-s.hip[1])*.5,-.9*k]); p['root']=mix(mix(stand,sq,u),plank,v)
        for d,q in SIDES:
            fz=ang(0,zb,v); ay=ang(s.ank,s.floor+1.28,v)+np.sin(np.pi*v)*1.0
            p['foot'+d]=np.array([q*.95*k,ay,fz]); p['footR'+d]=rot(Y,q*8*(1-v))@rot(X,62*v); p['toe'+d]=-52*v; p['knee'+d]=nrm(mix([q*.25,0,1],[q*.05,-1,.2],v))
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; side=S+np.array([q*.45,-(s.ua+s.fa)*.985,.1]); floor=np.array([q*abs(S[0])*1.05,s.floor+.5,hz]); w=min(1,u*1.15); W=mix(side,floor,w); vv=W-S; L=np.linalg.norm(vv); A=(s.ua+s.fa)*.99
            s.reach(p,d,S+vv*min(1,A/L),[q*.35,0,-1],nrm(mix(-Y,[q*.05,-.12,1],w)),nrm(mix([-q,0,0],[0,-1,0],w)))
        return p
    def props(s,f): return []
class SidePlank(Kit):
    """lying on the right side, head to the left of the picture, propped on the right forearm"""
    work=('obliques','abs'); cam=(14,13,(0,-4.6,.4),13.4,1180,680); arrow=None; dip=0
    def build(s,p,dip,ft=None):
        k=s.k; ay=s.floor+.62*k; A=np.array([5.6*k,ay,0]); ys=s.floor+.45+s.ua*.985
        def make(th):
            R=rot(Z,90-th); q=dict(p); q['rootR']=R; q['side']=-dip*1.6; q['root']=A-R@(np.array([-s.hip[0]*.8,s.ank,0])-s.root); return q,s.probe(q)
        lo,hi=-30.,60.
        for _ in range(18):
            m=(lo+hi)/2; q,o=make(m)
            if o['.R'][1]>ys: hi=m
            else: lo=m
        p.update(q); s.A=A; return o
    def arm_support(s,p,o):
        S=o['.R']; E=np.array([S[0]-.1,s.floor+.42,S[2]+.15]); s.arm2(p,'.R',S,E-S,[.05,0,1],[1,0,0],pole=[-.3,-1,0]); p['curl']=15
    def arm_hip(s,p):
        o=s.probe(p); R=p['rootR']; H=s.hipw(p,'.L'); c=s.T(p,[s.hip[0]+.55*s.k,s.hip[1]+.9*s.k,.3]); s.reach(p,'.L',c,R@np.array([1,.2,-.5]),R@np.array([-.5,-.8,.3]),R@np.array([-1,0,0]))
    def legs(s,p):
        R=p['rootR']
        for d,q in SIDES:
            F=s.A+np.array([0,.0 if q<0 else .78*s.k,0 if q<0 else .05]); s.legto(p,d,F,R@Z); p['footR'+d]=R
    def pose(s,t):
        u=min(1,t*2); u=u*u*(3-2*u); dip=ang(24,0,u)+(.5*np.sin(t*12) if t>.55 else 0); p={'neck':0}; o=s.build(p,dip); s.legs(p); s.arm_support(p,o); s.arm_hip(p); p['neck']=0; return p
    def props(s,f): return []
class Dips(SidePlank):
    arrow=(('hip',),(0,-150),1)
    def pose(s,t):
        p={'neck':0}; o=s.build(p,ang(24,-3,t)); s.legs(p); s.arm_support(p,o); s.arm_hip(p); return p
class Copenhagen(SidePlank):
    work=('obliques','adductors','abs'); cam=(18,14,(0,-4.0,.4),13.8,1180,680)
    def pose(s,t):
        k=s.k; hips=min(1,t*2.2); up=max(0,(t-.45)/.55); up=up*up*(3-2*up); p={'neck':0}; o=s.build(p,ang(15,0,hips)); s.arm_support(p,o); s.arm_hip(p); R=p['rootR']
        HL=s.hipw(p,'.L'); L=(s.leg+s.shin)*.985; by=s.floor+.45+s.ua+1.86*k*.0; top=s.floor+4.75*k; s.top=top; dy=top+.55*k-HL[1]; FL=np.array([HL[0]+np.sqrt(L*L-dy*dy),top+.55*k,0]); s.legto(p,'.L',FL,R@Z); p['footR.L']=R; s.FL=FL
        HR=s.hipw(p,'.R'); hi=top-1.15*k; lo=s.floor+.75; y=ang(lo,hi,up); dy=y-HR[1]; FR=np.array([HR[0]+np.sqrt(max(1,L*L-dy*dy)),y,0]); s.legto(p,'.R',FR,R@Z); p['footR.R']=R
        return p
    def props(s,f):
        fl=s.floor; k=s.k; top=s.top; x=s.FL[0]; return [box([x-.3,top-.25,-.1],[3.0,.5,2.6])]+[q for dx in(-1.5,1.0) for q in(box([x+dx,(top-.5+fl)/2,-1.1],[.4,top-.5-fl,.4]),box([x+dx,fl+.15,-.6],[.6,.3,2.4]))]
ALL.update({'sit-up':SitUp,'v-up':VUp,'hollow-body-hold':Hollow,'hollow-rock':Rock,'lying-leg-raise':LegRaise,'flutter-kick':Flutter,'heel-tap':HeelTap,'dead-bug':DeadBug,'bench-leg-raise':BenchLegRaise,'decline-sit-up':DeclineSitUp,'weighted-russian-twist':WTwist,'seated-knee-tuck':KneeTuck,'dumbbell-side-bend':DbSideBend,'ball-side-bend':BallBend,'hanging-knee-raise':KneeRaise,'captains-chair-knee-raise':Captain,'bird-dog':BirdDog,'bear-plank':BearPlank,'weighted-plank':WPlank,'plank-shoulder-tap':ShoulderTap,'squat-thrust':SquatThrust,'side-plank':SidePlank,'side-plank-hip-dip':Dips,'copenhagen-plank':Copenhagen})

# ---------- rollout with a barbell from the knees
class Rollout(Kit):
    work=('abs','lats'); cam=(68,13,(0,-4.4,2.0),15.6,1180,680); arrow=(('bar',),(0,70),1)
    def pose(s,t):
        k=s.k; r=1.3; y=s.floor+r; lean=ang(48,84,t); thigh=np.radians(ang(-6,52,t)); p={'rootR':rot(X,lean),'spine':ang(14,2,t),'neck':ang(-12,-20,t),'curl':85}; K=np.array([0,s.floor+.6*k,-3.6*k]); s.K=K
        s.put_hip(p,K+np.array([0,np.cos(thigh),np.sin(thigh)])*s.leg*.995)
        for d,q in SIDES: H=s.hipw(p,d); td=nrm(np.array([0,K[1]-H[1],K[2]-H[2]])); s.leg2(p,d,td,[0,-.03,-1],toe=[0,-1,0],pole=[0,-.3,1]); p['footR'+d]=rot(X,160)
        o=s.probe(p); S=o['.L']; A=(s.ua+s.fa)*.985; gx=1.9*k; dx=gx-S[0]; dy=S[1]-y; z=S[2]+np.sqrt(max(.3,A*A-dx*dx-dy*dy))
        for d,q in SIDES: c=np.array([q*gx,y,z]); s.grip(p,d,c,nrm([0,y-S[1],z-S[2]]),[0,0,-1]); p['elbow'+d]=np.array([q*.5,.2,-1])
        s.bar=np.array([0,y,z]); return p
    def props(s,f): return [cyl(s.bar-X*6,s.bar+X*6,.14)]+[q for sg in(1,-1) for q in plate(s.bar+X*sg*4.6,X,1.3,.42)]
ALL.update({'ab-wheel':Rollout})
_d=ALL['weighted-plank']; _y,_p,_c,_h,_W,_H=_d.cam; _d.cam=(_y,_p,_c,_h*1.1,_W,_H)
