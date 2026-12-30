from props import *
from kit_gc import *
from g_quads_barbell import foot_on_ball, seatbench
from g_quads_body import onhips, atchest, reach, AirSquat, ShrimpBeg
def smo(u): u=min(1,max(0,u)); return u*u*(3-2*u)
def into(t,end=.6): return smo(t/end)                      # stretches: move in, then stay
def breathe(t,start=.6): return np.sin(max(0,t-start)/(1-start)*np.pi)
def seg(a,b,*pts): return [('wire',[np.asarray(q,float) for q in (a,b)+pts])]
def floorline(s,x=2.6,z0=-5.,z1=5.): return [('wire',[[q*x,s.floor,z0],[q*x,s.floor,z1]]) for q in(1,-1)]
def dashes(s,shift,x=2.4,z0=-6.,z1=6.,gap=3.,axis=2):
    """marks on the floor that run backwards: the figure moves forward"""
    o=[]
    for q in(1,-1):
        a=z0+(-shift)%gap
        while a<z1:
            if axis==2: o+=seg([q*x,s.floor,a],[q*x,s.floor,min(z1,a+gap*.55)])
            else: o+=seg([a,s.floor,q*x],[min(z1,a+gap*.55),s.floor,q*x])
            a+=gap
    return o
def dotted(pts,n=2):
    pts=np.asarray(pts,float); return [('wire',[pts[i],pts[i+1]]) for i in range(0,len(pts)-1,n)]
class M(Kit):
    cyclic=False; arrow=None
    def props(s,f): return []
    def hy(s,h): return h+(s.root[1]-s.hip[1])                      # pelvis height for a hip height
    def full(s,f=.992): return (s.leg+s.shin)*f
    def hang_(s,p,o,d,q,out=.12,fz=.06,bend=.05):
        S=o[d]; s.arm2(p,d,S,[q*out,-1,fz-bend],[q*out*.5,-1,fz+bend*3],[-q,0,0],pole=[q*.3,0,-1]); p['curl']=25
    def hand_on(s,p,d,c,fd,pn,pole):
        s.grip(p,d,np.asarray(c,float),fd,pn); p['elbow'+d]=nrm(pole)

# ================= stretches and warm-up =================
class CatCow(M):
    work=('erectors','lats'); cam=(84,7,(0,-4.6,.1),13.0,1120,720); arrow=(('head',),(-40,-20),1)
    def pose(s,t):
        k=s.k; u=smo(t)   # 0 cat (round), 1 cow (hollow)
        p={}; o=fours(s,p); hands={d:p['hand'+d].copy() for d,_ in SIDES}; grips={d:p['grip'+d] for d,_ in SIDES}; ys=o['.L'][1]-.12
        H=(s.hipw(p,'.L')+s.hipw(p,'.R'))/2
        p['spine']=ang(66,-46,u); p['neck']=ang(34,-44,u); p['clav']=(0,ang(16,-2,u)); hp=H+np.array([0,ang(.15,-.1,u),0])
        sz=p['hand.L'][2]-.35
        for _ in range(3):
            lo,hi=20.,150.
            for _ in range(12):
                m=(lo+hi)/2; p['rootR']=rot(X,m); s.put_hip(p,hp); o=s.probe(p)
                if o['.L'][1]>ys: lo=m
                else: hi=m
            hp=hp+np.array([0,0,(sz-o['.L'][2])*.9])
        s.put_hip(p,hp)
        for d,q in SIDES:
            p['hand'+d]=hands[d]; p['grip'+d]=grips[d]; p['elbow'+d]=np.array([q*.2,0,-1])
            H_=s.hipw(p,d); K=np.array([H_[0]+q*.05,s.floor+.55*k,H[2]]); s.leg2(p,d,nrm(K-H_),[0,-.03,-1],toe=[0,-1,0],pole=[0,0,1]); p['footR'+d]=rot(X,160)
        s.head=s.probe(p)['head']; return p
class Worlds(M):
    """left foot forward, both hands inside it, the left arm opens to the ceiling"""
    work=('hipflexors','obliques','glutes'); cam=(82,9,(0,-2.2,.2),17.4,1000,720); arrow=(('wrist.L',),(90,0),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':8}
        lean=72; p['rootR']=rot(X,lean); p['twist']=ang(0,62,u); p['neck']=-20; p['look']=ang(0,48,u); p['clav']=(0,6)
        zf=2.6*k; hz=-.55*k; s.put_hip(p,[.35,s.floor+3.55*k,hz]); o=s.probe(p)
        s.legto(p,'.L',np.array([1.55*k,s.ank,zf]),[.2,.3,1],toe=8)
        H=s.hipw(p,'.R'); L=s.full(.985); ay=s.floor+1.45*k; dz=np.sqrt(max(.5,L*L-(H[1]-ay)**2)); s.legto(p,'.R',np.array([-1.3*k,ay,H[2]-dz]),[0,-1,.4]); p['footR.R']=rot(X,55); p['toe.R']=-50
        sz=o['.R'][2]
        s.grip(p,'.R',np.array([-1.05*k,s.floor+.3,zf-.55]),nrm([-.1,0,1]),[0,-1,0]); p['elbow.R']=np.array([-.5,0,-1])
        S=o['.L']; low=np.array([.3*k,s.floor+.3,zf-.55]); hi=S+nrm([.12,1,-.05])*(s.ua+s.fa)*.97
        W=mix(s.wrist(low,[0,0,1],[0,-1,0]),hi,u)+np.array([np.sin(np.pi*u)*1.3,0,0]); s.reach(p,'.L',W,nrm(mix([.4,0,-1],[0,0,-1],u)),nrm(mix(Z,Y,u)),nrm(mix(-Y,[1,0,.6],u)))
        return p
class LegSwing(M):
    work=('glutes','hams','hipflexors'); cam=(76,8,(0,-.2,.2),19.6,900,720); cyclic=True
    def pose(s,t):
        k=s.k; p={'neck':0,'clav':(0,0)}; a=np.radians(5+42*np.sin(2*np.pi*t)); p['rootR']=rot(X,2); s.put_hip(p,[0,s.ank+s.full(),0]); o=s.probe(p)
        s.legto(p,'.R',np.array([-.95*k,s.ank,0]),[0,0,1],toe=-4)
        H=s.hipw(p,'.L'); td=np.array([.06,-np.cos(a),np.sin(a)]); bend=np.radians(8+14*max(0,-np.sin(2*np.pi*t))); sd=np.array([.06,-np.cos(a-bend),np.sin(a-bend)]); H=H+X*.45*k
        K=H+nrm(td)*s.leg; F=K+nrm(sd)*s.shin*.999; p['foot.L']=F; p['knee.L']=nrm([0,np.sin(a),np.cos(a)]); p['footR.L']=rot(X,-np.degrees(a)*.8)
        s.wx=-(s.sh[0]+(s.ua+s.fa)*.78); c=np.array([s.wx,o['.R'][1]-.9,.2]); s.grip(p,'.R',c,nrm([-.2,0,1]),[-1,0,0]); p['elbow.R']=np.array([0,-1,-.3])
        s.arm2(p,'.L',o['.L'],[.5,-1,0],[-.2,-.8,.4],[-1,0,0],pole=[1,0,-.4]); p['curl']=50; s.H=H; return p
    def props(s,f):
        fl=s.floor; x=s.wx-.45; H=s.H; L=s.full(.99)+.3
        arc=[H+L*np.array([.0,-np.cos(np.radians(a)),np.sin(np.radians(a))]) for a in np.linspace(-37,47,25)]
        return [box([x,fl+7.6*s.k,.2],[.4,15.2*s.k,3.4])]+dotted(arc)
class ChildPose(M):
    work=('lats','erectors'); cam=(90,8,(0,-4.9,.4),13.6,1140,720); arrow=(('hip',),(0,-120),1)
    def pose(s,t):
        k=s.k; u=into(t); p={}; o=fours(s,p); hands=None
        Hs=(s.hipw(p,'.L')+s.hipw(p,'.R'))/2; kz=Hs[2]; K={d:np.array([q*1.75*k,s.floor+.55*k,kz]) for d,q in SIDES}
        hipy=ang(Hs[1],s.floor+2.2*k,u); hipz=ang(kz,kz-s.leg*.9,u); ys=ang(o['.L'][1],s.floor+1.95*k,u)
        p={'spine':ang(0,14,u)+breathe(t)*4,'neck':ang(-20,-30,u),'curl':6,'clav':(ang(0,18,u),ang(4,10,u))}
        lo,hi=55.,160.
        for _ in range(14):
            m=(lo+hi)/2; p['rootR']=rot(X,m); s.put_hip(p,[0,hipy,hipz]); o=s.probe(p)
            if o['.L'][1]>ys: lo=m
            else: hi=m
        for d,q in SIDES:
            H=s.hipw(p,d); td=nrm(K[d]-H); s.leg2(p,d,td,[-q*.2,-.02,-1],toe=[0,-1,0],pole=[q*.3,0,1]); p['footR'+d]=rot(X,165)
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; A=(s.ua+s.fa)*.985; y=s.floor+.32; dz=np.sqrt(max(.6,A*A-(S[1]-y)**2)); z=ang(S[2]+.35,S[2]+dz,u)
            s.grip(p,d,np.array([q*1.55*k,y,z+.5]),Z,-Y); p['elbow'+d]=np.array([q*.8,ang(0,.5,u),-.6+.6*u])
        return p
class Doorway(M):
    work=('chest',); cam=(30,9,(0,.4,.2),20.6,860,720); arrow=(('shoulder.R',),(-90,0),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':20,'neck':0,'clav':(-4,ang(0,-14,u))}; p['rootR']=rot(X,ang(0,5,u)); p['twist']=ang(0,-10,u)
        Ex_=s.sh[0]+s.ua*.99; s.ex=Ex_; hz=ang(.0,1.25*k,u); s.put_hip(p,[0,s.ank+s.full(ang(.992,.975,u)),hz]); o=s.probe(p)
        S=o['.L']; ez=0; dz=S[2]-ez; dy=0; ex=S[0]+np.sqrt(max(.3,s.ua**2-dz*dz)); dx=Ex_-ex; p['root']=p['root']+np.array([dx,0,0]); o=s.probe(p); S=o['.L']
        E=np.array([Ex_,S[1],ez]); W=E+np.array([.05,1,.0])*s.fa; p['hand.L']=W; p['elbow.L']=nrm(E-(S+W)/2); p['grip.L']=(Y,nrm([0,0,1]))
        s.hang_(p,o,'.R',-1,out=.14)
        zl=ang(0,2.6*k,smo(t/.4)); lift=np.sin(np.pi*smo(t/.4))*.7
        s.legto(p,'.L',np.array([1.25*k,s.ank+lift,zl]),[0,0,1],toe=6); s.legto(p,'.R',np.array([-1.15*k,s.ank+ang(0,.35,u),ang(0,-.9*k,u)]),[0,0,1],toe=-6); p['footR.R']=rot(X,ang(0,16,u)); p['toe.R']=ang(0,-16,u)
        return p
    def props(s,f):
        x=s.ex+.62; fl=s.floor; h=s.j['head^'][1]-fl+1.1; y=fl+h/2; z=.55
        return [box([x,y,z],[.55,h,.6]),box([-x,y,z],[.55,h,.6]),box([0,fl+h,z],[2*x+.55,.55,.6])]
class CrossBody(M):
    work=('delts',); cam=(16,9,(0,.4,.6),18.8,760,720); arrow=(('wrist.L',),(0,-80),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'neck':0,'clav':(-6,ang(0,12,u))}; s.stand(p,1.0,0,10); o=s.probe(p); A=(s.ua+s.fa)
        S=o['.L']; d0=nrm([.35,-.15,1]); d1=nrm([-1,-.06,ang(.62,.47,u)+breathe(t)*-.02]); dr=nrm(mix(d0,d1,smo(u*1.4)))
        E=S+dr*s.ua; W=E+dr*s.fa*.999; p['hand.L']=W; p['elbow.L']=np.array([0,-.3,1]); p['grip.L']=(dr,nrm(np.array([0,-.2,-1])-dr*(np.array([0,-.2,-1])@dr)))
        R=o['.R']; hook=S+dr*s.ua*1.0+np.array([0,.25,.62*k])
        low=R+np.array([-.2,-A*.93,.6]); s.reach(p,'.R',mix(low,hook,smo(u*1.2-.2)),[-.3,-1,.3],nrm(mix([0,-1,.3],[.3,1,-.2],u)),[.4,0,-1]); p['curl']=25
        for d,q in SIDES: s.legto(p,d,p['foot'+d],[q*.1,0,1])
        return p
class QuadStretch(M):
    work=('quads','hipflexors'); cam=(72,8,(0,.0,-.2),19.8,860,720); arrow=(('ankle.L',),(-70,-10),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'neck':0,'clav':(-4,0)}; p['rootR']=rot(X,ang(3,-2,u)); s.put_hip(p,[0,s.ank+s.full(.995),0]); o=s.probe(p)
        s.legto(p,'.R',np.array([-.7*k,s.ank,.1]),[0,0,1],toe=-5)
        f=np.radians(ang(55,152,u)); th=np.radians(ang(-4,-9,u))
        H=s.hipw(p,'.L')+X*.0; td=np.array([-.03,-np.cos(th),np.sin(th)]); sd=np.array([0,-np.cos(f),-np.sin(f)]); K=H+nrm(td)*s.leg; F=K+nrm(sd)*s.shin*.995; p['foot.L']=F; p['knee.L']=nrm([0,-.3,1]); p['footR.L']=rot(X,ang(60,155,u))
        W=F+np.array([.55*k,.35,.05]); s.reach(p,'.L',W,[.7,0,-1],nrm([-.6,-.7,-.3]),[-1,0,.2]); p['curl']=55
        s.wx=-(s.sh[0]+(s.ua+s.fa)*.74); c=np.array([s.wx,o['.R'][1]-.9,.3]); s.grip(p,'.R',c,nrm([-.2,0,1]),[-1,0,0]); p['elbow.R']=np.array([0,-1,-.3]); return p
    def props(s,f): fl=s.floor; return [box([s.wx-.45,fl+7.6*s.k,.3],[.4,15.2*s.k,3.4])]
class CalfStretch(M):
    """facing the wall, left leg straight behind"""
    work=('calves',); cam=(80,7,(0,-.6,.4),18.8,900,720); arrow=(('hip',),(0,-190),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':8,'neck':ang(0,-14,u),'clav':(0,6)}; lean=ang(10,26,u); p['rootR']=rot(X,lean)
        back=np.array([1.0*k,s.ank,-3.4*k]); hz=ang(-.9,.45,u)*k; L=s.full(.996); hy=s.ank+np.sqrt(max(1,L*L-(hz-back[2])**2))
        s.put_hip(p,[0,hy,hz]); o=s.probe(p); s.legto(p,'.L',back,[0,0,1],toe=4); s.legto(p,'.R',np.array([-1.0*k,s.ank,1.5*k]),[0,0,1],toe=-4)
        if not hasattr(s,'wz'):
            q={'rootR':rot(X,26)}; hz1=.45*k; s.put_hip(q,[0,s.ank+np.sqrt(L*L-(hz1-back[2])**2),hz1]); o1=s.probe(q); s.hy_=o1['.L'][1]-.2; s.wz=o1['.L'][2]+(s.ua+s.fa)*.8
        for d,q in SIDES: s.grip(p,d,np.array([q*s.sh[0]*1.05,s.hy_,s.wz-.3]),nrm([0,1,.02]),[0,0,1]); p['elbow'+d]=np.array([q*.5,-1,-.2])
        return p
    def props(s,f): fl=s.floor; return [box([0,fl+8.2*s.k,s.wz+.22],[6.4,16.4*s.k,.4])]
class HipFlexor(M):
    """knee of the left leg on the floor, right foot in front"""
    work=('hipflexors','quads'); cam=(78,9,(0,-2.4,.2),16.0,980,720); arrow=(('hip',),(0,-200),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':30,'neck':0,'rootR':rot(X,ang(6,-5,u)),'spine':ang(6,-2,u),'clav':(-4,0)}
        K=np.array([.95*k,s.floor+.55*k,-1.3*k]); th=np.radians(ang(2,-31,u)-breathe(t)*1.5); H=K+np.array([0,np.cos(th),-np.sin(th)])*s.leg
        s.put_hip(p,[0,H[1],H[2]]); o=s.probe(p)
        H_=s.hipw(p,'.L'); s.leg2(p,'.L',nrm(K-H_),[0,-.03,-1],toe=[0,-1,0],pole=[0,0,1]); p['footR.L']=rot(X,160)
        ff=np.array([-.95*k,s.ank,K[2]+s.leg*1.05+.5]); s.legto(p,'.R',ff,[0,.6,1],toe=-4)
        r=s.f.r
        for d,q in SIDES: c=s.T(p,[q*s.hip[0]*1.25,s.hip[1]+.75*k,.1]); s.grip(p,d,c,s.Rm(p)@nrm([-q*.25,-.55,.8]),s.Rm(p)@np.array([-q,0,0])); p['elbow'+d]=nrm([q,.1,-.45])
        return p
class Butterfly(M):
    work=('adductors',); cam=(16,24,(0,-4.0,.6),13.6,1040,720); arrow=(('head',),(150,0),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'neck':ang(0,-8,u),'curl':60,'clav':(-4,6)}; p['rootR']=rot(X,ang(2,25,u)+breathe(t)*2); p['spine']=ang(0,6,u)
        hy=s.floor+1.05*k; s.put_hip(p,[0,hy,-1.0]); o=s.probe(p); fz=-1.0+2.05*k
        for d,q in SIDES:
            F=np.array([q*.42*k,s.floor+.62*k,fz]); s.legto(p,d,F,[q*1,ang(.55,-.05,smo(t/.5)),.25]); p['footR'+d]=rot(Z,q*62)@rot(Y,-q*8)
        c0=np.array([0,s.floor+.85*k,fz+.75*k])
        for d,q in SIDES: s.grip(p,d,c0+np.array([q*.3,0,0]),nrm([-q*.7,-.45,.55]),nrm([-q*.5,0,-1])); p['elbow'+d]=np.array([q*1,ang(0,-.3,u),.0])
        s.head=o['head']; return p
class HamStretch(M):
    """left leg straight, right foot against the left thigh"""
    work=('hams',); cam=(73,15,(0,-3.9,1.8),14.6,1100,720); arrow=(('head',),(20,-80),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'neck':ang(0,-12,u),'curl':20,'clav':(0,10)}; p['rootR']=rot(X,ang(-2,44,u)+breathe(t)*2); p['spine']=ang(2,14,u)
        hy=s.floor+1.05*k; s.put_hip(p,[0,hy,-2.0]); o=s.probe(p)
        L=s.full(.996); F=np.array([1.35*k,s.floor+.55*k,-2.0+L]); s.legto(p,'.L',F,[0,1,0]); p['footR.L']=rot(X,-78)
        H=s.hipw(p,'.R'); K=H+nrm([-.92,-.12,.38])*s.leg; N=K+nrm([.93,.0,.15])*s.shin; p['foot.R']=N; p['knee.R']=nrm([-1,.1,.3]); p['footR.R']=rot(Y,75)@rot(Z,30)
        A=(s.ua+s.fa)*.985
        for d,q in SIDES:
            S=o[d]; tip=np.array([F[0]+q*.5*k,F[1]+.75,F[2]-.3]); start=np.array([q*1.3*k+.5,s.floor+2.1*k,.0])
            c=mix(start,tip,u); v=c-S; L_=np.linalg.norm(v); c=S+v*min(1,A/L_)
            s.reach(p,d,c,[q*1,-.2,-.2],nrm(v),[0,-1,0])
        s.head=o['head']; return p
class TowelHam(M):
    """on the back, towel round the left foot, leg straight up"""
    work=('hams',); cam=(74,11,(0,-3.2,.2),15.4,1040,720); arrow=(('ankle.L',),(0,-70),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'neck':6,'curl':75,'rootR':rot(X,-90),'clav':(0,0)}; p['root']=np.array([0,s.floor+1.22*k,.2])
        a=np.radians(ang(80,86,u)+breathe(t)*2); bend=np.radians(ang(72,4,u))
        Hh=s.hipw(p,'.L'); td=np.array([0,np.sin(a),np.cos(a)]); sd=np.array([0,np.sin(a-bend),np.cos(a-bend)]); K=Hh+td*s.leg; F=K+sd*s.shin*.999; p['foot.L']=F
        p['knee.L']=nrm(np.array([0,-np.cos(a),np.sin(a)])*-1) if False else nrm(K-(Hh+F)/2+np.array([0,.01,-.01])); toe=np.array([0,sd[2],-sd[1]]); p['footR.L']=ori(-sd*-1,toe) if False else ori(sd,-toe)
        H=s.hipw(p,'.R'); s.legto(p,'.R',np.array([-1.0*k,s.ank+.0,H[2]+s.leg*.72+.4]),[0,1,.1],toe=-5)
        o=s.probe(p); s.sole=F+sd*.75; s.toed=nrm(toe)*-1
        for d,q in SIDES:
            S=o[d]; c=S+nrm(mix(S,s.sole,.55)-S+np.array([q*1.3,-.3,0]))*(s.ua+s.fa)*.72
            s.grip(p,d,c,nrm(s.sole-c),np.array([-q,0,0.])); p['elbow'+d]=np.array([q*1,-.4,0])
        return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; so=s.sole; n=nrm(so-f.r.info['ankle.L'])
        return [('wire',[a,so+X*.55,so-X*.55,b]),('wire',[a+X*.1,so+X*.6+n*.25,so-X*.6+n*.25,b-X*.1])]
class Walkout(M):
    work=('hams','glutes'); cam=(76,12,(0,-5.6,1.2),13.2,1140,720); arrow=(('knee.L',),(0,-110),1)
    def pose(s,t):
        k=s.k; p={'neck':14,'curl':8,'clav':(0,0)}; sy=s.floor+1.2*k; sz=-3.2
        z0=sz+(s.sh[1]-s.hip[1])+s.leg*.55; z1=sz+(s.sh[1]-s.hip[1])+s.full(.9)
        n=4; ph=min(t,.999)*n; i=int(ph); uu=smo(ph-i)
        def footz(q):
            st=[0,1,2,3,4]; first=q>0
            done=(i+(1 if first else 0))//2; z=done*2; moving=(i%2==0)==first; return done,moving
        zs={}; lift={}
        for d,q in SIDES:
            # each foot makes two of the four steps
            first=0 if q>0 else 1; done=sum(1 for j in range(i) if j%2==first); mv=(i%2==first); zs[d]=z0+(z1-z0)*(done+(uu if mv else 0))/2; lift[d]=np.sin(np.pi*uu)*.7 if mv else 0
        zm=(zs['.L']+zs['.R'])/2; v=(zm-z0)/(z1-z0); hy=ang(s.floor+3.5*k,s.floor+2.2*k,v)
        T=s.sh[1]-s.hip[1]; a=np.degrees(np.arcsin((hy-sy)/T)); p['rootR']=rot(X,-90-a); s.put_hip(p,[0,hy,sz+np.cos(np.radians(a))*T]); o=s.probe(p)
        for d,q in SIDES:
            s.legto(p,d,np.array([q*1.0*k,s.floor+.7*k+lift[d],zs[d]]),[q*.05,1,.1]); p['footR'+d]=rot(X,-30)
            S=o[d]; A=(s.ua+s.fa)*.985; y=s.floor+.35; dz=np.sqrt(max(.5,A*A-(S[1]-y)**2-.6)); s.grip(p,d,np.array([S[0]+q*.75,y,S[2]+dz]),Z,-Y); p['elbow'+d]=np.array([q*1,0,.1])
        return p
    def props(s,f): return []
class WristPrep(M):
    work=('forearms',); cam=(64,14,(0,-4.4,.6),13.2,1100,720); arrow=(('shoulder.L',),(0,-110),1)
    def pose(s,t):
        k=s.k; u=smo(t); p={}; o=fours(s,p); hz=p['hand.L'][2]; H=(s.hipw(p,'.L')+s.hipw(p,'.R'))/2; y=s.floor+.3; hands={d:p['hand'+d].copy() for d,_ in SIDES}; gr={d:p['grip'+d] for d,_ in SIDES}
        shift=ang(-1.15,.95,u)*k; s.put_hip(p,H+np.array([0,0,shift]))
        for d,q in SIDES:
            K=np.array([H[0]+q*s.hip[0],s.floor+.55*k,H[2]]); H_=s.hipw(p,d); s.leg2(p,d,nrm(K-H_),[0,-.03,-1],toe=[0,-1,0],pole=[0,0,1]); p['footR'+d]=rot(X,160); p['hand'+d]=hands[d]; p['grip'+d]=gr[d]
        p['curl']=4; return p
class BandPass(M):
    """band from over the head down behind the back, arms straight"""
    work=('delts','traps'); cam=(52,9,(0,1.3,-.4),23.2,860,720); arrow=(('palm.L',),(30,-30),1)
    def pose(s,t):
        k=s.k; p={'neck':ang(0,6,t),'curl':88,'clav':(ang(20,-4,t),ang(0,-6,t))}; s.stand(p,1.1,0,10); o=s.probe(p); b=np.radians(34); a=np.radians(ang(-8,168,t)); s.pts=[]
        for d,q in SIDES:
            S=o[d]; dr=np.array([q*np.sin(b),np.cos(b)*np.cos(a),-np.cos(b)*np.sin(a)]); W=S+dr*(s.ua+s.fa)*.99; p['hand'+d]=W; fw=nrm(np.array([0,np.sin(a),np.cos(a)])); p['elbow'+d]=np.array([q*1,0,0])+fw*-.3; p['grip'+d]=(dr,nrm(fw-dr*(fw@dr)))
        return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; return [('wire',[a,b]),('wire',[a+Y*.16,b+Y*.16])]
class ArmCircles(M):
    work=('delts',); cam=(16,8,(0,.6,0),19.8,1040,720); cyclic=True
    def pose(s,t):
        k=s.k; p={'neck':0,'curl':85,'clav':(0,0)}; s.stand(p,1.15,0,12); o=s.probe(p); ph=2*np.pi*t; s.c={}; s.R=1.05*k
        for d,q in SIDES:
            C=o[d]+np.array([q*(s.ua+s.fa)*.985,.15,0]); s.c[d]=C; c=C+np.array([0,np.sin(ph),np.cos(ph)])*s.R; s.grip(p,d,c,nrm(c-o[d]),[0,-1,0]); p['elbow'+d]=np.array([0,0,-1])
        return p
    def props(s,f):
        o=[]
        for d,q in SIDES:
            c=f.r.info['palm'+d]; o+=dumbbell(c,Z,L=.55,r=.52,w=.42); C=s.c[d]+X*q*.45
            o+=dotted([C+np.array([0,np.sin(a),np.cos(a)])*s.R*1.05 for a in np.linspace(0,2*np.pi,29)])
        return o
ALL.update({'cat-cow-stretch':CatCow,'worlds-greatest-stretch':Worlds,'leg-swings-stretch':LegSwing,'childs-pose':ChildPose,'doorway-chest-stretch':Doorway,'cross-body-shoulder-stretch':CrossBody,'standing-quad-stretch':QuadStretch,'wall-calf-stretch':CalfStretch,
 'kneeling-hip-flexor-stretch':HipFlexor,'butterfly-stretch':Butterfly,'hamstring-stretch':HamStretch,'towel-hamstring-curl':TowelHam,'lying-hamstring-walkout':Walkout,'wrist-prep':WristPrep,'yuris-shoulder-band-warmup':BandPass,'arm-circles':ArmCircles})

# ================= running and walking =================
def cs(a): a=np.radians(a); return np.cos(a),np.sin(a)
class Gait(M):
    work=('quads','calves','glutes'); cam=(78,8,(0,.1,0),21.0,860,720); cyclic=True
    A,off,f0,f1,lean,arm,a0,elbow,bounce,slope=30,8,16,90,9,33,-18,83,.5,0.
    def pose(s,t):
        k=s.k; ph0=2*np.pi*t+.45; p={'neck':-s.lean*.4,'curl':65,'clav':(-3,0),'rootR':rot(X,s.lean)}; legs={}
        for d,q in SIDES:
            ph=ph0+(0 if q>0 else np.pi); th=s.off+s.A*np.sin(ph); fl=s.f0*(1 if np.cos(ph)<0 else 1)+s.f1*max(0,np.cos(ph))**1.6; legs[d]=(ph,th,fl)
        drop=max(s.leg*cs(th)[0]+s.shin*cs(th-fl)[0] for ph,th,fl in legs.values()); hy=s.ank+drop+s.bounce*np.sin(ph0)**4*k
        tn=np.tan(np.radians(s.slope)); s.put_hip(p,[0,hy,-.3])
        for d,q in SIDES:
            ph,th,fl=legs[d]; td=[q*.01,-cs(th)[0],cs(th)[1]]; sd=[q*.01,-cs(th-fl)[0],cs(th-fl)[1]]; F=s.leg2(p,d,td,sd,pole=[0,0,1])
            pitch=34*max(0,np.cos(ph+.7))**2-14*max(0,np.sin(ph))**8
            F=F+np.array([0,F[2]*tn+max(0,pitch)/45*.55*(np.cos(ph)<.3),0]); p['foot'+d]=F; p['footR'+d]=rot(X,pitch-s.slope); p['toe'+d]=-pitch*.8 if (pitch>0 and np.cos(ph)<.2) else 0
        p['root']=p['root']+np.array([0,-.3*tn,0]); o=s.probe(p)
        for d,q in SIDES:
            ph=legs[d][0]; a=s.a0-s.arm*np.sin(ph); S=o[d]; u=np.array([q*.17,-cs(a)[0],cs(a)[1]]); b=a+s.elbow+(4 if s.elbow>50 else 8)*np.sin(-ph); f=np.array([-q*(.07 if s.elbow>50 else -.03),-cs(b)[0],cs(b)[1]]); s.arm2(p,d,S,u,f,[-q,0,0],pole=[q*.3,0,-1])
        s.t=t; return p
    def props(s,f): return dashes(s,s.t*12,x=2.2,z0=-6,z1=6,gap=4)
class OutRun(Gait): pass
class OutWalk(Gait):
    A,off,f0,f1,lean,arm,a0,elbow,bounce=22,4,5,62,3,24,0,16,0.
def mill(s,speed):
    """treadmill: belt, two uprights with the console at the front"""
    fl=s.floor; k=s.k; a=s.slope; R=rot(X,-a); O=np.array([0,fl,0.]); P=lambda v:R@(np.asarray(v,float)-O)+O; tn=np.tan(np.radians(a))
    zc=1.1 if s.elbow>50 else 0.   # room for the swinging hands
    o=[box(P([0,fl-.42,-.2+zc/2]),[4.6,.8,12.4+zc],R)]
    z=-6.4+(-s.t*speed)%3.
    while z<5.6:
        for q in(1,-1): o+=seg(P([q*1.9,fl+.03,z]),P([q*1.9,fl+.03,min(5.8,z+1.1)]))
        z+=3.
    top=fl+10.4*k+4.9*tn
    for q in(1,-1): o+=[cyl(P([q*2.55,fl-.4,5.6+zc]),[q*2.55,top,5.3+zc],.2),cyl([q*2.55,top,5.3+zc],[q*2.55,top-.25,2.9+zc],.17)]
    o+=[box([0,top+.55,5.35+zc],[5.5,1.3,.45],rot(X,-20))]
    low=fl-1.15-6.4*abs(tn) if a else fl-.9
    if a:
        base=fl-1.6; o+=[box([0,base,-.2],[4.8,.35,12.])]+[cyl([q*2.0,base,z_],P([q*2.0,fl-.6,z_]),.2) for q in(1,-1) for z_ in(-4.5,4.8)]
    return o
class Running(Gait):
    def props(s,f): return mill(s,12)
class Walking(OutWalk):
    def props(s,f): return mill(s,12)
class Incline(OutWalk):
    A,off,f0,f1,lean,slope,arm=21,11,6,68,9,11,26; cam=(80,7,(0,-.2,0),23.0,860,720)
    def props(s,f): return mill(s,12)

# ================= cardio machines =================
def tb(a,b,r=.2): return cyl(np.asarray(a,float),np.asarray(b,float),r)
def circle(c,r,n=33,a0=0.): c=np.asarray(c,float); return [('wire',[c+np.array([0,np.cos(a),np.sin(a)])*r for a in np.linspace(a0,a0+2*np.pi,n)])]
class Rowing(M):
    work=('lats','quads','biceps'); cam=(80,10,(0,-3.4,.6),16.6,1120,720); cyclic=True; lines=True
    def pose(s,t):
        k=s.k; fl=s.floor
        leg=key(t,(0,0.),(.06,0.),(.34,1.),(.66,1.),(.96,0.),(1,0.)); tor=key(t,(0,0.),(.16,0.),(.42,1.),(.56,1.),(.76,0.),(1,0.)); arm=key(t,(0,0.),(.28,0.),(.47,1.),(.5,1.),(.66,0.),(1,0.))
        zf=3.6*k; ay=fl+2.7; sy=fl+2.55; hyh=sy+.85*k; dy=hyh-ay
        hz0=zf-np.sqrt(max(.5,(s.leg*k/k)**2-(ay+s.shin-hyh)**2))-.05; hz1=zf-np.sqrt((s.full(.975))**2-dy**2); hz=ang(hz0,hz1,leg); s.hz=hz; s.seat=sy; s.zf=zf; s.ay=ay
        lean=ang(27,-19,tor); p={'rootR':rot(X,lean),'neck':-lean*.5,'curl':85,'spine':ang(8,0,tor),'clav':(0,ang(12,-14,arm))}; s.put_hip(p,[0,hyh,hz])
        for d,q in SIDES: s.legto(p,d,np.array([q*.95*k,ay,zf]),[q*.15,1,.1]); p['footR'+d]=rot(X,-42)
        o=s.probe(p); S=(o['.L']+o['.R'])/2; A=s.ua+s.fa
        reach_=np.array([0,fl+5.9*k,S[2]+np.sqrt(max(1,(A*.97)**2-(S[1]-fl-5.9*k)**2))]); ribs=s.T(p,[0,s.sh[1]-2.55*k,1.95*k]); c=mix(reach_,ribs,arm); s.c=c
        for d,q in SIDES: s.grip(p,d,c+np.array([q*1.15*k,0,0]),nrm([0,-.05,1]),[0,-1,0]); p['elbow'+d]=nrm(mix([q*.4,-1,0],[q*.45,-.2,-1],arm))
        return p
    def props(s,f):
        fl=s.floor; c=s.c; zf=s.zf; w=np.array([0,fl+4.5*s.k,zf+3.5]); rail=fl+1.7
        o=[cyl(c-X*1.7*s.k,c+X*1.7*s.k,.17),('wire',[c,w+np.array([0,.3,-1.3])]),box([0,s.seat-.3,s.hz-.2],[1.9,.45,1.7]),box([0,rail,(zf-7.6+-.5)/2],[.55,.45,zf+7.4]),box([0,(s.seat-.5+rail)/2,s.hz-.2],[.5,s.seat-.5-rail,.6])]
        o+=[box([q*1.0*s.k,s.ay-.55,zf+.75],[1.0,.3,2.6],rot(X,-42)) for q in(1,-1)]
        o+=[cyl(w-X*.45,w+X*.45,1.9,40),tb([0,rail,zf],[0,w[1]-1,w[2]],.3),tb([0,rail,-7.2],[0,fl+.2,-7.2],.25),tb([0,w[1]-1,w[2]],[0,fl+.2,w[2]+.8],.3),box([0,fl+.18,-7.2],[3.0,.36,.7]),box([0,fl+.18,w[2]+.8],[3.4,.36,.8])]
        return o+circle(w+X*.5,1.25)+circle(w+X*.5,.35)
class SwimBench(M):
    """face down on a swim bench, arms pull one after the other"""
    work=('lats','delts','triceps'); cam=(66,13,(0,-1.7,.6),18.0,1080,720); cyclic=True
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,90),'neck':-26,'curl':70,'clav':(0,0)}; y=s.floor+5.7; s.y=y; s.put_hip(p,[0,y,-2.2])
        for d,q in SIDES: s.leg2(p,d,[q*.05,-.06,-1],[q*.05,.02,-1],toe=[0,-1,-.1],pole=[0,-1,.2]); p['footR'+d]=rot(X,150)
        o=s.probe(p); A=s.ua+s.fa; s.hands={}
        for d,q in SIDES:
            u=(t+(0 if q>0 else .5))%1; pull=u<.55; w=smo(u/.55) if pull else 1-smo((u-.55)/.45); a=np.radians(168*w); S=o[d]
            rad=A*(.965-.10*np.sin(a)) if pull else A*(.965-.3*np.sin(a))
            side=(.55+.35*np.sin(a)) if pull else (.55+1.5*np.sin(a))
            v=np.array([q*side,-np.sin(a)*rad,np.cos(a)*rad]); W=S+v; p['hand'+d]=W; p['elbow'+d]=np.array([q*1,.45,0]); fd=nrm(v); p['grip'+d]=(fd,nrm(np.array([0,-np.cos(a),-np.sin(a)])-fd*(np.array([0,-np.cos(a),-np.sin(a)])@fd))); s.hands[d]=W
        return p
    def props(s,f):
        fl=s.floor; y=s.y-1.55*s.k; z0,z1=-4.2,1.6; o=[box([0,y-.25,(z0+z1)/2],[1.8,.55,z1-z0])]+[tb([0,y-.4,z],[0,fl+.2,z],.28) for z in(z0+.6,z1-.6)]+[box([0,fl+.18,z],[3.2,.36,.7]) for z in(z0+.6,z1-.6)]+[box([0,fl+.3,4.4],[.5,.4,8.])]
        top=np.array([0,s.y-.5,8.2]); o+=[tb([0,fl+.2,8.2],top+Y*.6,.3),box([0,fl+.18,8.2],[3.4,.36,.8]),cyl(top-X*1.4,top+X*1.4,.35,20)]
        for d,q in SIDES:
            c=f.r.info['palm'+d]; o+=[cyl(c-X*.5,c+X*.5,.2),('wire',[c,top+X*q*1.3])]
        return o
class Cycle(M):
    work=('quads','calves','glutes'); cam=(80,9,(0,-.6,.9),18.6,920,720); cyclic=True; lean=42; R=1.15
    def pose(s,t):
        k=s.k; fl=s.floor; C=np.array([0,fl+2.9,.8]); s.C=C; r=s.R*k
        ab=C+np.array([0,-r+.85,-.6]); H=ab+np.array([0,cs(20)[0],-cs(20)[1]])*s.full(.945); s.H=H
        p={'rootR':rot(X,s.lean),'neck':-s.lean*.6,'curl':80,'spine':4,'clav':(0,8)}; s.put_hip(p,H); s.ped={}
        for d,q in SIDES:
            a=2*np.pi*t+(0 if q>0 else np.pi); P=C+np.array([q*1.0*k,r*np.cos(a),r*np.sin(a)]); s.ped[d]=P; s.legto(p,d,P+np.array([0,.85,-.6]),[q*.03,.4,1]); p['footR'+d]=rot(X,10-12*np.sin(a))
        s.arms(p,t); s.t=t; return p
    def arms(s,p,t):
        o=s.probe(p); S=o['.L']; A=(s.ua+s.fa)*.95; d_=nrm([0,-.68,.74]); c=np.array([0,S[1],S[2]])+d_*A; s.bar=c
        for d,q in SIDES: s.grip(p,d,c+np.array([q*1.45*s.k,0,0]),nrm([0,-.15,1]),[-q,-.3,0]); p['elbow'+d]=np.array([q*.6,-.3,-1])
    def crank(s):
        C=s.C; o=[cyl(C-X*.55,C+X*.55,.45,20)]
        for d,q in SIDES: P=s.ped[d]; o+=[tb(C+X*q*.6,[q*.6,P[1],P[2]],.14),box(P+np.array([0,-.1,0]),[1.0,.25,1.1])]
        return o
    def base(s,z0,z1): fl=s.floor; return [tb([0,fl+.35,z0],[0,fl+.35,z1],.25)]+[box([0,fl+.18,z],[3.6,.36,.7]) for z in(z0,z1)]
    def saddle(s): H=s.H; C=s.C; y=H[1]-1.05*s.k; return [box([0,y,H[2]-.15],[1.2,.35,1.8]),tb([0,y-.1,H[2]],C,.22),tb(C,[0,s.floor+.35,C[2]-1.6],.25)]
    def props(s,f):
        C=s.C; b=s.bar; fl=s.floor; w=np.array([0,fl+2.7,C[2]+3.7]); o=s.crank()+s.saddle()+s.base(C[2]-4.4,w[2]+.8)
        o+=[tb(C,w,.3),tb([0,fl+2.0,w[2]-.2],[0,b[1]-.3,b[2]+.7],.25),tb([0,b[1]-.3,b[2]+.7],[0,b[1],b[2]],.18),cyl(b-X*1.9*s.k,b+X*1.9*s.k,.16),cyl(w-X*.3,w+X*.3,1.85,40),tb(w,[0,fl+.35,w[2]+.5],.2)]
        return o+circle(w+X*.35,1.3,a0=2*np.pi*s.t)+seg(w+X*.35,w+X*.35+np.array([0,np.cos(2*np.pi*s.t),np.sin(2*np.pi*s.t)])*1.3)
class AssaultBike(Cycle):
    work=('quads','delts','lats'); cam=(76,9,(0,.0,1.3),19.6,960,720); lean=14
    def arms(s,p,t):
        o=s.probe(p); S=o['.L']; A=s.ua+s.fa; s.z0=S[2]+A*.68; s.hy_=S[1]-1.6*s.k; s.h={}
        for d,q in SIDES:
            a=2*np.pi*t+(np.pi if q>0 else 0); c=np.array([q*2.05*s.k,s.hy_-.15*np.cos(a),s.z0+1.15*s.k*np.sin(a)]); s.h[d]=c; s.grip(p,d,c,nrm([0,.1,1]),[-q,0,0]); p['elbow'+d]=np.array([q*.6,-.7,-.6])
    def props(s,f):
        C=s.C; fl=s.floor; w=np.array([0,fl+4.1,C[2]+4.3]); o=s.crank()+s.saddle()+s.base(C[2]-4.4,w[2]+1.6)
        o+=[tb(C,[0,fl+2.4,w[2]-.6],.3),tb(w,[0,fl+.35,w[2]+1.3],.3),tb(w,[0,fl+.35,w[2]-1.6],.3),cyl(w-X*.5,w+X*.5,.65,24)]
        for d,q in SIDES:
            c=f.r.info['palm'+d]; pv=w+X*q*1.0; o+=[tb(c+np.array([0,.0,.55]),pv,.17),cyl(c+np.array([0,-.75,.45]),c+np.array([0,.8,.45]),.18),tb(c+Z*.45,c-Z*.1,.14),tb(pv,w,.2)]
        ph=2*np.pi*s.t/2
        o+=circle(w,2.75,41)+circle(w,2.45,41)
        for i in range(8): a=ph+i*np.pi/4; o+=seg(w+np.array([0,np.cos(a),np.sin(a)])*.7,w+np.array([0,np.cos(a),np.sin(a)])*2.45)
        return o
class Elliptical(M):
    work=('quads','glutes','calves'); cam=(76,9,(0,1.0,1.0),21.8,900,720); cyclic=True
    def pose(s,t):
        k=s.k; fl=s.floor; y0=fl+2.3; hy=y0+.82+np.sqrt(s.full(.975)**2-(1.9*k)**2); p={'rootR':rot(X,5),'neck':-2,'curl':85,'clav':(-3,0)}; s.put_hip(p,[0,hy,-.3]); s.ped={}; a=2*np.pi*t
        for d,q in SIDES:
            b=a+(0 if q>0 else np.pi); P=np.array([q*1.0*k,y0+.75*np.cos(b),-.2+1.9*k*np.sin(b)]); s.ped[d]=P; s.legto(p,d,P+np.array([0,.82,0]),[q*.04,0,1]); p['footR'+d]=rot(X,-9*np.sin(b))
        o=s.probe(p); S=o['.L']
        for d,q in SIDES:
            b=a+(0 if q>0 else np.pi); c=np.array([q*2.25*k,S[1]-1.7*k,S[2]+(s.ua+s.fa)*.66-1.15*k*np.sin(b)]); s.grip(p,d,c,nrm([0,.05,1]),[-q,0,0]); p['elbow'+d]=np.array([q*.5,-.8,-.5])
        s.t=t; return p
    def props(s,f):
        fl=s.floor; w=np.array([0,fl+2.0,-5.2]); o=[box([0,fl+.3,-.6],[1.2,.45,11.]),box([0,fl+.18,-5.6],[4.2,.36,.8]),box([0,fl+.18,4.8],[4.2,.36,.8]),cyl(w-X*.4,w+X*.4,1.7,36),tb(w,[0,fl+.3,-5.0],.3),tb([0,fl+.3,4.8],[0,fl+10.8*s.k,6.0],.3),box([0,fl+11.3*s.k,5.95],[2.2,1.3,.4],rot(X,-25))]
        for d,q in SIDES:
            P=s.ped[d]; c=f.r.info['palm'+d]; pv=np.array([q*2.25*s.k,fl+2.4,4.4]); o+=[box(P+np.array([0,-.22,.45]),[1.15,.3,3.0]),tb(P+np.array([0,-.3,-1.0]),w+np.array([q*.6,(P[1]-fl-2.3)*.6,0]),.14),tb(P+np.array([0,-.3,1.9]),pv+np.array([0,-.4,0]),.14),tb(pv,c+Y*.0+Z*.35,.17),cyl(c+np.array([0,-.55,.3]),c+np.array([0,.85,.3]),.18),tb([0,pv[1],pv[2]],pv,.16)]
        return o+circle(w+X*.45,1.1,a0=2*np.pi*s.t)
class Climber(M):
    """climber machine: the pedals and handles go up and down"""
    work=('quads','glutes','calves'); cam=(66,9,(0,1.2,.8),22.4,860,720); cyclic=True
    def pose(s,t):
        k=s.k; fl=s.floor; low=fl+1.5; hy=low+.82+s.full(.975); p={'rootR':rot(X,7),'neck':-3,'curl':85,'clav':(4,0)}; s.put_hip(p,[0,hy,-.6]); s.ped={}; a=2*np.pi*t
        for d,q in SIDES:
            u=.5-.5*np.cos(a+(0 if q>0 else np.pi)); P=np.array([q*1.0*k,low+3.1*k*u,.0+.75*u*k]); s.ped[d]=P; s.legto(p,d,P+np.array([0,.82,0]),[q*.05,.2,1]); p['footR'+d]=rot(X,8*u)
        o=s.probe(p); S=o['.L']
        for d,q in SIDES:
            u=.5-.5*np.cos(a+(np.pi if q>0 else 0)); c=np.array([q*1.7*k,S[1]-1.5*k+2.3*k*u,S[2]+(s.ua+s.fa)*.7-.4*k*u]); s.grip(p,d,c,nrm([0,.35,1]),[-q,0,0]); p['elbow'+d]=np.array([q*.6,-1,-.3])
        return p
    def props(s,f):
        fl=s.floor; top=fl+17.5*s.k; z=4.6; o=[box([0,fl+.18,1.4],[5.0,.36,7.4])]+[tb([q*.75,fl+.2,z],[q*.75,top,z-.4],.24) for q in(1,-1)]+[box([0,top,z-.4],[2.0,.5,.6])]
        for d,q in SIDES:
            P=s.ped[d]; c=f.r.info['palm'+d]; o+=[box(P+np.array([0,-.22,.45]),[1.1,.3,2.4]),tb(P+np.array([0,-.3,1.5]),[q*.75,P[1]-.3,z-.1],.16),cyl(c+np.array([0,-.75,.35]),c+np.array([0,.75,.35]),.18),tb(c+Z*.35,[q*.75,c[1],z-.2],.16)]
        return o
class StairClimber(M):
    work=('glutes','quads','calves'); cam=(78,9,(0,.6,.4),22.0,860,720); cyclic=True
    def pose(s,t):
        k=s.k; fl=s.floor; h=1.55*k; d_=2.1*k; step=np.array([0,h,d_]); s.step=step; P1=np.array([0,s.ank+2.3,-.45*d_]); s.P1=P1; P0=P1+step
        hy=P1[1]+s.full(.955)+.12*np.cos(4*np.pi*t); p={'rootR':rot(X,11),'neck':-8,'curl':55,'clav':(-4,0)}; s.put_hip(p,[0,hy,-.55])
        for d,q in SIDES:
            u=(t+(0 if q>0 else .5))%1
            if u<.5: P=P0-step*(u/.5); toe=0
            else: w=smo((u-.5)/.5); P=P1+step*w+np.array([0,1.25*np.sin(np.pi*w),-.2*np.sin(np.pi*w)]); toe=28*np.sin(np.pi*w)
            s.legto(p,d,P+np.array([q*.85*k,0,0]),[q*.05,.1,1]); p['footR'+d]=rot(X,toe)
        o=s.probe(p); s.ry=hy+1.0*k
        for d,q in SIDES: s.grip(p,d,np.array([q*2.45*k,s.ry+.15,1.1*k]),nrm([0,.1,1]),[-q*.2,-1,0]); p['elbow'+d]=np.array([q*.7,0,-1])
        s.t=t; return p
    def props(s,f):
        fl=s.floor; k=s.k; o=[]; off=(2*s.t)%1; lo=fl+.45
        for n in range(-1,5):
            c=s.P1+s.step*(n-off); top=c[1]-.82; z=c[2]+.55
            if n-off>1.9: top=lo+(top-lo)*smo((2.95-(n-off))/1.05)  # a new step rises from the floor
            if top<lo+.25: continue
            o+=[box([0,(top+lo)/2,z],[4.4,top-lo,s.step[2]])]
        for q in(1,-1):
            x=q*2.55*k; o+=[tb([x,s.ry-.35,-1.6*k],[x,s.ry+.45,3.2*k],.18),tb([x,s.ry+.45,3.2*k],[x,lo,4.3*k],.24)]
        return o+[box([0,fl+.22,0],[5.6*k,.45,10.4*k])]+[box([0,s.ry+2.4,3.9*k],[3.0,1.4,.4],rot(X,-20))]+[tb([q*1.2,s.ry+1.8,3.9*k],[q*2.55*k,s.ry+.45,3.2*k],.16) for q in(1,-1)]
ALL.update({'outdoor-run':OutRun,'outdoor-walk':OutWalk,'running':Running,'walking':Walking,'treadmill-incline-walk':Incline,'rowing':Rowing,'swimming':SwimBench,'cycling':Cycle,'assault-bike':AssaultBike,'elliptical':Elliptical,'hiking':Climber,'stair-climber':StairClimber})

# ================= preacher curls =================
class PreDb(Preacher):
    cam=(62,11,(0,-.6,1.2),17.6,860,720); hammer=False; arms=('.L','.R'); cyclic=False
    def pose(s,t):
        p=Preacher.pose(s,t); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            f,pn=p['grip'+d]
            if d not in s.arms:
                S=s.S if q>0 else s.S
                R=p['rootR']; Sh=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; u=nrm(np.array([-q*.1,-.78,.66])); E=Sh+u*s.ua*.99
                fd=nrm(np.array([-q*.95,.1,.3])); p['hand'+d]=E+fd*s.fa; p['grip'+d]=(fd,np.array([0,-1.,0])); p['curl.'+d]=10; continue
            if s.hammer: pn=nrm(np.array([-q,0,0.])-f*(-q*f[0])); p['grip'+d]=(f,pn)
            s.h[d]=nrm(np.cross(f,pn))
        return p
    def bench_(s,f): m=(f.r.info['palm.L']+f.r.info['palm.R'])/2; full=Preacher.props(s,f); return full[len(barbell(m,X,L=7.0,r=1.5)):]
    def props(s,f): return [o for d in s.h for o in dumbbell(f.r.info['palm'+d],s.h[d],L=.62,r=.62,w=.45)]+s.bench_(f)
class PreHammer(PreDb): hammer=True; cam=(50,13,(0,-.6,1.2),17.6,860,720)
class PreOne(PreDb): arms=('.R',); cam=(-58,11,(0,-.6,1.2),17.6,860,720); arrow=(('palm.R',),(34,-74),1)
class PreCable(PreDb):
    cam=(72,10,(0,-.9,2.2),18.0,960,720); arrow=(('palm.L',),(-20,-84),1)
    def pose(s,t): return Preacher.pose(s,t)
    def props(s,f):
        m=(f.r.info['palm.L']+f.r.info['palm.R'])/2; fl=s.floor; pl=np.array([0,fl+1.0,7.0])
        return [cyl(m-X*2.9,m+X*2.9,.15),cyl(m,m+nrm(pl-m)*.6,.1),('wire',[m,pl]),cyl(pl-X*.18,pl+X*.18,.55,26)]+tower(0,8.0,fl,11.)+s.bench_(f)

# ================= jumps, quick feet =================
class SealJack(M):
    work=('chest','delts'); cam=(20,23,(0,.5,.8),20.0,1000,720); cyclic=True
    def pose(s,t):
        k=s.k; u=.5-.5*np.cos(2*np.pi*t); hop=1.0*abs(np.sin(2*np.pi*t))**.8; p={'neck':0,'curl':6,'clav':(0,ang(-8,14,u))}; w=ang(.75,2.5,u)*k
        L=s.full(.985); hy=s.ank+np.sqrt(L*L-(w-s.hip[0])**2)+hop; p['rootR']=rot(X,3); s.put_hip(p,[0,hy,0])
        for d,q in SIDES: s.legto(p,d,np.array([q*w,s.ank+hop,0]),[q*.12,0,1]); p['footR'+d]=rot(Y,q*8)@rot(X,22*abs(np.sin(2*np.pi*t)))
        o=s.probe(p); A=s.ua+s.fa
        for d,q in SIDES:
            S=o[d]; full=np.degrees(np.arccos(max(-1,-(abs(S[0])-.38)/(A*.985)))); a=np.radians(ang(0,full,u)); dr=np.array([q*np.cos(a),0,np.sin(a)]); W=S+dr*A*.985; s.reach(p,d,W,[q*np.sin(a),-.6,-np.cos(a)],dr,np.array([-q*np.sin(a),0,np.cos(a)]))
        return p
    def props(s,f): return floorline(s,3.6,0,0.01)[:0]+[('wire',[[-4.6,s.floor,0],[4.6,s.floor,0]])]
class JumpingJack(M):
    work=('quads','delts','calves'); cam=(8,9,(0,1.6,0),24.0,860,720); cyclic=True
    def pose(s,t):
        k=s.k; u=.5-.5*np.cos(2*np.pi*t); hop=.9*abs(np.sin(2*np.pi*t))**.8; p={'neck':0,'curl':10,'clav':(ang(-4,22,u),0)}; w=ang(.7,2.7,u)*k
        L=s.full(.985); hy=s.ank+np.sqrt(L*L-(w-s.hip[0])**2)+hop; s.put_hip(p,[0,hy,0])
        for d,q in SIDES: s.legto(p,d,np.array([q*w,s.ank+hop,0]),[q*.15,0,1]); p['footR'+d]=rot(Y,q*10)@rot(X,22*abs(np.sin(2*np.pi*t)))
        o=s.probe(p); A=s.ua+s.fa
        for d,q in SIDES:
            S=o[d]; a=np.radians(ang(-77,70,u)); dr=np.array([q*np.cos(a),np.sin(a),.02]); s.reach(p,d,S+dr*A*.975,[q*.5,-.2,-1],dr,np.array([-q*np.sin(a),np.cos(a),0])*-1 if False else np.array([q*np.sin(a),-np.cos(a),0]))
        return p
    def props(s,f): return [('wire',[[-4.6,s.floor,0],[4.6,s.floor,0]])]
def arms_run(s,p,o,sw,amp=40,q_out=.16):
    """bent arms pumping; sw: {side: -1..1}"""
    for d,q in SIDES:
        a=-16+.7*amp*sw[d]; S=o[d]; u=np.array([q*q_out,-cs(a)[0],cs(a)[1]]); b=a+89; s.arm2(p,d,S,u,[-q*.08,-cs(b)[0],cs(b)[1]],[-q,0,0],pole=[q*.35,0,-1])
    p['curl']=65
class HighKnees(M):
    work=('quads','hipflexors','abs'); cam=(56,9,(0,.2,.6),20.6,860,720); cyclic=True
    def pose(s,t):
        k=s.k; ph=2*np.pi*t+.25; p={'rootR':rot(X,3),'neck':0,'clav':(-3,0)}; hop=.45*abs(np.cos(ph)); hy=s.ank+s.full(.988)+hop; s.put_hip(p,[0,hy,0]); sw={}
        for d,q in SIDES:
            u=max(0,q*np.sin(ph))**.7; th=ang(0,92,u); fl=ang(8,96,u); td=[q*.02,-cs(th)[0],cs(th)[1]]; sd=[q*.02,-cs(th-fl)[0],cs(th-fl)[1]]
            F=s.leg2(p,d,td,sd,pole=[0,0,1]); p['foot'+d]=F+np.array([0,.35*(1-u),0]); p['footR'+d]=rot(X,ang(24,30,u)); p['toe'+d]=-22*(1-u); sw[d]=-q*np.sin(ph)
        o=s.probe(p); arms_run(s,p,o,sw,48); return p
    def props(s,f): return [('wire',[[-1.9,s.floor,-3.],[-1.9,s.floor,4.]]),('wire',[[1.9,s.floor,-3.],[1.9,s.floor,4.]])]
class SkaterHop(M):
    work=('quads','glutes','calves'); cam=(10,11,(0,-.7,0),20.4,1080,720); cyclic=True
    def pose(s,t):
        k=s.k; u=.5-.5*np.cos(2*np.pi*t); hop=1.5*np.sin(2*np.pi*t)**2; X_=ang(-2.6,2.6,u)*k; p={'curl':30,'clav':(0,0)}
        p['rootR']=rot(X,24); p['neck']=-20; p['side']=0; hy=s.ank+s.full(.87)+hop; s.put_hip(p,[X_,hy,-.6])
        def path(q,tt):
            land=np.array([q*3.1*k,s.ank,.2]); mid_=np.array([q*.5*k,s.ank+1.7*k,-.6]); back=np.array([-q*4.0*k,s.ank+1.9*k,-3.2*k])
            return key(tt%1,(0,land),(.25,mid_),(.5,back),(.75,mid_),(1,land))
        for d,q,off in(('.R',-1,0),('.L',1,.5)):
            F=path(q,t+off); s.legto(p,d,F,[q*.15,0,1]); back=max(0,(F[1]-s.ank)/(1.9*k)); p['footR'+d]=rot(Y,q*8)@rot(X,30*min(1,back))
        o=s.probe(p); A=s.ua+s.fa
        for d,q in SIDES:
            S=o[d]; w=u if q<0 else 1-u   # the arm opposite the landing leg comes in front
            front=np.array([-q*.55,-.55,.75]); behind=np.array([q*.55,-.65,-.55]); dr=nrm(mix(behind,front,w)); W=S+dr*A*.9; s.reach(p,d,W,[q*.6,-.3,-1],dr,[-q,0,0])
        return p
    def props(s,f): return [('wire',[[-5.6,s.floor,.2],[5.6,s.floor,.2]])]
def steps(t,n,s_):
    """n steps to the left of the figure (+x) and n back, leading foot first: offsets of the left and right foot, and lifts"""
    m=4*n; ph=(t%1)*m; i=int(ph); u=smo(ph-i); off=[0.,0.]; lift=[0.,0.]
    order=[0,1]*n+[1,0]*n
    for j in range(i+1):
        f=order[j]; d=1 if j<2*n else -1; w=1 if j<i else u; off[f]+=d*s_*w
        if j==i: lift[f]=np.sin(np.pi*u)
    return off,lift
class Shuffle(M):
    work=('quads','glutes','calves'); cam=(14,11,(0,-.7,.4),19.8,1100,720); cyclic=True; n=2; st=2.7; w=1.45; low=.875; lean=28; band=False; lift=.7
    def pose(s,t):
        k=s.k; off,lift=steps(t,s.n,s.st*k); xl=-s.n*s.st*k/2+s.w*k+off[0]; xr=-s.n*s.st*k/2-s.w*k+off[1]; c=(xl+xr)/2; p={'neck':-20,'curl':30,'clav':(0,4),'rootR':rot(X,s.lean)}
        hy=s.ank+np.sqrt(s.full(s.low)**2-max(0,(xl-xr)/2-s.hip[0])**2)+.12*max(lift); s.put_hip(p,[c,hy,-1.3*k])
        for d,q,x_,l in(('.L',1,xl,lift[0]),('.R',-1,xr,lift[1])): s.legto(p,d,np.array([x_,s.ank+s.lift*k*l,0]),[q*.3,0,1]); p['footR'+d]=rot(Y,q*10)@rot(X,12*l)
        s.arms(p,t); return p
    def arms(s,p,t):
        o=s.probe(p); A=s.ua+s.fa
        for d,q in SIDES:
            S=o[d]; s.arm2(p,d,S,[q*.42,-1,.12],[-q*.05,.4,1],[-q,0,0],pole=[q*.7,0,-1])
        p['curl']=30
    def props(s,f): return [('wire',[[-6.2,s.floor,0],[6.2,s.floor,0]])]
class BandWalk(Shuffle):
    work=('glutes','abductors','quads'); n=2; st=1.7; w=1.35; low=.9; lean=20; lift=.55; cam=(10,10,(0,-.6,.3),19.6,960,720)
    def arms(s,p,t): onhips(s,p)
    def props(s,f):
        a,b=f.r.info['ankle.L'],f.r.info['ankle.R']; up=Y*.85
        return Shuffle.props(s,f)+loopband(a+up,b+up,.45)+loopband(a+up+Y*.14,b+up+Y*.14,.45)
def cyc(u,stride,lift):
    """a step on the spot: first half on the floor moving back, second half swinging forward; -> z offset, height"""
    u%=1
    if u<.5: return stride*(.5-2*u),0.
    w=smo((u-.5)/.5); return stride*(w-.5),lift*np.sin(np.pi*w)
class MonsterWalk(M):
    work=('glutes','abductors','quads'); cam=(36,13,(0,-.9,.3),19.6,900,720); cyclic=True
    def pose(s,t):
        k=s.k; p={'neck':-14,'curl':30,'rootR':rot(X,24),'clav':(-2,0)}; s.put_hip(p,[.3*np.sin(2*np.pi*t)*k,s.ank+s.full(.84),-1.2*k])
        for d,q,off in(('.L',1,0),('.R',-1,.5)):
            z,h=cyc(t+off,2.6*k,.7*k); x=q*(2.05*k+.55*k*(h/(.7*k))); s.legto(p,d,np.array([x,s.ank+h,z]),[q*.35,0,1]); p['footR'+d]=rot(Y,q*14)
        onhips(s,p); s.t=t; return p
    def props(s,f):
        a,b=f.r.info['ankle.L'],f.r.info['ankle.R']; up=Y*.45
        return dashes(s,s.t*5.2*s.k,x=4.0,z0=-4,z1=5,gap=2.6*s.k)+loopband(a+up,b+up,.45)+loopband(a+up+Y*.14,b+up+Y*.14,.45)
ALL.update({'dumbbell-preacher-curl':PreDb,'dumbbell-hammer-preacher-curl':PreHammer,'dumbbell-one-arm-preacher-curl':PreOne,'cable-preacher-curl':PreCable,'seal-jack':SealJack,'jumping-jack':JumpingJack,'high-knees':HighKnees,'skater-hop':SkaterHop,'lateral-shuffle':Shuffle,'banded-lateral-walk':BandWalk,'banded-monster-walk':MonsterWalk})

# ================= floor work =================
from g_core import SquatThrust, Sup, SitUp
class Sprawl(M,SquatThrust):
    work=('quads','abs','delts'); cam=(74,11,(0,-.8,-2.6),20.4,1120,720); arrow=None
    def pose(s,t):
        k=s.k; u=smo(t/.72); v=smo((t-.72)/.26); p=SquatThrust.pose(s,.5*u)
        if v>0:
            p['rootR']=p['rootR']@rot(X,-9*v); p['root']=p['root']+np.array([0,-1.75*v*k,.15*v]); p['spine']=-30*v; p['neck']=ang(p['neck'],-34,v)
        return p
    def props(s,f): return [('wire',[[-2.6,s.floor,-12.],[-2.6,s.floor,5.]])][:0]
class SquatReach(AirSquat):
    """down into the squat, up with the arms overhead"""
    work=('quads','glutes','delts'); cam=(52,9,(0,2.0,.6),25.6,860,720); arrow=(('palm.L',),(50,0),1); cyclic=False
    def pose(s,t):
        p={}; s.legs(p,1-t); R=p['rootR']; p['neck']=ang(-24,-14,t); p['curl']=10; p['clav']=(ang(0,22,t),0)
        for d,q in(('.L',1),('.R',-1)):
            S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; a=np.radians(ang(-2,89,smo((t-.2)/.8))); dr=nrm(np.array([q*ang(-.04,.14,t),np.sin(a),np.cos(a)])); p['hand'+d]=S+dr*(s.ua+s.fa)*.97; p['grip'+d]=(dr,nrm(np.array([-q,-.3*(1-t),0]))); p['elbow'+d]=np.array([q*1,-.6,-.4])
        return p
class SkaterSquat(ShrimpBeg): cam=(-58,11,(0,-.5,-.3),19.8,900,720); arrow=(('hip',),(230,0),0)
class Inchworm(M):
    work=('abs','delts','hams'); cam=(80,9,(0,-.4,1.6),20.6,1100,720)
    def pose(s,t):
        k=s.k; fl=s.floor; ank=np.array([0,s.ank,-3.6*k]); L=s.full(.996); T=s.sh[1]-s.hip[1]; A=(s.ua+s.fa)*.985
        u=smo(t/.24); w=min(1,max(0,(t-.24)/.68))
        hy_floor=fl+.34
        def solve(phi):
            phi=np.radians(phi); return np.array([ank[1]+L*np.cos(phi),ank[2]+L*np.sin(phi)])
        def lean_for(H,hand):
            c=np.array([hand[0],hand[1]]); d=c-H; D=np.linalg.norm(d); D=min(max(D,abs(T-A)+.01),T+A-.01); x=(T*T-A*A+D*D)/(2*D); h=np.sqrt(max(0,T*T-x*x)); e=d/np.linalg.norm(d)
            S=H+e*x+np.array([e[1],-e[0]])*h
            if S[0]<H[0]+e[0]*x: S=H+e*x-np.array([e[1],-e[0]])*h
            return np.degrees(np.arctan2(S[1]-H[1],S[0]-H[0]))
        z_near=ank[2]+3.3*k
        H1=solve(66.); z_far=H1[1]+np.sqrt(max(1,T*T-(fl+A+.5-H1[0])**2))+.15
        H0=solve(-9.); hz=z_near+(z_far-z_near)*w; phi=ang(-9,66,w**1.15); H=solve(phi)
        hs={}
        n=6; ph=min(w,.9999)*n; i=int(ph); uu=smo(ph-i)
        for d,q in SIDES:
            first=0 if q>0 else 1; done=sum(1 for j in range(i) if j%2==first)+(uu if i%2==first else 0); z=z_near+(z_far-z_near)*done/(n/2); lift=np.sin(np.pi*uu)*.55 if (i%2==first and 0<w<1) else 0; hs[d]=(z,lift)
        zm=(hs['.L'][0]+hs['.R'][0])/2
        final=lean_for(H,(hy_floor,zm))
        lean=ang(0,final,u); H=np.array([ank[1]+L,ank[2]+.1])*(1-u)+H*u if w==0 else H
        p={'rootR':rot(X,lean),'neck':ang(0,-18,w),'curl':8,'spine':ang(0,8,u)*(1-w),'clav':(0,6)}
        s.put_hip(p,[0,H[0],H[1]])
        for d,q in SIDES: s.legto(p,d,np.array([q*.9*k,s.ank+.45*w,ank[2]]),[q*.05,0,1]); p['footR'+d]=rot(X,58*w); p['toe'+d]=-52*w
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; z,lift=hs[d]; floor=np.array([q*s.sh[0]*1.05,hy_floor+lift,z]); side=S+np.array([q*.35,-A*.99,.15]); W=mix(side,floor,u); v=W-S; W=S+v*min(1,A*1.005/np.linalg.norm(v))
            s.reach(p,d,W,[q*.5,.1,-1],nrm(mix(-Y,[0,-.12,1],smo(u*1.4-.4))),nrm(mix([-q,0,0],[0,-1,0],u)))
        return p
class WallWalk(M):
    work=('delts','abs','chest'); cam=(80,8,(0,.6,.4),23.8,960,720); arrow=(('ankle.L',),(70,0),1)
    def pose(s,t):
        k=s.k; fl=s.floor; A=(s.ua+s.fa)*.985; T=s.sh[1]-s.ank; zw=-6.6*k; s.zw=zw; u=smo(t)
        phi=np.radians(ang(-np.degrees(np.arcsin((A+.3-1.1)/T)),74,u)); sy=fl+A+.4; sz=zw+.85+T*np.cos(phi); F=np.array([sy+T*np.sin(phi),zw+.85]); deg=np.degrees(phi)
        p={'rootR':rot(X,90+deg),'neck':ang(-22,-30,u),'curl':8,'clav':(ang(0,24,u),0)}
        frac=(s.hip[1]-s.ank)/T; H=np.array([0,F[0]+(sy-F[0])*frac,F[1]+(sz-F[1])*frac]); s.put_hip(p,H); o=s.probe(p); dz=o['.L'][2]-sz
        for d,q in SIDES:
            step=np.sin(u*np.pi*5+(0 if q>0 else np.pi)); lf=max(0,step)*.45*np.sin(np.pi*u)
            F_=np.array([q*.85*k,F[0]+max(0,-step)*.0,F[1]+lf]); s.legto(p,d,F_,rot(X,90+deg)@Z); p['footR'+d]=rot(X,ang(62,92,u)+deg*0); p['toe'+d]=ang(-52,-10,u)
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; step=np.sin(u*np.pi*5+(np.pi if q>0 else 0)); lf=max(0,step)*.55*np.sin(np.pi*u)
            W=np.array([q*s.sh[0]*1.08,fl+.34+lf,S[2]+.15]); v=W-S; W=S+v*min(1,A*1.01/np.linalg.norm(v)); s.reach(p,d,W,[q*.7,0,-.3],[q*.05,-.1,1],[0,-1,0])
        return p
    def props(s,f): fl=s.floor; return [box([0,fl+10.3*s.k,s.zw-.25],[6.0,20.6*s.k,.4]),box([0,fl-.12,1.0],[6.0,.2,15.2*s.k])]
def high_plank(s,width=.75):
    p=PushUp.pose(s,1)
    for d,q in SIDES: p['foot'+d]=p['foot'+d]+X*q*(width-.75)*s.k
    return p
class MountainClimber(M,PushUp):
    work=('abs','quads','delts'); cam=(70,13,(0,-4.6,.4),14.6,1120,720); cyclic=True; arrow=None
    def pose(s,t):
        k=s.k; p=high_plank(s,.85); a=np.sin(2*np.pi*t+.3)
        for d,q in SIDES:
            u=smo(max(0,q*a)**.7)
            if u<=0: continue
            F0=p['foot'+d].copy(); H=s.hipw(p,d); F1=np.array([F0[0],s.floor+1.45,H[2]+.2]); F=mix(F0,F1,u)+Y*np.sin(np.pi*u)*.45
            s.legto(p,d,F,nrm([q*.1,-.35,1])); p['footR'+d]=rot(X,62); p['toe'+d]=-52*(1-u)
        return p
    def props(s,f): return []
class PlankJack(M,PushUp):
    work=('abs','delts'); cam=(132,42,(0,-5.4,-.8),15.6,1100,720); cyclic=True; arrow=None
    def pose(s,t):
        k=s.k; u=.5-.5*np.cos(2*np.pi*t); hop=1.1*np.sin(2*np.pi*t)**2; p=high_plank(s,ang(.55,3.0,u))
        for d,q in SIDES: p['foot'+d]=p['foot'+d]+Y*hop
        return p
    def props(s,f): return []
class BearCrawl(M):
    work=('abs','delts','quads'); cam=(72,14,(0,-4.3,.2),14.6,1120,720); cyclic=True
    def pose(s,t):
        k=s.k; p={}; fours(s,p,knee=1.35); p['neck']=-28; s.put_hip(p,(s.hipw(p,'.L')+s.hipw(p,'.R'))/2+Y*.07*np.cos(4*np.pi*t)); o=s.probe(p)
        for d,q in SIDES:
            off=0 if q>0 else .5; H=s.hipw(p,d)
            z,h=cyc(t+off+.5,1.7*k,.8*k); ay=s.floor+1.2*k; kz=H[2]-.2; F=np.array([q*1.15*k,ay+h,kz-s.shin*.93+z]); s.legto(p,d,F,[0,-.5,.8]); p['footR'+d]=rot(X,62); p['toe'+d]=-52
            S=o[d]; z,h=cyc(t+off,1.7*k,.8*k); W=np.array([q*abs(S[0])*1.08,s.floor+.34+h,S[2]+.35+z]); v=W-S; W=S+v*min(1,(s.ua+s.fa)*.995/np.linalg.norm(v)); s.reach(p,d,W,[q*.3,0,-1],[0,-.05,1],[0,-1,0])
        s.t=t; return p
    def props(s,f): return dashes(s,s.t*3.4*s.k,x=3.0,z0=-7,z1=6,gap=3.4*s.k)
class CrabWalk(M):
    work=('triceps','glutes','abs'); cam=(68,15,(0,-3.7,.4),14.8,1120,720); cyclic=True
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.95; sy=s.floor+A+.35; hy=s.floor+3.7*k; T=s.sh[1]-s.hip[1]; a=np.degrees(np.arcsin(np.clip((sy-hy)/T,0,.8)))
        p={'rootR':rot(X,-90+a),'neck':a*.55+16,'curl':8,'clav':(-6,-6)}; s.put_hip(p,[0,hy+.1*np.cos(4*np.pi*t),.4]); o=s.probe(p)
        for d,q in SIDES:
            off=0 if q>0 else .5; H=s.hipw(p,d)
            z,h=cyc(t+off+.5,1.5*k,.8*k); s.legto(p,d,np.array([q*1.2*k,s.ank+h,H[2]+s.leg*.93+z]),[q*.1,1,.3]); p['footR'+d]=rot(Y,q*6)
            S=o[d]; z,h=cyc(t+off,1.5*k,.8*k); W=np.array([q*abs(S[0])*1.1,s.floor+.34+h,S[2]-.45+z]); v=W-S; W=S+v*min(1,(s.ua+s.fa)*.995/np.linalg.norm(v)); s.reach(p,d,W,[q*.25,.1,-1],nrm([q*.5,-.05,-1]),[0,-1,0])
        s.t=t; return p
    def props(s,f): return dashes(s,s.t*3.0*s.k,x=3.2,z0=-7,z1=7,gap=3.0*s.k)
class JumpRope(M):
    work=('calves','quads','delts'); cam=(24,9,(0,1.0,0),24.6,860,720); cyclic=True
    def pose(s,t):
        k=s.k; th=2*np.pi*t; hop=1.15*max(0,np.cos(th))**2; p={'neck':0,'clav':(-2,0),'curl':85}; hy=s.ank+s.full(.975 if hop else .975)+hop-.12*max(0,-np.cos(th)); s.put_hip(p,[0,hy,0])
        for d,q in SIDES:
            a=24+12*min(1,hop); s.legto(p,d,np.array([q*.6*k,s.ank+hop+np.sin(np.radians(a))*1.6,-.15*min(1,hop)]),[q*.05,0,1]); p['footR'+d]=rot(X,a); p['toe'+d]=-a if hop<.1 else 0
        o=s.probe(p); s.hands={}
        for d,q in SIDES:
            S=o[d]; E=S+nrm([q*.16,-1,-.06])*s.ua; f=nrm([q*.55,-.22,.75]); W=E+f*s.fa+np.array([0,np.cos(th)*.22,np.sin(th)*.22]); p['hand'+d]=W; p['elbow'+d]=nrm([q*.2,0,-1]); p['grip'+d]=(nrm(W-E),np.array([-q,0,0]))
        s.th=th; return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; th=s.th; y0=(a[1]+b[1])/2; down=y0-s.floor-.08; R=down+(11.8*s.k-down)*(.5-.5*np.cos(th))**.7
        d=np.array([0,-np.cos(th),np.sin(th)]); u=np.linspace(0,1,25); P=[a+(b-a)*x+X*(a[0]-b[0])/2*np.sin(2*np.pi*x)*.55+d*R*np.sin(np.pi*x)**.45 for x in u]
        o=[('wire',P)]
        for c,q in((a,1),(b,-1)): o+=[cyl(c-Z*.35,c+Z*.55,.17)]
        return o+[('wire',[[-3.2,s.floor,0],[3.2,s.floor,0]])]

# ================= abs =================
class WCrunch(Crunch):
    """a plate held on the chest"""
    cam=(64,30,(0,-5.8,.6),13.2,1040,720)
    def pose(s,t):
        p=Crunch.pose(s,t); k=s.k; q={**p}; s.f.r.pose(q); R,tr=s.r.T['s1']; c=R@np.array([0,s.sh[1]-1.35*k,1.95*k])+tr; n=R@Z; up=R@Y; s.c=c; s.n=n
        for d,g in(('.L',1),('.R',-1)): s.grip(p,d,c+R@np.array([g*1.0*k,0,0]),nrm(R@np.array([-g*1,.1,.15])),R@np.array([0,0,-1])); p['elbow'+d]=nrm(R@np.array([g*1,-.6,-.1])); p['curl']=25
        return p
    def props(s,f): return plate(s.c+s.n*.3,s.n,1.45,.5)+plate(s.c+s.n*.3,s.n,.4,.62)
class ReverseCrunch(Sup):
    work=('abs',); cam=(76,17,(0,-4.6,.6),14.6,1080,720); arrow=(('knee.L',),(0,-80),1)
    def pose(s,t):
        u=smo(t/.5); v=smo((t-.5)/.5); a=34*v; p={'spine':a*.95,'neck':6,'curl':8}; s.base(p,-a); p['root']=p['root']+Y*1.9*s.k*v
        th=ang(ang(50,92,u),140,v); kn=ang(ang(112,92,u),118,v)
        for d,q in SIDES: s.legs(p,d,th,kn)
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; y=s.floor+.34; A=(s.ua+s.fa)*.985; W=np.array([S[0]+q*.7,y,S[2]+np.sqrt(max(1,A*A-(S[1]-y)**2-.5))]); s.reach(p,d,W,[q*1,.2,0],[0,0,1],[0,-1,0])
        return p
class Bicycle(Sup):
    work=('abs','obliques'); cam=(62,27,(0,-4.7,.6),14.6,1080,720); cyclic=True
    def pose(s,t):
        a=np.sin(2*np.pi*t); p={'spine':24,'twist':34*a,'neck':8,'curl':20,'clav':(18,0)}; s.base(p,16)
        for d,q in SIDES:
            u=.5+.5*np.clip(-q*a*1.25,-1,1)   # the right elbow (a>0) meets the left knee
            s.legs(p,d,ang(27,108,u),ang(6,112,u))
        o=s.probe(p); R,th=o['hR'],o['ht']; hd=s.j['head']
        for d,q in SIDES:
            p['hand'+d]=R@(hd+np.array([q*1.0,.55,-.35]))+th; p['elbow'+d]=nrm(R@np.array([q*1,.3,.15])); p['grip'+d]=(nrm(R@np.array([-q*.75,.25,-.6])),nrm(R@np.array([-q*.5,0,.85])))
        return p
class CableCrunch(M):
    """kneeling, back to the machine, rope behind the head"""
    work=('abs','obliques'); cam=(78,9,(0,-.3,-1.2),19.6,960,720); arrow=(('head',),(90,10),1)
    def pose(s,t):
        k=s.k; fl=s.floor; K=np.array([0,fl+.6*k,0]); p={'rootR':rot(X,ang(3,38,t)),'spine':ang(-3,48,t),'neck':ang(0,14,t),'curl':85,'clav':(12,4)}; th=np.radians(8)
        s.put_hip(p,K+np.array([0,np.cos(th),-np.sin(th)])*s.leg)
        for d,q in SIDES: H=s.hipw(p,d); s.leg2(p,d,nrm([q*.02,K[1]-H[1],K[2]-H[2]]),[0,-.03,-1],toe=[0,-1,0],pole=[0,0,1]); p['footR'+d]=rot(X,160)
        o=s.probe(p); R,tr=o['hR'],o['ht']; hd=s.j['head']; s.head=o['head']; s.hands={}
        for d,q in SIDES:
            c=R@(hd+np.array([q*1.05,.45,-.25]))+tr; s.hands[d]=c; s.grip(p,d,c,nrm(R@np.array([-q*.2,.5,-.8])),R@np.array([-q,0,0])); p['elbow'+d]=nrm(o['s1R']@np.array([q*1,-.55,.6]))
        s.knot=R@(hd+np.array([0,1.15,-1.55]))+tr; return p
    def props(s,f):
        fl=s.floor; top=np.array([0,fl+17.0*s.k,-7.0]); u=nrm(top-s.knot); o=[('wire',[s.knot+u*.4,top]),ball(s.knot+u*.4,.2),cyl(top-X*.16,top+X*.16,.55,26)]+tower(0,-7.7,fl,18.*s.k)
        for d,q in SIDES: c=f.r.info['palm'+d]; o+=[tube([s.knot+u*.4,mix(s.knot,c,.5)+np.array([q*.35,.1,0]),c],.14),ball(c+nrm(c-s.knot)*.5,.24)]
        return o
class MachineCrunch(M):
    work=('abs',); cam=(68,9,(0,-.6,.2),18.2,900,720); arrow=(('head',),(-90,-10),1)
    def pose(s,t):
        k=s.k; fl=s.floor; s.sy=s.ank+s.shin*.98; p={'rootR':rot(X,ang(-8,12,t)),'spine':ang(-4,42,t),'neck':ang(0,10,t),'curl':85,'clav':(0,4)}; s.put_hip(p,[0,s.sy+.75*k,-1.2])
        for d,q in SIDES: s.legto(p,d,np.array([q*1.3*k,s.ank,-1.2+s.leg*.98+.2]),[q*.2,1,.5]); p['footR'+d]=rot(Y,q*10)
        o=s.probe(p); R=o['s1R']; tr=o['s1t']; s.R=R
        for d,q in SIDES:
            c=R@np.array([q*1.55*k,s.sh[1]-.55*k,1.85*k])+tr; s.grip(p,d,c,nrm(R@np.array([-q*.25,1,.2])),R@np.array([-q,0,0])); p['elbow'+d]=nrm(R@np.array([q*1,-.45,-.1]))
        s.pad=R@np.array([0,s.sh[1]-1.75*k,1.85*k])+tr; s.head=o['head']; return p
    def props(s,f):
        fl=s.floor; R=s.R; k=s.k; z=-1.2; pv=np.array([0,s.sy+1.9*k,z-.5]); o=[box([0,s.sy-.45,z+.1],[2.5,.55,2.6]),box([0,(s.sy-.7+fl)/2,z],[.6,s.sy-.7-fl,.6]),box([0,fl+.2,z],[3.6,.4,4.4]),box([0,s.sy+2.6*k,z-1.75*k-.2],[2.2,4.6*k,.5],rot(X,-8)),box([0,(s.sy+2.6*k+fl)/2,z-2.5*k],[.5,s.sy+2.6*k-fl,.5])]
        for d,q in SIDES:
            c=f.r.info['palm'+d]; a=np.array([q*2.5*k,c[1],c[2]]); b=np.array([q*2.5*k,pv[1],pv[2]]); o+=[cyl(c-X*q*.45,a,.17),tb(a,b,.2),cyl(b-X*.25,b+X*.25,.55,24)]
        return o+[tb([-2.5*k,pv[1],pv[2]],[2.5*k,pv[1],pv[2]],.16),tb([0,pv[1],pv[2]],[0,fl+.2,z-2.5*k],.2)]

# ================= cable rotation =================
class Rotation(M):
    """elbow at the side, only the forearm turns; phi: 0 straight ahead, + outwards"""
    work=('delts',); a0,a1=55,-70; px=8.6
    def forearm(s,p,o,t,q):
        d='.L' if q>0 else '.R'; S=o[d]; E=S+nrm([q*.05,-1,.04])*s.ua; phi=np.radians(ang(s.a0,s.a1,t)); f=np.array([q*np.sin(phi),0,np.cos(phi)]); W=E+f*s.fa*.999
        p['hand'+d]=W; p['elbow'+d]=np.array([0,0,-1.]) ; pl=E-(S+W)/2; p['elbow'+d]=nrm(pl); p['grip'+d]=(f,np.array([-q*np.cos(phi),0,np.sin(phi)])); s.d=d
    def cable(s,f,side):
        c=f.r.info['palm'+s.d]; fl=s.floor; pl=np.array([side*s.px,s.py,.9]); u=nrm(pl-c); ring=c+u*.95
        return [cyl(c-Y*.62,c+Y*.62,.16),('wire',[c-Y*.6,ring]),('wire',[c+Y*.6,ring]),('wire',[ring,pl]),cyl(pl-Z*.16,pl+Z*.16,.55,26),box([side*(s.px+.6),fl+7.5,.9],[.7,15.,.7]),box([side*(s.px+.6),fl+.2,.9],[2.0,.4,3.6])]
class InternalRot(Rotation):
    cam=(14,24,(1.0,-2.7,1.2),20.2,1040,720); arrow=(('wrist.L',),(0,-80),1); px=7.6
    def pose(s,t):
        k=s.k; p={'neck':0,'curl':85,'clav':(-3,0),'rootR':rot(X,-3)}; s.put_hip(p,[0,s.floor+1.05*k,-1.4])
        for d,q in SIDES: s.legto(p,d,np.array([q*1.25*k,s.floor+.6*k,-1.4+s.full(.99)]),[0,1,0]); p['footR'+d]=rot(X,-75)
        o=s.probe(p); s.forearm(p,o,t,1); s.py=p['hand.L'][1]-.3
        s.arm2(p,'.R',o['.R'],[-.45,-1,-.15],[-.05,-1,.15],[1,0,0],pole=[-1,0,-.5]); p['curl.R']=15; return p
    def props(s,f): x,a,b,y=3.6,-4.4,9.2,s.floor; return s.cable(f,1)+[('wire',[[-x,y,a],[x,y,a],[x,y,b],[-x,y,b],[-x,y,a]])]
class ExternalRot(Rotation):
    cam=(8,17,(-1.6,.4,.6),20.4,1040,720); arrow=(('wrist.L',),(0,-80),1); a0,a1=-68,56; px=7.8
    def pose(s,t):
        p={'neck':0,'curl':85,'clav':(-3,0)}; s.stand(p,1.15,0,12); o=s.probe(p); s.forearm(p,o,t,1); s.py=p['hand.L'][1]; s.hang_(p,o,'.R',-1,out=.14); return p
    def props(s,f): return s.cable(f,-1)
ALL.update({'sprawl':Sprawl,'squat-to-overhead-reach':SquatReach,'skater-squat':SkaterSquat,'inchworm':Inchworm,'wall-walk':WallWalk,'mountain-climber':MountainClimber,'plank-jack':PlankJack,'bear-crawl':BearCrawl,'crab-walk':CrabWalk,'jump-rope':JumpRope,
 'weighted-crunch':WCrunch,'reverse-crunch':ReverseCrunch,'bicycle-crunch':Bicycle,'cable-crunch':CableCrunch,'machine-crunch':MachineCrunch,'cable-internal-rotation':InternalRot,'cable-external-rotation':ExternalRot})
class CrossCrunch(Sup):
    """feet stay on the floor; curl up with a twist, one side and then the other"""
    work=('obliques','abs'); cam=(48,32,(0,-4.8,.8),14.6,1080,720); cyclic=True
    def pose(s,t):
        k=s.k; a=np.sin(2*np.pi*t); u=abs(a)**.7; g=np.sign(a) if abs(a)>1e-6 else 1
        p={'spine':ang(0,34,u),'twist':g*ang(0,40,u),'neck':ang(4,10,u),'curl':20,'clav':(16,4)}; s.base(p,ang(0,20,u)); s.bent(p,x=1.15,dz=.6)
        o=s.probe(p); R,th=o['hR'],o['ht']; hd=s.j['head']
        for d,q in SIDES:
            p['hand'+d]=R@(hd+np.array([q*1.0,.55,-.35]))+th; p['elbow'+d]=nrm(R@np.array([q*1,.3,.15])); p['grip'+d]=(nrm(R@np.array([-q*.75,.25,-.6])),nrm(R@np.array([-q*.5,0,.85])))
        return p
ALL.update({'cross-body-crunch':CrossCrunch})
