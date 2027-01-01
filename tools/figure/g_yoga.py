"""12 yoga poses (sun salutation, standing poses, rest). yoga_shares.json holds their yellow and blue muscles.
One drawing = one slow movement from the start position into the pose (the app plays it back again)."""
import json,os
from props import *
from kit_gc import *
import shares,arms
from rig import Rig
from g_mobility_cardio import M,smo

# ---------- muscles: merged at run time, shares.json is not touched ----------
_H=os.path.dirname(os.path.abspath(__file__))
MINE=json.load(open(os.path.join(_H,'yoga_shares.json')))
shares.D.update(MINE)
_of=shares.of
shares.of=lambda n: ([],[]) if n in MINE and not MINE[n][0]['primary'] else _of(n)
for _n in MINE: arms.OWN[_n]=dict(keep=True)          # elbows stay where the pose puts them
# ---------- breathing: p['breath'] (units) lifts the front of chest and belly, nothing else ----------
_pose=Rig.pose
def _breathing(s,p):
    V=_pose(s,p); b=p.get('breath',0)
    if not b: return V
    R=s.V; M_,ix=s.M,s.ix; w=sum(M_[:,ix[n]] for n in('root','s5','s4','s3','s2','s1')); y0=s.j['upperleg01.L'][1]; y1=s.j['upperarm01.L'][1]; u=np.clip((R[:,1]-y0-.4)/(y1-y0-.3),0,1)
    front=np.clip((R[:,2]-s.j['spine03'][2])/.9,0,1); side=np.clip(1-(np.abs(R[:,0])/1.7)**2,0,1); g=w*front*side*np.sin(np.pi*u)**.8
    return V+np.outer(g*b,[0,1.,0])
Rig.pose=_breathing

def into(t): return float(min(1,max(0,t)))        # make2 already eases t and the app holds the pose at the end: one slow even movement
def T(t,a,b): return smo((t-a)/(b-a))                  # a phase inside the movement
def bis(f,lo,hi,n=22):
    """f rises or falls with x: the x between lo and hi where f(x)=0"""
    flo=f(lo)
    for _ in range(n):
        m=(lo+hi)/2; v=f(m)
        if (v>0)==(flo>0): lo,flo=m,v
        else: hi=m
    return (lo+hi)/2

class Yoga(M):
    cyclic=False
    def up(s,h): return s.floor+h
    def A(s): return s.ua+s.fa
    def hand(s,p,d,W,fd,pn,pole):
        fd=nrm(fd); pn=np.asarray(pn,float); p['hand'+d]=np.asarray(W,float); p['grip'+d]=(fd,nrm(pn-fd*(pn@fd))); p['elbow'+d]=nrm(pole)
    def flat(s,p,d,x,z,fd=Z,pole=(0,0,-1),lift=.16):
        """the open hand flat on the floor, wrist at (x,z)"""
        s.hand(p,d,[x,s.up(lift+.32*(s.k-1)*0),z],fd,-Y,pole)
    def foot(s,p,d,x,z,yaw=0,knee=None):
        p['foot'+d]=np.array([x,s.ank,z]); p['footR'+d]=rot(Y,yaw)
        a=np.radians(yaw); p['knee'+d]=nrm(knee if knee is not None else [np.sin(a),0,np.cos(a)])
    def stand_(s,p,x=.48,yaw=6,hx=0.,hz=0.,f=.997):
        """tall, feet together"""
        s.put_hip(p,[hx,s.ank+np.sqrt((s.full(f))**2-max(0,s.hip[0]-x*s.k)**2),hz])
        for d,q in SIDES: s.foot(p,d,q*x*s.k,0,q*yaw,[q*.08,0,1])
    def side_arm(s,p,d,q,S,turn=0.):
        """arm hanging at the side, palm to the thigh"""
        dr=nrm([q*.17,-1,.04]); s.hand(p,d,S+dr*s.A()*.985,dr,[-q,0,0],[q*.25,0,-1])
    def tuck(s,p,d,x,ball_z,pitch,ball_h=.36):
        """foot on its ball, toes tucked under; returns the ankle"""
        k=s.k; off=s.j['toe2-1'+d]-s.j['foot'+d]; off=np.array([0,off[1],off[2]]); R=rot(X,pitch)
        F=np.array([x,s.up(ball_h*k),ball_z])-R@off; p['foot'+d]=F; p['footR'+d]=R; p['toe'+d]=-pitch; return F
    def keep(s,p,o): s.head=o['head']

# 1 ----------------------------------------------------------------
def pray(s,p,o,d,q,u,high=1.72):
    """one arm from the side to palms together in front of the chest"""
    k=s.k; S=o[d]; low=S+nrm([q*.17,-1,.04])*s.A()*.985
    c=np.array([q*.06,o['.L'][1]-high*k,o['head'][2]*0+(1.78 if k==1 else 1.72)*k+.08])
    mid=np.array([q*1.55*k,o['.L'][1]-2.9*k,2.35*k]); a=1-u
    W=a*a*low+2*a*u*mid+u*u*c
    fd=nrm(key(u,(0,[q*.17,-1,.04]),(.5,[-q*.25,-.05,1]),(1,[-q*.04,1,.34])))
    s.hand(p,d,W,fd,[-q,0,0],mix([q*.25,0,-1],[q*1,-.75,-.12],u))
class Prayer(Yoga):
    work=('chest',); cam=(28,6,(0,0,.4),9.,720,720); arrow=(('wrist.L',),(70,-10),1)
    def pose(s,t):
        u=into(t); p={'neck':0,'clav':(0,0),'curl':7}; s.stand_(p); o=s.probe(p)
        for d,q in SIDES: pray(s,p,o,d,q,u)
        s.keep(p,o); return p
# 2 ----------------------------------------------------------------
class RaisedArms(Yoga):
    work=('delts','traps'); cam=(23,6,(0,2,0),9.,720,720); arrow=(('wrist.L',),(55,-20),1)
    def pose(s,t):
        k=s.k; u=into(t); b=T(u,.45,1); p={'spine':-17*b,'neck':-13*b,'clav':(20*T(u,.3,1),-3*b),'curl':7,'rootR':rot(X,-2*b)}
        s.stand_(p,hz=.28*k*b); o=s.probe(p); R=s.Rm(p)
        for d,q in SIDES:
            a=np.radians(10+168*u); S=o[d]
            dr=nrm([q*np.sin(a)-q*.07*T(u,.5,1),-np.cos(a),.04*(1-u)-.33*b])
            pn=np.array([-q*abs(np.cos(a)),0,np.sin(a)])
            s.hand(p,d,S+dr*s.A()*.992,dr,pn,mix([q*.25,0,-1],[q*1,0,.15],u))
        s.keep(p,o); return p
# 3 ----------------------------------------------------------------
class ForwardFold(Yoga):
    work=('hams',); cam=(84,7,(0,-2,0),9.,860,720); arrow=(('head',),(75,-40),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'spine':35*T(u,.2,1),'neck':22*T(u,.3,1),'clav':(ang(0,8,u),ang(0,8,u)),'curl':8}
        p['rootR']=rot(X,121*u); bend=T(u,.5,1)
        hz=-1.05*k*np.sin(np.pi/2*min(1,u*1.25)); x=.62*k
        hy=s.ank+np.sqrt((s.full(.997-.012*bend))**2-hz**2-max(0,s.hip[0]-x)**2); s.put_hip(p,[0,hy,hz])
        for d,q in SIDES: s.foot(p,d,q*x,0,q*7,[q*.08,0,1])
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; hang=S+nrm([q*(.2-.1*u),-1,.03])*s.A()*.98
            down=np.array([q*1.62*k,s.up(.02+.0*k),.15*k])
            v=T(u,.55,1); W=mix(hang,down,v)
            if np.linalg.norm(W-S)>s.A()*.995: W=S+nrm(W-S)*s.A()*.995
            W[1]=max(W[1],s.up(.02))
            fd=nrm(mix([q*.15,-1,.08],[0,-.18,1],v)); s.hand(p,d,W,fd,mix([-q,0,0],[0,-1,-.1],v),mix([q*.25,0,-1],[q*.8,0,-.6],v))
        s.keep(p,o); return p
# 4 ----------------------------------------------------------------
class LowLunge(Yoga):
    """left foot (near the camera) in front between the hands, right knee on the floor"""
    work=('hipflexors','quads','glutes'); cam=(66,10,(0,-3,2),9.,1140,720); arrow=(('head',),(40,-75),1)
    def pose(s,t):
        k=s.k; u=into(t); s.f.leg='.R'; p={'curl':14,'clav':(-4*u,ang(6,-6,u)),'neck':ang(22,-34,u),'spine':ang(10,-6,u)}
        K=np.array([-.95*k,s.up(.72*k),0.])
        th=np.radians(ang(10,60 if k==1 else 56,u)); H=K+np.array([0,np.cos(th),np.sin(th)])*s.leg
        th1=np.radians(60 if k==1 else 56); H1=K+np.array([0,np.cos(th1),np.sin(th1)])*s.leg
        kn=s.ank+s.shin*.99; az=H1[2]+np.sqrt(s.leg**2-(kn-H1[1])**2)
        sh=s.sh[1]-s.hip[1]; hz=az-.7*k           # wrists beside the front heel, so the shin stays visible
        ys=ang(s.up(5.0*k),s.up((6.45 if k==1 else 6.6)*k),u)
        def f(a): p['rootR']=rot(X,a); s.put_hip(p,[0,H[1],H[2]]); return s.probe(p)['.L'][1]-ys
        f(bis(f,0,115)); o=s.probe(p)
        W={d:np.array([q*1.85*k,s.up((1.68 if k==1 else 1.6)*k),hz]) for d,q in SIDES}
        H_=s.hipw(p,'.R'); s.leg2(p,'.R',nrm(K-H_),[0,-.045,-1],toe=[0,-1,0],pole=[0,0,1]); p['footR.R']=rot(X,152)
        s.foot(p,'.L',(.7 if k==1 else 1.05)*k,az,2,[-.2,.55,1])
        for d,q in SIDES:
            S=o[d]; w=W[d].copy()
            if np.linalg.norm(w-S)>s.A()*.998: w=S+nrm(w-S)*s.A()*.998
            s.hand(p,d,w,[q*.05,-.8,.6],[0,-.6,-.8],[q*.35,0,-1])
        s.keep(p,o); return p
# 5 ----------------------------------------------------------------
class EightLimb(Yoga):
    """plank, knees down, then chest and chin between the hands"""
    work=('chest','triceps'); cam=(68,9,(0,-6,6),9.,1140,720); arrow=(('head',),(-10,-95),1)
    def pose(s,t):
        k=s.k; u=into(t); a=T(u,0,.45); b=T(u,.4,1)
        p={'curl':7,'clav':(0,ang(6,-8,b)),'spine':-34*b,'neck':ang(-14,-50,b)}
        q_={}; s.tuck(q_,'.L',.62*k,0,66); A=q_['foot.L']
        L=s.leg+s.shin; sh=s.sh[1]-s.hip[1]; ysP=s.up(np.sqrt((s.A()*.985)**2-(1.0*k)**2)+.34*k)
        ang0=np.arcsin((ysP-A[1])/(L+sh))
        ky=ang(A[1]+s.shin*np.sin(ang0),s.up(.55*k),a); kz=A[2]+np.sqrt(s.shin**2-(ky-A[1])**2)
        hy=ang(ang(A[1]+L*np.sin(ang0),s.up(3.7*k),a),s.up(3.05*k),b); hz=kz+np.sqrt(max(.1,(s.leg*.999)**2-(hy-ky)**2))
        ys=ang(ysP,s.up(1.36*k if k==1 else 1.44*k),b)
        def f(v): p['rootR']=rot(X,v); s.put_hip(p,[0,hy,hz]); return s.probe(p)['.L'][1]-ys
        f(bis(f,60,160)); o=s.probe(p); K=np.array([0,ky,kz])
        for d,q in SIDES:
            s.tuck(p,d,q*.62*k,0,66); H_=s.hipw(p,d)
            p['knee'+d]=nrm([q*.02,-1,.12])
        wz=A[2]+(L+sh)*np.cos(ang0)-1.25*k
        for d,q in SIDES: s.flat(p,d,q*1.9*k,wz,fd=[q*.02,-.03,1],pole=mix([q*.25,0,-1],[q*.08,.65,-.75],b),lift=.24*k)
        s.keep(p,o); return p
# 6 ----------------------------------------------------------------
class Cobra(Yoga):
    work=('erectors',); cam=(76,15,(0,-6,0),9.,1140,720); arrow=(('head',),(-20,-85),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':7,'clav':(ang(6,-14,u),ang(4,-12,u)),'spine':ang(0,-58,u),'neck':ang(-12,-16,u)}
        p['rootR']=rot(X,ang(90,76,u)); H=np.array([0,s.up(ang(1.62,1.6,u)*k),0.]); s.put_hip(p,H)
        for d,q in SIDES:
            H_=s.hipw(p,d); F=np.array([q*.55*k,s.up(.55*k),H_[2]-np.sqrt((s.full(.997))**2-(H_[1]-s.up(.55*k))**2)])
            s.legto(p,d,F,[0,-1,0]); p['footR'+d]=rot(X,166)
        o=s.probe(p)
        if not hasattr(s,'wz'):
            q_=dict(p); q_.update(spine=-58,rootR=rot(X,76),clav=(-14,-12)); s.put_hip(q_,[0,s.up(1.6*k),0]); s.wz=s.probe(q_)['.L'][2]+.75*k
        for d,q in SIDES: s.flat(p,d,q*1.9*k,s.wz,fd=[0,-.03,1],pole=[q*.18,.55,-1],lift=.24*k)
        s.keep(p,o); return p
# 7 ----------------------------------------------------------------
class DownDog(Yoga):
    work=('delts','hams'); cam=(83,8,(0,-4,5),9.,980,720); arrow=(('hip',),(-60,-70),1)
    def pose(s,t):
        k=s.k; u=into(t); sh=s.sh[1]-s.hip[1]; A=s.A()
        p={'curl':7,'clav':(ang(0,16,u),ang(6,-4,u)),'spine':ang(0,-6,u),'neck':ang(-22,4,u)}
        pitch=ang(62,13,u); x=.85*k
        D=.615*(s.leg+s.shin+sh+A)
        q_={}; s.tuck(q_,'.L',x,0,62); A0=q_['foot.L']
        s.tuck(p,'.L',x,0,pitch); F=p['foot.L'].copy()
        ww=np.array([s.up(.24*k),A0[2]+D])      # wrist (y,z)
        # tabletop: knees on the floor under the hips
        ky=s.up(.55*k); kz=A0[2]+np.sqrt(s.shin**2-(ky-A0[1])**2); H0=np.array([ky+s.leg,kz])
        # the inverted V: legs straight, arms and back in one line
        q_={}; s.tuck(q_,'.L',x,0,13); A1=q_['foot.L']
        r1=s.full(.998); r2=sh+A*.985+.3*k; P=np.array([A1[1],A1[2]]); v=ww-P; d_=np.linalg.norm(v); a_=(r1**2-r2**2+d_**2)/(2*d_); h=np.sqrt(max(0,r1**2-a_**2)); n=v/d_
        H1=P+n*a_+h*np.array([n[1],-n[0]]) ; H1=H1 if H1[0]>P[0]+n[0]*a_ else P+n*a_-h*np.array([n[1],-n[0]])
        H=H0*(1-u)+H1*u
        if np.hypot(H[0]-F[1],H[1]-F[2])>s.full(.998): v_=H-np.array([F[1],F[2]]); H=np.array([F[1],F[2]])+v_/np.linalg.norm(v_)*s.full(.998)
        W=np.array([0,ww[0],ww[1]])
        def f(a):
            p['rootR']=rot(X,a); s.put_hip(p,[0,H[0],H[1]]); S=s.probe(p)['.L']; return np.hypot(S[1]-W[1],S[2]-W[2])-A*.993
        lo,hi=70.,132.
        a=bis(f,lo,hi) if f(lo)*f(hi)<0 else min((lo,hi,*np.linspace(lo,hi,40)),key=lambda a:abs(f(a)))
        f(a); o=s.probe(p)
        for d,q in SIDES:
            if d=='.R': s.tuck(p,d,-x,0,pitch)
            p['knee'+d]=nrm(mix([q*.02,-1,.4],[0,.3,1],T(u,0,.5)))
            s.flat(p,d,q*1.88*k,ww[1],fd=[q*.06,-.03,1],pole=[q*.5,ang(0,.6,u),-1],lift=.24*k)
        s.keep(p,o); return p
# 8 ----------------------------------------------------------------
class Warrior2(Yoga):
    work=('quads',); cam=(8,8,(0,-1,0),9.,1040,720); arrow=(('knee.L',),(0,-100),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':7,'neck':0,'look':78*T(u,.35,1),'clav':(-3*u,-4*u)}
        F=(s.leg+s.shin)*.79; kn=s.ank+s.shin*.999
        hx1=F-s.hip[0]-s.leg*.997
        hy1=kn+.12*k; hx1=F-s.hip[0]-np.sqrt(s.leg**2-(hy1-kn)**2)
        hy0=s.ank+np.sqrt(s.full(.997)**2-(F-s.hip[0])**2)
        hx=hx1*u; hy=ang(hy0,hy1,u)
        hy=min(hy,s.ank+np.sqrt(max(1,s.full(.998)**2-(hx-s.hip[0]+F)**2)))
        s.put_hip(p,[hx,hy,0])
        s.foot(p,'.L',F,0,90,[1,.1,.05]); s.foot(p,'.R',-F,0,14,[.1,.05,1])
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; a=np.radians(ang(12,90,T(u,0,.8))); dr=nrm([q*np.sin(a),-np.cos(a),.02])
            s.hand(p,d,S+dr*s.A()*.994,dr,[-q*np.cos(a),-np.sin(a),0],mix([q*.25,0,-1],[0,-.15,-1],u))
        s.keep(p,o); return p
# 9 ----------------------------------------------------------------
class Triangle(Yoga):
    work=('obliques','hams'); cam=(6,8,(0,-1,0),9.,1000,720); arrow=(('head',),(45,-60),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':7,'neck':0,'look':-55*T(u,.5,1),'clav':(0,-3),'side':-34*u,'rootR':rot(Z,-34*u)}
        F=(s.leg+s.shin)*.63
        def ys(hx):
            s.put_hip(p,[hx,0,0]); H={d:s.hipw(p,d) for d,_ in SIDES}
            return [s.ank+np.sqrt(max(1,s.full(.997)**2-(q*F-H[d][0])**2))-H[d][1] for d,q in SIDES]
        hx=bis(lambda h: ys(h)[0]-ys(h)[1],-3.,1.5); hy=min(ys(hx)); s.put_hip(p,[hx,hy,0])
        s.foot(p,'.L',F,0,90,[1,.35,.02]); s.foot(p,'.R',-F,0,14,[.05,.05,1])
        o=s.probe(p)
        # where the front shin is, for the lower hand
        H_=s.hipw(p,'.L'); Fp=np.array([F,s.ank,0.]); v=H_-Fp; S=o['.L']; A=s.A()*.992
        lo,hi=0.,1.
        yy=bis(lambda m:np.linalg.norm(Fp+v*m+np.array([-.1*k,0,.62*k])-S)-A,0.02,.75) ; tgt=Fp+v*yy+np.array([-.1*k,0,.62*k])
        for d,q in SIDES:
            S=o[d]; out=nrm([q,0,0]); a=T(u,0,1)
            if q>0:
                dr=nrm(mix(out,nrm(tgt-S),a)); L=ang(s.A()*.992,min(s.A()*.992,np.linalg.norm(tgt-S)),a)
                s.hand(p,d,S+dr*L,nrm(mix(out,[.25,-1,.0],a)),mix([0,-1,0],[0,-.1,-1],a),[0,0,-1])
            else:
                ph=np.radians(90*a); dr=nrm([-np.cos(ph),np.sin(ph),0])
                s.hand(p,d,S+dr*s.A()*.994,dr,mix([0,-1,0],[.05,0,1],a),[0,0,-1])
        s.keep(p,o); return p
# 10 ----------------------------------------------------------------
class Tree(Yoga):
    """stands on the left leg, right sole on the inner left thigh"""
    work=('glutes',); cam=(14,7,(0,-1,0),9.,760,720); arrow=(('knee.R',),(-75,-25),1)
    def pose(s,t):
        k=s.k; u=into(t); a=T(u,0,.12); b=T(u,.08,.72); p={'neck':0,'clav':(0,0),'curl':7}
        x=.75*k; hx=(x-.22*k)*a
        hy=s.ank+np.sqrt(s.full(.997)**2-(hx+s.hip[0]-x)**2); s.put_hip(p,[hx,hy,0])
        s.foot(p,'.L',x,0,5,[.05,0,1])
        H=s.hipw(p,'.L'); Fl=np.array([x,s.ank,0]); y1=s.up(6.9 if k==1 else 5.85)
        axx=Fl[0]+(H[0]-Fl[0])*(y1-.9*k-s.ank)/(H[1]-s.ank)
        end=np.array([axx-(1.46 if k==1 else 1.24),y1,.12*k])
        start=np.array([-.75*k,s.ank,0]); mid=np.array([-2.3*k,s.up(4.3*k),.25*k])
        F=(1-b)**2*start+2*(1-b)*b*mid+b*b*end
        p['foot.R']=F; v=T(u,.1,.62); turn=rot(Y,-8*(1-v))
        p['footR.R']=ori(nrm(mix(-Y,[1,0,.05],v)),nrm(mix(Z,[.05,-1,.1],v)))@np.eye(3)
        p['knee.R']=nrm(key(u,(0,[-.15,0,1]),(.35,[-.8,0,.8]),(.75,[-1,-.1,.12])))
        o=s.probe(p)
        for d,q in SIDES:
            v=T(u,.06,.6); S=o[d]; low=S+nrm([q*.17,-1,.04])*s.A()*.985
            cx=hx; c=np.array([cx+q*.06,o['.L'][1]-1.72*k,(1.78 if k==1 else 1.72)*k+.08]); mid_=np.array([cx+q*1.55*k,o['.L'][1]-2.9*k,2.35*k])
            W=(1-v)**2*low+2*(1-v)*v*mid_+v*v*c
            s.hand(p,d,W,nrm(key(v,(0,[q*.17,-1,.04]),(.5,[-q*.25,-.05,1]),(1,[-q*.04,1,.34]))),[-q,0,0],mix([q*.25,0,-1],[q*1,-.75,-.12],v))
        s.keep(p,o); return p
# 11 ----------------------------------------------------------------
class Chair(Yoga):
    work=('quads',); cam=(72,7,(0,0,0),9.,860,720); arrow=(('wrist.L',),(-55,-25),1)
    def pose(s,t):
        k=s.k; u=into(t); p={'curl':7,'neck':-16*u,'clav':(ang(0,18,u),-4*u),'spine':-6*u,'rootR':rot(X,36*u)}
        sl=np.radians(ang(0,26,u)); th=np.radians(ang(0,52,u)); x=.48*k
        K=np.array([0,s.ank+s.shin*np.cos(sl),s.shin*np.sin(sl)]); H=K+np.array([0,np.cos(th),-np.sin(th)])*s.leg*.998
        s.put_hip(p,[0,H[1],H[2]])
        for d,q in SIDES: s.foot(p,d,q*x,0,q*4,[q*.04,0,1])
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; a=np.radians(ang(6,143,T(u,0,.95))); dr=nrm([q*(.17*(1-u)+.02),-np.cos(a),np.sin(a)])
            s.hand(p,d,S+dr*s.A()*.993,dr,[-q,0,0],mix([q*.25,0,-1],[q*1,-.2,0],u))
        s.keep(p,o); return p
# 12 ----------------------------------------------------------------
class Corpse(Yoga):
    work=('abs',); cam=(68,30,(0,-7,0),9.,1140,720); arrow=None
    def pose(s,t):
        k=s.k; p={'curl':18,'neck':6,'clav':(-3,-3),'rootR':rot(X,-90),'breath':.34*k*t}
        s.put_hip(p,[0,s.up(.93*k+2.*(1-k)),0])
        for d,q in SIDES:
            H=s.hipw(p,d); y=s.up(.62*k); x=q*1.85*k
            F=np.array([x,y,H[2]+np.sqrt(s.full(.997)**2-(H[1]-y)**2-(x-H[0])**2)]); s.legto(p,d,F,[q*.4,1,0]); p['footR'+d]=ori([q*.12,0,1],[q*.62,.75,.12])
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; y=s.up(.69*k); hor=np.sqrt(max(1,(s.A()*.985)**2-(S[1]-y)**2)); a=np.radians(19); W=np.array([S[0]+q*np.sin(a)*hor,y,S[2]+np.cos(a)*hor])
            s.hand(p,d,W,[q*.3,0,1],[-q*.15,1,0],[q*.35,-1,0])
        s.keep(p,o); return p

ALL.update({'prayer-pose':Prayer,'raised-arms-pose':RaisedArms,'standing-forward-fold':ForwardFold,'low-lunge-pose':LowLunge,'eight-limb-pose':EightLimb,'cobra-pose':Cobra,
 'downward-dog':DownDog,'warrior-two':Warrior2,'triangle-pose':Triangle,'tree-pose':Tree,'chair-pose':Chair,'corpse-pose':Corpse})
IDS=list(MINE)
