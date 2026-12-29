from props import *
from kit_gc import *

# ---------- hinges
class Hng(Kit):
    work=('hams','glutes'); cam=(58,8,(0,-.4,.3),20.0,900,720); arrow=(('bar',),(110,0),0)
    lean=(2,72); knee=(.993,.955); zb=(0,-2.1); w=1.15; out=9; bend=(0,-3)
    def hinge(s,p,t):
        k=s.k; p['rootR']=rot(X,ang(*s.lean,t)); p['spine']=ang(*s.bend,t); p['neck']=ang(0,-26,t); p['curl']=85; s.stand(p,s.w*k,0,s.out)
        L=(s.leg+s.shin)*ang(*s.knee,t); z=ang(*s.zb,t)*k; dx=abs(p['foot.L'][0]-s.hip[0]); s.put_hip(p,[0,s.ank+np.sqrt(max(1,L*L-z*z-dx*dx)),z])
    def hang(s,p,t,gx,zt,palm=None,dy=0):
        """straight arms down to the hands at x = +-gx, z = zt"""
        o=s.probe(p); S=o['.L']; A=(s.ua+s.fa)*.985; dz=np.clip(zt-S[2],-A*.9,A*.9); dx=gx-S[0]; y=S[1]-np.sqrt(max(.5,A*A-dz*dz-dx*dx))-.72
        for d,q in SIDES: s.grip(p,d,np.array([q*gx,y,zt]),nrm(np.array([0,-1,dz/A])),-Z if palm is None else np.array([-q,0,0])); p['elbow'+d]=np.array([q*.3,0,-1])
        s.bar=np.array([0,y,zt])
class GoodMorning(Hng):
    lean=(3,82); zb=(0,-2.0); knee=(.99,.962); cam=(66,8,(0,-.2,.3),20.2,900,720); arrow=(('bar',),(30,-84),0); zfix=None
    def pose(s,t):
        k=s.k; p={}; s.hinge(p,t); p['clav']=(6,-14); o=s.probe(p); bar=o['s1R']@(s.j['spine01']+np.array([0,.66*k,-1.22*k]))+o['s1t']; bar[0]=0
        if s.zfix is not None: dz=s.zfix-bar[2]; p['root']=p['root']+Z*dz; bar=bar+Z*dz
        s.bar=bar; up=rot(X,ang(*s.lean,t))@Y; fw=rot(X,ang(*s.lean,t))@Z
        for d,q in SIDES: s.grip(p,d,bar+np.array([q*3.6*k,0,0]),nrm(up*.95-fw*.12),nrm(fw+up*.1)); p['elbow'+d]=nrm(-up-fw*.55+X*q*.25)
        return p
    def props(s,f): return barbell(s.bar,X,r=1.55)
class SmithGoodMorning(GoodMorning):
    zfix=-.2; cam=(60,9,(0,-.2,0),20.0,920,720)
    def props(s,f): return [q for q in smith(s.bar,s.floor,h=17.) if True][:1]+plate(s.bar+X*6.6,X,1.55,.45)+plate(s.bar-X*6.6,X,1.55,.45)+[box([q*5.4,s.floor+8.5,s.bar[2]],[.3,17,.3]) for q in(1,-1)]+[box([q*5.4,s.floor+.2,s.bar[2]],[.8,.4,5.]) for q in(1,-1)]
class Sumo(Hng):
    work=('glutes','adductors','hams'); cam=(30,10,(0,-1.0,.4),19.4,900,720); arrow=(('bar',),(0,0),0)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':ang(0,-30,t),'spine':ang(0,-4,t),'clav':(-4,0)}; lean=ang(2,57,t); p['rootR']=rot(X,lean); out=ang(24,36,t); s.stand(p,3.0*k,0,out)
        for d,q in SIDES: p['knee'+d]=nrm(np.array([q*ang(.45,.95,t),0,1]))
        A=(s.ua+s.fa)*.98; low=s.floor+2.15+.62; dx=abs(3.0*k-s.hip[0]); top=s.ank+np.sqrt(((s.leg+s.shin)*.992)**2-dx*dx)
        s.put_hip(p,[0,top,0]); o=s.probe(p); hi=o['.L'][1]-s.put_dy(A,1.2*k-o['.L'][0]); y=ang(hi,low,t); p['root']=p['root']*0
        s.put_hip(p,[0,0,ang(0,-1.7,t)*k]); o=s.probe(p); S=o['.L']; zt=ang(1.3*k,.75*k,t); dz=np.clip(zt-S[2],-A*.8,A*.8); Sy=y+.72+np.sqrt(A*A-dz*dz-(1.2*k-S[0])**2); p['root']=p['root']+Y*(Sy-S[1])
        for d,q in SIDES: s.grip(p,d,np.array([q*1.2*k,y,zt]),nrm(np.array([0,-1,dz/A])),-Z); p['elbow'+d]=np.array([q*.3,0,-1])
        s.bar=np.array([0,y,zt]); return p
    def put_dy(s,A,dx): return np.sqrt(A*A-dx*dx)+.72
    def props(s,f): return barbell(s.bar,X)
class RackPull(Hng):
    work=('glutes','hams','erectors'); lean=(2,56); knee=(.993,.93); zb=(0,-1.9); cam=(48,9,(0,-.4,.2),20.0,900,720); arrow=(('bar',),(130,0),0)
    def pose(s,t):
        k=s.k; p={'clav':(-5,ang(8,8,t))}; s.hinge(p,t); s.hang(p,t,1.95*k,ang(1.3*k,.75*k,t)); return p
    def props(s,f):
        fl=s.floor; k=s.k; e=RackPull(s.f); e.pose(1); y=e.bar[1]-.34; z=e.bar[2]; o=[]
        for q in(1,-1): x=q*4.6*k; o+=[box([x,(fl+y+1.4)/2,z-1.1],[.4,y+1.4-fl,.4]),box([x,(fl+y+1.4)/2,z+1.1],[.4,y+1.4-fl,.4]),cyl([x,y,z-1.4],[x,y,z+1.4],.2),box([x,fl+.2,z],[.9,.4,4.8])]
        return barbell(s.bar,X)+o
class SmithRdl(Hng):
    lean=(2,74); cam=(60,8,(0,-.4,.3),20.6,920,720); arrow=(('bar',),(120,0),0); zt=1.05
    def pose(s,t):
        k=s.k; p={'clav':(-6,ang(0,8,t))}; s.hinge(p,t)
        s.hang(p,t,1.95*k,s.zt*k); return p
    def props(s,f): return smith(s.bar,s.floor,h=17.)
class DbRdl(Hng):
    lean=(2,76); arrow=(('bar',),(120,0),0); cam=(46,9,(0,-.4,.3),19.8,880,720)
    def pose(s,t):
        k=s.k; p={'clav':(-6,ang(0,8,t))}; s.hinge(p,t); s.hang(p,t,1.55*k,ang(1.35*k,.85*k,t)); return p
    def props(s,f): return [q for d in('.L','.R') for q in dumbbell(f.r.info["palm"+d],X,L=.45,r=.6,w=.5)]
class BwRdl(Hng):
    lean=(2,72); arrow=(('palm.L',),(110,0),0); cam=(66,8,(0,-.6,0),19.2,860,720)
    def pose(s,t):
        k=s.k; p={'clav':(-6,ang(0,6,t))}; s.hinge(p,t); o=s.probe(p); p['curl']=15
        for d,q in SIDES:
            H=s.hipw(p,d); F=p['foot'+d]; c=mix(H,F,ang(.2,.62,t))+np.array([q*.1,0,ang(1.05,.8,t)*k]); s.grip(p,d,c,nrm(-Y+Z*.12),nrm(-Z)); p['elbow'+d]=np.array([q*.5,.1,-1]); s.bar=c
        return p
    def props(s,f): return []
class ToeTouch(Hng):
    lean=(2,98); bend=(0,38); zb=(0,-1.7); knee=(.99,.962); arrow=(('palm.L',),(-95,-10),1); cam=(70,8,(0,-.6,.4),19.6,900,720)
    def pose(s,t):
        k=s.k; p={'clav':(0,ang(0,8,t))}; s.hinge(p,t); p['neck']=ang(0,6,t); p['curl']=15; o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; lo=np.array([q*1.3*k,s.floor+.9,1.5*k]); hi=S+np.array([q*.45,-(s.ua+s.fa)*.985,.05]); v=mix(hi,lo,t)-S; L=np.linalg.norm(v); A=(s.ua+s.fa)*.985
            s.reach(p,d,S+v*min(1,A/L),np.array([q*.3,0,-1]),nrm(v+Z*ang(0,.6,t)),np.array([-q,0,-.3]))
        return p
    def props(s,f): return []
# ---------- bridges and thrusts
class BarBridge(HipThrust): bench=False; cam=(58,13,(0,-5.6,.6),13.2,1040,720); arrow=(('bar',),(0,-120),1)
class SmithThrust(HipThrust):
    cam=(60,12,(0,-3.6,.4),16.6,980,720)
    def props(s,f): fl=s.floor; z=s.bar[2]; return HipThrust.props(s,f)+[box([q*5.6,fl+7,z],[.3,14,.3]) for q in(1,-1)]+[box([q*5.6,fl+.2,z],[.8,.4,5.]) for q in(1,-1)]+[box([0,fl+14,z],[11.5,.3,.3])]
def dbhips(s,p):
    s.bar=s.bar+Y*.12
    for d,q in SIDES: s.grip(p,d,s.bar+np.array([q*1.0*s.k,0,0]),nrm(Z-Y*.5),np.array([-q,-.3,0])); p['elbow'+d]=np.array([q*1,-.1,-.5])
class DbThrust(HipThrust):
    cam=(48,14,(0,-4.4,.4),15.0,1000,720)
    def pose(s,t): p=HipThrust.pose(s,t); dbhips(s,p); return p
    def props(s,f): return dumbbell(s.bar,X,L=1.0,r=.95,w=.6)+HipThrust.props(s,f)[len(barbell(s.bar,X,r=2.0)):]
class DbBridge(DbThrust): bench=False; cam=(52,17,(0,-6.0,.6),12.6,1040,720); arrow=(('bar',),(0,-120),1)
class OneLegBridge(GluteBridge,Kit):
    cam=(72,10,(0,-4.2,.6),16.2,1040,720)
    def pose(s,t):
        p=GluteBridge.pose(s,t); H=s.T(p,[0,s.hip[1],s.hip[2]]); R=p['rootR']; up=nrm(np.array([0,.82,.57])); s.leg2(p,'.R',up,up,toe=np.array([0,.57,-.82])*-1,pole=np.array([0,1,-.5])); return p
class March(GluteBridge,Kit):
    cyclic=True; arrow=None; cam=(62,13,(0,-5.6,.6),13.2,1040,720)
    def pose(s,t):
        p=GluteBridge.pose(s,1); a=np.sin(2*np.pi*t)
        for d,u in(('.L',max(0,a)),('.R',max(0,-a))):
            if u<=0: continue
            u=u**.6; H=s.hipw(p,d); K0=None; F0=p['foot'+d].copy(); F1=H+np.array([0,s.shin*.55,s.leg*.3]); p['foot'+d]=mix(F0,F1,u); g=1 if d=='.L' else -1; p['knee'+d]=nrm(mix(nrm(p['knee'+d]),nrm(np.array([g*.1,1,.25-.6*u])),u)); p['footR'+d]=rot(Y,g*12*(1-u))@rot(X,25*u)
        return p
class BenchHipExt(HipThrust,Kit):
    bar_=False; cam=(62,13,(0,-4.4,.0),15.0,1000,720); arrow=(('hip',),(0,-130),1)
    def pose(s,t):
        p=HipThrust.pose(s,t)
        for d,q in SIDES: s.reach(p,d,np.array([q*3.2*s.k,s.by+.62,-3.9]),np.array([q*.5,.4,-1]),np.array([q*.25,-.05,1]),-Y)
        p['curl']=8; return p
class FrogPump(GluteBridge,Kit):
    cam=(20,44,(0,-6.0,.4),13.6,1040,720); arrow=(('hip',),(0,-150),1); work=('glutes',)
    def pose(s,t):
        p=GluteBridge.pose(s,t); H=s.T(p,[0,s.hip[1],s.hip[2]]); z=p['root'][2]+s.sh[1]*0; hz=s.hipw(p,'.L')[2]
        for d,q in SIDES: s.legto(p,d,np.array([q*.42,s.floor+.75,-3.4+(s.sh[1]-.75*s.k-s.root[1])+s.leg*.47]),np.array([q*1,.6,.1])); p['footR'+d]=rot(Z,-q*78)
        return p
class MachineThrust(HipThrust):
    cam=(56,12,(0,-4.2,.3),15.4,1000,720); arrow=(('bar',),(0,-96),1)
    def pose(s,t):
        p=HipThrust.pose(s,t)
        for d,q in SIDES: s.grip(p,d,s.bar+np.array([q*2.3*s.k,.1,0]),nrm(Z-Y*.1),-Y)
        return p
    def props(s,f):
        fl=s.floor; b=s.bar; o=[cyl(b-X*1.5,b+X*1.5,.52,28),cyl(b-X*3.4,b+X*3.4,.16)]
        for q in(1,-1):
            x=q*3.3; a=np.array([x,b[1],b[2]]); pv=np.array([x,fl+1.1,-5.8]); w=pv+(a-pv)*.62
            o+=[cyl(pv,a,.2),cyl(pv-X*.2,pv+X*.2,.45,24),box([x,fl+.6,-5.8],[.5,1.0,.6]),box([x,fl+.15,-2.6],[.6,.3,8.0])]+plate(w+X*q*.45,X,1.25,.4)
        return o+HipThrust.props(s,f)[len(barbell(s.bar,X,r=2.0)):]
ALL.update({'barbell-glute-bridge':BarBridge,'smith-machine-hip-thrust':SmithThrust,'dumbbell-hip-thrust':DbThrust,'dumbbell-glute-bridge':DbBridge,'single-leg-glute-bridge':OneLegBridge,'glute-bridge-march':March,'glute-focused-back-extension':BenchHipExt,'frog-pump':FrogPump,'machine-hip-thrust':MachineThrust})
# ---------- lying on the side (head to the left of the picture, left leg on top)
class SideLie(Kit):
    work=('abductors','glutes'); cam=(12,20,(.4,-5.6,.3),12.6,1120,720); arrow=(('ankle.L',),(0,-70),1); a=(2,42); tilt=80; fwd=0
    def base(s,p):
        k=s.k; p['rootR']=rot(Z,s.tilt); p['root']=np.array([0,s.floor+1.62*k,0]); p['neck']=0; p['side']=0
        o=s.probe(p); S=o['.R']; 
        s.arm2(p,'.R',S,[-1,(s.floor+.45-S[1])/s.ua,.15],[.55,.62,.25],[0,0,-1],pole=[-1,-.3,.3]); p['curl']=15
        s.grip(p,'.R',o['head']+np.array([.1,-.55,.25]),[1,.25,0],[0,1,0]); p['elbow.R']=np.array([-1,-.4,.4])
        h=s.T(p,[0,s.hip[1],s.hip[2]]); S=o['.L']; W=np.array([S[0]+.5,s.floor+.55,S[2]+1.9*k]); s.reach(p,'.L',W,[.6,.3,1],[1,-.1,.1],[0,-1,0])
        return o
    def low(s,p):
        H=s.hipw(p,'.R'); K=s.floor+.55; d=np.array([1,(s.floor+.62-H[1])/(s.leg+s.shin),0]); s.leg2(p,'.R',d,d,toe=[0,0,1])
    def pose(s,t):
        p={}; s.base(p); s.low(p); a=np.radians(ang(*s.a,t)); d=[np.cos(a),np.sin(a),0]; s.leg2(p,'.L',d,d,toe=[0,0,1]); return p
    def props(s,f): return []
class SideAbd(SideLie): pass
class SideRaise(SideLie): a=(2,52); cam=(28,16,(.4,-4.8,.3),14.2,1120,720)
class Clam(SideLie):
    work=('glutes','abductors'); cam=(24,30,(0,-6.4,.8),10.8,1040,720); arrow=(('knee.L',),(36,-44),1)
    def pose(s,t):
        p={}; s.base(p); k=s.k
        H=s.hipw(p,'.R'); F=H+np.array([(s.leg+s.shin)*.69,0,-.2]); F[1]=s.floor+.62*k; s.legto(p,'.R',F,[-.2,-.05,1]); p['footR.R']=ori([.7,0,-.7],[0,0,1])
        a=np.radians(ang(2,58,t)); HL=s.hipw(p,'.L'); FL=F+np.array([0,.75*k,0]); axis=nrm(FL-HL); v=rot(axis,1) ; fw=nrm(Z-axis*(Z@axis)); up=nrm(Y-axis*(Y@axis)); pole=fw*np.cos(a)+up*np.sin(a); s.legto(p,'.L',FL,pole); p['footR.L']=ori([.7,0,-.7],[0,np.sin(a)*.4,1]); return p
# ---------- on all fours
class Donkey(Kit):
    work=('glutes',); cam=(78,10,(0,-4.2,-1.2),14.4,1080,720); arrow=(('ankle.L',),(-52,-34),1)
    def pose(s,t):
        p={}; fours(s,p); ph=np.radians(ang(0,96,t)); s.leg2(p,'.L',[.03,-np.cos(ph),-np.sin(ph)],[0,np.sin(ph)-.03*(1-t),-np.cos(ph)],toe=[0,-1,0]); p['footR.L']=rot(X,ang(160,184,t)); return p
    def props(s,f): return []
class Hydrant(Kit):
    work=('glutes','abductors'); cam=(162,17,(.9,-5.0,-.6),13.0,1000,720); arrow=(('knee.L',),(46,-30),1)
    def pose(s,t):
        p={}; fours(s,p); a=np.radians(ang(1,62,t)); s.leg2(p,'.L',[np.sin(a),-np.cos(a),0],[0,-.03,-1],toe=[0,-1,0],pole=[np.sin(a),-np.cos(a),.9]); p['footR.L']=rot(Z,np.degrees(a))@rot(X,160); return p
    def props(s,f): return []
# ---------- standing on one leg (the left one), the right leg goes back
class OneLeg(Kit):
    lean=(3,80); roll=(0,0); work=('hams','glutes')
    def base(s,p,t):
        k=s.k; lean=ang(*s.lean,t); A=rot(X,lean); R=rot(A@Y,ang(*s.roll,t))@A; p['rootR']=R; p['neck']=ang(0,-20,t)
        F=np.array([.7*k,s.ank,0]); p['foot.L']=F; p['footR.L']=rot(Y,4); p['knee.L']=np.array([.05,0,1])
        L=(s.leg+s.shin)*ang(.99,.965,t); hz=ang(0,-.9,t)*k; H=np.array([.85*k,s.ank+np.sqrt(L*L-hz*hz),hz]); p['root']=H-R@(np.array([s.hip[0],s.hip[1],s.hip[2]])-s.root)
        return R
    def free(s,p,t,R):
        d=R@np.array([0,-1,0]); d=nrm(d+np.array([0,0,-.12*(1-t)])); b=nrm(d+R@np.array([0,0,-.28])); s.leg2(p,'.R',d,b,toe=R@Z,pole=R@Z)
class Airplane(OneLeg):
    work=('glutes',); lean=(72,72); roll=(-26,42); cam=(34,12,(0,-1.2,-.6),18.0,940,720); arrow=(('palm.R',),(-52,0),1)
    def pose(s,t):
        p={'curl':10}; R=s.base(p,1); R=s.base(p,1) ; A=rot(X,72); R=rot(A@Y,ang(*s.roll,t))@A; L=s.r; p['rootR']=R; k=s.k
        H=np.array([.85*k,s.ank+(s.leg+s.shin)*.955,-.9*k]); p['root']=H-R@(np.array([s.hip[0],s.hip[1],s.hip[2]])-s.root); s.free(p,1,R); o=s.probe(p)
        for d,q in SIDES: out=R@np.array([q,0,0]); s.arm2(p,d,o[d],out,out,R@Z,pole=-(R@Z))
        return p
    def props(s,f): return []
class SlRdl(OneLeg):
    cam=(64,9,(0,-.6,-.8),19.4,960,720); arrow=(('palm.R',),(84,0),0)
    def pose(s,t):
        p={'curl':85}; R=s.base(p,t); s.free(p,t,R); o=s.probe(p); A=(s.ua+s.fa)*.98
        S=o['.R']; s.reach(p,'.R',S+np.array([0,-A,.2*t]),[0,0,-1],[0,-1,0],[1,0,0])
        S=o['.L']; a=ang(0,1,t); d=nrm(np.array([.12+.55*a,-1,.1])); s.reach(p,'.L',S+d*A,[0,0,-1],d,[-1,0,0]); p['curl']=85; s.c=None; return p
    def props(s,f): return dumbbell(f.r.info['palm.R'],Z,L=.6,r=.6)
class BwSlRdl(OneLeg):
    cam=(70,9,(0,-.6,-.8),19.4,960,720); arrow=(('palm.L',),(84,0),0)
    def pose(s,t):
        p={'curl':12}; R=s.base(p,t); s.free(p,t,R); o=s.probe(p); A=(s.ua+s.fa)*.98
        for d,q in SIDES: S=o[d]; v=nrm(np.array([q*.08,-1,ang(.05,.12,t)])); s.reach(p,d,S+v*A,[q*.3,0,-1],v,[-q,0,0])
        return p
    def props(s,f): return []
ALL.update({'side-lying-hip-abduction':SideAbd,'side-lying-leg-raise':SideRaise,'clamshell':Clam,'donkey-kick':Donkey,'fire-hydrant':Hydrant,'hip-airplane':Airplane,'single-leg-romanian-deadlift':SlRdl,'bodyweight-single-leg-deadlift':BwSlRdl})
# ---------- more deadlifts, lunges, machines
def hexbar(c,fl,k):
    c=np.asarray(c,float); w=2.25*k; P=[np.array(v,float) for v in ([w,0,.9],[w,0,-.9],[w-1.1,0,-2.1],[-w+1.1,0,-2.1],[-w,0,-.9],[-w,0,.9],[-w+1.1,0,2.1],[w-1.1,0,2.1])]
    o=[cyl(c+P[i],c+P[(i+1)%8],.14) for i in range(8)]
    for q in(1,-1): o+=[cyl(c+X*q*w,c+X*q*7.4,.15)]+plate(c+X*q*5.4,X,2.15,.42)
    return o
class TrapDl(Hng):
    work=('glutes','quads','hams'); cam=(54,11,(0,-.5,.2),20.2,900,720); arrow=(('palm.L',),(150,0),0)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':ang(0,-24,t),'spine':ang(0,-4,t),'clav':(-5,0),'rootR':rot(X,ang(2,48,t))}; s.stand(p,1.05*k,0,9)
        for d,q in SIDES: p['knee'+d]=nrm(np.array([q*.2,0,1]))
        A=(s.ua+s.fa)*.985; low=s.floor+2.15+.66; s.put_hip(p,[0,0,ang(0,-1.7,t)*k]); o=s.probe(p); S=o['.L']; dx=2.25*k-S[0]; zt=ang(.25,.55,t)*k; dz=np.clip(zt-S[2],-A*.8,A*.8); reach=np.sqrt(A*A-dz*dz-dx*dx)+.72
        dxf=abs(1.05*k-s.hip[0]); top=s.ank+np.sqrt(((s.leg+s.shin)*.993)**2-dxf*dxf); s.put_hip(p,[0,top,0]); hi=s.probe(p)['.L'][1]-(np.sqrt(A*A-dx*dx)+.72); y=ang(hi,low,t)
        s.put_hip(p,[0,0,ang(0,-1.7,t)*k]); o=s.probe(p); p['root']=p['root']+Y*(y+reach-o['.L'][1])
        for d,q in SIDES: s.grip(p,d,np.array([q*2.25*k,y,zt]),nrm(np.array([0,-1,dz/A])),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.2,0,-1])
        s.bar=np.array([0,y,zt]); return p
    def props(s,f): return hexbar(s.bar,s.floor,s.k)
class DbSumo(Hng):
    work=('glutes','adductors','quads'); cam=(16,9,(0,-.9,.4),19.4,880,720); arrow=(('bar',),(175,0),0)
    def pose(s,t):
        k=s.k; p={'curl':70,'neck':ang(0,-22,t),'clav':(-4,6),'rootR':rot(X,ang(3,34,t))}; s.stand(p,2.9*k,0,36)
        for d,q in SIDES: p['knee'+d]=nrm(np.array([q*ang(.6,1.0,t),0,.75]))
        dxf=abs(2.9*k-s.hip[0]); top=s.ank+np.sqrt(((s.leg+s.shin)*.99)**2-dxf*dxf); A=(s.ua+s.fa)*.97; z=ang(0,-1.0,t)*k
        s.put_hip(p,[0,top,0]); o=s.probe(p); zt=1.25*k; S=o['.L']; hi=S[1]-np.sqrt(A*A-(zt-S[2])**2-(S[0]-.4)**2)-.5; low=s.floor+2.45*k+.1; y=ang(hi,low,t)
        s.put_hip(p,[0,0,z]); o=s.probe(p); S=o['.L']; zt=ang(1.25,.9,t)*k; p['root']=p['root']+Y*(y+.5+np.sqrt(max(1,A*A-(zt-S[2])**2-(S[0]-.4)**2))-S[1])
        for d,q in SIDES: s.grip(p,d,np.array([q*.42*k,y,zt]),nrm(np.array([-q*.55,-.8,.1])),np.array([-q,.4,0])); p['elbow'+d]=np.array([q*1,0,-.3])
        s.bar=np.array([0,y,zt]); return p
    def props(s,f): k=s.k; c=s.bar-Y*1.15*k; return [cyl(c-Y*.9*k,c+Y*.9*k,.17),cyl(c+Y*.75*k,c+Y*1.35*k,.85*k,26),cyl(c-Y*1.35*k,c-Y*.75*k,.85*k,26)]
class Curtsy(Kit):
    work=('glutes','quads'); cam=(30,13,(0,-.4,-.6),20.2,900,720); arrow=(('hip',),(-200,0),0)
    def pose(s,t):
        k=s.k; p={'curl':80,'rootR':rot(X,ang(2,12,t)),'neck':-4}; FL=np.array([.95*k,s.ank,.3]); FR0=np.array([-.95*k,s.ank,.3]); FR1=np.array([1.6*k,s.ank+.6,-3.3*k]); lift=np.sin(np.pi*min(1,t*1.4))*1.1
        p['foot.L']=FL; p['footR.L']=rot(Y,4); p['foot.R']=mix(FR0,FR1,t)+Y*lift*(1-t*.5); p['footR.R']=rot(Y,-6)@rot(X,38*t); p['toe.R']=-38*t; p['knee.L']=np.array([.05,0,1]); p['knee.R']=np.array([.15*t,-.5*t,1])
        L=(s.leg+s.shin)*.99; dx=abs(.95*k-s.hip[0]); top=s.ank+np.sqrt(L*L-dx*dx); H=mix([0,top,.1],[.35*k,s.ank+s.shin*1.0+.5,-1.0*k],t); s.put_hip(p,H); return p
    def hands(s,p):
        o=s.probe(p)
        for d,q in SIDES:
            H=s.hipw(p,d); W=H+np.array([q*.85,1.05,-.15])*s.k; s.reach(p,d,W,[q*1,0,-.5],[-q*.5,-.6,.6],[-q,0,0]); p['curl']=25
class BwCurtsy(Curtsy):
    def pose(s,t): p=Curtsy.pose(s,t); s.hands(p); return p
    def props(s,f): return []
class DbCurtsy(Curtsy):
    def pose(s,t):
        p=Curtsy.pose(s,t); o=s.probe(p); A=(s.ua+s.fa)*.985
        for d,q in SIDES: v=nrm(np.array([q*.2,-1,.02])); s.reach(p,d,o[d]+v*A,[0,0,-1],v,[-q,0,0])
        return p
    def props(s,f): return [q for d in('.L','.R') for q in dumbbell(f.r.info['palm'+d],Z,L=.6,r=.6)]
class LyingCurl(LegCurl):
    cam=(-104,15,(0,-3.4,-1.6),16.0,1040,720); arrow=(('ankle.R',),(34,-62),1)
    def pose(s,t):
        p=LegCurl.pose(s,t); K=s.K; th=np.radians(ang(8,108,t)); s.th=th
        for d,q in SIDES: p['foot'+d]=np.array([q*.55,K[1]+np.sin(th)*s.shin*.97,K[2]-np.cos(th)*s.shin*.97])
        return p
    def props(s,f):
        fl=s.floor; y=s.y; k=s.k; a=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; th=s.th; u=np.array([0,np.sin(th),-np.cos(th)]); n=np.array([0,np.cos(th),np.sin(th)]); c=a+u*.45-n*.15
        o=[cyl(c-u*1.0,c+u*1.0,.17),cyl(c+u*.62,c+u*1.2,.95*k,26),cyl(c-u*1.2,c-u*.62,.95*k,26)]
        z0=s.K[2]+.6; z1=z0+9.6; o+=[box([0,y-.25,(z0+z1)/2],[2.7,.55,z1-z0])]+[q for z in(z0+1,z1-1) for q in(box([0,(y-.5+fl)/2,z],[.6,y-.5-fl,.6]),box([0,fl+.2,z],[3.2,.4,.7]))]
        return o
class SeatedCurl(SeatMachine,Kit):
    work=('hams',); cam=(74,9,(0,-2.0,1.4),17.0,960,720); arrow=(('ankle.L',),(0,80),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.seat(p,-10,-1.4); K=np.array([0,s.sy+.55,p['root'][2]+s.leg*.99+.3]); th=np.radians(ang(74,-22,t)); s.th=th; s.K=K
        for d,q in SIDES:
            p['foot'+d]=np.array([q*.95,K[1]-np.cos(th)*s.shin*.98,K[2]+np.sin(th)*s.shin*.98]); p['footR'+d]=rot(X,-np.degrees(th)*.9); p['knee'+d]=nrm(np.array([q*.05,1,.8]))
            c=np.array([q*1.9,s.sy-.25,p['root'][2]+1.1]); s.grip(p,d,c,Z,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.5,0,-1])
        p['clav']=(-6,-4); return p
    def props(s,f):
        o=s.chair(h=8.0); a=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; th=s.th; u=np.array([0,-np.cos(th),np.sin(th)]); n=np.array([0,-np.sin(th),-np.cos(th)]); r=a+n*.78-u*.55; K=s.K; pv=np.array([2.2,K[1]-.2,K[2]]); e=np.array([2.2,r[1],r[2]])
        o+=[cyl(r-X*1.75,r+X*1.8,.42,26),cyl(e,pv,.17),cyl(pv-X*.2,pv+X*.25,.55,26)]
        tp=np.array([0,K[1]+1.15*s.k,K[2]-1.2]); o+=[cyl(tp-X*1.9,tp+X*2.6,.55,28),cyl(tp+X*2.6,[2.6,s.floor+.3,tp[2]+1.2],.17),box([2.6,s.floor+.2,tp[2]+1.2],[.7,.4,2.6])]
        return o+[cyl([q*1.9,s.sy-1.0,s.p0[2]+1.1],[q*1.9,s.sy-.25,s.p0[2]+1.1],.14) for q in(1,-1)]
class AbductionMachine(SeatMachine,Kit):
    work=('abductors','glutes'); cam=(10,27,(0,-2.4,.8),16.6,900,720); arrow=(('knee.L',),(60,-40),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.seat(p,-10,-1.4); a=np.radians(ang(5,40,t)); s.a=a
        for d,q in SIDES:
            s.leg2(p,d,[q*np.sin(a),.02,np.cos(a)],[q*.04,-1,.08],toe=[q*np.sin(a),0,np.cos(a)],pole=[q*np.sin(a)*.3,1,.3])
            c=np.array([q*2.2,s.sy-.2,p['root'][2]+.2]); s.grip(p,d,c,Z,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.6,0,-1])
        p['clav']=(-6,-4); return p
    def props(s,f):
        o=s.chair(h=8.0); fl=s.floor; z=s.p0[2]
        for d,q in SIDES:
            K=f.r.info['knee'+d]; a=s.a; side=np.array([q*np.cos(a),0,-np.sin(a)]); c=K+side*.95*s.k-nrm(np.array([q*np.sin(a),0,np.cos(a)]))*.5; pv=np.array([q*1.3,s.sy-1.9,z+.8])
            R=rot(Y,q*np.degrees(a)); o+=[box(c,[.5,1.6,1.7],R),cyl(c+side*.2-Y*.6,[c[0]+side[0]*.2,pv[1],c[2]+side[2]*.2],.17),cyl([c[0]+side[0]*.2,pv[1],c[2]+side[2]*.2],pv,.17),cyl([q*2.2,s.sy-1.0,z+.2],[q*2.2,s.sy-.2,z+.2],.14),cyl([q*2.2,s.sy-1.0,z+.2],[0,s.sy-1.0,z+.2],.14)]
        return o
class KickbackMachine(Kit):
    work=('glutes','hams'); cam=(-76,9,(0,-1.0,-.8),19.6,960,720); arrow=(('ankle.R',),(-20,56),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-30,'rootR':rot(X,52),'spine':-4}; p['foot.L']=np.array([1.0*k,s.ank+.35,0]); p['footR.L']=rot(Y,6); p['knee.L']=np.array([.05,0,1]); L=(s.leg+s.shin)*.95; s.put_hip(p,[0,s.ank+.35+L,-.5*k])
        H=s.hipw(p,'.R'); F0=H+np.array([0,-(s.leg+s.shin)*.66,.6*k]); A=np.radians(48); F1=H+np.array([0,-np.cos(A),-np.sin(A)])*(s.leg+s.shin)*.965; F=mix(F0,F1,t); s.legto(p,'.R',F,[-.05,-.2,1]); p['footR.R']=rot(X,ang(10,62,t))
        o=s.probe(p)
        for d,q in SIDES: S=o[d]; c=S+np.array([q*.35,-2.5*k,2.0*k]); s.grip(p,d,c,[0,.2,1],[-q,0,0]); p['elbow'+d]=np.array([q*.5,-.6,-.6])
        s.o=o; return p
    def props(s,f):
        fl=s.floor; R=s.p['rootR']; S=s.o['mid']; pad=s.T(s.p,[0,s.sh[1]-1.2*s.k,s.sh[2]+1.55*s.k]); o=[box(pad,[2.2,2.4,.45],R),cyl(pad+Y*-.8+Z*.3,[0,fl+.3,pad[2]+1.8],.22)]
        for d,q in SIDES: c=f.r.info['palm'+d]; o+=[cyl(c-Z*.6,c+Z*.6,.16),cyl(c+Z*.6,[q*.6,pad[1]-1.2,pad[2]+.7],.14)]
        a=f.r.info['ankle.R']; Rf=s.p['footR.R']; sole=a+Rf@np.array([0,-1.05,.5]); pv=np.array([-2.4,fl+4.2,pad[2]+.6]); e=np.array([-2.4,sole[1],sole[2]])
        o+=[box(sole,[1.8,.3,2.4],Rf),cyl(sole-X*.9,e,.17),cyl(e,pv,.2),cyl(pv-X*.3,pv+X*.3,.55,26),cyl(pv,[-2.4,fl+.3,pv[2]+.6],.22),cyl([-2.4,fl+.25,pv[2]+.6],[0,fl+.25,pad[2]+1.8],.2),box([1.0*s.k,fl+.17,.3],[2.0,.34,3.0])]
        return o
class ReverseHyper(Kit):
    work=('glutes','hams','erectors'); cam=(78,11,(0,-1.6,-.6),19.0,1080,720); arrow=(('ankle.L',),(-44,40),1)
    def pose(s,t):
        k=s.k; y=s.floor+9.3*k+.2; s.y=y; p={'rootR':rot(X,90),'neck':-24,'curl':85,'clav':(14,8)}; s.put_hip(p,[0,y+1.05*k,-.6]); a=np.radians(ang(2,90,t)); d=[0,-np.cos(a),-np.sin(a)]
        for dd,q in SIDES:
            s.leg2(p,dd,d,d,toe=[0,-np.sin(a),np.cos(a)]); p['footR'+dd]=rot(X,ang(30,120,t)); p['foot'+dd]=p['foot'+dd]+X*(-q*.3)
        o=s.probe(p)
        for dd,q in SIDES: S=o[dd]; c=np.array([q*1.75*k,y-.7,S[2]+.9*k]); s.grip(p,dd,c,[0,-1,.2],[-q,0,0]); p['elbow'+dd]=np.array([q*1,0,.2])
        s.o=o; return p
    def props(s,f):
        fl=s.floor; y=s.y; z0=-.4; z1=s.o['mid'][2]-.2; o=[box([0,y-.3,(z0+z1)/2],[2.8,.6,z1-z0])]
        for q in(1,-1): c=np.array([q*1.75*s.k,y-.7,s.o['mid'][2]+.9*s.k]); o+=[cyl(c-Z*.5,c+Z*.5,.17),cyl(c,[q*.6,y-.5,z1-.3],.15),cyl([q*2.0,y-.5,z1-.6],[q*2.6,fl+.3,z1+1.2],.25),box([q*2.6,fl+.2,(z1+z0)/2],[.7,.4,z1-z0+3.6]),cyl([q*2.0,y-.5,z1*.5],[q*2.6,fl+.3,z1*.5-.4],.25),cyl([q*1.2,y-.5,z1-.6],[q*2.0,y-.5,z1-.6],.22),cyl([q*1.2,y-.5,z1*.5],[q*2.0,y-.5,z1*.5],.22)]
        return o
class BallCurl(Kit):
    work=('hams','glutes'); cam=(76,12,(0,-5.6,1.6),14.4,1080,720); arrow=(('ankle.L',),(0,-90),1)
    def pose(s,t):
        k=s.k; r=2.1*k; p={'curl':8,'neck':14}; T=s.sh[1]-s.hip[1]; sy=s.floor+1.25*k; zs=-4.2
        fz=ang((s.leg+s.shin)*.93,(s.leg+s.shin)*.5,t); hy=ang(s.floor+3.1*k,s.floor+4.3*k,t); th=np.arcsin((hy-sy)/T); R=rot(X,-90-np.degrees(th)); p['rootR']=R; H=np.array([0,hy,zs+T*np.cos(th)]); s.put_hip(p,H)
        bz=H[2]+fz; s.ball=np.array([0,s.floor+r,bz+.15]); s.rr=r
        for d,q in SIDES: s.legto(p,d,np.array([q*.75,s.floor+2*r+.6*k,bz]),[q*.05,1,.1]); p['footR'+d]=rot(X,-62)
        o=s.probe(p)
        for d,q in SIDES: S=o[d]; W=np.array([S[0]+q*.9,s.floor+.45,S[2]+(s.ua+s.fa)*.92]); s.reach(p,d,W,[q,.3,0],[q*.1,-.05,1],[0,-1,0])
        return p
    def props(s,f): return [ball(s.ball,s.rr,22)]
class ForwardFold(Kit):
    work=('hams',); cam=(66,14,(0,-5.0,1.8),14.6,1040,720); arrow=(('head',),(0,-80),1)
    def pose(s,t):
        k=s.k; u=min(1,t*1.15); br=.02*np.sin(t*9)*(t>.85); p={'rootR':rot(X,ang(-4,36,u)+br*40),'spine':ang(2,36,u),'neck':ang(0,12,u),'curl':15,'clav':(ang(0,6,u),ang(0,12,u))}; s.put_hip(p,[0,s.floor+1.15*k,-2.2*k])
        for d,q in SIDES: s.leg2(p,d,[q*.01,-.02,1],[0,-.035,1],toe=[0,1,.1],pole=[0,1,0])
        o=s.probe(p); A=(s.ua+s.fa)*.985
        for d,q in SIDES:
            S=o[d]; F=p['foot'+d]; lo=np.array([q*.95*k,s.floor+1.9*k,F[2]+.2]); hi=np.array([q*1.55*k,s.floor+1.9*k,s.hipw(p,d)[2]+2.6*k]); tg=mix(hi,lo,u); v=tg-S; L=np.linalg.norm(v); s.reach(p,d,S+v*min(1,A/L),[q*1,-.3,-.3],nrm(v*[1,.3,1]),[0,-1,0])
        s.head=s.probe(p)['head']; return p
    def props(s,f): return []
class Hike(Kit):
    work=('glutes','quads','calves'); cam=(66,8,(0,-.3,.4),20.6,880,720); arrow=None; cyclic=True
    def pose(s,t):
        k=s.k; g=np.radians(14); u=np.array([0,np.sin(g),np.cos(g)]); n=np.array([0,np.cos(g),-np.sin(g)]); s.u=u; base=np.array([0,s.ank+.7,0]); s.base=base; p={'rootR':rot(X,13),'neck':-8,'curl':70}; step=1.7*k
        for d,q in SIDES:
            a=(t+(0 if q>0 else .5))%1
            if a<.6: z=step*(1-2*a/.6); lift=0; roll=14
            else: v=(a-.6)/.4; z=step*(-1+2*(3*v*v-2*v*v*v)); lift=np.sin(np.pi*v)*1.15*k; roll=14-26*np.sin(2*np.pi*v)
            p['foot'+d]=base+u*z+Y*lift+X*q*.85*k; p['footR'+d]=rot(X,-roll); p['knee'+d]=np.array([q*.06,0,1])
        bob=.14*np.cos(4*np.pi*(t-.3)); s.put_hip(p,[0,base[1]+(s.leg+s.shin)*.90+bob,-.2]); o=s.probe(p)
        for d,q in SIDES:
            sw=np.cos(2*np.pi*(t+(.5 if q>0 else 0))); ud=nrm(np.array([q*.18,-1,.5*sw])); a_=np.radians(np.degrees(np.arctan2(.5*sw,1))+30+20*sw); s.arm2(p,d,o[d],ud,[q*.05,-np.cos(a_),np.sin(a_)],[-q,0,0])
        s.o=o; return p
    def props(s,f):
        k=s.k; u=s.u; b=s.base; R=rot(X,-14); c=b-Y*.95+u*0; o=[box(c-rot(X,-14)@Y*.0,[4.6,.3,11.0],R)]
        pk=s.T(s.p,[0,s.sh[1]-1.1*k,s.sh[2]-1.75*k]); o+=[box(pk,[2.2*k,2.9*k,1.3*k],s.p['rootR'])]
        return o
class Nordic(Kit):
    work=('hams',); cam=(74,9,(0,-3.0,1.6),16.6,1040,720); arrow=(('head',),(30,-60),0)
    def pose(s,t):
        k=s.k; y=s.floor+.45; a=ang(0,62,t); R=rot(X,a); p={'rootR':R,'neck':-6,'curl':14,'clav':(0,4)}; K=np.array([0,y+.6*k,-1.6*k]); s.K=K; s.put_hip(p,K+R@Y*s.leg*.995)
        for d,q in SIDES: s.leg2(p,d,-(R@Y),[0,-.04,-1],toe=[0,-1,0],pole=[0,0,1]); p['footR'+d]=rot(X,160)
        o=s.probe(p)
        for d,q in SIDES:
            S=o[d]; A=(s.ua+s.fa); hi=S+np.array([q*.35,-1.6*k,1.5*k]); lo=S+np.array([q*.5,-A*.8,A*.45]); W=mix(hi,lo,t); W[1]=max(W[1],s.floor+.45); s.reach(p,d,W,[q*.6,-.3,-1],[0,.75-.4*t,.6],[0,0,1])
        s.head=o['head']; return p
    def props(s,f):
        fl=s.floor; K=s.K; a=f.r.info['ankle.L']; z=a[2]+.35; o=[box([0,fl+.22,K[2]-.3],[3.6,.45,2.6]),cyl([-1.9,a[1]+.85,z],[1.9,a[1]+.85,z],.42,24),box([0,fl+.2,(z+K[2])/2-.6],[.8,.4,K[2]-z+1.2])]+[cyl([q*1.9,a[1]+.85,z],[q*1.9,fl+.2,z],.17) for q in(1,-1)]
        return o
ALL.update({'trap-bar-deadlift':TrapDl,'dumbbell-sumo-deadlift':DbSumo,'curtsy-lunge':BwCurtsy,'dumbbell-curtsy-lunge':DbCurtsy,'lying-leg-curl':LyingCurl,'seated-leg-curl':SeatedCurl,'hip-abduction-machine':AbductionMachine,'machine-glute-kickback':KickbackMachine,'reverse-hyperextension':ReverseHyper,'stability-ball-hamstring-curl':BallCurl,'seated-forward-fold-stretch':ForwardFold,'outdoor-hike':Hike,'nordic-curl':Nordic})
ALL.update({'good-morning':GoodMorning,'smith-good-morning':SmithGoodMorning,'sumo-deadlift':Sumo,'rack-pull':RackPull,'smith-machine-romanian-deadlift':SmithRdl,'dumbbell-romanian-deadlift':DbRdl,'bodyweight-romanian-deadlift':BwRdl,'toe-touch':ToeTouch})
for _k in('sumo-deadlift','dumbbell-sumo-deadlift','bodyweight-romanian-deadlift'):
    _d=ALL[_k]; _y,_p,(_a,_b,_c),_h,_W,_H=_d.cam; _d.cam=(_y,_p,(_a,_b+.5,_c),_h*1.06,_W,_H)
