from props import *
from kit_gc import *

def sm(t,a=0.,b=1.):
    u=min(1,max(0,(t-a)/(b-a))); return u*u*(3-2*u)
def breathe(t): return np.sin((t-.6)*2*np.pi/.4) if t>.6 else 0.
def dyz(a):
    """direction in the side plane: 0 = up, + towards +z"""
    a=np.radians(a); return np.array([0,np.cos(a),np.sin(a)])

class Cal(Kit):
    arrow=None
    # ---- body
    def body(s,S,th,spine=0,neck=0,clav=(0,0),side=0):
        """S: middle between the shoulders, th: trunk turned backwards from upright (90 on the back, 180 upside down, 270 on the belly)"""
        a=np.radians(th); d=np.array([0,-np.cos(a),np.sin(a)]); fr=np.array([0,np.sin(a),np.cos(a)])
        p={'rootR':ori(d,fr),'spine':spine,'neck':neck,'clav':clav,'side':side,'curl':85,'root':np.array([0.,0,0])}
        s.moveto(p,S); return p
    def moveto(s,p,S): o=s.probe(p); p['root']=p['root']+np.asarray(S,float)-o['mid']
    def legs(s,p,h=0,k=0,ab=0,d=None,point=40):
        """h: hip bend, k: knee bend, ab: legs apart (degrees, seen from the body)"""
        R=p['rootR']; dn=R@-Y; fr=R@Z
        for dd,q in SIDES:
            if d and dd!=d: continue
            a=np.radians(h); b=np.radians(h-k); c=np.radians(ab); lat=R@X*q*np.sin(c)
            td=(dn*np.cos(a)+fr*np.sin(a))*np.cos(c)+lat; sd=(dn*np.cos(b)+fr*np.sin(b))*np.cos(c)+lat
            s.leg2(p,dd,td,sd,toe=nrm(fr*np.cos(b)-dn*np.sin(b)),pole=fr*np.cos(a)-dn*np.sin(a))
            p['footR'+dd]=p['footR'+dd]@rot(X,point); p['toe'+dd]=8 if point else 0
    def put(s,p,d,c,fd,pn,pole):
        s.grip(p,d,np.asarray(c,float),nrm(fd),np.asarray(pn,float)); p['elbow'+d]=nrm(pole)
    def wr(s,c,fd,pn): fd=nrm(fd); pn=np.asarray(pn,float); pn=nrm(pn-fd*(pn@fd)); return s.wrist(c,fd,pn)
    def Sfor(s,c,u,pn,A=.997):
        """shoulder that holds the point c with a straight arm in direction u"""
        return s.wr(c,u,pn)-nrm(u)*(s.ua+s.fa)*A
    def width(s,th=0,clav=(0,0)):
        o=s.probe(s.body([0,0,0],th,clav=clav)); return abs(o['.L'][0])
    # ---- rings
    def rings(s,f,p=None,x=None,ay=30.,az=0.):
        o=[]; p=p or s.p
        for d,q in SIDES:
            c=f.r.info['palm'+d]; fd,pn=p['grip'+d]; anc=np.array([q*(abs(c[0]) if x is None else x),ay,az]); o+=s.ring1(c,nrm(np.cross(fd,pn)),anc)
        return o
    def ring1(s,c,ax,anc,r=.8):
        c=np.asarray(c,float); u=nrm(anc-c); w=ax-u*(ax@u); w=nrm(w if np.linalg.norm(w)>.2 else np.cross(u,X)); m=c+u*r; t=np.linspace(0,2*np.pi,17)
        return [tube([m+w*r*np.cos(a-np.pi/2)+u*r*np.sin(a-np.pi/2) for a in t],.13,10),('wire',[m+u*r,anc]),box(m+u*(r+.3),[.3,.6,.3],frame(u,w)@frame(Y,X).T)]
    def props(s,f): return []

def pbars(x,y,fl,z=0.,L=1.1):
    """two low parallettes, grip along z"""
    return [q for g in(1,-1) for q in [cyl([g*x,y,z-L],[g*x,y,z+L],.17)]+[cyl([g*x,y,z+e],[g*x,fl+.25,z+e],.15) for e in(-L*.75,L*.75)]+[box([g*x,fl+.12,z+e],[1.3,.24,.45]) for e in(-L*.75,L*.75)]]
def floor_line(fl,z0,z1,x=2.6): return [box([0,fl-.12,(z0+z1)/2],[2*x,.2,z1-z0])]

# ================= hangs on the bar
class Hang(Cal):
    by=12.4; w=1.15; work=('lats',)
    def hang(s,p,c_up=20,prot=0,th=0,spine=0,neck=0,pn=Z,A=.985,w=None):
        k=s.k; w=(w or s.w)*s.width(0,(c_up,prot)); u=[0,1,0]
        for d,q in SIDES:
            ud=nrm([q*(w-s.width(0,(c_up,prot)))/6,1,0]); c=np.array([q*w,s.by,0]); W=s.wr(c,ud,pn); S=W-ud*(s.ua+s.fa)*A; 
            if q>0: Sm=np.array([0,S[1],S[2]])
        p.update(s.body(Sm,th,spine,neck,(c_up,prot)))
        for d,q in SIDES: s.put(p,d,[q*w,s.by,0],nrm([q*(w-s.width(0,(c_up,prot)))/6,1,0]),pn,[q,0,-.5])
        return p
    def props(s,f): return highbar(s.by,s.floor,5.0)
def sidebar(y,z=0.,x=4.2): return [cyl([-x,y,z],[x,y,z],.24)]+[cyl([q*x,y-.1,z],[q*x,y+12,z],.3) for q in(1,-1)]
class ActiveHang(Hang):
    cam=(-148,6,(0,2.0,0),23.8,760,720); arrow=(('hip',),(230,0),1)
    def pose(s,t):
        u=sm(t,.1,.65); p={}; s.hang(p,ang(34,-10,u),ang(2,-8,u),neck=ang(10,-4,u)+breathe(t)); s.legs(p,8,28); return p
class DeadHang(Hang):
    work=('forearms','lats'); w=1.2; cam=(32,6,(0,2.0,0),23.8,760,720)
    def pose(s,t):
        u=sm(t,0,.6); p={}; s.hang(p,ang(14,32,u),neck=ang(-6,6,u),spine=breathe(t)); s.legs(p,ang(0,6,u),ang(0,75,u),point=25); return p
class ArchHang(Hang):
    cam=(80,4,(0,2.0,-.3),23.4,720,720); arrow=(('hip',),(170,30),1)
    def pose(s,t):
        u=sm(t,.08,.65); p={}; s.hang(p,ang(14,-12,u),ang(0,-14,u),th=ang(0,6,u),spine=ang(0,-36,u)+breathe(t),neck=ang(0,-6,u)); s.legs(p,ang(2,-28,u),ang(0,4,u)); return p
    def props(s,f): return sidebar(s.by)
class LSitPull(Hang):
    work=('lats','biceps','abs'); w=1.45; cam=(66,8,(0,3.8,1.6),22.4,860,720); arrow=(('shoulder.L',),(105,20),1)
    def pose(s,t):
        k=s.k; A=s.ua+s.fa; w0=s.width(0,(22,0)); c=np.array([s.w*w0,s.by,0]); top=s.by-1.75*k; low=s.by-np.sqrt((A*.985)**2-(c[0]-w0)**2)-1.0
        cl=(ang(22,-6,t),ang(0,-12,t)); p=s.body([0,ang(low,top,t),ang(-.35,-1.75,t)],ang(10,20,t),spine=ang(4,-4,t),neck=ang(-4,-24,t),clav=cl)
        for d,q in SIDES: s.put(p,d,[q*c[0],s.by,0],[q*.08,1,0],Z,[q*.8,-1,ang(.0,.35,t)])
        s.legs(p,ang(96,106,t),0); return p
    def props(s,f): return sidebar(s.by,x=4.2)

# ================= handstands (hands on the floor, fingers to +z, chest to -z)
class Hand(Cal):
    work=('delts','triceps'); gw=1.05; cam=(68,6,(0,2.2,0),22.8,760,720)
    def stand_on(s,th=180,wz=0.,sy=None,sz=0.,spine=0,neck=-28,clav=(22,0),elbow=None,w=None):
        k=s.k; w=(w or s.gw)*s.sh[0]; fl=s.floor; W=[np.array([q*w,fl+.5,wz]) for _,q in SIDES]
        sx=s.width(0,clav); A=(s.ua+s.fa)*.997; dx=w-sx
        y=W[0][1]+np.sqrt(A*A-dx*dx-sz*sz) if sy is None else sy
        p=s.body([0,y,wz+sz],th,spine,neck,clav)
        for d,q in SIDES: p['hand'+d]=np.array([q*w,fl+.5,wz]); p['grip'+d]=(nrm([q*.06,0,1]),np.array([0,-1.,0])); p['elbow'+d]=nrm(elbow(q) if elbow else [q,0,-.5])
        p['curl']=6; return p
class FreeHand(Hand):
    def pose(s,t):
        u=sm(t,0,.62); p=s.stand_on(th=ang(128,180,u),sz=ang(.9,0,u),spine=breathe(t)*.8,neck=-30)
        s.legs(p,ang(100,0,sm(t,.08,.62)),ang(20,0,u),d='.L',point=35); s.legs(p,ang(12,0,u),0,d='.R',point=35); return p
    def props(s,f): return floor_line(s.floor,-3.6,3.6)
class HSPU(Hand):
    gw=1.1; arrow=(('hip',),(165,0),0); cam=(62,7,(0,2.2,.2),22.8,760,720)
    def down(s,t):
        k=s.k; A=(s.ua+s.fa)*.997; top=s.floor+.5+np.sqrt(A*A-(s.sh[0]*.1)**2); low=s.floor+.5+3.2*k
        return s.stand_on(th=ang(180,176,t),sy=ang(top,low,t),sz=ang(0,1.55*k,t),neck=ang(-24,-36,t),clav=(ang(22,6,t),0),elbow=lambda q:np.array([q*.75,0,-1]))
    def pose(s,t):
        p=s.down(t); s.legs(p,ang(0,-4,t),0,point=35); return p
    def props(s,f): return floor_line(s.floor,-3.4,3.8)
class WallHSPU(HSPU):
    cam=(74,6,(0,2.2,0),22.8,680,720)
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.997; top=s.floor+.5+np.sqrt(A*A-(s.sh[0]*.1)**2); low=s.floor+.5+3.2*k; s.wz=-1.9*k
        sz=ang(0,1.0*k,t); L=s.sh[1]-s.ank; th=180+np.degrees(np.arcsin((sz-s.wz-.75)/L))
        p=s.stand_on(th=th,sy=ang(top,low,t),sz=sz,neck=ang(-22,-34,t),clav=(ang(22,6,t),0),elbow=lambda q:np.array([q*.75,0,-1])); s.legs(p,0,0,point=35); return p
    def props(s,f):
        z=min(f.r.info['ankle.L'][2],f.r.info['ankle.R'][2]) if False else s.wz
        return floor_line(s.floor,s.wz,3.8)+[box([0,s.floor+8.7,z-.2],[5.2,17.4,.35])]
class WallHold(Hand):
    cam=(74,6,(0,2.1,1.2),22.8,820,720); arrow=None
    def pose(s,t):
        k=s.k; u=sm(t,0,.66); wz=-1.75*k; s.wz=wz; A=(s.ua+s.fa)*.997
        th=ang(100,180,u); phi=np.radians(ang(14,86.5,u)); L=(s.leg+s.shin)*.995; kw=dict(th=th,sz=ang(.35,0,u),spine=breathe(t)*.8,neck=ang(-12,-30,u))   # hands walk to the wall, feet walk up
        q0=s.stand_on(wz=0.,**kw); H0=(s.hipw(q0,'.L')+s.hipw(q0,'.R'))/2; p=s.stand_on(wz=wz+.7+.75*np.sin(np.pi*u)+L*np.cos(phi)-H0[2],**kw)
        H=(s.hipw(p,'.L')+s.hipw(p,'.R'))/2; dz=-np.cos(phi); ld=np.array([0,np.sin(phi),dz])
        for d,q in SIDES: s.leg2(p,d,ld,ld,toe=[0,dz,-ld[1]],pole=[0,dz,-ld[1]]); p['footR'+d]=p['footR'+d]@rot(X,20)
        return p
    def props(s,f): return floor_line(s.floor,s.wz,7.0*s.k)+[box([0,s.floor+8.7,s.wz-.2],[5.2,17.4,.35])]

# ================= supports on floor, planches (head to +z, seen from the side)
class Planche(Cal):
    work=('delts','abs'); cam=(72,9,(0,-4.6,-.6),12.6,1120,720); gw=1.0; spine=14; h=0; k_=0; ab=0; th=270
    def on_hands(s,lean,th=270,spine=0,neck=-22,clav=(-6,16),bend=0,wz=0.,elbow=None,w=None,A=.997):
        """lean: how far the shoulders are in front of the wrists, degrees of the arm"""
        w=(w or s.gw)*s.width(270,clav); wy=s.floor+.5; a=(s.ua+s.fa)*(A-bend); y=wy+a*np.cos(np.radians(lean)); z=wz+a*np.sin(np.radians(lean))
        p=s.body([0,y,z],th,spine,neck,clav)
        for d,q in SIDES: p['hand'+d]=np.array([q*w,wy,wz]); p['grip'+d]=(nrm([q*.3,0,1]),np.array([0,-1.,0])); p['elbow'+d]=nrm(elbow(q) if elbow else [q*.25,0,-1])
        p['curl']=6; return p
    def pose(s,t):
        u=sm(t,0,.62); p=s.on_hands(ang(8,s.lean,u),th=ang(240,s.th,u),spine=ang(20,s.spine,u)+breathe(t),neck=-24)
        s.enter(p,u); return p
    def enter(s,p,u): s.legs(p,ang(125,s.h,u),ang(140,s.k_,u),ang(0,s.ab,u))
    def props(s,f): return floor_line(s.floor,*s.fz)
    fz=(-4.2,4.2)
class Tuck(Planche): lean=30; h=132; k_=142; th=266; spine=30; cam=(74,8,(0,-4.0,-.3),11.4,1000,720); fz=(-3.5,4.0)
class AdvTuck(Planche):
    lean=34; h=76; k_=82; th=260; spine=10; cam=(74,8,(0,-4.2,-.9),11.8,1040,720); fz=(-4.0,4.5)
    def enter(s,p,u): s.legs(p,ang(132,s.h,u),ang(142,s.k_,u))
class Straddle(Planche):
    lean=38; ab=44; th=270; spine=8; cam=(55,26,(0,-4.4,-2.2),15.0,1120,720); fz=(-6.0,4.6)
    def enter(s,p,u): s.legs(p,ang(92,0,u),ang(100,0,u),ang(10,s.ab,u))
class Full(Planche):
    lean=44; th=270; spine=9; cam=(78,7,(0,-4.0,-2.9),14.6,1320,720); fz=(-6.0,5.0)
    def enter(s,p,u): s.legs(p,ang(92,0,u),ang(100,0,u))
class Lean(Planche):
    lean=30; work=('delts',); cam=(76,9,(0,-4.9,-2.4),13.0,1320,720); fz=(-8.0,4.0)
    def plank(s,p,lean,ay):
        """body in one line with the toes on the floor"""
        clav=p['clav']; wy=s.floor+.5; a=(s.ua+s.fa)*.997*(1-s.bend_); sy=wy+a*np.cos(np.radians(lean)); T=s.sh[1]-s.ank; th=np.degrees(np.arcsin(np.clip((sy-ay)/T,-1,1))); return sy,th,wy+0,a*np.sin(np.radians(lean))
    bend_=0
    def line(s,sy,z,spine,neck,clav):
        ay=s.floor+1.3; T=s.sh[1]-s.ank; th=np.degrees(np.arcsin(np.clip((sy-ay)/T,-.5,1))); p=s.body([0,sy,z],270+th,spine,neck,clav); s.legs(p,0,0,point=0)
        for d,q in SIDES: p['footR'+d]=rot(X,62); p['toe'+d]=-52
        return p
    def arms(s,p,wz=0.,w=1.06,elbow=None,out=.3):
        for d,q in SIDES: p['hand'+d]=np.array([q*w*s.width(270,p['clav']),s.floor+.5,wz]); p['grip'+d]=(nrm([q*out,0,1]),np.array([0,-1.,0])); p['elbow'+d]=nrm(elbow(q) if elbow else [q*.25,0,-1])
        p['curl']=6
    def pose(s,t):
        u=sm(t,.05,.65); a=(s.ua+s.fa)*.997; l=np.radians(ang(2,28,u)); p=s.line(s.floor+.5+a*np.cos(l),a*np.sin(l),ang(4,12,u)+breathe(t),-20,(-6,ang(4,18,u))); s.arms(p); return p
    arrow=(('shoulder.L',),(0,-105),1)
class Pseudo(Lean):
    work=('chest','delts','triceps'); arrow=(('shoulder.L',),(0,-110),0); cam=(70,12,(0,-5.1,-2.2),13.2,1320,720)
    def pose(s,t):
        a=(s.ua+s.fa)*.997; l=np.radians(30); zt=a*np.sin(l); top=s.floor+.5+a*np.cos(l); low=s.floor+2.15; p=s.line(ang(top,low,t),zt+.25*t,ang(8,2,t),-22,(-4,ang(16,-4,t)))
        s.arms(p,w=1.12,elbow=lambda q:np.array([q*.35,.25,-1]),out=1.1); return p
class Frog(Planche):
    work=('delts','triceps'); cam=(66,10,(0,-4.4,.2),11.6,900,720); fz=(-3.6,3.6); arrow=(('hip',),(-10,-95),1)
    def pose(s,t):
        k=s.k; u=sm(t,.05,.65); wy=s.floor+.5; w=1.05*s.width(270,(0,6))
        # elbows bent, shoulders travel forward over the hands
        sy=ang(wy+4.0*k,wy+3.0*k,u); sz=ang(-.15,1.7*k,u); p=s.body([0,sy,sz],ang(292,284,u),ang(26,26,u)+breathe(t),ang(-30,-34,u),(-2,10))
        o=s.probe(p)
        for d,q in SIDES: p['hand'+d]=np.array([q*w,wy,0]); p['grip'+d]=(nrm([q*.15,0,1]),np.array([0,-1.,0])); p['elbow'+d]=nrm([q*.35,.3,-1])
        p['curl']=6; s.r.pose(dict(p,**{'foot.L':[1,s.floor,0],'foot.R':[-1,s.floor,0],'knee.L':[0,0,1],'knee.R':[0,0,1]}))
        for d,q in SIDES:
            S=s.r.info['shoulder'+d]; E=s.r.info['elbow'+d]; H=s.hipw(p,d); K1=mix(E,S,.22)+np.array([q*.45*k,.0,-.35*k])
            td=nrm(mix(np.array([q*.45,-.45,1]),K1-H,sm(t,0,.3))); K=H+td*s.leg
            F0=np.array([q*.75*k,s.floor+.9,K[2]-np.sqrt(max(.5,s.shin**2-(K[1]-s.floor-.9)**2))]); F1=K+nrm([-q*.22,-.12,-1])*s.shin
            F=mix(F0,F1,sm(t,.25,.65)); sd=nrm(F-K); s.leg2(p,d,td,sd,toe=nrm(mix([0,0,1],[0,-1,.0],u)),pole=nrm([q*.8,0,1])); p['footR'+d]=p['footR'+d]@rot(X,20*u)
        return p
class LSit(Cal):
    work=('abs','triceps','quads'); cam=(70,10,(0,-3.0,2.2),14.2,1040,720)
    def pose(s,t):
        k=s.k; u=sm(t,.08,.65); A=(s.ua+s.fa)*.997; by=s.floor+1.75; x=s.width(0,(-10,0))*1.04; s.x=x; s.by=by; cy=by+1.07+A
        sy=cy-ang(.0,.0,u); p=s.body([0,sy,ang(.1,-.55,u)],ang(2,10,u),ang(10,4,u)+breathe(t),ang(4,0,u),(ang(10,-10,u),0))
        for d,q in SIDES: s.put(p,d,[q*x,by,0],[0,-1,.06],[-q,0,0],[0,0,-1])
        H=s.hipw(p,'.L'); 
        h0=np.degrees(np.arccos(np.clip((H[1]-s.floor-.9)/(s.leg*1.0),-1,1)))
        s.legs(p,ang(108,92,u),ang(150,0,u),point=ang(15,40,u)); return p
    def props(s,f): return pbars(s.x,s.by,s.floor)+floor_line(s.floor,-2.6,7.6*s.k,3.0)

# ================= levers
class FrontLev(Cal):
    work=('lats','abs'); cam=(74,7,(0,4.6,.3),13.6,1080,720); by=8.6; phi=44; ab=0; arrow=None
    def lever(s,u):
        k=s.k; ph=ang(8,s.phi,u); d=dyz(ph); x=s.width(0,(0,-8)); c=np.array([x,s.by,0]); pn=dyz(ph+90); W=s.wr(c,d,pn); S=W-d*(s.ua+s.fa)*.997
        p=s.body([0,S[1],S[2]],ang(62,90,u),ang(14,0,u),ang(14,6,u),(ang(8,-8,u),ang(0,-8,u)))
        for dd,q in SIDES: s.put(p,dd,[q*x,s.by,0],d,pn,[q,-.3,.3])
        return p
    def legform(s,p,u): raise NotImplementedError
    def pose(s,t):
        u=sm(t,0,.65); p=s.lever(u); p['spine']+=breathe(t)*.8; s.legform(p,u); return p
    def props(s,f): return sidebar(s.by)
class TuckFL(FrontLev):
    cam=(74,7,(0,3.9,-.2),13.4,900,720)
    def legform(s,p,u): s.legs(p,132,142)
class AdvFL(FrontLev):
    cam=(74,7,(0,4.0,.2),13.4,940,720)
    def legform(s,p,u): s.legs(p,ang(132,90,u),ang(142,92,u))
class OneFL(FrontLev):
    cam=(72,9,(0,4.0,1.6),14.8,1100,720)
    def legform(s,p,u): s.legs(p,ang(132,90,u),ang(142,92,u),d='.R'); s.legs(p,ang(132,0,u),ang(142,0,u),d='.L')
class StradFL(FrontLev):
    cam=(56,24,(0,3.2,2.2),16.8,1100,720)
    def legform(s,p,u): s.legs(p,ang(132,0,u),ang(142,0,u),ang(8,46,u))
class FullFL(FrontLev):
    cam=(78,6,(0,3.8,2.6),15.8,1300,720)
    def legform(s,p,u): s.legs(p,ang(132,0,u),ang(142,0,u))
class BackLev(Cal):
    work=('delts','erectors','biceps'); cam=(74,7,(0,4.6,-.3),13.6,1080,720); by=8.6; phi=40; arrow=None; th0=215
    def back(s,u,th=None,ph=None):
        ph=ang(12,s.phi,u) if ph is None else ph; d=dyz(-ph); x=s.width(0,(0,0))*1.1; c=np.array([x,s.by,0]); pn=dyz(-ph+90)*1.; s.x=x
        W=s.wr(c,d,[-1,0,0]); S=W-d*(s.ua+s.fa)*.995
        p=s.body([0,S[1],S[2]],ang(s.th0,270,u) if th is None else th,0,ang(0,-20,u),(0,4))
        for dd,q in SIDES: s.put(p,dd,[q*x,s.by,0],d,[-q,0,0],[q*.6,0,1])
        return p
    def pose(s,t):
        u=sm(t,0,.65); p=s.back(u); p['spine']=breathe(t)*.8; s.legform(p,u); return p
    def props(s,f): return s.rings(f,x=s.x,ay=s.by+11)
class TuckBL(BackLev):
    cam=(74,7,(0,4.6,.2),12.6,960,720)
    def legform(s,p,u): s.legs(p,128,140)
class AdvBL(BackLev):
    cam=(74,7,(0,4.6,-.2),12.6,1000,720)
    def legform(s,p,u): s.legs(p,ang(128,90,u),ang(140,92,u))
class StradBL(BackLev):
    cam=(56,24,(0,3.8,-2.0),16.2,1120,720)
    def legform(s,p,u): s.legs(p,ang(100,0,u),ang(112,0,u),ang(10,46,u))
class FullBL(BackLev):
    cam=(78,6,(0,7.7,-2.0),20.4,1100,720); th0=195
    def legform(s,p,u): s.legs(p,0,0)
class SkinCat(BackLev):
    work=('delts','lats','abs'); cam=(76,5,(0,4.0,.0),26.0,720,720); by=13.0; arrow=None
    def pose(s,t):
        th=key(t,(0,0),(.25,75),(.55,180),(1,318)); ph=key(t,(0,0),(.25,6),(.55,0),(1,62))
        p=s.back(0,th=th,ph=ph); p['neck']=key(t,(0,0),(.55,10),(1,-12)); h=key(t,(0,0),(.25,128),(.55,135),(.8,110),(1,25)); k=key(t,(0,0),(.25,140),(.55,140),(.8,120),(1,20)); s.legs(p,h,k); return p

# ================= rings
class RingHang(Cal):
    by=11.0
    def props(s,f): return s.rings(f,ay=s.by+14)
class RingPull(RingHang):
    work=('lats','biceps'); cam=(-146,6,(0,2.6,0),23.6,760,720); arrow=(('shoulder.R',),(88,0),1); chin=False
    def pose(s,t):
        k=s.k; A=s.ua+s.fa; top=s.by-ang(0,1.0,1)*k; w0=s.width(0,(22,0))
        cl=(ang(22,-6,t),ang(0,-12,t)); low=s.by-A*.985-1.1; high=s.by-1.55*k
        p=s.body([0,ang(low,high,t),ang(0,-.9 if not s.chin else -1.15,t)],ang(0,14,t),ang(0,-5,t),ang(-4,-14,t),cl)
        gx=ang(1.08*w0,(1.65 if not s.chin else .75)*k,t)
        for d,q in SIDES:
            if s.chin: pn=nrm(mix([-q*.35,0,-1],[0,0,-1],t)); pole=nrm(mix([q*.25,-1,.4],[q*.15,-1,.55],t))
            else: pn=nrm(mix([0,0,1],[-q,0,.0],sm(t,.15,.9))); pole=nrm(mix([q,-.6,0],[q*.45,-1,-.1],t))
            s.put(p,d,[q*gx,s.by,0],nrm(mix([0,1,0],[-q*.12,1,.1],t)),pn,pole)
        s.legs(p,6,ang(18,28,t)); return p
class RingChin(RingPull): chin=True; work=('biceps','lats'); cam=(34,6,(0,2.6,0),23.6,760,720); arrow=(('shoulder.L',),(92,0),1)
class Support(Cal):
    """on top of the rings"""
    work=('delts','triceps','abs'); cam=(24,8,(0,2.6,0),20.0,720,720); by=1.2; out=1.6; fwd=4.2
    def hands(s,p,d,q,x,turn,pole,y=None,z=0.,fd=(0,-1,0)):
        pn=nrm(mix([-q,0,0],[0,0,1],turn)); s.put(p,d,[q*x,s.by if y is None else y,z],fd,pn,pole)
    def top(s,lean=2,clav=(-8,0),x=None,spine=0,neck=0,z=0.):
        x=x or s.width(0,clav)+.22; s.x=x; A=(s.ua+s.fa)*.99; d=np.array([0,-1.,0]); S=s.wr(np.array([x,s.by,0]),d,[-1,0,0])+np.array([0,np.sqrt(A*A-.22**2),z])
        return s.body([0,S[1],S[2]],lean,spine,neck,clav),x
    def props(s,f): return s.rings(f,x=s.x+s.out,ay=s.by+19,az=s.fwd)
class SupportHold(Support):
    def pose(s,t):
        u=sm(t,0,.62); p,x=s.top(ang(-3,2,u),(ang(16,-10,u),0),spine=breathe(t)*.8)
        for d,q in SIDES: s.hands(p,d,q,x,sm(t,.12,.62),[q*ang(0,.2,u),0,-1])
        s.legs(p,ang(14,0,u),ang(30,0,u)); return p
    arrow=None
class RingLSit(Support):
    work=('abs','triceps','delts'); cam=(66,9,(0,-1.2,2.0),16.4,960,720)
    def pose(s,t):
        s.by=s.floor+3.2; u=sm(t,.08,.65); p,x=s.top(ang(0,12,u),(-10,0),spine=ang(0,6,u)+breathe(t),z=ang(0,-.55,u))
        for d,q in SIDES: s.hands(p,d,q,x,.35,[0,0,-1])
        s.legs(p,ang(62,104,u),ang(125,0,u)); return p
    def props(s,f): return s.rings(f,x=s.x+s.out,ay=s.by+19,az=s.fwd)+floor_line(s.floor,-2.5,4.0,3.0)
class RingDip(Support):
    work=('lowchest','triceps'); cam=(52,8,(0,1.7,.1),21.0,720,720); by=1.2; out=3.4; fwd=3.6; arrow=(('shoulder.L',),(96,0),0)
    def pose(s,t):
        k=s.k; u=1-t if False else t; p,x=s.top(2,(-6,4)); A=(s.ua+s.fa)*.99
        p=s.body([0,ang(s.by+1.07+A-.03,s.by+2.55*k,u),ang(0,.8*k,u)],ang(-3,-28,u),0,ang(0,-20,u),(ang(-6,12,u),ang(4,-6,u)))
        for d,q in SIDES: s.hands(p,d,q,x,.6*(1-sm(u,0,.45)),nrm(mix([q*.2,0,-1],[q*.35,.25,-1],u)))
        s.legs(p,ang(4,12,u),ang(30,55,u)); return p
class MuscleUp(Cal):
    work=('lats','lowchest','triceps'); cam=(62,6,(0,5.2,0),29.4,620,720); by=10.0; arrow=(('shoulder.L',),(105,0),1); bar=False; band_=False
    # moments: hang, pull to the chest, lean over, bottom of the dip, lockout
    def S(s,t):
        k=s.k; A=(s.ua+s.fa)*.99; h=s.by
        return (key(t,(0,h-A-1.05),(.32,h-1.75*k),(.42,h-.35*k),(.5,h+.85*k),(.58,h+1.7*k),(.7,h+2.4*k),(1,h+A+1.0)),
                key(t,(0,0),(.32,-1.6*k),(.42,-1.8*k),(.5,-1.35*k),(.58,-.2*k),(.7,.75*k),(1,.05)))
    def pose(s,t):
        k=s.k; y,z=s.S(t); w=s.width(0,(0,0))
        p=s.body([0,y,z],key(t,(0,0),(.32,14),(.5,-20),(.68,-30),(1,-3)),key(t,(0,0),(.32,4),(1,0)),key(t,(0,-6),(.32,-20),(.68,-12),(1,0)),(key(t,(0,22),(.32,-4),(1,-6)),0))
        x=(w+.25) if s.bar else key(t,(0,w*1.05),(.32,w*.72),(.5,w*1.05),(1,w+.22))
        for d,q in SIDES:
            pole=key(t,(0,[q,-.5,0]),(.32,[q*.35,-1,.1]),(.5,[q*.5,-.2,-1]),(.68,[q*.3,.3,-1]),(1,[q*.1,0,-1]))
            fd=key(t,(0,[0,1,.0]),(.32,[0,.9,.45]),(.5,[0,-.3,1]),(.68,[0,-.95,.3]),(1,[0,-1,0]))
            if s.bar: pn=key(t,(0,[0,0,1]),(.32,[0,-.45,.9]),(.5,[0,-1,.3]),(.68,[0,-.3,-1]),(1,[0,0,-1]))
            else: pn=key(t,(0,[0,0,1]),(.32,[-q,0,.3]),(1,[-q,0,0]))
            # false grip on the rings: the wrist already sits over the ring
            s.put(p,d,[q*x,s.by,0],fd,pn,pole)
        s.legs(p,key(t,(0,14),(.32,34),(.5,40),(.68,26),(1,4)),key(t,(0,80),(.32,45),(.68,40),(1,10))); return p
    def props(s,f): return s.rings(f,ay=s.by+19)
class BarMU(MuscleUp):
    bar=True; cam=(64,4,(0,5.0,0),29.6,620,720)
    def props(s,f): return [cyl([-7.0,s.by,0],[7.0,s.by,0],.19)]+[box([q*7.0,(s.by+.6+s.floor)/2,0],[.5,s.by+.6-s.floor,.5]) for q in(1,-1)]+[box([q*7.0,s.floor+.2,0],[.8,.4,4.4]) for q in(1,-1)]
class BandMU(BarMU):
    cam=(56,4,(0,5.2,0),30.8,620,720)
    def pose(s,t):
        p=BarMU.pose(s,t); s.legs(p,key(t,(0,20),(.32,44),(.5,48),(.68,30),(1,8)),key(t,(0,8),(.32,24),(.68,28),(1,4)),d='.L'); s.legs(p,key(t,(0,0),(.32,20),(1,0)),key(t,(0,75),(1,70)),d='.R'); return p
    def props(s,f):
        a=f.r.info['ankle.L']; foot=a+np.array([0,-.85,.55]); o=BarMU.props(s,f)
        return o+[tube([[x*1.0,s.by,0],mix([x,s.by,0],foot+X*x*.55,.5),foot+X*x*.6,foot+np.array([0,-.15,0]) ],.11,8) for x in(1.0,.25)]
class RingPush(Lean):
    work=('chest','triceps','abs'); cam=(58,14,(0,-5.0,-2.6),14.2,1100,720); arrow=(('shoulder.R',),(0,-110),0)
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.985; wy=s.floor+2.0; x0=s.width(270,(0,6)); p=s.line(ang(wy+A,s.floor+3.45,t),ang(.1,.5,t),ang(4,0,t),-16,(0,ang(10,-12,t))); x=ang(x0+.05,x0*1.45,t); s.x=x
        for d,q in SIDES: s.put(p,d,[q*x,s.floor+.95,0],[0,-1,.05],[-q,0,.0],nrm([q*ang(.15,.8,t),ang(0,.35,t),-1]))
        return p
    def props(s,f): return s.rings(f,x=s.x*.95,ay=s.floor+20,az=.0)+floor_line(s.floor,-8.6,3.0,3.0)
class Leaner(Cal):
    """feet on the floor, body in one line, hands in the rings; b: lean, + forwards, - backwards"""
    work=('lats',); toes=False
    def line(s,b,z0=0.,neck=0,clav=(0,0),spine=0):
        a0=np.array([0,s.floor+.82,z0]); R=rot(X,b); p={'rootR':R,'neck':neck,'clav':clav,'spine':spine,'curl':85}
        p['root']=a0+R@np.array([0,s.root[1]-s.ank,0])
        for d,q in SIDES:
            p['foot'+d]=a0+np.array([q*.85,0,0]); p['knee'+d]=nrm(R@Z); p['footR'+d]=rot(Y,q*5)
            if b>25: l=min(1,(b-25)/30); p['footR'+d]=rot(X,45*l); p['toe'+d]=-45*l; p['foot'+d]=a0+np.array([q*.85,1.0*l,0])
        s.moveto_ankle(p,a0); return p
    def moveto_ankle(s,p,a0): pass
    def S(s,p,d): return s.probe(p)[d]
    def hand(s,p,d,W,fd,pn,pole): p['hand'+d]=np.asarray(W,float); fd=nrm(fd); pn=np.asarray(pn,float); p['grip'+d]=(fd,nrm(pn-fd*(pn@fd))); p['elbow'+d]=nrm(pole)
    def B(s,p,v): return p['rootR']@np.asarray(v,float)
    def floor_(s): return floor_line(s.floor,s.fz[0],s.fz[1],3.0)
    def props(s,f): return s.rings(f,x=s.ax,ay=s.floor+21,az=s.az)+s.floor_()
    ax=1.6; az=0.; fz=(-3,3)
class FacePullR(Leaner):
    work=('rear','traps'); cam=(132,11,(0,-.1,-.2),20.2,840,720); arrow=(('palm.R',),(0,-70),1); fz=(-5,3); az=3.6
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.985
        def at(u):
            p=s.line(ang(-23,-9,u),1.0,neck=ang(14,6,u),clav=(ang(0,6,u),ang(10,-14,u))); o=s.probe(p); return p,o
        p0,o0=at(0); p1,o1=at(1); p,o=at(t)
        for d,q in SIDES:
            S0=o0[d]; u0=nrm([-q*.12,.14,1]); W0=S0+u0*A
            W1=o1[d]+np.array([q*.95*k,1.45*k,1.05*k]); W=mix(W0,W1,t)+np.array([q*.35*np.sin(np.pi*t),0,0])
            s.hand(p,d,W,nrm(mix(u0,[-q*.35,.8,-.45],t)),nrm(mix([-q,0,0],[-q*.2,0,1],t)),nrm(mix([q,0,-.3],[q,.2,-.25],t)))
        return p
class CurlR(Leaner):
    work=('biceps',); cam=(70,9,(0,.6,-1.0),20.4,840,720); arrow=(('palm.L',),(-10,-75),1); fz=(-6,3); az=4.0
    def pose(s,t):
        k=s.k; ud=lambda p,q: nrm(s.B(p,[q*.08,.2,1]))
        b=ang(-24,-12,t); p=s.line(b,1.6*k,neck=ang(14,0,t),clav=(2,4)); o=s.probe(p)
        for d,q in SIDES:
            u=ud(p,q); a=np.radians(ang(2,128,t)); n=nrm(np.cross(u,[1,0,0])); n=n if n[1]>0 else -n; f=u*np.cos(a)+n*np.sin(a)
            E=o[d]+u*s.ua*.99; s.hand(p,d,E+f*s.fa,f,n*np.cos(a)-u*np.sin(a),nrm([q*.25,-1,.2]))
        return p
class TriExtR(Leaner):
    work=('triceps',); cam=(76,8,(0,.0,1.6),20.4,900,720); arrow=(('head',),(0,0),1); fz=(-4,7); az=4.4
    def pose(s,t):
        k=s.k; p=s.line(ang(17,34,t),-2.4*k,neck=ang(-4,-12,t),clav=(ang(6,18,t),4)); o=s.probe(p); s.head=o['head']+np.array([0,.3,.9])
        for d,q in SIDES:
            u=nrm(s.B(p,nrm([0,ang(-.12,.62,t),1]))); E=o[d]+u*s.ua*.99; a=np.radians(ang(1,122,t)); n=nrm(np.cross([1,0,0],u)); n=n if n[1]>0 else -n; f=u*np.cos(a)+n*np.sin(a)
            W=E+f*s.fa; W[0]=W[0]-q*.1*t; s.hand(p,d,W,f,[-q,0,0],nrm([q*.2,-.3,1]))
        return p
    arrow=(('shoulder.L',),(20,-105),1)
class FlyR(Leaner):
    work=('chest',); cam=(30,13,(0,-.8,.6),19.6,900,720); arrow=(('palm.L','palm.R'),(0,-55),1); fz=(-4,5); az=3.4
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.975; p=s.line(ang(17,31,t),-2.6*k,neck=ang(-8,-14,t),clav=(ang(0,0,t),ang(10,-12,t))); o=s.probe(p)
        for d,q in SIDES:
            a=np.radians(ang(3,76,t)); dr=nrm(s.B(p,[q*np.sin(a),-.12,np.cos(a)])); r=A*ang(.985,.95,t); W=o[d]+dr*r
            inw=s.B(p,[-q*np.cos(a),0,np.sin(a)]); s.hand(p,d,W,dr,inw,nrm(s.B(p,[q*.3,-1,-.6])))
        return p
    ax=2.2
class RowR(Cal):
    work=('lats','traps'); cam=(68,11,(0,-4.0,-.6),15.6,1040,720); arrow=(('shoulder.L',),(0,-105),1)
    def pose(s,t):
        k=s.k; T=s.sh[1]-s.ank; a0=np.array([0,s.floor+.75,6.4*k]); A=(s.ua+s.fa)*.975
        th0=np.arcsin((s.floor+3.5*k-a0[1])/T); th1=np.arcsin((s.floor+6.6*k-a0[1])/T)
        def at(u):
            th=ang(th0,th1,u); R=rot(X,-90+np.degrees(th)); p={'rootR':R,'neck':10,'curl':85,'clav':(0,ang(10,-14,u))}; p['root']=a0+R@np.array([0,s.root[1]-s.ank,0])
            for d,q in SIDES: p['foot'+d]=a0+np.array([q*.75,0,0]); p['footR'+d]=rot(X,-62); p['knee'+d]=nrm(R@Z)
            return p,s.probe(p)
        p0,o0=at(0); p1,o1=at(1); p,o=at(t); R1=p1['rootR']; s.x=abs(o0['.L'][0])+.1
        for d,q in SIDES:
            W0=o0[d]+Y*A+np.array([q*.1,0,0]); W1=o1[d]+R1@np.array([q*.35,-2.0*k,1.1*k]); W=mix(W0,W1,t); W[2]+=.0
            fd=nrm(mix([0,1,0],R1@np.array([0,0,1]),t)); pn=np.array([-q,0,0])
            p['hand'+d]=W; p['grip'+d]=(fd,nrm(pn-fd*(pn@fd))); p['elbow'+d]=nrm(mix(R1@np.array([q*1,-.4,-.2]),R1@np.array([q*.4,-.45,-1]),t))
        s.az=o0['.L'][2]; return p
    def props(s,f): return s.rings(f,x=s.x,ay=s.floor+21,az=s.az)+floor_line(s.floor,-7.6,7.6*s.k,3.0)
class HamR(Cal):
    work=('hams','glutes'); cam=(74,13,(0,-5.6,1.2),14.0,1320,720); arrow=(('ankle.L',),(0,-80),1)
    def pose(s,t):
        k=s.k; sy=s.floor+1.25*k; sz=-4.6*k; T=s.sh[1]-s.hip[1]; ay=s.floor+2.0
        a=np.radians(ang(8,30,t))   # shoulders -> hips
        p=s.body([0,sy,sz],90-np.degrees(a)*-1 if False else 90+np.degrees(a),0,ang(12,26,t),(0,0))
        H=(s.hipw(p,'.L')+s.hipw(p,'.R'))/2; L=s.leg+s.shin
        z0=H[2]+np.sqrt(max(1,(L*.992)**2-(H[1]-ay)**2)); z1=H[2]+1.7*k; az=ang(z0,z1,t); s.fz_=az
        for d,q in SIDES:
            p['foot'+d]=np.array([q*.85,ay,az]); p['knee'+d]=np.array([q*.05,1,.3]); p['footR'+d]=rot(X,-70)
            o=s.probe(p); S=o[d]; W=np.array([q*(abs(S[0])+1.0*k),s.floor+.45,sz+(s.ua+s.fa)*.9])
            vv=W-S; vv*=min(1,(s.ua+s.fa)*.99/np.linalg.norm(vv)); p['hand'+d]=S+vv; p['grip'+d]=(nrm([q*.1,0,1]),np.array([0,-1.,0])); p['elbow'+d]=nrm([q,.3,0])
        p['curl']=8; return p
    def props(s,f):
        o=[]
        for d,q in SIDES: a=f.r.info['ankle'+d]; o+=s.ring1(a+np.array([0,-.62,0]),X,np.array([q*.85,s.floor+19,a[2]+.0]),r=.8)
        return o+floor_line(s.floor,-9.0*s.k,6.6*s.k,3.0)
class RollR(Leaner):
    work=('abs','lats'); cam=(76,9,(0,-1.2,4.2),19.4,1040,720); arrow=(('palm.L',),(10,-55),1); fz=(-3,12); az=4.0; ax=1.6
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.985; b=ang(13,66,t); p=s.line(b,-4.0*k,neck=ang(-4,-16,t),clav=(ang(0,22,t),4),spine=ang(3,5,t)); o=s.probe(p)
        for d,q in SIDES:
            a=np.radians(ang(146,97,t)); u=np.array([0,np.cos(a),np.sin(a)]); W=o[d]+u*A
            s.hand(p,d,W,u,[-q,0,0],nrm([q*.5,0,-1]) if t<.5 else nrm([q*.5,-1,0]))
        return p
    def props(s,f): return s.rings(f,x=s.ax,ay=s.floor+21,az=s.az*s.k)+floor_line(s.floor,-6*s.k,11.5*s.k,3.0)

# ================= bench and pole
class Dragon(Cal):
    work=('abs','lats'); cam=(78,8,(0,.7,.6),19.8,960,720); arrow=(('ankle.L',),(60,-30),0)
    def pose(s,t):
        k=s.k; by=-4.4; top=by+.3; S=np.array([0,top+.95*k,-3.3]); ph=ang(72,9,t)  # body line above the bench, degrees
        p=s.body(S,90+ph,ang(4,0,t),ang(34,22,t),(10,0)); s.legs(p,0,0); s.by=by; o=s.probe(p)
        for d,q in SIDES:
            c=np.array([q*.85*k,by-.25,S[2]-2.6*k]); R=o['hR']
            s.put(p,d,c,nrm([-q*.7,0,.6]),[0,1,0],[q*.5,1,-.4])
        return p
    def props(s,f): fl=s.floor; return bench(fl,y=s.by,z0=-6.8*s.k,z1=2.2,w=1.9)
class Flag(Cal):
    work=('obliques','delts','lats'); cam=(8,7,(0,1.0,0),19.0,1020,720); px=-6.0
    def flag(s,u,low):
        """u: 0 = hips low, 1 = body level"""
        k=s.k; A=(s.ua+s.fa)*.997; px=s.px*k; y=3.0
        tilt=ang(low,0,u); d=nrm([np.cos(np.radians(tilt)),-np.sin(np.radians(tilt)),0]); R=ori(d,Z)
        p={'rootR':R,'neck':0,'clav':(10,0),'curl':85,'root':np.array([0.,0,0]),'side':0}
        S=np.array([px+3.7*k,y,0]); s.moveto(p,S); o=s.probe(p); s.S=S
        for dd,q in SIDES:
            Sd=o[dd]; dx=px-Sd[0]; hy=Sd[1]+q*np.sqrt(max(1,(A*.99+.45)**2-dx*dx))
            c=np.array([px,hy,0]); v=nrm(c-Sd); W=Sd+v*np.linalg.norm(c-Sd)*0+v*min(A,np.linalg.norm(c-Sd)-.8)
            p['hand'+dd]=W; fd=nrm([-1,q*.15,0]); p['grip'+dd]=(fd,np.array([0,0,-1.])); p['elbow'+dd]=nrm([0,q*.2,-1])
        return p
    def props(s,f):
        x=s.px*s.k-.05; fl=s.floor; return [cyl([x,fl,-.25],[x,fl+22,-.25],.3),box([x,fl+.2,-.25],[2.6,.4,2.6])]
class TuckFlag(Flag):
    cam=(14,8,(-1.6,.2,0),19.2,860,720)
    def pose(s,t):
        u=sm(t,0,.65); p=s.flag(u,42); p['side']=-breathe(t)*.8
        R=p['rootR']; dn=R@-Y; fr=R@Z; v=sm(t,.05,.55)
        for d,q in SIDES:
            # knees come towards the chest, a little below it so that the tuck is seen
            td=nrm(mix(dn,-dn*.55-Y*.62+fr*.55,v)+fr*.02+Z*q*.08); sd=nrm(mix(dn,dn*.9-Y*.45-fr*.1,v))
            s.leg2(p,d,td,sd,toe=nrm(fr-sd*(fr@sd)),pole=fr); p['footR'+d]=p['footR'+d]@rot(X,30)
        return p
class FullFlag(Flag):
    cam=(8,7,(1.4,1.6,0),19.4,1080,720)
    def pose(s,t):
        u=sm(t,0,.65); p=s.flag(u,48); p['side']=-breathe(t)*.6; h=ang(100,0,sm(t,0,.6)); k=ang(115,0,sm(t,0,.6)); s.legs(p,h*.8,k,point=40); return p

ALL.update({'active-hang':ActiveHang,'dead-hang':DeadHang,'arch-hang':ArchHang,'l-sit-pull-up':LSitPull,
 'handstand-push-up':HSPU,'wall-handstand-push-up':WallHSPU,'wall-handstand-hold':WallHold,'freestanding-handstand':FreeHand,
 'l-sit-hold':LSit,'pseudo-planche-push-up':Pseudo,'planche-lean':Lean,'frog-stand':Frog,'tuck-planche':Tuck,'adv-tuck-planche':AdvTuck,'straddle-planche':Straddle,'full-planche':Full,
 'tuck-front-lever':TuckFL,'adv-tuck-front-lever':AdvFL,'one-leg-front-lever':OneFL,'straddle-front-lever':StradFL,'full-front-lever':FullFL,
 'skin-the-cat':SkinCat,'tuck-back-lever':TuckBL,'adv-tuck-back-lever':AdvBL,'straddle-back-lever':StradBL,'full-back-lever':FullBL,
 'ring-pull-up':RingPull,'ring-chin-up':RingChin,'ring-support-hold':SupportHold,'ring-l-sit':RingLSit,'ring-dip':RingDip,'ring-muscle-up':MuscleUp,'bar-muscle-up':BarMU,'band-muscle-up':BandMU,
 'ring-push-up':RingPush,'ring-face-pull':FacePullR,'ring-bicep-curl':CurlR,'ring-tricep-extension':TriExtR,'ring-chest-fly':FlyR,'ring-row':RowR,'ring-hamstring-curl':HamR,'ring-ab-rollout':RollR,
 'dragon-flag':Dragon,'tuck-human-flag':TuckFlag,'human-flag-hold':FullFlag})
