from g_cable_band import *
# =================== chest ===================
class InclineFly(C):
    work=('upchest',); view=(58,20); arrow=(('palm.L',),(30,-66),1); tilt=-50
    def pose(s,t):
        L=Lying(s.f); L.mode='bar'; L.tilt=s.tilt; p=L.pose(1); s.L_=L; p['curl']=85; p['clav']=(-3,ang(-8,6,t)); S=s.sho(p); a=np.radians(ang(4,84,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),np.sin(a)*.96,np.sin(a)*.3+.04); fd=V3(np.cos(a+.3),np.sin(a+.3)*.96,np.sin(a+.3)*.3); s.arm(p,d,S[d],dr,fd,(-np.sin(a),np.cos(a),.2),hint=(0,-1,0))
        return p
    def pul(s,g): return V3(g*7.4,s.floor+1.0,-3.2)
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=s.pul(g); o+=s.dh(f,d,u)+s.station(u,(g,0,0),stack=False)
        L=s.L_; L.mode='bar'; return o+L.props(f)[len(barbell(V3(0,0,0),X)):]
class FlatFly(InclineFly): tilt=-90; work=('chest',); view=(56,27)
class SeatedFly(C):
    work=('chest',); view=(22,15); arrow=(('palm.L',),(10,66),1)
    def pose(s,t):
        p={'curl':84}; s.sy=s.ank+s.shin*.98; R=rot(X,-6); p['rootR']=R; p['root']=V3(0,s.sy+.35,-1.0)
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*1.6,s.ank,s.leg-.65); p['footR'+d]=rot(Y,g*12); p['knee'+d]=V3(g*.3,1,.6)
        p['clav']=(-3,ang(-14,12,t)); S=s.sho(p); a=np.radians(ang(2,97,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),-.06,np.sin(a)); s.arm(p,d,S[d],dr,V3(np.cos(a+.22),-.04,np.sin(a+.22)),(-np.sin(a),0,np.cos(a)),hint=(0,-1,0))
        s.p0=p['root']; s.R=R; return p
    def gear(s,f):
        o=[]; fl=s.floor; z=s.p0[2]
        for d,g in(('.L',1),('.R',-1)): u=V3(g*7.6,s.sh[1]-(s.root[1]-s.sy)+.3,-2.6); o+=s.dh(f,d,u)+s.station(u,(g,0,0),stack=False)
        back=s.p0+s.R@V3(0,4.0,-1.65*s.k-.15)
        return o+[box([0,s.sy-1.05,z+.45],[2.6,.55,3.2]),box([0,(s.sy-1.3+fl)/2,z],[.7,s.sy-1.3-fl,.7]),box([0,fl+.2,z],[3.6,.4,4.6]),box(back,[2.2,6.8,.5],s.R)]
class OneArmFly(C):
    work=('chest',); view=(-8,13); arrow=(('palm.L',),(10,70),1)
    def pose(s,t):
        p={'curl':84,'neck':0}; s.up(p,1.45,0,12,.2); p['clav']=(0,ang(-12,14,t)); S=s.sho(p); a=np.radians(ang(6,108,t))
        dr=V3(np.cos(a),-.1,np.sin(a)); s.arm(p,'.L',S['.L'],dr,V3(np.cos(a+.25),-.06,np.sin(a+.25)),(-np.sin(a),0,np.cos(a)),hint=(0,-1,0)); s.on_hip(p,'.R'); return p
    def gear(s,f): u=V3(7.6,s.sh[1]+.1,-.6); return s.dh(f,'.L',u)+s.station(u,(1,0,0))
class LowHighPress(C):
    work=('upchest',); view=(48,10); arrow=(('palm.L',),(40,-60),1)
    def pose(s,t):
        p={'curl':84,'rootR':rot(X,8),'neck':-6}; s.up(p,1.05,0,8,.35,zl=(1.7,-1.6)); p['clav']=(ang(-3,6,t),ang(-8,14,t)); S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)):
            lo=V3(g*(s.sh[0]+.6),S[d][1]-1.1,S[d][2]+.8); hi=V3(g*.5,S[d][1]+1.9,S[d][2]+(s.ua+s.fa)*.87); c=mix(lo,hi,t)
            dr=nrm(mix((g*.0,.25,1),(-g*.3,.45,.85),t)); s.grip(p,d,c,dr,nrm(mix((-g*.3,.95,-.25),(-g*.7,.3,-.4),t))); p['elbow'+d]=nrm(mix((g*.75,-.35,-.6),(g*.6,-.8,0),t))
        return p
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=V3(g*6.2,s.floor+1.0,-2.4); o+=s.dh(f,d,u)+s.station(u,(g,0,-.25),stack=False)
        return o
class BandChestFly(C):
    work=('chest',); view=(36,14); arrow=(('palm.L',),(10,68),1)
    def pose(s,t):
        p={'curl':84,'rootR':rot(X,7),'neck':-4}; s.up(p,1.0,0,8,.3,zl=(1.6,-1.5)); p['clav']=(0,ang(-14,14,t)); S=s.sho(p); a=np.radians(ang(0,98,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),-.08,np.sin(a)); s.arm(p,d,S[d],dr,V3(np.cos(a+.24),-.05,np.sin(a+.24)),(-np.sin(a),0,np.cos(a)),hint=(0,-1,0))
        return p
    def gear(s,f):
        h=V3(0,s.sh[1]-1.0,-6.6); a,b=f.r.info['palm.L'],f.r.info['palm.R']; return s.band(a,h)+s.band(b,h)+s.post(0,-7.3,s.sh[1]+.3,h)
# =================== core ===================
class ChopBase(C):
    """side-on, both hands, one path across the body; hi end over the pulley-side shoulder or reverse"""
    work=('obliques','abs'); view=(-6,9); arrow=(('palm.L',),(20,-72),1)
    def chop(s,p,c,handdir,el):
        x=nrm(np.cross(handdir,Y))
        for d,g in(('.L',1),('.R',-1)):
            dd=nrm(handdir); s.grip(p,d,c+dd*g*.04+V3(0,.2*g,0),dd,V3(-g*x[0],-g*x[1],-g*x[2])); p['elbow'+d]=np.asarray(el[d],float)
    def both(s,p,c,palmaxis=V3(0,1,0)):
        S=s.sho(p); m=(S['.L']+S['.R'])/2; fwd=nrm(c-m); side=nrm(np.cross(Y,fwd))
        for d,g in(('.L',1),('.R',-1)):
            fd=nrm(fwd-side*g*.45); pn=-side*g; s.grip(p,d,c+Y*g*.17,fd,pn); p['elbow'+d]=nrm(side*g*1.0+V3(0,-.8,0)-fwd*.2)
        return S
class Woodchop(ChopBase):
    band_=False; end_lo=False
    def pose(s,t):
        u=t; tw=ang(28,-22,u); R=rot(Y,ang(10,-12,u))@rot(X,ang(-2,14,u)); p={'rootR':R,'twist':tw,'curl':86,'spine':ang(-3,14,u),'neck':ang(-4,8,u),'look':ang(8,-4,u)}
        s.stand(p,1.9,0,18); p['root']=s.root+V3(ang(.35,-.45,u),ang(-.25,-.95,u),0); p['footR.L']=rot(Y,ang(20,-12,u)); p['knee.L']=V3(ang(.3,-.45,u),0,1); p['clav']=(ang(12,-4,t),8)
        hi=V3(2.7,s.sh[1]+2.3,1.6); lo=V3(-1.7,s.H(.57),3.3*s.k+.2); c=mix(hi,lo,u)+V3(0,0,1.5*np.sin(np.pi*u)); s.c=c; s.both(p,c); return p
    def anchor(s): return V3(7.4,s.H(1.5),-.2)
    def gear(s,f):
        u=s.anchor(); c=(f.r.info['palm.L']+f.r.info['palm.R'])/2; return handle(c,Y,u)+s.station(u,(1,0,0))
class BandWoodchop(Woodchop):
    def gear(s,f):
        h=s.anchor(); c=(f.r.info['palm.L']+f.r.info['palm.R'])/2; return s.band(c,h)+s.post(8.1,-.2,h[1]+.8,h)
class Lift(ChopBase):
    arrow=(('palm.L',),(-30,-70),1)
    def pose(s,t):
        tw=ang(32,-30,t); R=rot(Y,ang(14,-18,t))@rot(X,ang(14,-3,t)); p={'rootR':R,'twist':tw,'curl':86,'spine':ang(12,-4,t),'neck':ang(6,-6,t),'look':ang(8,-8,t)}
        s.stand(p,1.9,0,18); p['root']=s.root+V3(ang(.45,-.35,t),ang(-.95,-.2,t),0); p['footR.R']=rot(Y,ang(-20,8,t)); p['footR.L']=rot(Y,ang(18,-10,t)); p['knee.R']=V3(ang(-.3,.2,t),0,1); p['clav']=(ang(-4,14,t),8)
        lo=V3(2.5,s.H(.62),2.1*s.k+.3); hi=V3(-2.3,s.sh[1]+2.2,1.7); c=mix(lo,hi,t)+V3(0,0,1.4*np.sin(np.pi*t)); s.both(p,c); return p
    def gear(s,f): u=V3(7.4,s.floor+1.0,-.2); c=(f.r.info['palm.L']+f.r.info['palm.R'])/2; return handle(c,Y,u)+s.station(u,(1,0,0))
class Pallof(ChopBase):
    work=('abs','obliques'); view=(-52,13); arrow=(('palm.L',),(10,-72),1); hold=False; band_=False; half=False
    def stance(s,p):
        if s.half: s.kneel(p,('.R',),x=1.05)
        else: s.up(p,1.55,0,12,.45)
    def press(s,t): return t
    def pose(s,t):
        u=s.press(t); p={'curl':86,'neck':0}; s.stance(p); S=s.sho(p); m=(S['.L']+S['.R'])/2
        c=V3(0,m[1]-1.35,mix(1.55*s.k+.1,(s.ua+s.fa)*.92,u)+m[2]); s.both(p,c); return p
    def gear(s,f):
        p=s.p; u=s.anc; c=(f.r.info['palm.L']+f.r.info['palm.R'])/2
        if s.band_: return s.band(c,u)+s.post(-8.1,.9,u[1]+1.0,u)
        return handle(c,Y,u)+s.station(u,(-1,0,0))
    def props(s,f):
        y=(f.r.info['shoulder.L'][1])-1.35; s.anc=V3(-7.4,y,1.2); return C.props(s,f)
class HalfPallof(Pallof): half=True
class HoldPallof(Pallof):
    arrow=None; view=(-44,30)
    def press(s,t): return key(t,(0,0.0),(.45,1.0),(.75,.97),(1,1.0))
class BandPallof(Pallof): band_=True
class SideBend(C):
    work=('obliques',); view=(8,8); arrow=(('head',),(0,-40),1)
    def pose(s,t):
        sd=ang(-27,7,t); p={'curl':86,'side':sd}; s.up(p,1.2,0,10,.1); p['clav']=(-4,0); S=s.sho(p); s.r.pose({**p,'hand.L':V3(3,0,3),'elbow.L':V3(1,0,0),'hand.R':V3(-3,0,3),'elbow.R':V3(-1,0,0)}); R,th=s.r.T['head']; s.head=R@s.j['head']+th; s.r.info['head']=s.head
        s.arm(p,'.L',S['.L'],(.16,-1,.02),(.1,-1,.06),(-1,0,0)); s.on_hip(p,'.R'); return p
    def gear(s,f): u=V3(5.4,s.floor+.9,.1); return s.dh(f,'.L',u)+s.station(u,(1,0,0))
class DeadBug(C):
    work=('abs',); view=(68,18); arrow=(('ankle.L',),(20,-66),1); margin=1.1
    def pose(s,t):
        p={'curl':85}; s.lie(p,0,1.12); S=None
        for d,g,u in(('.L',1,t),('.R',-1,0)):
            a=np.radians(ang(90,12,u)); b=np.radians(ang(0,6,u)); s.leg_fk(p,d,(g*.05,np.sin(a),np.cos(a)),(0,np.sin(b),np.cos(b)),hint=(0,1,0)); p['footR'+d]=rot(X,ang(-60,-78,u))
        S=s.sho(p)
        for d in('.L','.R'): s.arm(p,d,S[d],(-.08,1,-.04),(-.14,1,-.02),(-1,0,0),hint=(1,0,0))
        return p
    def gear(s,f):
        h=V3(0,s.floor+2.6,-9.2); c=(f.r.info['palm.L']+f.r.info['palm.R'])/2; return s.band(f.r.info['palm.L'],h)+s.band(f.r.info['palm.R'],h)+s.post(0,-9.8,s.floor+3.8,h)+s.mat(-6.2,5.5)
ALL.update({'incline-cable-fly':InclineFly,'flat-cable-fly':FlatFly,'seated-cable-fly':SeatedFly,'single-arm-cable-fly':OneArmFly,'cable-low-to-high-press':LowHighPress,'band-chest-fly':BandChestFly,
 'cable-woodchop':Woodchop,'banded-woodchop':BandWoodchop,'cable-lift':Lift,'pallof-press':Pallof,'half-kneeling-pallof-press':HalfPallof,'cable-pallof-hold':HoldPallof,'banded-pallof-press':BandPallof,'cable-side-bend':SideBend,'banded-dead-bug':DeadBug})
import g_cable_band3
