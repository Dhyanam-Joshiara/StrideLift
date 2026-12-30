from props import *
from g_quads_barbell import look_, hang, backbar, foot_on_ball, seatbench
# ---------- helpers
def rootat(s,hy,hz,x=0.): return np.array([x,hy+(s.root[1]-s.hip[1]),hz])
def kb(c,d=(0,-1,0),k=1.,ax=None):
    """kettlebell: handle held at c (handle axis ax), ball in direction d"""
    c=np.asarray(c,float); d=nrm(d); x=np.array([1.,0,0]) if ax is None else np.asarray(ax,float); x=x-d*(x@d)
    if np.linalg.norm(x)<.2: x=Z-d*(Z@d)
    x=nrm(x); k=1. if k==1 else .93; a=c+x*.55*k; b=c-x*.55*k; o=c+d*1.35*k
    return [tube([o+x*.62*k-d*.45*k,a+d*.25*k,c+x*.28*k-d*.06,c-x*.28*k-d*.06,b+d*.25*k,o-x*.62*k-d*.45*k],.13*k),ball(o,.86*k)]
def base(s,p,f=.99,lean=0,hz=0.,w=1.3,out=14,hx=0.,zl=None,R=None):
    """feet on the floor, hips at the part f of the leg length, torso leaning; hz,hx: hips back/sideways (male units)"""
    k=s.k; p['rootR']=rot(X,lean) if R is None else R; s.stand(p,w*k,0,out,zl=None if zl is None else (zl[0]*k,zl[1]*k))
    zm=0 if zl is None else (zl[0]+zl[1])/2
    L=(s.leg+s.shin)*f; h=np.sqrt(max(1,L*L-(w*k-s.hip[0])**2*(1 if f>.9 else .4)-((hz-zm)*k)**2)); p['root']=rootat(s,s.ank+h,hz*k,hx*k); return p
def T(s,p,v): return p.get('rootR',np.eye(3))@(np.asarray(v,float)-s.root)+p.get('root',s.root)
def SH(s,p,q): return T(s,p,[q*s.sh[0],s.sh[1],s.sh[2]])
def side(d): return 1 if d=='.L' else -1
def V(*a): return np.array(a,float)
def put(s,p,d,c,fd,pn,elbow):
    s.grip(p,d,c,fd,pn); p['elbow'+d]=nrm(elbow)
def free(s,p,d,out=.55,fw=.25,down=1.):
    """relaxed arm hanging beside the body"""
    q=side(d); S=SH(s,p,q); dr=nrm(V(q*out,-down,fw)); c=S+dr*(s.ua+s.fa+.75*s.k); put(s,p,d,c,dr,V(-q,0,0),V(q*.4,0,-1))
def two(s,p,c,fd,pn_in=True,gap=.34,elbow=(.6,-.2,-.8)):
    """both hands on one handle at c"""
    for d,q in(('.L',1),('.R',-1)): put(s,p,d,c+X*q*gap*s.k,fd,V(-q,0,0),V(q*elbow[0],elbow[1],elbow[2]))
def horns(s,p,c,up=(0,1,.25),gap=.6,elbow=(.6,-1,-.1),d_=None):
    """hands round the two sides of the handle"""
    for d,q in(('.L',1),('.R',-1)): put(s,p,d,c+X*q*gap*s.k,nrm(V(-q*.25,up[1],up[2])),V(-q,-.15,0),V(q*elbow[0],elbow[1],elbow[2]))
def rackpos(s,p,q): return SH(s,p,q)+V(-q*.55,-.55,1.55)*s.k
def rackput(s,p,d,c=None):
    """kettlebell in the rack: fist in front of the shoulder, elbow down by the ribs, bell on the forearm"""
    q=side(d); c=rackpos(s,p,q) if c is None else c; put(s,p,d,c,nrm(V(-q*.35,1,.1)),V(-q,0,-.25),V(q*.25,-1,.1)); return c
RACKD=lambda q:V(q*.7,-.55,.05)
def lockpos(s,p,q,out=.35): S=SH(s,p,q); return S+nrm(V(q*out/5,1,.01))*(s.ua+s.fa+.72*s.k)+V(0,.6*s.k,0)
def lockput(s,p,d,c=None,out=.35):
    q=side(d); c=lockpos(s,p,q,out) if c is None else c; put(s,p,d,c,V(0,1,0),V(-q*.4,0,1),V(q,0,.1)); return c
LOCKD=lambda q:V(q*.85,-.55,-.3)
def lm(end,B,r=1.35):
    """landmine bar from the floor point B to the hands at end, plate just behind the hands"""
    e=np.asarray(end,float); u=nrm(e-B); tip=e+u*.55; return [cyl(B,tip,.15),cyl(B-Y*.35,B+Y*.45,.65),box(B-Y*.3,[2.6,.25,2.6])]+plate(e-u*1.7,u,r,.45)
def onbar(B,L,target): return B+nrm(np.asarray(target,float)-B)*L
def mid(f): return (f.r.info['palm.L']+f.r.info['palm.R'])/2
def REG(**kw):
    for n,c in kw.items(): ALL.update({n.replace('_','-'):c})

# ========== barbell / landmine
class Snatch1(Ex):
    """one arm barbell snatch: from a squat to overhead"""
    work=('delts','traps','glutes'); cam=(24,9,(-.6,1.6,.3),26.5,1040,720); arrow=(('palm.R',),(-60,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; fr=key(t,(0,.64),(.35,.93),(.55,.97),(.78,.9),(1,.99)); lean=key(t,(0,48),(.35,16),(.55,0),(.78,2),(1,0))
        base(s,p,fr,lean,key(t,(0,-1.5),(.35,-.3),(1,0)),1.55,16); p['neck']=-lean*.45; p['clav']=(0,0)
        x=key(t,(0,-.25),(.35,-.4),(.55,-.8),(1,-2.2))*k; A=s.ua+s.fa+.75*k; S=SH(s,p,-1)
        start=V(x,S[1]-np.sqrt(max(1,(A*.99)**2-(2.0*k-S[2])**2-(S[0]-x)**2)),2.0*k)
        c=key(t,(0,start),(.35,V(x,S[1]-4.6*k,2.0*k)),(.55,V(x,S[1]-1.3*k,2.4*k)),(.78,V(x,S[1]+2.6*k,2.1*k)),(1,V(x,S[1]+A*.985,.15)))
        s.bar=c; el=nrm(key(t,(0,V(-.3,0,-1)),(.3,V(-1,.4,-.3)),(.55,V(-1,.7,-.2)),(.78,V(-1,0,.2)),(1,V(-1,0,.1))))
        fd=nrm(key(t,(0,V(0,-1,0)),(.55,V(0,-.7,.7)),(.78,V(0,.7,.5)),(1,V(0,1,0))))
        put(s,p,'.R',c,fd,nrm(key(t,(0,V(0,0,-1)),(.55,V(0,-.7,-.6)),(.78,V(0,-.3,.9)),(1,V(0,0,1)))),el)
        free(s,p,'.L',key(t,(0,.75),(.6,.6),(1,.7)),key(t,(0,.1),(1,.1))); return p
    def props(s,f): return barbell(s.bar,X,L=8.4,r=1.75)
class LandminePress(Ex):
    work=('delts','upchest','triceps'); cam=(70,9,(0,-.4,4.0),23.5,1040,720); arrow=(('palm.R',),(-10,-70),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-4}; base(s,p,.955,ang(6,13,t),.1,1.0,8,zl=(1.9,-1.9)); p['footR.R']=rot(X,22)@rot(Y,-8); p['foot.R']=p['foot.R']+V(0,.72,0); p['toe.R']=-22
        S=SH(s,p,-1); B=V(-.9*k,s.floor+.4,17.0*k); lo=S+V(.45,-.45,1.75)*k; L=np.linalg.norm(lo-B); R_=(s.ua+s.fa+.6*k); an=np.linspace(.2,1.4,240); E=S+V(.55*k,0,0)+np.stack([0*an,np.sin(an),np.cos(an)],1)*R_; hi=E[np.argmin(abs(np.linalg.norm(E-B,axis=1)-L))]; c=onbar(B,L,mix(lo,hi,t)); s.bar=c; s.B=B
        put(s,p,'.R',c,nrm(mix(V(.2,.9,.45),V(.15,.6,.8),t)),V(1,0,0),V(-.4,-1,mix(.0,-.1,t))); p['clav.R']=(ang(0,14,t),ang(-4,10,t))
        free(s,p,'.L',.5,.15); return p
    def props(s,f): return lm(s.bar-V(0,.1,0),s.B,1.2)
class LandmineSquat(Ex):
    work=('quads','glutes'); cam=(68,9,(0,-.9,2.8),20.5,940,720); arrow=(('hip',),(-200,0),0)
    def pose(s,t):
        k=s.k; p={'curl':75}; base(s,p,ang(.99,.6,t),ang(8,26,t),ang(-.1,-1.5,t),1.55,18); p['neck']=ang(0,-20,t); p['clav']=(0,8)
        c=T(s,p,[0,s.sh[1]-1.5*k,s.sh[2]+2.2*k]); B=V(0,s.floor+.4,13.0*k); s.bar=c; s.B=B
        for d,q in(('.L',1),('.R',-1)): put(s,p,d,c+V(q*.3,-.1,0)*k,nrm(V(-q*.55,.75,.35)),V(-q,0,0),V(q*.5,-1,-.1))
        return p
    def props(s,f): return lm(s.bar,s.B,1.25)
class LandmineRdl(Ex):
    work=('hams','glutes','erectors'); cam=(76,8,(0,-1.0,2.6),20.4,980,720); arrow=(('bar',),(150,0),0)
    def pose(s,t):
        k=s.k; lean=ang(3,70,t); p={'curl':85}; base(s,p,ang(.99,.95,t),lean,ang(0,-2.3,t),1.15,9); p['neck']=-lean*.4; p['clav']=(-4,ang(0,8,t))
        S=SH(s,p,1); A=s.ua+s.fa+.7*k; B=V(0,s.floor+.4,13.6*k); zt=ang(1.65,1.0,t)*k; y=S[1]-np.sqrt(max(1,(A*.985)**2-(zt-S[2])**2-(S[0]-.3)**2)); c=V(0,y,zt)
        if not hasattr(s,'BL'): s.BL=np.linalg.norm(c-B)
        c=onbar(B,s.BL,c); s.bar=c; s.B=B
        for d,q in(('.L',1),('.R',-1)): put(s,p,d,c+V(q*.34*k,0,0),nrm(c-S)*V(0,1,1),V(-q,0,0),V(q*.5,0,-1))
        return p
    def props(s,f): return lm(s.bar-V(0,.25,0),s.B,1.25)
class LandmineRot(Ex):
    work=('obliques','abs','delts'); cam=(20,13,(0,-.3,3.0),24.2,960,720); arrow=(('bar',),(0,-60),1)
    def pose(s,t):
        k=s.k; a=ang(-1,1,t); p={'curl':80,'twist':a*28,'look':a*12,'neck':4*abs(a)}; base(s,p,.94,8,-.3,1.7,14)
        p['rootR']=rot(Y,a*30)@rot(X,8); 
        for d,q in(('.L',1),('.R',-1)):
            u=max(0,a*(-q)); p['footR'+d]=rot(Y,q*14+a*40*u)@rot(X,26*u); p['foot'+d]=p['foot'+d]+V(0,.8*u,0); p['toe'+d]=-26*u; p['knee'+d]=nrm(V(q*.2+a*.5*u,0,1))
        B=V(0,s.floor+.4,12.5*k); S=(SH(s,p,1)+SH(s,p,-1))/2; top=V(0,S[1]+1.6*k,3.9*k); L=np.linalg.norm(top-B)
        hip=V(a*4.3*k,s.floor+9.0*k,3.0*k); c=mix(hip,top,np.cos(a*np.pi/2)**1.0)+V(a*.6*np.sin(np.pi*abs(a))*k,0,0); c=onbar(B,L,c); s.bar=c; s.B=B
        for d,q in(('.L',1),('.R',-1)): put(s,p,d,c+nrm(c-B)*(.28*q-.1)*k,nrm(V(-q*.6,.5,.6)),V(-q,0,0),rot(Y,a*52)@V(q*.75,-.9,-.05))
        return p
    def props(s,f): return lm(s.bar,s.B,1.25)
class PushPress(Ex):
    work=('delts','quads','triceps'); cam=(52,8,(0,2.1,.4),25.0,960,720); arrow=(('bar',),(-250,0),1)
    def pose(s,t):
        k=s.k; p={'curl':80}; fr=key(t,(0,.99),(.33,.87),(.6,.99),(1,.99)); base(s,p,fr,key(t,(0,0),(.33,3),(.6,-4),(1,-1)),0,1.15,12); p['neck']=key(t,(0,-4),(.6,-12),(1,2)); p['clav']=(key(t,(0,4),(.6,8),(1,20)),key(t,(0,8),(.6,0)))
        S=(SH(s,p,1)+SH(s,p,-1))/2; A=s.ua+s.fa; rk=S+V(0,.45,1.45)*k; c=key(t,(0,rk),(.33,rk),(.6,S+V(0,1.9*k,2.0*k)),(.8,S+V(0,4.2*k,1.3*k)),(1,S+V(0,A*.97+.9*k,.05))); s.bar=c
        for d,q in(('.L',1),('.R',-1)):
            put(s,p,d,c+X*q*2.35*k,nrm(key(t,(0,V(0,.35,-1)),(.33,V(0,.35,-1)),(.7,V(0,1,-.2)),(1,V(0,1,0)))),nrm(key(t,(0,V(0,1,.3)),(.33,V(0,1,.3)),(.7,V(0,.1,1)),(1,V(0,0,1)))),key(t,(0,V(q*.35,-.8,.75)),(.33,V(q*.35,-.8,.75)),(.7,V(q*.8,-1,.3)),(1,V(q*1,-.4,.1))))
        return p
    def props(s,f): return barbell(s.bar,X,L=8.4,r=1.75)
REG(barbell_one_arm_snatch=Snatch1,landmine_press=LandminePress,push_press=PushPress,landmine_squat=LandmineSquat,landmine_romanian_deadlift=LandmineRdl,landmine_rotation=LandmineRot)

# ========== kettlebell: hinges and swings
class KbRdl(Ex):
    work=('hams','glutes','erectors'); cam=(64,9,(0,-.3,.5),20.2,900,720); arrow=(('bar',),(150,0),0)
    def pose(s,t):
        k=s.k; lean=ang(3,70,t); p={'curl':85}; base(s,p,ang(.99,.95,t),lean,ang(0,-2.3,t),1.1,9); p['neck']=-lean*.4; p['clav']=(-4,ang(0,6,t))
        S=SH(s,p,1); A=s.ua+s.fa+.7*k; zt=ang(1.55,.9,t)*k; c=V(0,S[1]-np.sqrt(max(1,(A*.985)**2-(zt-S[2])**2-(S[0]-.3)**2)),zt); s.bar=c
        two(s,p,c,nrm((c-S)*V(0,1,1)),elbow=(.5,0,-1)); return p
    def props(s,f): return kb(s.bar,k=s.k)
class Sumo(Ex):
    work=('glutes','hams','quads'); cam=(28,11,(0,-.6,.4),20.0,860,720); arrow=(('hip',),(230,0),0)
    def pose(s,t):
        k=s.k; p={'curl':85}; lean=ang(3,50,t); base(s,p,ang(.985,.5,t),lean,ang(0,-1.4,t),2.6,38); p['neck']=-lean*.45; p['clav']=(-4,0)
        for d,q in(('.L',1),('.R',-1)): p['knee'+d]=nrm(V(q*.62,0,1))
        S=SH(s,p,1); A=s.ua+s.fa+.7*k; zt=1.0*k; yfl=s.floor+2.15*k; y=S[1]-np.sqrt(max(1,(A*.985)**2-(zt-S[2])**2-(S[0]-.3)**2)); c=V(0,ang(y,max(y,yfl) if y<yfl else y,t),zt); s.bar=c
        two(s,p,c,nrm((c-S)*V(0,1,1)),elbow=(.5,0,-1)); return p
    def props(s,f): return kb(s.bar,k=s.k)
class Swing(Ex):
    work=('glutes','hams','erectors'); cam=(72,8,(0,-.2,1.2),20.6,960,720); arrow=(('bar',),(40,-20),1)
    def swingpose(s,t,p,n):
        """t 0 bell hiked back, 1 bell at chest height; n: hands"""
        k=s.k; lean=key(t,(0,58),(.35,30),(.65,0),(1,-3)); base(s,p,key(t,(0,.9),(.35,.95),(.65,.99),(1,.99)),lean,key(t,(0,-2.2),(.35,-1.2),(.65,0),(1,.0)),2.0,20); p['neck']=-lean*.5
        S=(SH(s,p,1)+SH(s,p,-1))/2; a=np.radians(key(t,(0,-36),(.35,6),(.65,42),(1,90))); dr=V(0,-np.cos(a),np.sin(a)); A=s.ua+s.fa+.6*k
        return S,dr,A
    def pose(s,t):
        k=s.k; p={'curl':85}; S,dr,A=s.swingpose(t,p,2); c=V(0,S[1],S[2])+dr*A*.95; s.bar=c; s.dr=dr; p['clav']=(-2,ang(14,4,t))
        two(s,p,c,dr,gap=.3,elbow=(1,0,-.3)); return p
    def props(s,f): return kb(s.bar,s.dr,k=s.k)
class Snatch(Swing):
    work=('glutes','hams','delts'); cam=(62,8,(0,1.0,.8),23.0,900,720); arrow=(('palm.R',),(-60,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; u=key(t,(0,0),(.35,.45),(.6,.75),(1,1)); lean=key(t,(0,58),(.35,8),(.6,-3),(1,0))
        base(s,p,key(t,(0,.9),(.35,.985),(1,.99)),lean,key(t,(0,-2.2),(.35,-.2),(1,0)),1.75,18); p['neck']=-lean*.5
        S=SH(s,p,-1); A=s.ua+s.fa+.65*k; x=-.35*k
        a=np.radians(-36); c0=V(x,S[1],S[2])+V(0,-np.cos(a),np.sin(a))*A*.93
        c=key(t,(0,c0),(.35,V(-.9*k,S[1]-4.5*k,2.0*k)),(.6,V(-1.5*k,S[1]-.4*k,2.3*k)),(.8,V(-2.0*k,S[1]+3.0*k,1.2*k)),(1,lockpos(s,p,-1))); s.bar=c
        s.dr=nrm(key(t,(0,V(0,-np.cos(a),np.sin(a))),(.35,V(0,-1,.25)),(.6,V(0,-1,.3)),(.8,V(-.8,.1,.4)),(1,LOCKD(-1))))
        put(s,p,'.R',c,nrm(key(t,(0,V(0,-.8,-.6)),(.35,V(0,-1,.2)),(.6,V(0,-.6,.6)),(.8,V(0,.8,.4)),(1,V(0,1,0)))),nrm(key(t,(0,V(1,0,0)),(.6,V(.5,-.4,-.6)),(.8,V(.7,0,.5)),(1,V(.4,0,1)))),key(t,(0,V(-1,0,-.3)),(.35,V(-.8,.3,-.4)),(.6,V(-1,.5,-.3)),(1,V(-1,0,.1))))
        free(s,p,'.L',key(t,(0,.7),(1,.6)),key(t,(0,-.1),(.6,.3),(1,.15))); return p
class CleanPress(Ex):
    work=('delts','triceps','glutes'); cam=(34,9,(0,.9,.5),23.4,860,720); arrow=(('palm.R',),(-70,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; lean=key(t,(0,52),(.3,8),(.5,0),(1,0)); base(s,p,key(t,(0,.82),(.3,.98),(.5,.99),(1,.99)),lean,key(t,(0,-2.0),(.3,-.2),(1,0)),1.6,18); p['neck']=-lean*.5
        S=SH(s,p,-1); A=s.ua+s.fa+.7*k; x=-.3*k; zt=1.25*k; c0=V(x,max(s.floor+2.2*k,S[1]-np.sqrt(max(1,(A*.98)**2-(zt-S[2])**2-(S[0]-x)**2))),zt)
        rk=rackpos(s,p,-1); c=key(t,(0,c0),(.3,V(-1.0*k,S[1]-3.6*k,1.9*k)),(.5,rk),(.66,rk),(1,lockpos(s,p,-1))); s.bar=c
        s.dr=nrm(key(t,(0,V(0,-1,0)),(.3,V(0,-1,.1)),(.5,RACKD(-1)),(.66,RACKD(-1)),(1,LOCKD(-1))))
        put(s,p,'.R',c,nrm(key(t,(0,V(0,-1,0)),(.3,V(.2,-.5,.6)),(.5,V(.35,1,.1)),(.66,V(.35,1,.1)),(1,V(0,1,0)))),nrm(key(t,(0,V(0,0,-1)),(.3,V(1,0,-.3)),(.5,V(1,0,-.25)),(.66,V(1,0,-.25)),(1,V(.4,0,1)))),key(t,(0,V(-1,0,-.4)),(.3,V(-1,.5,-.4)),(.5,V(-.25,-1,.1)),(.66,V(-.25,-1,.1)),(1,V(-1,0,.1))))
        free(s,p,'.L',key(t,(0,.75),(.5,.5),(1,.55)),.1); return p
    def props(s,f): return kb(s.bar,s.dr,k=s.k)
class SideMil(Ex):
    """one arm press from the rack"""
    work=('delts','triceps'); cam=(24,8,(-.4,1.6,.3),23.4,820,720); arrow=(('palm.R',),(-76,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-4}; base(s,p,.99,0,0,1.25,12); p['clav.R']=(ang(0,16,t),0); p['clav.L']=(0,0)
        c=mix(rackpos(s,p,-1),lockpos(s,p,-1,.9),t)+V(-.8*np.sin(np.pi*t)*k,0,0); s.bar=c; s.dr=nrm(mix(RACKD(-1),LOCKD(-1),t))
        put(s,p,'.R',c,nrm(mix(V(.35,1,.1),V(0,1,0),t)),nrm(mix(V(1,0,-.25),V(.4,0,1),t)),mix(V(-.25,-1,.1),V(-1,0,.1),t))
        free(s,p,'.L',.55,.1); return p
    def props(s,f): return kb(s.bar,s.dr,k=s.k)
class Press2(Ex):
    work=('delts','triceps','traps'); cam=(22,8,(0,2.0,.3),23.6,840,720); arrow=(('palm.L','palm.R'),(0,-70),1); seated=False; arnold=False
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-4}
        if s.seated:
            s.sy=s.ank+s.shin*.98; p['rootR']=rot(X,0); p['root']=np.array([0,s.sy+.4*k,-1.0])
            for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.8*k,s.ank,s.leg-.7]); p['footR'+d]=rot(Y,q*12); p['knee'+d]=np.array([q*.3,1,.6])
        else: base(s,p,.99,0,0,1.6,13)
        p['clav']=(ang(0,16,t),0); s.h={}; s.d={}
        for d,q in(('.L',1),('.R',-1)):
            if s.arnold:
                c0=SH(s,p,q)+V(-q*.6,-.15,1.75)*k; c=mix(c0,lockpos(s,p,q),t)+V(q*1.6*np.sin(np.pi*t)*k,0,0)
                a=np.pi*min(1,t*1.25); a=key(t,(0,0),(.75,np.pi),(1,np.pi)); pn=V(-q*np.sin(a),0,-np.cos(a))
                put(s,p,d,c,V(0,1,0),pn,key(t,(0,V(q*.15,-1,.45)),(.5,V(q*1,-.6,.2)),(1,V(q*1,0,.1))))
                s.d[d]=nrm(key(t,(0,V(q*.75,-.65,.25)),(.5,V(q*.8,-.5,0)),(1,LOCKD(q))))
            else:
                c0=SH(s,p,q)+V(q*.2,-.35,1.05)*k; c=mix(c0,lockpos(s,p,q),t)+V(q*.75*np.sin(np.pi*t)*k,0,0)
                put(s,p,d,c,nrm(mix(V(-q*.3,1,.05),V(0,1,0),t)),nrm(mix(V(-q,0,-.2),V(-q*.4,0,1),t)),mix(V(q*.6,-1,.1),V(q,0,.1),t))
                s.d[d]=nrm(mix(RACKD(q),LOCKD(q),t))
            s.h[d]=c
        return p
    def props(s,f):
        o=kb(s.h['.L'],s.d['.L'],k=s.k)+kb(s.h['.R'],s.d['.R'],k=s.k)
        if s.seated: o+=seatbench(s,s.sy-.62*s.k,-1.0,3.6,3.2)
        return o
class SeatPress(Press2): seated=True; cam=(30,9,(0,1.0,.4),21.4,840,720)
class Arnold(Press2): arnold=True
class KbShrug(Ex):
    work=('traps',); cam=(-154,9,(0,.2,0),19.6,760,720); arrow=(('shoulder.R',),(104,-30),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':ang(2,8,t)}; base(s,p,.99,0,0,1.15,12); p['clav']=(ang(-9,33,t),0); s.h={}
        for d,q in(('.L',1),('.R',-1)): c=V(q*2.75*k,s.sh[1]-(s.ua+s.fa)*.95-.75*k+ang(-.15,1.05,t)*k,.25); s.h[d]=c; put(s,p,d,c,-Y,V(-q,0,0),V(q*.2,0,-1))
        return p
    def props(s,f): return kb(s.h['.L'],k=s.k,ax=Z)+kb(s.h['.R'],k=s.k,ax=Z)
REG(kettlebell_romanian_deadlift=KbRdl,kettlebell_sumo_deadlift=Sumo,kettlebell_swing=Swing,kettlebell_snatch=Snatch,kettlebell_clean_and_press=CleanPress,kettlebell_one_arm_military_press=SideMil,kettlebell_two_arm_military_press=Press2,kettlebell_seated_military_press=SeatPress,kettlebell_arnold_press=Arnold,kettlebell_shrug=KbShrug)

# ========== kettlebell: squats, lunges, row
class KbGoblet(Ex):
    work=('quads','glutes'); cam=(36,9,(0,-.5,.4),20.0,860,720); arrow=(('hip',),(170,0),0)
    def pose(s,t):
        k=s.k; p={'curl':60}; lean=ang(1,24,t); base(s,p,ang(.99,.52,t),lean,ang(0,-1.3,t),1.65,25); p['neck']=-lean*.5; p['clav']=(0,8)
        c=T(s,p,[0,s.sh[1]-1.0*k,s.sh[2]+2.05*k]); s.bar=c; horns(s,p,c+V(0,-.15,0)*k); return p
    def props(s,f): return kb(s.bar,k=s.k)
class KbFront(Ex):
    work=('quads','glutes'); cam=(42,9,(0,-.5,.5),20.0,860,720); arrow=(('hip',),(170,0),0)
    def pose(s,t):
        k=s.k; p={'curl':60}; lean=ang(1,22,t); base(s,p,ang(.99,.54,t),lean,ang(0,-1.35,t),1.6,23); p['neck']=-lean*.55; p['clav']=(0,6)
        s.bar=rackput(s,p,'.R'); S=SH(s,p,1); dr=nrm(mix(V(.45,-1,.15),V(.55,-.05,.85),t)); c=S+dr*(s.ua+s.fa+.7*k)*.97; put(s,p,'.L',c,dr,mix(V(-1,0,0),V(0,-1,0),t),V(.6,-1,0)); return p
    def props(s,f): return kb(s.bar,RACKD(-1),k=s.k)
class KbLunge(Ex):
    """goblet reverse lunge: the right foot steps back"""
    work=('quads','glutes'); cam=(64,9,(0,-.4,-.4),19.8,900,720); arrow=(('hip',),(-150,10),0)
    def pose(s,t):
        k=s.k; p={'curl':60,'rootR':rot(X,key(t,(0,2),(1,7))),'neck':-4}; f=V(.8*k,s.ank,.9*k); z=key(t,(0,.9),(.5,-3.4),(1,-4.5))*k; y=s.ank+key(t,(0,0),(.25,.9),(.5,.75),(1,.6))*k
        p['foot.L']=f; p['foot.R']=V(-.8*k,y,z); p['footR.L']=rot(Y,4); heel=key(t,(0,0),(.25,30),(1,38)); p['footR.R']=rot(X,heel); p['toe.R']=-heel*key(t,(0,0),(.25,0),(.5,1),(1,1)); p['knee.L']=V(.05,0,1); p['knee.R']=nrm(V(-.05,-.35,1))
        L=(s.leg+s.shin); hz=key(t,(0,.8),(.5,-.6),(1,-1.55))*k; hy=key(t,(0,s.ank+np.sqrt((L*.99)**2-.1)),(.5,s.ank+L*.9),(1,s.ank+s.shin*.95+.5*k)); p['root']=rootat(s,hy,hz); p['clav']=(0,8)
        c=T(s,p,[0,s.sh[1]-1.0*k,s.sh[2]+2.05*k]); s.bar=c; horns(s,p,c+V(0,-.15,0)*k); return p
    def props(s,f): return kb(s.bar,k=s.k)
class KbRow(DbRow):
    work=('lats',); cam=(-112,12,(0,-2.0,.8),17.2,900,720); arrow=(('palm.R',),(92,0),1)
    def props(s,f): fl=s.floor; y=s.y; return kb(s.c,k=s.k,ax=Z)+[box([.9,y-.1,.6],[2.1,.55,10.6])]+[box([.9,(y-.4+fl)/2,z],[.5,y-.4-fl,.5]) for z in(-3.6,4.8)]+[box([.9,fl+.2,z],[3.0,.4,.6]) for z in(-3.6,4.8)]
class OneLegRdl(Ex):
    """stand on the left leg, bell in the right hand"""
    work=('hams','glutes','erectors'); cam=(-72,9,(0,-.6,-.6),19.8,960,720); arrow=(('bar',),(-130,0),0)
    def pose(s,t):
        k=s.k; lean=ang(3,82,t); p={'curl':85,'rootR':rot(X,lean),'neck':-lean*.4}
        p['foot.L']=V(.45*k,s.ank,0); p['footR.L']=rot(Y,4); p['knee.L']=V(.05,0,1); L=s.leg+s.shin; hz=ang(0,-1.5,t)*k; p['root']=rootat(s,s.ank+np.sqrt((L*ang(.99,.955,t))**2-hz**2),hz)
        a=np.radians(ang(14,86,t)); H=T(s,p,[-s.hip[0],s.hip[1],s.hip[2]]); N=H+V(-.1,-np.cos(a),-np.sin(a))*L*.985
        p['foot.R']=N; p['footR.R']=rot(X,ang(20,84,t)); p['knee.R']=V(0,-np.sin(a),np.cos(a)); p['toe.R']=0
        S=SH(s,p,-1); A=s.ua+s.fa+.7*k; dz=ang(.9,.0,t)*k; c=S+V(.35*k,-np.sqrt((A*.985)**2-dz**2),dz); s.bar=c; put(s,p,'.R',c,nrm(c-S),V(1,0,0),V(-.4,0,-1))
        free(s,p,'.L',ang(.5,.75,t),ang(.1,.0,t)); return p
    def props(s,f): return kb(s.bar,k=s.k,ax=Z)
class PassThrough(Ex):
    """lunge forward, the bell goes under the front thigh into the other hand; left leg, then right"""
    work=('glutes','quads','abs'); cyclic=True; arrow=None; cam=(66,12,(0,-.6,.9),20.4,920,720); ts=(0,.14,.25,.36,.5)
    def pose(s,t):
        k=s.k; half=t<.5; u=(t*2)%1; f=1 if half else -1; d1='.L' if half else '.R'; d0='.R' if half else '.L'
        st=key(u,(0,0),(.3,1),(.72,1),(1,0)); lift=key(u,(0,0),(.15,1),(.3,0),(.72,0),(.86,1),(1,0))
        lean=2+16*st; p={'curl':70,'rootR':rot(X,lean),'neck':-lean*.4}
        p['foot'+d1]=V(f*.95*k,s.ank+lift*1.0*k,4.6*st*k); p['foot'+d0]=V(-f*.95*k,s.ank+np.sin(np.radians(36*st))*2.0,-.6*st*k)
        p['footR'+d1]=rot(Y,f*6); p['footR'+d0]=rot(Y,-f*6)@rot(X,36*st); p['toe'+d0]=-36*st; p['knee'+d1]=nrm(V(f*.15,0,1)); p['knee'+d0]=nrm(V(-f*.1,-.4*st,1))
        L=s.leg+s.shin; p['root']=rootat(s,ang(s.ank+L*.99-.05,s.ank+s.shin*.92+.35*k,st),2.1*st*k); p['clav']=(0,6)
        c0=V(0,p['root'][1]+2.9*k,p['root'][2]+2.6*k)
        # under the thigh: the knee of the front leg is at about hip height minus the thigh
        yu=s.ank+s.shin*.55; zu=2.6*k
        v=key(u,(0,0),(.28,0),(.44,.5),(.56,.5),(.72,1),(1,1))  # 0 start hand, .5 under, 1 other hand
        under=V(0,yu+.2*k,zu+.2)
        w0=key(u,(0,0),(.26,0),(.46,1),(.56,1),(.7,0),(1,0))
        c=key(u,(0,c0),(.26,c0),(.4,V(-f*1.7*k,yu+1.4*k,zu+.4)),(.5,under),(.6,V(f*2.1*k,yu+1.0*k,zu+.4)),(.76,c0),(1,c0)); s.bar=c
        giver=d0; taker=d1
        for d,q in(('.L',1),('.R',-1)):
            g=(d==giver); has=(g and u<.5) or ((not g) and u>=.5)
            two_=(u<.2) or (u>.86)
            if two_: put(s,p,d,c+V(q*.34*k,0,0),V(-q*.5,.2,.85),V(-q,0,0),V(q*.7,-1,-.2))
            elif has: 
                S=SH(s,p,q); put(s,p,d,c+V(q*.15,0,0),nrm(c-S),V(-q,0,0),V(q*.8,-.4,-.4))
            else:
                S=SH(s,p,q); far=V(q*2.5*k,yu+1.5*k,zu-.4*k); w=key(u,(0,0),(.2,0),(.34,1),(.66,1),(.86,0),(1,0)) ; side_=mix(c+V(q*.34*k,0,0),far,w)
                if not g and u<.5: side_=mix(far,c+V(q*.3*k,0,0),key(u,(0,0),(.38,0),(.5,1),(1,1))); side_=mix(c0+V(q*.34*k,0,0),side_,key(u,(0,0),(.2,0),(.36,1),(1,1)))
                if g and u>=.5: side_=mix(c+V(q*.3*k,0,0),far,key(u,(0,0),(.5,0),(.62,1),(1,1))); side_=mix(side_,c+V(q*.34*k,0,0),key(u,(0,0),(.72,0),(.86,1),(1,1)))
                put(s,p,d,side_,nrm(side_-S),V(-q,0,0),V(q*.8,-.4,-.4))
        return p
    def props(s,f): return kb(s.bar,k=s.k,ax=Z)
REG(kettlebell_goblet_squat=KbGoblet,kettlebell_front_squat=KbFront,kettlebell_reverse_lunge=KbLunge,kettlebell_single_arm_row=KbRow,kettlebell_single_leg_deadlift=OneLegRdl,kettlebell_lunge_pass_through=PassThrough)

# ========== kettlebell: arms and trunk
class KbTriExt(Ex):
    work=('triceps',); cam=(70,9,(0,2.0,0),22.6,800,720); arrow=(('palm.L',),(70,-10),1)
    def pose(s,t):
        k=s.k; p={'curl':80,'neck':8}; base(s,p,.99,0,0,1.25,12); p['clav']=(20,4); th=np.radians(ang(-50,86,t))
        for d,q in(('.L',1),('.R',-1)):
            S=SH(s,p,q); E=S+nrm(V(-q*.12,1,.22))*s.ua*.99; f=nrm(V(-q*ang(.34,.42,t),np.sin(th),-np.cos(th))); p['hand'+d]=E+f*s.fa; p['elbow'+d]=nrm(V(q*.35,.2,1)); p['grip'+d]=(f,V(-q,0,0))
        s.t=t; return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; c=(a+b)/2; return kb(c,nrm(mix(V(0,-1,-.15),V(0,-.35,-1),s.t)),k=s.k)
class KbTwist(Ex):
    work=('obliques','abs'); cam=(38,30,(0,-4.0,.6),15.8,900,720); arrow=(('bar',),(0,110),1)
    def pose(s,t):
        k=s.k; a=ang(-1,1,t); p={'rootR':rot(X,-30),'twist':a*42,'spine':8,'look':-a*14,'curl':60}; p['root']=V(0,s.floor+1.45*k,-1.6); p['clav']=(0,8)
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=V(q*.9*k,s.floor+1.05,p['root'][2]+s.leg+s.shin*.55); p['footR'+d]=rot(X,-30); p['knee'+d]=V(q*.4,1,.1)
        c=V(a*3.3*k,s.floor+(3.7-.7*abs(a))*k,p['root'][2]+(3.0-1.8*abs(a))*k); s.bar=c
        horns(s,p,c,up=(0,.3,1),gap=.55,elbow=(.8,-.7,-.2)); return p
    def props(s,f): return kb(s.bar+Y*.15,k=s.k)
class SideBend(Ex):
    work=('obliques',); cam=(10,7,(-.3,.2,0),20.2,780,720); arrow=(('shoulder.L',),(20,-70),0)
    def pose(s,t):
        k=s.k; a=ang(-4,36,t); p={'curl':70,'side':a,'neck':0}; base(s,p,.99,0,0,1.3,10)
        s.f.r.pose({**p,'hand.L':[4,5,0],'hand.R':[-4,0,0],'elbow.L':[1,0,0],'elbow.R':[-1,0,0]}); Rh,th=s.r.T['head']; hd=s.j['head']
        c=Rh@(hd+V(.65,.55,-.9))+th; put(s,p,'.L',c,nrm(Rh@V(-1,.25,0)),Rh@Z,Rh@V(1,.1,.05)); p['curl']=45
        S=SH(s,p,-1); c=V(-2.35*k-(.0 if t<0 else .0),0,.15); A=s.ua+s.fa+.7*k; x=min(S[0]-.15,-2.3*k); c=V(x,S[1]-np.sqrt(max(1,(A*.98)**2-(S[0]-x)**2)),.2); s.bar=c; put(s,p,'.R',c,nrm(c-S),V(1,0,0),V(-.3,0,-1)); return p
    def props(s,f): return kb(s.bar,k=s.k,ax=Z)
class Halo(Ex):
    work=('delts','traps','abs'); cyclic=True; arrow=None; cam=(24,13,(0,.6,0),21.4,800,720); ts=(0,.25,.5,.75,.9)
    def pose(s,t):
        k=s.k; a=2*np.pi*t; p={'curl':70,'neck':0}; base(s,p,.99,0,0,1.25,12); p['clav']=(8+10*(1-np.cos(a))/2,4)
        u=(1-np.cos(a))/2; hy=s.j['head'][1]
        c=V(np.sin(a)*1.75*k,ang(s.sh[1]-1.0*k,hy+.35*k,u**.8),(ang(2.6,-1.75,u)+.75*abs(np.sin(a)))*k); s.bar=c; x=V(np.cos(a),0,-np.sin(a)*.8); x=nrm(x)
        for d,q in(('.L',1),('.R',-1)): put(s,p,d,c+x*q*.55*k+Y*.1,nrm(V(-q*.2,1,0)+V(0,0,.1)),-x*q,nrm(mix(nrm(mix(V(q*.6,-1,.1),V(q*.75-.5*np.sin(a),.9,.75),np.clip(u*1.7,0,1))),V(0,-.1,1),max(0,-q*np.sin(a))**.7)))
        s.x=x; return p
    def props(s,f): return kb(s.bar,Y,k=s.k,ax=s.x)
class Windmill(Ex):
    work=('obliques','hams','delts'); cam=(14,7,(0,1.2,0),24.0,820,720); arrow=(('shoulder.L',),(70,30),1)
    def pose(s,t):
        k=s.k; a=ang(0,66,t); p={'curl':70}; R=rot(Z,-a)@rot(X,ang(0,14,t))@rot(Y,ang(0,12,t)); base(s,p,ang(.985,.975,t),0,0,2.3,0,hx=ang(0,-1.25,t),R=R)
        for d,q in(('.L',1),('.R',-1)): out=38 if q>0 else 30; p['footR'+d]=rot(Y,out); p['knee'+d]=nrm(V(np.sin(np.radians(out)),0,1))
        p['side']=ang(0,6,t); p['neck']=ang(-10,-6,t); p['look']=ang(-35,-55,t); p['clav']=(8,0)
        S=SH(s,p,-1); c=S+nrm(V(0,1,.02))*(s.ua+s.fa+.72*k); s.bar=c; put(s,p,'.R',c,V(0,1,0),V(0,0,1),V(-.3,0,-1))
        SL=SH(s,p,1); tgtlo=V(2.0*k,s.ank+3.4*k,1.0*k); tgthi=SL+V(.55,-(s.ua+s.fa+.6*k),.3); tgt=mix(tgthi,tgtlo,t); dr=nrm(tgt-SL); put(s,p,'.L',tgt,dr,V(-1,0,0),V(.3,0,-1)); p['curl']=45
        return p
    def props(s,f): return kb(s.bar,LOCKD(-1),k=s.k)
REG(kettlebell_overhead_triceps_extension=KbTriExt,kettlebell_russian_twist=KbTwist,kettlebell_side_bend=SideBend,kettlebell_halo=Halo,kettlebell_windmill=Windmill)

# ========== carries, sleds, ropes
def smooth_(u): return u*u*(3-2*u)
def walk(s,p,t,stride,lift=.9,w=.85,z0=0.,base_y=None):
    """walking on the spot: each foot slides back on the floor, then swings forward"""
    k=s.k
    for d,q in(('.L',1),('.R',-1)):
        u=(t+(0 if q>0 else .5))%1
        if u<.6: z=stride*(1-2*u/.6); y=0; a=30*max(0,(u-.45)/.15); toe=-a
        else: v=(u-.6)/.4; z=stride*(2*smooth_(v)-1); y=lift*np.sin(np.pi*v); a=30*(1-v); toe=-a*(1-v)
        p['foot'+d]=V(q*w*k,s.ank+(y+np.sin(np.radians(a))*1.9)*k,(z0+z)*k); p['footR'+d]=rot(Y,q*6)@rot(X,a); p['toe'+d]=toe; p['knee'+d]=nrm(V(q*.1,0,1))
class Carry(Ex):
    work=('forearms','traps','abs'); cyclic=True; arrow=None; cam=(34,9,(0,-.4,0),19.8,760,720); db=False
    def pose(s,t):
        k=s.k; p={'curl':88,'rootR':rot(X,2),'neck':-2}; walk(s,p,t,1.7); p['root']=rootat(s,s.ank+(s.leg+s.shin)*.968+.12*k*np.cos(4*np.pi*(t-.3)),0); p['clav']=(3,-6); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            S=SH(s,p,q); c=S+V(q*.75*k,-(s.ua+s.fa)*.96-.72*k,.1); s.h[d]=c; put(s,p,d,c,-Y,V(-q,0,0),V(q*.3,0,-1))
        return p
    def props(s,f):
        o=[]
        for d in s.h: o+=dumbbell(s.h[d],Z,L=.85,r=.78) if s.db else kb(s.h[d],k=s.k,ax=Z)
        return o
class DbCarry(Carry): db=True
def sledbase(s,z0,z1,x=2.2):
    fl=s.floor; o=[box([q*x,fl+.22,(z0+z1)/2],[.5,.44,z1-z0]) for q in(1,-1)]+[box([0,fl+.62,(z0+z1)/2],[2*x+.5,.36,(z1-z0)*.6])]
    m=(z0+z1)/2; o+=[cyl([0,fl+.8,m],[0,fl+3.4,m],.18)]+plate(V(0,fl+1.15,m),Y,1.7,.5)+plate(V(0,fl+1.75,m),Y,1.5,.5); return o
class SledPush(Ex):
    work=('quads','glutes','calves'); cyclic=True; arrow=None; cam=(74,9,(0,-1.6,1.4),18.4,1000,720)
    def pose(s,t):
        k=s.k; p={'curl':85,'rootR':rot(X,50),'neck':-32,'spine':-3}; walk(s,p,t,2.3,1.3,.95,-4.0); p['root']=rootat(s,s.ank+(s.leg+s.shin)*.79+.1*k*np.cos(4*np.pi*t),-1.6*k); p['clav']=(2,8)
        S=SH(s,p,1); A=s.ua+s.fa+.6*k; y=S[1]-1.9*k; z=S[2]+np.sqrt((A*.93)**2-1.9**2*k*k); s.hy,s.hz=y,z
        for d,q in(('.L',1),('.R',-1)): put(s,p,d,V(q*1.75*k,y,z),nrm(V(-q*.2,.25,1)),V(-q,0,0),V(q*.5,-1,-.2))
        return p
    def props(s,f):
        k=s.k; z=s.hz+.1; fl=s.floor; o=sledbase(s,z-.5,z+4.6,1.75*k)
        for q in(1,-1): o+=[cyl([q*1.75*k,fl+.4,z],[q*1.75*k,s.hy+1.6,z],.2)]
        return o
class SledPull(Ex):
    work=('lats','glutes','biceps'); cyclic=True; arrow=None; cam=(72,10,(0,-1.4,3.6),19.6,1120,720)
    def pose(s,t):
        k=s.k; p={'curl':85}; base(s,p,.86,14,-1.5,1.4,14,zl=(.6,-.3)); p['neck']=-10; p['clav']=(0,0); s.h={}
        S=SH(s,p,1); hip=p['root']; near=V(0,hip[1]+1.5*k,hip[2]+1.5*k); far=V(0,S[1]-1.5*k,S[2]+4.6*k)
        for d,q,o in(('.L',1,0),('.R',-1,.5)):
            u=(t+o)%1
            if u<.5: v=smooth_(u*2); c=mix(far,near,v)+V(q*(.25+1.1*v)*k,0,0)
            else: v=smooth_((u-.5)*2); c=mix(near,far,v)+V(q*(1.35-1.1*v)*k,.9*k*np.sin(np.pi*v),0)
            s.h[d]=c; S_=SH(s,p,q); put(s,p,d,c,nrm(V(-q*.35,0,1)),V(-q,0,0),V(q*.7,-.6,-.6))
        p['twist']=6*np.sin(2*np.pi*t); return p
    def props(s,f):
        k=s.k; fl=s.floor; t=s.h; a,b=f.r.info['palm.L'],f.r.info['palm.R']
        front,back=(a,b) if a[2]>b[2] else (b,a); end=V(0,fl+1.0,10.2*k)
        o=[('wire',[end,front,back]),('wire',[back]+[V((1.6+.5*i+.55*np.sin(i*1.9))*k,max(fl+.15,back[1]-(i+1)*3.0*k),back[2]-.6+1.0*np.sin(i*1.4)) for i in range(3)]+[V((3.4+.9*np.sin(a))*k,fl+.15,back[2]+1.0+1.6*np.cos(a)) for a in np.linspace(3.1,8.6,14)])]
        return o+sledbase(s,10.0*k,14.0*k,1.6)
class Ropes(Ex):
    work=('delts','abs','erectors'); cyclic=True; arrow=None; cam=(66,13,(0,-1.4,4.2),20.0,1120,720); ts=(0,.08,.12,.25,.37)
    def pose(s,t):
        k=s.k; p={'curl':88}; base(s,p,.89,24,-1.2,1.7,14); p['neck']=-18; p['clav']=(0,6); s.t=t
        for d,q,ph in(('.L',1,0),('.R',-1,np.pi)):
            S=SH(s,p,q); c=V(q*1.6*k,S[1]-3.1*k+1.7*k*np.sin(4*np.pi*t+ph),S[2]+3.0*k); put(s,p,d,c,nrm(V(-q*.2,0,1)),V(-q,0,0),V(q*.7,-.7,-.5))
        return p
    def props(s,f):
        k=s.k; fl=s.floor; o=[]; end=V(0,fl+.35,15.0*k)
        for d,q,ph in(('.L',1,0),('.R',-1,np.pi)):
            c=f.r.info['palm'+d]; P=[]
            for x in np.linspace(0,1,22):
                pt=mix(c,end+V(q*.25,0,0),x); mid_=mix(V(0,c[1]-1.7*k*np.sin(4*np.pi*s.t+ph),0),end,x)[1]
                base_y=c[1]-1.7*k*np.sin(4*np.pi*s.t+ph)
                pt[1]=base_y+(end[1]-base_y)*x**.8+1.7*k*np.sin(4*np.pi*s.t+ph-2*np.pi*1.7*x)*(1-x)**.6
                pt[1]=max(pt[1],fl+.2); P.append(pt)
            o+=[tube(P,.15,10),cyl(c-nrm(P[1]-c)*.6,c,.2)]
        return o+[cyl(end-X*.7,end+X*.7,.3),box(end-Y*.2,[2.4,.3,1.4])]
REG(farmer_carry=Carry,dumbbell_farmer_carry=DbCarry,sled_push=SledPush,sled_pull=SledPull,battle_ropes=Ropes)

# ========== burpees and jumps: the whole movement as a row of moments
def st(s,fz=0.,fy=0.,heel=0.,toe=0.,w=1.0,root=None,lean=0.,spine=0.,neck=0.,hand=None,el=(.4,0,-1),kn=(.15,0,1),fd=(0,-1,0),pn=(-1,0,0),clav=0.):
    return np.r_[fz,s.ank+fy,heel,toe,w*s.k,root,lean,spine,neck,hand,el,kn,nrm(fd),nrm(pn),clav]
def apply(s,v):
    fz,fy,heel,toe,w=v[:5]; root=v[5:8]; lean,spine,neck=v[8:11]; hand=v[11:14]; el=v[14:17]; kn=v[17:20]; fd=nrm(v[20:23]); pn=nrm(v[23:26]); clav=v[26]
    p={'root':root,'rootR':rot(X,lean),'spine':spine,'neck':neck,'curl':20,'clav':(clav,0)}; m=V(-1,1,1)
    for d,q in(('.L',1),('.R',-1)):
        M=V(q,1,1); p['foot'+d]=V(q*w,fy,fz); p['footR'+d]=rot(Y,q*7)@rot(X,heel); p['toe'+d]=toe; p['knee'+d]=nrm(kn*M); p['hand'+d]=hand*M; p['elbow'+d]=nrm(el*M); p['grip'+d]=(fd*M,pn*M)
    return p
class Moves:
    """the states of a floor-and-jump movement; z0 where the person stands"""
    def __init__(m,s,z0=0.):
        m.s=s; m.z=z0; k=s.k; L=s.leg+s.shin; m.L=L; m.A=s.ua+s.fa; m.zh=2.7*k
        m.up=rootat(s,s.ank+L*.985,0)[1]; m.shy=m.up+(s.sh[1]-s.root[1])
    def stand(m,z=0.):
        s=m.s; k=s.k; z=z+m.z; return st(s,fz=z,root=rootat(s,s.ank+m.L*.985,z),hand=V(s.sh[0]+.75*k,m.shy-m.A*.97-.6*k,z+.3))
    def squat(m,z=0.):
        s=m.s; k=s.k; z=z+m.z; return st(s,fz=z,w=1.15,root=rootat(s,s.ank+m.L*.36,z-1.5*k),lean=58,spine=22,neck=-45,hand=V(s.sh[0]*.95,s.floor+.55,z+m.zh),el=(.5,.1,-.8),kn=(.55,0,1),fd=(0,-.1,1),pn=(0,-1,0))
    def plank(m,z=0.,low=False):
        s=m.s; k=s.k; z=z+m.z; T_=s.sh[1]-s.ank; hh=1.95*k if low else m.A*.97+.6; fz=z+m.zh+.35-np.sqrt(T_*T_-(m.A*.97+.6-1.28)**2); a0=V(0,s.floor+1.28,fz); th=np.arcsin((hh-1.28)/T_); lean=90-np.degrees(th); R=rot(X,lean); root=a0+R@V(0,s.root[1]-s.ank,0)
        return st(s,fz=fz,fy=.46,heel=62,toe=-52,w=.75,root=root,lean=lean,neck=-16,hand=V(s.sh[0]*1.15,s.floor+.55,z+m.zh),el=(.85,.35,-.7) if low else (.6,0,-.8),kn=(.05,-1,.1),fd=(0,-.1,1),pn=(0,-1,0),clav=0)
    def hop(m,z=0.):
        a=(m.squat(z)+m.plank(z))/2; a[1]+=1.1; a[6]+=.5; a[17:20]=V(.2,-.3,1); a[2]=35; a[3]=-20; return a
    def jump(m,z=0.,h=2.4):
        s=m.s; k=s.k; z=z+m.z; return st(s,fz=z,fy=h*k,heel=40,toe=-20,w=.85,root=rootat(s,s.ank+m.L*.985+(h+.3)*k,z),neck=-6,hand=V(s.sh[0]*1.05,m.shy+(h+.3)*k+m.A*.96+.7*k,z+.5),el=(1,0,0),fd=(0,1,0),pn=(-1,0,0),clav=18)
    def crouch(m,z=0.,f=.74):
        s=m.s; k=s.k; z=z+m.z; y=s.ank+m.L*f; return st(s,fz=z,w=1.1,root=rootat(s,y,z-1.2*k),lean=32,neck=-20,hand=V(s.sh[0]+.3*k,rootat(s,y,0)[1]+1.6*k,z+4.2*k),el=(.6,-1,0),kn=(.3,0,1),fd=(0,-.2,1),pn=(-1,0,0))
class Seq(Ex):
    cyclic=True; arrow=None
    def pose(s,t):
        fr=s.frames(); t=t%1; return apply(s,key(t,*fr))
    def props(s,f): return []
class HalfBurpee(Seq):
    work=('abs','quads','delts'); cam=(72,9,(0,-.5,-2.0),19.6,1060,720); ts=(0,.2,.34,.5,.8)
    def frames(s):
        m=Moves(s,0); return [(0,m.stand()),(.07,m.stand()),(.22,m.squat()),(.3,m.hop()),(.4,m.plank()),(.55,m.plank()),(.64,m.hop()),(.74,m.squat()),(.92,m.stand()),(1,m.stand())]
class Burpee(Seq):
    work=('quads','chest','delts'); cam=(72,8,(0,2.8,-2.2),27.8,900,720); ts=(.12,.26,.36,.6,.76)
    def frames(s):
        m=Moves(s,0); return [(0,m.stand()),(.04,m.stand()),(.12,m.squat()),(.18,m.hop()),(.25,m.plank()),(.34,m.plank(low=True)),(.43,m.plank()),(.50,m.hop()),(.56,m.squat()),(.63,m.crouch()),(.74,m.jump()),(.87,m.crouch(f=.82)),(.96,m.stand()),(1,m.stand())]
class BroadJump(Seq):
    work=('quads','chest','glutes'); cam=(82,8,(0,.9,-2.2),21.5,1080,720); ts=(.12,.36,.68,.78,.9)
    def frames(s):
        k=s.k; m=Moves(s,-3.2*k); J=6.4*k
        mid_=m.jump(J/2,1.7); mid_[8]=22; mid_[11:14]+=V(0,-2.0,2.6)*k; mid_[20:23]=nrm(V(0,.5,1)); mid_[17:20]=V(.2,.2,1); mid_[6]-=.6*k
        cr=m.crouch(0,.62); cr[11:14]+=V(0,-2.5,-6.0)*k; cr[8]=45; cr[20:23]=nrm(V(0,-.7,-.7))
        return [(0,m.stand()),(.03,m.stand()),(.12,m.squat()),(.18,m.hop()),(.26,m.plank()),(.36,m.plank(low=True)),(.45,m.plank()),(.52,m.hop()),(.60,m.squat()),(.68,cr),(.78,mid_),(.88,m.crouch(J,.7)),(.97,m.stand(J)),(1,m.stand(J))]
    def pose(s,t):
        p=super().pose(t); J=6.4*s.k; x=min(1.,max(0.,(t-.69)/.19)); s.go=J*x*x*(3-2*x)
        for q in [q for q in p if q=='root' or q in('hand.L','hand.R','foot.L','foot.R')]: p[q]=np.asarray(p[q],float)-V(0,0,s.go)
        return p
    def props(s,f):
        import g_mobility_cardio as g; return list(super().props(f))+g.dashes(s,s.go,x=1.9*s.k,z0=-7.,z1=7.,gap=3.2*s.k)
class BoxJump(Ex):
    work=('quads','glutes','calves'); cyclic=True; arrow=None; cam=(74,8,(0,1.6,2.0),24.4,860,720); ts=(.12,.27,.4,.55,.78)
    def pose(s,t):
        k=s.k; L=s.leg+s.shin; h=4.2*k; bz=5.3*k; m=Moves(s); s.h_=h; s.bz=bz
        stand=m.stand(); dip=m.crouch(0,.68); dip[11:14]+=V(.3,-2.6,-6.4)*k; dip[8]=40; dip[20:23]=nrm(V(0,-.7,-.7))
        air=m.crouch(bz*.5,.6); air[1]=s.ank+h+.5*k; air[5:8]=rootat(s,s.ank+h+L*.62,bz*.4); air[2]=10; air[11:14]=V(s.sh[0]+.3*k,air[6]+4.6*k,bz*.4+5.0*k); air[20:23]=nrm(V(0,.3,1)); air[17:20]=V(.25,.2,1)
        def up(f,z):
            a=m.stand(z) if f>.9 else m.crouch(z,f); a[1]+=h; a[6]+=h; a[12]+=h; return a
        land=up(.66,bz); top=up(.985,bz)
        fr=[(0,stand),(.04,stand),(.15,dip),(.27,air),(.38,land),(.44,land),(.56,top),(.62,top)]
        if t<=.62: return apply(s,key(t,*fr))
        # step down backwards: right foot first, then the left
        p=apply(s,top if t<.9 else stand); a=key(t,(.62,0.),(.76,1.)); b=key(t,(.78,0.),(.92,1.))
        def step(u): return V(0,s.ank+h*(1-smooth_(max(0,(u-.35)/.65)))+1.0*k*np.sin(np.pi*min(1,u*1.3)),bz*(1-smooth_(min(1,u*1.25))))
        for d,q,u in(('.R',-1,a),('.L',1,b)): P=step(u); p['foot'+d]=V(q*1.0*k,P[1],P[2]); p['knee'+d]=nrm(V(q*.15,0,1))
        hy=key(t,(.62,s.ank+h+L*.985),(.69,s.ank+h+L*.8),(.76,s.ank+L*.95),(.84,s.ank+L*.93),(.93,s.ank+L*.985),(1,s.ank+L*.985)); hz=key(t,(.62,bz),(.76,bz*.45),(.92,0),(1,0))
        p['root']=rootat(s,hy,hz); p['rootR']=rot(X,key(t,(.62,0),(.72,14),(.86,10),(.96,0),(1,0)))
        dlt=p['root']-stand[5:8]
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=stand[11:14]*V(q,1,1)+dlt
        return p
    def props(s,f): return crate(s.floor,s.bz+.4*s.k,s.h_,5.0,3.6)
class WallBall(Ex):
    work=('quads','delts','glutes'); cyclic=True; arrow=None; cam=(70,6,(0,4.4,2.4),31.0,760,720); ts=(0,.2,.34,.5,.7)
    def pose(s,t):
        k=s.k; L=s.leg+s.shin; s.wz=7.2*k; p={'curl':25}
        f=key(t,(0,.55),(.06,.55),(.24,.99),(.34,.99),(.62,.99),(.74,.98),(1,.55)); lean=key(t,(0,24),(.24,0),(.74,0),(1,24))
        base(s,p,f,lean,key(t,(0,-1.4),(.24,0),(.74,0),(1,-1.4)),1.6,20); p['neck']=key(t,(0,-18),(.34,-24),(.7,-24),(1,-18)); p['clav']=(key(t,(0,0),(.34,18),(.7,18),(.8,0),(1,0)),6)
        S=(SH(s,p,1)+SH(s,p,-1))/2; A=s.ua+s.fa
        chest=S+V(0,-.6,2.3)*k; high=S+V(0,A*.9,2.0*k)
        hands=key(t,(0,chest),(.14,chest+V(0,.3,0)),(.3,high),(.44,high+V(0,-.3,0)),(.66,high),(.82,chest),(1,chest))
        top=V(0,s.j['head'][1]+7.4*k,s.wz-1.7*k)
        if t<.3 or t>=.68: ball_=hands
        else:
            u=(t-.3)/.38; up_=1-abs(2*u-1); start=key(.3,(0,chest),(.14,chest+V(0,.3,0)),(.3,high)); end=hands
            ball_=mix(start if u<.5 else end,top,1-(1-up_)**2)
        s.ball_=ball_+V(0,.25,0)*k
        for d,q in(('.L',1),('.R',-1)): put(s,p,d,hands+V(q*1.15*k,0,-.1),nrm(V(-q*.25,.85,.4)),V(-q,0,.1),V(q*.7,-1,.1))
        return p
    def props(s,f):
        k=s.k; y=s.j['head'][1]+7.4*k; z=s.wz; return [ball(s.ball_,1.35*k,18)]+wall(z,s.floor,y-s.floor+2.5,1.8)+[box([0,y,z-.2],[3.6,.3,.12])]
class SandLunge(Ex):
    work=('quads','glutes','hams'); cyclic=True; arrow=None; cam=(128,12,(0,-.6,.6),20.4,900,720); ts=(0,.14,.25,.5,.75)
    def pose(s,t):
        k=s.k; half=t<.5; u=(t*2)%1; f=1 if half else -1; d1='.L' if half else '.R'; d0='.R' if half else '.L'
        stp=key(u,(0,0),(.36,1),(.62,1),(.96,0),(1,0)); lift=key(u,(0,0),(.18,1),(.36,0),(.62,0),(.79,1),(.96,0),(1,0))
        lean=3+9*stp; p={'curl':75,'rootR':rot(X,lean),'neck':-lean*.3+4}
        p['foot'+d1]=V(f*.95*k,s.ank+lift*1.0*k,4.6*stp*k); p['foot'+d0]=V(-f*.95*k,s.ank+np.sin(np.radians(36*stp))*2.0,-.6*stp*k)
        p['footR'+d1]=rot(Y,f*5); p['footR'+d0]=rot(Y,-f*5)@rot(X,36*stp); p['toe'+d0]=-36*stp; p['knee'+d1]=nrm(V(f*.15,0,1)); p['knee'+d0]=nrm(V(-f*.1,-.4*stp,1))
        L=s.leg+s.shin; p['root']=rootat(s,ang(s.ank+L*.99-.05,s.ank+s.shin*.92+.35*k,stp),2.1*stp*k); p['clav']=(8,-14)
        r=look_(s,p); Tm=r.T['s1']; bag=Tm[0]@(s.j['spine01']+V(0,1.35*k,-1.45*k))+Tm[1]; bag[0]=0; s.bag=bag
        for d,q in(('.L',1),('.R',-1)): put(s,p,d,bag+V(q*2.5*k,-.15,.55*k),nrm(V(-q*.2,.5,-.8)),V(0,1,.3),V(q*.45,-1,.35))
        return p
    def props(s,f):
        b=s.bag; k=s.k; return [tube([b+V(-3.0,-.35,0)*k,b+V(-2.2,0,0)*k,b,b+V(2.2,0,0)*k,b+V(3.0,-.35,0)*k],[.7*k,.98*k,.92*k,.98*k,.7*k],18)]+[cyl(b+V(a*1.55,0,0)*k,b+V(a*1.85,0,0)*k,1.05*k,24) for a in(1,-1)]
REG(half_burpee=HalfBurpee,burpee=Burpee,burpee_broad_jump=BroadJump,box_jump=BoxJump,wall_ball=WallBall,sandbag_lunge=SandLunge)

# ========== Turkish get-up
class GetUp(Ex):
    """right arm holds the bell up all the time: lie, elbow, hand, hips and leg back, half kneel, stand"""
    work=('abs','delts','glutes'); cam=(62,17,(0,1.3,.6),27.6,940,720); arrow=(('hip',),(230,-30),1); ts=(0,.18,.34,.5,.66,.82,1)
    def pose(s,t):
        k=s.k; fl=s.floor; L=s.leg+s.shin; hy0=s.root[1]-s.hip[1]; zr=4.3*k; hx=s.hip[0]; sh=s.sh
        def pelvis(y,z): return V(0,y,z)
        def S_(root,R,q): return R@(V(q*sh[0],sh[1],sh[2])-s.root)+root
        def Rm(lean,roll): return rot(Z,roll)@rot(X,lean)
        def state(lean,roll,root,neck,look,fr,footR_r,kr,fL,footR_l,kl,lh,lel,lfd,lpn):
            return np.r_[lean,roll,root,neck,look,fr,footR_r,kr,fL,footR_l,kl,lh,lel,nrm(lfd),nrm(lpn)]
        rf=V(-1.35*k,s.ank,zr); kr=V(-.25,1,.2)
        # 1 lying
        R=Rm(-90,0); r0=pelvis(fl+1.25*k,0); lf=r0+V(2.5*k,fl+1.15*k-r0[1],L*.97)
        SL=S_(r0,R,1); d=nrm(V(.75,0,.66)); h0=V(SL[0]+d[0]*(s.ua+s.fa),fl+.55,SL[2]+d[2]*(s.ua+s.fa)*.9)
        A0=state(-90,0,r0,14,-8,rf,0,kr,lf,-68,V(.1,1,0),h0,V(.3,1,-.2),V(.7,0,.7),V(0,-1,0))
        # 2 on the left elbow
        def elbow_state(lean,roll,root):
            R=Rm(lean,roll); SL=S_(root,R,1); ey=fl+.6; dy=min(s.ua*.99,SL[1]-ey); rr=np.sqrt(max(0,s.ua**2-dy**2)); e=V(SL[0]+rr*.8,SL[1]-dy,SL[2]-rr*.6); h=e+nrm(V(.25,0,1))*s.fa; return h,e-(SL+h)/2
        r1=pelvis(fl+1.3*k,0); h1,e1=elbow_state(-55,-24,r1)
        A1=state(-55,-24,r1,12,-14,rf,0,kr,lf,-60,V(.1,1,0),h1,e1,V(.25,0,1),V(0,-1,0))
        # 3 on the left hand
        r2=pelvis(fl+1.35*k,.1); R=Rm(-26,-30); SL=S_(r2,R,1); dy=SL[1]-(fl+.6); A=(s.ua+s.fa)*.985; rr=np.sqrt(max(.2,A*A-dy*dy)); hand=V(SL[0]+rr*.75,fl+.55,SL[2]-rr*.66)
        A2=state(-26,-30,r2,6,-20,rf,0,kr,lf,-52,V(.15,1,0),hand,V(.5,0,-1),V(.55,0,-.85),V(0,-1,0))
        # 4 hips up
        r3=pelvis(fl+4.2*k,.4); lf3=V(1.9*k,s.ank+.25,3.6*k)
        A3=state(-12,-40,r3,0,-24,rf,0,V(-.2,.6,1),lf3,-20,V(.3,.8,.6),hand,V(.5,0,-1),V(.55,0,-.85),V(0,-1,0))
        # 5 leg swept back, left knee on the floor, hand still down
        kz=.1; ky=fl+.62*k; r4=pelvis(ky+s.leg*.97+hy0,.1); lf4=V(1.25*k,fl+1.05*k,kz-s.shin*.97)
        A4=state(12,-44,r4,-4,-24,rf,0,V(-.1,0,1),lf4,62,V(.15,-.6,1),hand,V(.5,0,-1),V(.55,0,-.85),V(0,-1,0))
        # 6 upright half kneel
        r5=pelvis(ky+s.leg*.995+hy0,.2); R=Rm(2,0); SL=S_(r5,R,1); h5=SL+V(.75*k,-(s.ua+s.fa)*.95-.5,.2)
        A5=state(2,0,r5,-8,-6,rf,0,V(-.05,0,1),lf4,62,V(.1,-.6,1),h5,V(.4,0,-1),V(0,-1,0),V(-1,0,0))
        # 7 standing
        r6=pelvis(s.ank+L*.99+hy0,zr); R=Rm(0,0); SL=S_(r6,R,1); h6=SL+V(.75*k,-(s.ua+s.fa)*.95-.5,.2)
        A6=state(0,0,r6,-6,-4,rf,0,V(-.05,0,1),V(1.2*k,s.ank,zr),0,V(.05,0,1),h6,V(.4,0,-1),V(0,-1,0),V(-1,0,0))
        mid_=(A5+A6)/2; mid_[2:5]=V(0,s.ank+s.shin+s.leg*.55+hy0,zr*.7); mid_[0]=18; mid_[17:20]=V(1.25*k,s.ank+1.3*k,zr*.35); mid_[20]=25
        v=key(t,(0,A0),(.06,A0),(.2,A1),(.34,A2),(.46,A3),(.6,A4),(.72,A5),(.86,mid_),(1,A6))
        lean,roll=v[0],v[1]; root=v[2:5]; neck,look=v[5],v[6]; fr=v[7:10]; frp=v[10]; krv=v[11:14]; fL=v[14:17]; flp=v[17] if False else None
        i=7; fr=v[7:10]; frp=v[10]; krv=v[11:14]; fL=v[14:17]; flp=v[17]; kl=v[18:21]; lh=v[21:24]; lel=v[24:27]; lfd=v[27:30]; lpn=v[30:33]
        R=Rm(lean,roll); p={'root':root,'rootR':R,'neck':neck,'look':look,'curl':45,'clav':(0,0)}
        p['foot.R']=fr; p['footR.R']=rot(Y,-6)@rot(X,frp); p['knee.R']=nrm(krv); p['foot.L']=fL; p['footR.L']=rot(Y,8)@rot(X,flp); p['knee.L']=nrm(kl); p['toe.L']=-key(t,(0,0),(.5,0),(.6,55),(.8,55),(.95,0),(1,0))
        p['hand.L']=lh; p['elbow.L']=nrm(lel); p['grip.L']=(nrm(lfd),nrm(lpn))
        S=S_(root,R,-1); c=S+V(-.1,1,0)/np.linalg.norm(V(-.1,1,0))*(s.ua+s.fa+.7*k); s.bar=c; put(s,p,'.R',c,V(0,1,0),V(1,0,0) if lean<-45 else V(0,0,1),V(-1,0,.1)); p['grip.R']=(V(0,1,0),nrm(mix(V(.3,0,1),V(.3,0,1),0)))
        return p
    def props(s,f): return kb(s.bar,V(-.85,-.55,-.25),k=s.k)
REG(kettlebell_turkish_get_up=GetUp)
