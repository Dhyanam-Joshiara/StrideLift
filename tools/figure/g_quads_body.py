from props import *
from g_quads_barbell import look_, hang, dbs, seatbench, foot_on_ball, SplitBase
# ---------- helpers
def turn_(a,b,u): return float(np.tan(ang(np.arctan(a),np.arctan(b),u)))  # the arm turns at an even speed
def reach(s,p,drop=-.04,inw=.06,sides=('.L','.R')):
    """arms straight out in front for balance"""
    R=p.get('rootR',np.eye(3)); rt=p.get('root',s.root); p.setdefault('clav',(0,6))
    for d,q in(('.L',1),('.R',-1)):
        if d not in sides: continue
        S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+rt; dr=nrm(np.array([-q*inw,drop,1])); p['hand'+d]=S+dr*(s.ua+s.fa)*.97; p['grip'+d]=(dr,-Y); p['elbow'+d]=np.array([q*.6,-1,0]); p['curl']=15
def onhips(s,p):
    R=p.get('rootR',np.eye(3)); rt=p.get('root',s.root); p['clav']=(-2,-4); p['curl']=25
    for d,q in(('.L',1),('.R',-1)): c=R@np.array([q*1.42*s.k,.85*s.k,.05])+rt; s.grip(p,d,c,nrm(R@np.array([-q*.25,-.55,.8])),R@np.array([-q,0,0])); p['elbow'+d]=nrm(R@np.array([q,.1,-.45]))
def atchest(s,p,dz=1.75,dy=-1.7,w=.3):
    """hands together in front of the chest; returns the point between them"""
    R=p.get('rootR',np.eye(3)); rt=p.get('root',s.root); p['clav']=(0,6); c=R@(np.array([0,s.sh[1]+dy*s.k,s.sh[2]+dz*s.k])-s.root)+rt
    for d,q in(('.L',1),('.R',-1)): s.grip(p,d,c+np.array([q*w,0,0]),nrm(np.array([-q*.2,.9,.35])),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.6,-1,0])
    p['curl']=20; return c
def legfk(s,p,d,dt,ds):
    """set a leg by the directions of thigh and shin; returns ankle"""
    q=1 if d=='.L' else -1; R=p.get('rootR',np.eye(3)); rt=p.get('root',s.root); H=R@(s.r.j['upperleg01'+d]-s.root)+rt
    K=H+nrm(np.asarray(dt,float))*s.leg; N=K+nrm(np.asarray(ds,float))*s.shin; p['foot'+d]=N; pole=K-(H+N)/2; p['knee'+d]=nrm(pole); return N
def rootat(s,hy,hz,x=0.): return np.array([x,hy+(s.root[1]-s.hip[1]),hz])
def pole_(s,x,z,fl,h): return [cyl([x,fl,z],[x,fl+h,z],.2),box([x,fl+.18,z],[2.2,.36,2.2])]
# ---------- two leg squats
class AirSquat(Ex):
    work=('quads','glutes'); cam=(62,9,(0,-.4,.8),20.0,880,720); arrow=(('hip',),(-220,10),0); w=1.6; out=20; deep=.95; lean=40; back=2.0; arms='reach'
    def legs(s,p,t):
        k=s.k; p['rootR']=rot(X,ang(2,s.lean,t)); p['neck']=ang(0,-24,t); s.stand(p,s.w,0,s.out)
        hz=ang(0,-s.back*k,t); top=np.sqrt(max(1,((s.leg+s.shin)*.985)**2-(s.w-s.hip[0])**2)); hy=s.ank+ang(top,s.shin*s.deep,t); p['root']=rootat(s,hy,hz)
    def pose(s,t):
        p={}; s.legs(p,t); reach(s,p,turn_(-4.5,-.02,min(1,t*1.2))); return p
    def props(s,f): return []
class Narrow(AirSquat): w=.55; out=3; cam=(36,10,(0,-.4,.8),20.0,860,720); arrow=(('hip',),(-250,10),0); lean=44
class Deep(AirSquat):
    deep=.45; lean=36; back=1.45; w=1.7; out=30; cam=(48,9,(0,-.8,.6),19.4,860,720); arrow=(('hip',),(-210,0),0)
    def pose(s,t): p={}; s.legs(p,t); atchest(s,p,1.9,-1.4,.3); return p
class AssistedSquat(AirSquat):
    cam=(70,9,(0,-.3,1.2),20.4,880,720); arrow=(('hip',),(-230,10),0); lean=30; back=2.3; deep=.9
    def pose(s,t):
        p={'curl':82}; s.legs(p,t); p['clav']=(0,10); z=3.9*s.k; y=s.floor+8.3*s.k; s.z=z
        for d,q in(('.L',1),('.R',-1)): c=np.array([0,y+q*.5,z]); s.grip(p,d,c,nrm(np.array([-q*.8,0,.6])),nrm(np.array([-q*.6,0,-.8]))); p['elbow'+d]=np.array([q*.7,-1,-.2])
        return p
    def props(s,f): return pole_(s,0,s.z,s.floor,17.5*s.k)
class WallSit(Ex):
    work=('quads','glutes'); cam=(74,8,(0,-1.2,.3),18.6,880,720); arrow=None
    def pose(s,t):
        k=s.k; u=key(t,(0,0.),(.55,1.),(.8,1.03),(1,1.)); hy=ang(s.ank+s.shin+2.5*k,s.ank+s.shin*.99,u); hz=-1.6*k; s.hz=hz; p={'curl':20,'rootR':rot(X,0),'neck':0,'clav':(-4,0)}
        p['root']=rootat(s,hy,hz)
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.15,s.ank,hz+s.leg*.99]); p['footR'+d]=rot(Y,q*5); p['knee'+d]=np.array([q*.05,.5,1])
        r=look_(s,p)
        for d,q in(('.L',1),('.R',-1)): S=np.array([q*s.sh[0],p['root'][1]+s.sh[1]-s.root[1],p['root'][2]]); K=r.info['knee'+d]; H=np.array([q*s.hip[0],hy,hz]); c=mix(H,K,.45)+np.array([q*.2,.85*k,0]); s.grip(p,d,c,nrm(np.array([0,-.25,1])),-Y); p['elbow'+d]=np.array([q*.7,0,-1])
        return p
    def props(s,f): z=s.hz-1.3*s.k; return [box([0,s.floor+7.5*s.k,z-.3],[5.6,15*s.k,.4])]
class JumpSquat(Ex):
    work=('quads','glutes','calves'); cam=(56,8,(0,.6,.2),23.6,860,720); arrow=(('hip',),(-230,0),1)
    def pose(s,t):
        k=s.k; lean=key(t,(0,38),(.5,14),(1,3)); p={'curl':60,'rootR':rot(X,lean),'neck':key(t,(0,-22),(1,0))}
        w=key(t,(0,1.55),(.55,1.3),(1,.7)); lift=key(t,(0,0.),(.45,0.),(1,2.3)); toe=key(t,(0,0.),(.3,0.),(.55,32),(1,42))
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*w,s.ank+lift+np.sin(np.radians(toe))*2.0,0]); p['footR'+d]=rot(Y,q*14)@rot(X,toe); p['toe'+d]=-toe if lift<.05 else 0; p['knee'+d]=np.array([q*.22,0,1])
        full=(s.leg+s.shin)*.99
        hy=key(t,(0,s.ank+s.shin*1.0),(.55,s.ank+full+.6),(1,s.ank+full+2.3-.1))
        p['root']=rootat(s,hy,key(t,(0,-1.5*k),(.55,0.),(1,0.)))
        R=p['rootR']
        for d,q in(('.L',1),('.R',-1)):
            S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; a=np.radians(key(t,(0,-40),(.55,25),(1,70))); dr=nrm(np.array([q*.12,-np.cos(a),np.sin(a)])); p['hand'+d]=S+dr*(s.ua+s.fa)*.95; p['elbow'+d]=np.array([q*.3,.2,-1]); p['grip'+d]=(dr,np.array([-q,0,0]))
        p['clav']=(0,0); return p
    def props(s,f): return [('wire',[[-3.6,s.floor,-1.2],[3.6,s.floor,-1.2]]),('wire',[[-3.6,s.floor,2.2],[3.6,s.floor,2.2]])]
class Sissy(Ex):
    """knees travel forward over raised heels, thighs and body lean back in one line"""
    work=('quads',); cam=(72,9,(0,-.2,.0),20.2,880,720); arrow=(('hip',),(-200,-40),0); weight=False
    def pose(s,t):
        k=s.k; a=ang(0,34,t); p={'curl':82}
        for d,q in(('.L',1),('.R',-1)): p['foot'+d],p['footR'+d],p['toe'+d]=foot_on_ball(s,a,q*1.1,0,r=2.0); p['footR'+d]=rot(Y,q*8)@p['footR'+d]
        sh=np.radians(ang(1,48,t)); th=np.radians(ang(2,56,t)); p['rootR']=rot(X,-ang(1,42,t)); p['neck']=ang(0,14,t)
        N=(p['foot.L']+p['foot.R'])/2; K=N+np.array([0,np.cos(sh),np.sin(sh)])*s.shin*.995; H=K+np.array([0,np.cos(th),-np.sin(th)])*s.leg*.995; p['root']=rootat(s,H[1],H[2])
        for d,q in(('.L',1),('.R',-1)): p['knee'+d]=np.array([q*.1,0,1])
        if s.weight:
            c=atchest(s,p,1.75,-1.7,.95); s.c=c; p['curl']=55
        else:
            R=p['rootR']; z=2.9*k; x=-3.0*k; s.pz=z; s.px=x; c=np.array([x+.05,s.floor+8.6*k,z]); s.grip(p,'.R',c,nrm(np.array([-.7,0,.7])),np.array([-.7,0,-.7])); p['elbow.R']=np.array([-.3,-1,-.2])
            C=R@(np.array([0,s.sh[1]-1.7*k,s.sh[2]+1.5*k])-s.root)+p['root']; p['hand.L']=C+np.array([-.3,-.1,-.1]); p['elbow.L']=np.array([1,-.7,0]); p['grip.L']=(nrm(np.array([-1,.45,0])),R@-Z); p['clav']=(0,4)
        return p
    def props(s,f):
        if s.weight: return disc(s.c+np.array([0,0,.05]),(0,0,1),1.2)
        return pole_(s,s.px-.35,s.pz,s.floor,13.5*s.k)
class SissyW(Sissy): weight=True; cam=(72,9,(0,-.2,-.2),20.2,880,720)
# ---------- split stance, hands on hips
class BwSplit(SplitBase):
    up=0.; sup='floor'; bz=-4.0; fz=1.9; load='none'; lean=(2,6); cam=(66,9,(0,-.3,-.5),19.6,900,720)
    def pose(s,t): s.load='db'; p=SplitBase.pose(s,t); s.h={}; onhips(s,p); return p
    def props(s,f): return s.support()
class BwBulgarian(BwSplit): up=3.5; sup='bench'; bz=-4.5; fz=1.8; cam=(62,9,(0,-.2,-.9),20.2,900,720); arrow=(('hip',),(-200,10),0); lean=(3,12)
# ---------- side squats
class Side(Ex):
    """feet wide, sit into the left leg"""
    work=('quads','glutes','adductors'); cam=(16,11,(0,-.9,.4),19.4,960,720); arrow=(('hip',),(0,-190),0)
    w=4.0; low=1.1; lean=34; toes=8; heel=False; hold='chest'; back=1.5
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,ang(3,s.lean,t)),'neck':ang(0,-20,t)}; w=s.w*k
        p['foot.L']=np.array([w,s.ank,0]); p['footR.L']=rot(Y,s.toes+8*t); p['knee.L']=nrm(np.array([.45*t+.15,0,1])); p['foot.R']=np.array([-w,s.ank,0])
        if s.heel: p['footR.R']=rot(Y,-s.toes*(1-t))@rot(X,-50*t); p['foot.R']=np.array([-w,s.ank+.15*t,-.0]); p['toe.R']=-8*t; p['knee.R']=nrm(np.array([-.2,.85*t,1]))
        else: p['footR.R']=rot(Y,-s.toes); p['knee.R']=np.array([-.1,0,1])
        hz=ang(0,-s.back*k,t); full=(s.leg+s.shin)*.99; h=s.hip[0]; top=np.sqrt(max(1,full**2-(w-h)**2)); dy=ang(top,s.shin*s.low,t)
        # the right leg stays straight, so the hips travel sideways as they sink
        hx=np.sqrt(max(1,full**2-dy**2-(hz*t)**2))-w+h
        p['root']=rootat(s,s.ank+dy,hz,hx)
        if s.hold=='chest': atchest(s,p,2.0,-1.7,.3)
        elif s.hold=='reach': reach(s,p,-.08,.1)
        else:
            c=atchest(s,p,2.05,-1.7,.7); s.c=c; p['curl']=50
            for d,q in(('.L',1),('.R',-1)): p['hand'+d]=c+np.array([q*.78,.05,-.2]); p['grip'+d]=(nrm(np.array([-q*.25,.9,.25])),nrm(np.array([-q,-.2,0])))
        return p
    def props(s,f):
        if s.hold=='db': c=s.c; return [cyl(c+Y*-.95,c+Y*.75,.17),cyl(c+Y*.6,c+Y*1.15,.82,28),cyl(c-Y*1.5,c-Y*.95,.82,28)]
        return []
class LatLunge(Side): w=3.9; low=1.12; lean=38; back=1.5
class Cossack(Side): w=4.25; low=.66; lean=30; hold='db'; back=1.0; toes=14
class BwCossack(Side): w=4.3; low=.6; lean=30; toes=36; heel=True; hold='reach'; back=1.0; cam=(24,11,(0,-.9,.6),19.4,960,720)
# ---------- one leg squats
class Pistol(Ex):
    work=('quads','glutes'); cam=(70,10,(0,-.3,1.6),20.4,940,720); arrow=(('hip',),(-200,0),0); slow=False
    def stance(s,p,t,low=1.85,lean=33,back=1.7):
        k=s.k; p['rootR']=rot(X,ang(3,lean,t)); p['neck']=ang(0,-26,t); p['foot.L']=np.array([.55,s.ank,0]); p['footR.L']=rot(Y,8); p['knee.L']=np.array([.12,0,1])
        hz=ang(0,-back*k,t); hy=s.ank+ang(np.sqrt(((s.leg+s.shin)*.99)**2),low*k,t); p['root']=rootat(s,hy,hz)
    def freeleg(s,p,t,a0=22,a1=98):
        a=np.radians(ang(a0,a1,min(1,t*1.3))); H=p['root']+np.array([-s.hip[0],-(s.root[1]-s.hip[1]),0]); L=(s.leg+s.shin)*.992
        p['foot.R']=H+np.array([-.25,-np.cos(a)*L,np.sin(a)*L]); p['footR.R']=rot(X,-np.degrees(a)*.7); p['knee.R']=np.array([0,np.sin(a),np.cos(a)])
    def pose(s,t):
        p={}; s.stance(p,t); s.freeleg(p,t); reach(s,p,turn_(-3.0,.14,min(1,t*1.2))); return p
    def props(s,f): return []
class Eccentric(Pistol):
    arrow=(('hip',),(-200,0),1)
    def pose(s,t): p={}; s.stance(p,t); s.freeleg(p,t); reach(s,p,ang(.3,.22,t)); return p
class AssistPistol(Pistol):
    cam=(68,9,(0,-.4,1.8),20.4,940,720); arrow=(('hip',),(-230,10),0)
    def pose(s,t):
        k=s.k; p={'curl':82}; s.stance(p,t,1.95,24,1.75); s.freeleg(p,t,20,92); p['clav']=(0,10); z=3.8*k; y=s.floor+8.2*k; s.z=z
        for d,q in(('.L',1),('.R',-1)): c=np.array([1.35,y+q*.5,z]); s.grip(p,d,c,nrm(np.array([-q*.8,0,.6])),nrm(np.array([-q*.6,0,-.8]))); p['elbow'+d]=np.array([q*.7,-1,-.2])
        return p
    def props(s,f): return pole_(s,1.35,s.z,s.floor,16.5*s.k)
class BoxPistol(Pistol):
    cam=(68,9,(0,-.6,1.2),19.8,940,720); arrow=(('hip',),(-230,0),0)
    def pose(s,t): p={}; s.stance(p,t,s.shin/s.k*.86+.0,36,2.35); s.freeleg(p,t,18,84); reach(s,p,ang(-1.0,.02,min(1,t*1.5))); s.hy=p['root'][1]-(s.root[1]-s.hip[1]); return p
    def props(s,f):
        fl=s.floor; hy=s.ank+s.shin*.86; top=hy-1.2*s.k; return [box([0,(top+fl)/2,-2.75*s.k-.25],[4.2,top-fl,2.0])]
class Shrimp(Ex):
    """stand on the left leg, the right knee goes down to the floor behind"""
    work=('quads','glutes'); cam=(-70,9,(0,-.5,-.3),19.8,900,720); arrow=(('hip',),(230,0),0); hold=True; plate_=False
    def pose(s,t):
        k=s.k; p={'curl':75,'rootR':rot(X,ang(6,46 if s.hold else 40,t)),'neck':ang(-4,-28,t)}; p['foot.L']=np.array([.5,s.ank,.0]); p['footR.L']=rot(Y,6); p['knee.L']=np.array([.1,0,1])
        hy=ang(s.ank+(s.leg+s.shin)*.985,s.floor+.55+s.leg*.84,t); hz=ang(0,-1.25*k,t); p['root']=rootat(s,hy,hz)
        # thigh and shin of the free leg: knee ends on the floor, foot behind
        hipy=hy; kn=np.clip((hipy-(s.floor+.55))/s.leg,0,1); dirz=ang(.2,-np.sin(np.arccos(kn)),t)
        dt=np.array([-.04,-np.sqrt(max(.05,1-dirz**2)),dirz]); el=np.radians(ang(55,26 if s.hold else 2,t)); ds=np.array([0,np.sin(el),-np.cos(el)])
        N=legfk(s,p,'.R',dt,ds); p['footR.R']=rot(X,ang(120,75,t)) if s.hold else rot(X,ang(115,55,t)); p['toe.R']=0 if s.hold else ang(0,-50,t)
        if s.hold:
            c=N+np.array([-.25,.35,.15]); s.grip(p,'.R',c,nrm(np.array([.3,-.8,-.5])),np.array([1,0,0])); p['elbow.R']=np.array([-1,.1,-.3]); p['clav']=(-4,-10)
            if s.plate_:
                R=p['rootR']; C=R@(np.array([0,s.sh[1]-1.6*k,s.sh[2]+1.55*k])-s.root)+p['root']; s.c=C; s.grip(p,'.L',C+np.array([.95,0,0]),nrm(np.array([-.3,.3,1])),np.array([-1,0,0])); p['elbow.L']=np.array([1,-.8,0]); p['clav']=(-2,0)
            else: reach(s,p,-.05,.06,sides=('.L',)); p['curl']=45
        else: reach(s,p,ang(-1.0,-.05,min(1,t*1.5))); p['clav']=(0,6)
        return p
    def props(s,f): return disc(s.c,(0,0,1),1.25) if s.plate_ else []
class ShrimpBeg(Shrimp): hold=False
class ShrimpW(Shrimp): plate_=True; cam=(-64,9,(0,-.5,-.1),19.8,900,720)
class StepDown(Ex):
    work=('quads','glutes'); cam=(62,9,(0,.7,.6),22.4,880,720); arrow=(('hip',),(-200,0),0)
    def pose(s,t):
        k=s.k; h=2.2*k; s.h_=h; p={'rootR':rot(X,ang(3,32,t)),'neck':ang(0,-18,t)}; p['foot.L']=np.array([.6,s.ank+h,0]); p['footR.L']=rot(Y,5); p['knee.L']=np.array([.1,0,1])
        fy=ang(s.ank+h-.45,s.ank+.3,t); fz=ang(1.7,2.55,t)*k; p['foot.R']=np.array([-.75,fy,fz]); p['footR.R']=rot(X,-22); p['knee.R']=np.array([0,0,1])
        hz=ang(0,-1.4*k,t); top=(s.leg+s.shin)*.985; R=(s.leg+s.shin)*.99
        hy=ang(s.ank+h+top,min(s.ank+h+s.shin*1.25,fy+np.sqrt(max(1,R**2-(fz-hz)**2))),t)
        p['root']=rootat(s,hy,hz); reach(s,p,ang(-.7,-.05,t)); return p
    def props(s,f): fl=s.floor; return [box([.9,fl+s.h_/2,-.15],[2.8,s.h_,3.0])]
# ---------- calf raises
class Donkey(Ex):
    """bent at the hips, forearms on a rail, toes on a step"""
    work=('calves',); cam=(-112,9,(0,.2,1.4),20.0,900,720); arrow=(('hip',),(130,0),1); step=1.0; weight=True
    def pose(s,t):
        a=ang(-18,36,t); k=s.k; p={'curl':70,'rootR':rot(X,78),'neck':-42,'spine':2}
        for d,q in(('.L',1),('.R',-1)): p['foot'+d],p['footR'+d],p['toe'+d]=foot_on_ball(s,a,q*1.05,s.step,r=2.2); p['toe'+d]=-a; p['knee'+d]=np.array([q*.08,0,1])
        p['root']=rootat(s,p['foot.L'][1]+(s.leg+s.shin)*.992,p['foot.L'][2]-.3); R=p['rootR']; p['clav']=(0,0)
        if not hasattr(s,'ry'):
            q={}; a_=0; f,_,_=foot_on_ball(s,0,1.05,s.step,r=2.2); root0=rootat(s,f[1]+(s.leg+s.shin)*.992+.4,f[2]-.3); S0=rot(X,78)@(np.array([s.sh[0],s.sh[1],s.sh[2]])-s.root)+root0; s.ry=S0[1]-s.ua*.98-.45; s.rz=S0[2]
        for d,q in(('.L',1),('.R',-1)):
            S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; dy=np.clip((S[1]-(s.ry+.45))/s.ua,-1,1); E=np.array([S[0]+q*.1,s.ry+.45,S[2]-np.sqrt(max(0,1-dy*dy))*s.ua*.6]); p['hand'+d]=np.array([q*.5,s.ry+.5,E[2]+s.fa*.95]); p['elbow'+d]=nrm(np.array([q*.3,-1,-.4])); p['grip'+d]=(nrm(np.array([-q*.3,0,1])),-Y)
        return p
    def props(s,f):
        fl=s.floor; R=s.p['rootR']; z=s.rz+1.0; y=s.ry; o=[box([0,fl+s.step/2,1.9],[4.4,s.step,2.2]),box([0,y-.25,z],[4.4,.5,2.4])]+[box([q*1.9,(y-.5+fl)/2,z],[.45,y-.5-fl,.45]) for q in(1,-1)]+[box([q*1.9,fl+.18,z],[.8,.36,2.6]) for q in(1,-1)]
        if s.weight:
            c=R@(np.array([0,s.root[1]+1.0*s.k,-1.3*s.k])-s.root)+s.p['root']; n=nrm(R@-Z); o+=disc(c,n,1.55)
        return o
class DonkeyBw(Donkey): weight=False
class OneLegFloorCalf(Ex):
    work=('calves',); cam=(-118,8,(0,.7,.3),21.4,860,720); arrow=(('shoulder.R',),(120,0),1)
    def pose(s,t):
        a=ang(0,36,t); k=s.k; p={'curl':30}
        p['foot.R'],p['footR.R'],p['toe.R']=foot_on_ball(s,a,-.4,0,r=2.2); p['knee.R']=np.array([-.05,0,1])
        p['root']=rootat(s,p['foot.R'][1]+(s.leg+s.shin)*.994,p['foot.R'][2]+.05,-.05)
        p['foot.L']=p['root']+np.array([.85,-(s.root[1]-s.hip[1])-s.leg-s.shin*.3,-s.shin*.82]); p['footR.L']=rot(X,70); p['knee.L']=np.array([0,-.2,1]); p['clav']=(0,4)
        S=p['root']+np.array([0,s.sh[1]-s.root[1],s.sh[2]]); z=3.9*k; s.z=z; y=p['root'][1]-s.root[1]+s.sh[1]; 
        if not hasattr(s,'wy'): s.wy=y-1.2
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=np.array([q*1.35*k,s.wy,z-.45]); p['grip'+d]=(Y,Z); p['elbow'+d]=np.array([q*.5,-1,-.2])
        p['curl']=8; return p
    def props(s,f): return [box([0,s.floor+8.0*s.k,s.z+.25],[5.4,16.0*s.k,.4])]
# ---------- running in place
class FastFeet(Ex):
    work=('quads','calves'); cam=(48,10,(0,-.3,.4),20.0,800,720); arrow=None; cyclic=True
    def pose(s,t):
        k=s.k; ph=4*np.pi*t+np.pi/2; p={'curl':70,'rootR':rot(X,17),'neck':-14}
        for d,q in(('.L',1),('.R',-1)):
            u=max(0,np.sin(ph+(0 if q>0 else np.pi))); heel=24+10*u; p['foot'+d]=np.array([q*1.35,s.ank+np.sin(np.radians(heel))*2.0+u*1.25,.0-.35*u]); p['footR'+d]=rot(Y,q*8)@rot(X,heel); p['toe'+d]=-heel*(1-u); p['knee'+d]=np.array([q*.15,0,1])
        p['root']=rootat(s,s.ank+(s.leg+s.shin)*.93+.6+.08*np.cos(2*ph),-.55*k); R=p['rootR']; p['clav']=(0,0)
        for d,q in(('.L',1),('.R',-1)):
            sw=np.sin(ph+(np.pi if q>0 else 0)); S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; a=np.radians(-6+24*sw); E=S+nrm(np.array([q*.16,-np.cos(a),np.sin(a)]))*s.ua; fa_=a+np.radians(88); W=E+nrm(np.array([-q*.08,-np.cos(fa_),np.sin(fa_)]))*s.fa; p['hand'+d]=W; p['elbow'+d]=np.array([q*.35,0,-1]); p['grip'+d]=(nrm(W-E),np.array([-q,0,0]))
        return p
    def props(s,f): return []
ALL.update({'weighted-sissy-squat':SissyW,'bodyweight-squat':AirSquat,'fast-feet':FastFeet,'lateral-lunge':LatLunge,'sissy-squat':Sissy,'bodyweight-split-squat':BwSplit,'wall-sit':WallSit,'pistol-squat':Pistol,'assisted-pistol-squat':AssistPistol,'advanced-shrimp-squat':Shrimp,'single-leg-box-squat':BoxPistol,'cossack-squat':Cossack,'jump-squat':JumpSquat,'donkey-calf-raise':Donkey,'step-down':StepDown,'donkey-calf-raise-bodyweight':DonkeyBw,'bodyweight-single-leg-calf-raise':OneLegFloorCalf,'assisted-squat':AssistedSquat,'bulgarian-split-squat':BwBulgarian,'shrimp-squat':ShrimpBeg,'weighted-shrimp-squat':ShrimpW,'narrow-stance-squat':Narrow,'deep-squat':Deep,'bodyweight-cossack-squat':BwCossack,'eccentric-pistol-squat':Eccentric})
_d=ALL['deep-squat']; _y,_p,(_a,_b,_c),_h,_W,_H=_d.cam; _d.cam=(_y,_p,(_a,_b+.6,_c),_h*1.08,_W,_H)
