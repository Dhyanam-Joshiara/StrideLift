from props import *
# ---------- helpers
def look_(s,p):
    """pose with dummy hands, to read where knees, back ... are"""
    q={**p}
    for d,a in(('.L',1),('.R',-1)): q.setdefault('hand'+d,[a*4,5,0]); q.setdefault('elbow'+d,[0,-1,-1])
    s.f.r.pose(q); return s.f.r
def backbar(s,p,zfix=None,w=3.75):
    """barbell on the upper back, hands on it; zfix: the bar stays in this vertical plane (smith)"""
    k=s.k; p['clav']=(6,-14); r=look_(s,p); T=r.T['s1']; bar=T[0]@(s.j['spine01']+np.array([0,.62*k,-1.22*k]))+T[1]
    if zfix is not None: dz=zfix-bar[2]; p['root']=p['root']+np.array([0,0,dz]); bar=bar+np.array([0,0,dz])
    bar[0]=0; s.bar=bar; R=p.get('rootR',np.eye(3)); fw=R@Z
    for d,q in(('.L',1),('.R',-1)): s.grip(p,d,bar+np.array([q*w*k,0,0]),nrm(Y*.95-fw*.12),nrm(Z+Y*.1)); p['elbow'+d]=np.array([q*.1,-1,-.42])
    return bar
def hang(s,p,out=.45,fz=.1,sides=('.L','.R')):
    """arms straight down at the sides, holding dumbbells"""
    R=p.get('rootR',np.eye(3)); rt=p.get('root',s.root); s.h={}; p.setdefault('clav',(-4,0))
    for d,q in(('.L',1),('.R',-1)):
        if d not in sides: continue
        S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+rt; c=S+np.array([q*out,-(s.ua+s.fa)*.95-.7,fz]); s.h[d]=c; s.grip(p,d,c,-Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.2,0,-1])
def dbs(s): return [o for d in s.h for o in dumbbell(s.h[d],Z)]
def seatbench(s,top,z,w=6.2,d=1.9):
    fl=s.floor; return [box([0,top-.28,z],[w,.56,d])]+[q for a in(1,-1) for q in(box([a*(w/2-.5),(top-.5+fl)/2,z],[.5,top-.5-fl,d*.6]),box([a*(w/2-.5),fl+.15,z],[.8,.3,d+.5]))]
def foot_on_ball(s,a,x,base=0.,ball=1.35,r=2.0):
    """ankle point and foot rotation for a heel lifted by a degrees, ball of the foot stays put; base: height of the step"""
    return np.array([x,s.ank+base+np.sin(np.radians(a))*r,ball-np.cos(np.radians(a))*ball]),rot(X,a),-a
# ---------- calf raises
class RockingCalf(Ex):
    """barbell calf raise on the floor"""
    work=('calves',); cam=(-118,7,(0,1.3,0),23.0,800,720); arrow=(('shoulder.R',),(-112,0),1); step=0.
    def pose(s,t):
        a=ang(0,34,t); p={'curl':85,'rootR':rot(X,3),'neck':-4}
        for d,q in(('.L',1),('.R',-1)): p['foot'+d],p['footR'+d],p['toe'+d]=foot_on_ball(s,a,q*1.05,s.step,r=2.2); p['knee'+d]=np.array([q*.08,0,1])
        p['root']=np.array([0,p['foot.L'][1]+(s.leg+s.shin)*.992+(s.root[1]-s.hip[1]),p['foot.L'][2]+.05]); backbar(s,p); return p
    def props(s,f): return barbell(s.bar,X)
class SeatedCalfBar(Ex):
    work=('calves',); cam=(64,9,(0,-2.2,.9),18.0,860,720); arrow=(('knee.L',),(20,-90),1); step=.9; machine=False
    def seat_(s,p,t):
        a=ang(-13,33,t); base=s.step; p.update({'curl':85,'rootR':rot(X,4),'neck':8})
        s.sy=s.ank+base+s.shin*.99; p['root']=np.array([0,s.sy+.5,-2.2]); hz=-2.2
        for d,q in(('.L',1),('.R',-1)): f,R,toe=foot_on_ball(s,a,q*1.05,base); f[2]+=hz+s.leg*.96-.0; p['foot'+d]=f; p['footR'+d]=R; p['toe'+d]=toe; p['knee'+d]=np.array([q*.08,1,.35])
        s.hz=hz; s.bz=hz+s.leg*.96+1.35
    def pose(s,t):
        p={}; s.seat_(p,t); r=look_(s,p); K=(r.info['knee.L']+r.info['knee.R'])/2; s.K=K; A=r.info['hip'] if 'hip' in r.info else None
        s.bar=np.array([0,K[1]+.72,K[2]-1.0]); p['clav']=(-4,6)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.2*s.k,0,0]),nrm(Z-Y*.25),-Y); p['elbow'+d]=np.array([q*.7,-.2,-1])
        return p
    def block(s): fl=s.floor; return [box([0,fl+s.step/2,s.bz+.45],[4.6,s.step,1.7])]
    def props(s,f): return barbell(s.bar,X,r=1.55)+s.block()+seatbench(s,s.sy-.62,s.hz+.1,4.4,2.6)
class SeatedCalfMachine(SeatedCalfBar):
    cam=(58,10,(0,-2.2,.9),18.2,860,720)
    def pose(s,t):
        p={}; s.seat_(p,t); r=look_(s,p); K=(r.info['knee.L']+r.info['knee.R'])/2; s.K=K; s.bar=np.array([0,K[1]+.85,K[2]-1.05]); p['clav']=(-4,4)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.15*s.k,.45,0]),nrm(Z-Y*.1),-Y); p['elbow'+d]=np.array([q*.8,-.2,-1])
        return p
    def props(s,f):
        fl=s.floor; b=s.bar; o=s.block()+seatbench(s,s.sy-.62,s.hz+.1,3.0,2.4); piv=np.array([0,fl+2.2,s.bz+2.8])
        o+=[cyl(b-X*2.0,b+X*2.0,.45,24)]+[cyl(b+X*a*2.15*s.k+Y*.0,b+X*a*2.15*s.k+Y*.55,.12) for a in(1,-1)]
        e=np.array([0,b[1]+.1,s.bz+1.3]); o+=[cyl(b+Z*.3,e,.2),cyl(e,piv,.2),cyl(piv-X*.35,piv+X*.35,.45,24),box([0,(fl+piv[1])/2,piv[2]],[.6,piv[1]-fl,.6]),box([0,fl+.2,(s.hz+piv[2])/2],[.8,.4,piv[2]-s.hz]),box([0,fl+.2,piv[2]],[3.2,.4,.7]),cyl(e-X*3.0,e+X*3.0,.14)]
        for a in(1,-1): o+=plate(e+X*a*2.55,X,1.25,.45)
        return o
# ---------- squats to a bench
class BenchFrontSquat(FrontSquat):
    cam=(62,9,(0,-.1,-.2),20.8,880,720); arrow=(('bar',),(-190,30),0); lean1=18; deep=.93
    def props(s,f): top=s.ank+s.shin*s.deep-1.22*s.k; return FrontSquat.props(s,f)+seatbench(s,top,-2.65*s.k-.2)
class BenchSquat(Squat):
    cam=(60,9,(0,-.3,-.1),20.8,880,720); arrow=(('bar',),(-190,30),0)
    def pose(s,t): p=Squat.pose(s,t); s.hipb=p['root'][2] if t>.99 else getattr(s,'hipb',None); return p
    def props(s,f):
        keep=s.p,s.bar; p=Squat.pose(s,1); hz=p['root'][2]; hy=p['root'][1]-(s.root[1]-s.hip[1]); s.p,s.bar=keep; s.f.r.pose(s.p)
        return barbell(s.bar,X)+seatbench(s,hy-1.2*s.k,hz-.55*s.k)
# ---------- step ups
class StepUp(Ex):
    work=('quads','glutes'); cam=(66,9,(0,.6,1.2),23.5,860,720); arrow=(('hip',),(-200,-10),1); H=2.3; bar_=False
    def pose(s,t):
        k=s.k; h=s.H*k; s.hh=h; p={'curl':85,'neck':-2}; lean=key(t,(0,14),(.45,22),(1,3)); p['rootR']=rot(X,lean)
        zt=2.5*k+.2; s.zt=zt
        p['foot.R']=np.array([-.85,s.ank+h,zt]); p['foot.L']=key(t,(0,(.85,s.ank,-.1)),(.3,(.85,s.ank+.5,-.45)),(.68,(.85,s.ank+h+.75,.1)),(1,(.85,s.ank+h,zt)))
        for d,q in(('.L',1),('.R',-1)): p['footR'+d]=rot(Y,q*5); p['knee'+d]=np.array([q*.08,0,1])
        p['footR.L']=rot(Y,5)@rot(X,key(t,(0,0),(.3,30),(.68,20),(1,0)))
        p['root']=key(t,(0,(0,s.root[1]-.3,.55)),(.45,(0,s.root[1]+h*.52,zt*.55)),(1,(0,s.root[1]+h-.12,zt-.1)))
        if s.bar_: backbar(s,p)
        else: hang(s,p,.5,.1)
        return p
    def props(s,f):
        fl=s.floor; d=2.9; o=[box([0,fl+s.hh/2,s.zt-1.05+d/2],[4.6,s.hh,d])]
        return o+(barbell(s.bar,X) if s.bar_ else dbs(s))
class BarStepUp(StepUp): bar_=True; arrow=(('hip',),(-200,-10),1)
# ---------- smith / split squats
class SplitBase(Ex):
    """split stance: front (left) foot flat, back foot on the floor, a step or a bench"""
    work=('quads','glutes'); cam=(66,9,(0,-.1,-.6),20.6,900,720); arrow=(('hip',),(-180,10),0); fz=1.9; bz=-4.2; up=2.0; load='smith'; fup=0.; lean=(3,9); sup='step'
    def pose(s,t):
        k=s.k; up=s.up*k; p={'curl':85,'rootR':rot(X,ang(s.lean[0],s.lean[1],t)),'neck':-4}
        f=np.array([.8,s.ank+s.fup,s.fz*k]); onball=s.sup=='floor'
        if onball: b,Rb,tb=np.array([-.8,s.ank+.78,s.bz*k]),rot(X,50),-50
        elif s.up>2.5: b,Rb,tb=np.array([-.8,s.floor+up+.45,s.bz*k]),rot(X,100),0
        else: b,Rb,tb=np.array([-.8,s.ank+up+.6,s.bz*k]),rot(X,45),-45
        p['foot.L']=f; p['foot.R']=b; p['footR.L']=rot(Y,3); p['footR.R']=Rb; p['toe.R']=tb; p['knee.L']=np.array([.06,0,1]); p['knee.R']=np.array([-.06,-.6,1])
        hz=s.fz*k-ang(1.5,2.35,t)*k; top=min(s.ank+s.fup+np.sqrt(max(1,((s.leg+s.shin)*.975)**2-(f[2]-hz)**2)),b[1]+np.sqrt(max(1,((s.leg+s.shin)*.99)**2-(b[2]-hz)**2)))
        low=s.ank+s.fup+s.shin*.86; low=max(low,s.floor+s.leg+.62)
        p['root']=np.array([0,ang(top,low,t)+(s.root[1]-s.hip[1]),hz]); s.pb=b
        if s.load=='db': hang(s,p,.5,.15)
        elif s.load=='bar': backbar(s,p)
        else: backbar(s,p); s.bz_=s.bar[2]
        return p
    def support(s):
        fl=s.floor; o=[]; k=s.k
        if s.sup=='step': top=fl+s.up*k; o+=[box([-.8,(fl+top)/2,s.bz*k+.55],[2.6,top-fl,1.9])]
        elif s.sup=='bench': top=fl+s.up*k; z=s.bz*k-.25; o+=seatbench(s,top,z,5.0,1.6)
        if s.fup: o+=[box([.8,fl+s.fup/2,s.fz*k+.45],[2.3,s.fup,3.0])]
        return o
    def props(s,f):
        o=s.support()
        if s.load=='db': return o+dbs(s)
        if s.load=='bar': return o+barbell(s.bar,X)
        return o+smithrig(s)
def smithrig(s,hi=1.7):
    """smith machine: the bar runs on two upright rails in one plane"""
    b=s.bar; fl=s.floor; o=[cyl(b-X*6.0,b+X*6.0,.15)]; top=s.f.r.j["head"][1]+hi
    for a in(1,-1): o+=plate(b+X*a*6.55,X,1.55,.45)+[box([a*5.3,(fl+top)/2,b[2]-.05],[.26,top-fl,.26]),box([a*5.3,fl+.18,b[2]],[.8,.36,3.6]),cyl(b+X*a*5.0,b+X*a*5.55,.34)]
    return o+[box([0,top,b[2]-.05],[10.86,.3,.3])]
class SmithSplit(SplitBase):
    cam=(72,8,(0,.1,-.7),21.4,900,720); arrow=(('hip',),(-190,10),0); up=1.35; sup='step'; bz=-4.1
class SmithBulgarian(SplitBase):
    cam=(72,8,(0,.1,-.9),21.4,900,720); arrow=(('hip',),(-190,10),0); up=3.5; sup='bench'; bz=-4.5; fz=1.8
class BarBulgarian(SplitBase):
    cam=(58,9,(0,.0,-.9),21.0,900,720); arrow=(('hip',),(-200,10),0); up=3.5; sup='bench'; bz=-4.5; fz=1.8; load='bar'
class FrontElevated(SplitBase):
    cam=(64,9,(0,-.3,-.5),20.0,900,720); arrow=(('hip',),(-180,10),0); fup=1.15; sup='floor'; bz=-4.0; fz=1.9; load='db'; lean=(2,6)
# ---------- one leg
class BarOneLeg(Ex):
    work=('quads','glutes'); cam=(64,9,(0,-.1,1.2),21.2,900,720); arrow=(('hip',),(-260,20),0)
    def pose(s,t):
        k=s.k; lean=ang(5,38,t); p={'curl':85,'neck':ang(-3,-22,t),'rootR':rot(X,lean)}
        p['foot.R']=np.array([-.6,s.ank,0]); p['footR.R']=rot(Y,-8); p['knee.R']=np.array([-.14,0,1])
        hz=ang(0,-2.2*k,t); top=(s.leg+s.shin)*.99; y=s.ank+ang(np.sqrt(top**2),s.shin*.96,t); hy=y+(s.root[1]-s.hip[1]); p['root']=np.array([0,hy,hz])
        a=np.radians(ang(26,93,t)); L=(s.leg+s.shin)*.985; H=np.array([.75,y,hz]); p['foot.L']=H+np.array([.15,-np.cos(a)*L,np.sin(a)*L]); p['footR.L']=rot(X,-np.degrees(a)*.75); p['knee.L']=np.array([0,np.sin(a),np.cos(a)])
        backbar(s,p); return p
    def props(s,f): return barbell(s.bar,X)
ALL.update({'rocking-calf-raise':RockingCalf,'barbell-seated-calf-raise':SeatedCalfBar,'seated-calf-raise':SeatedCalfMachine,'barbell-bench-front-squat':BenchFrontSquat,'step-up':StepUp,'barbell-bench-squat':BenchSquat,'smith-machine-split-squat':SmithSplit,'barbell-one-leg-squat':BarOneLeg,'barbell-step-up':BarStepUp,'smith-bulgarian-split-squat':SmithBulgarian,'barbell-bulgarian-split-squat':BarBulgarian,'front-foot-elevated-split-squat':FrontElevated})
# ---------- batch 2
class OverheadSquat(SquatBase):
    work=('quads','glutes','delts'); cam=(30,9,(0,1.2,.2),25.0,840,720); arrow=(('hip',),(230,0),0); lean0,lean1=1,24; w=1.7; out=26; deep=.95
    def pose(s,t):
        k=s.k; p={'curl':85}; s.base(p,t); p['neck']=ang(0,-14,t); p['clav']=(24,-6); rt=p['root']; R=p['rootR']
        A=s.ua+s.fa; dx=A*.56; sh=R@(np.array([0,s.sh[1]+.7,s.sh[2]])-s.root)+rt
        # arms stay locked straight, the bar stays over the middle of the foot
        dz=np.clip(.25-sh[2],-A*.5,A*.5); s.bar=np.array([0,sh[1]+np.sqrt(max(1,(A*.985)**2-dx*dx-dz*dz))+.25,sh[2]+dz])
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*(s.sh[0]+dx),0,0]),nrm(Y+X*q*.25),Z); p['elbow'+d]=np.array([q*.4,-1,-.2])
        return p
    def props(s,f): return barbell(s.bar,X)
class WideSquat(Squat):
    cam=(10,9,(0,-.3,.2),20.8,860,720); arrow=(('bar',),(-330,60),0)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':ang(-4,-22,t),'rootR':rot(X,ang(5,36,t))}; s.stand(p,2.55,0,36); top=np.sqrt(((s.leg+s.shin)*.985)**2-(2.55-s.hip[0])**2)
        p['root']=np.array([0,s.ank+ang(top,s.shin*.9,t)+(s.root[1]-s.hip[1]),ang(0,-1.3*k,t)]); backbar(s,p); return p
class BeltSquat(Ex):
    work=('quads','glutes'); cam=(20,13,(0,.5,.4),21.6,860,720); arrow=(('hip',),(215,-20),0); H=1.7
    def pose(s,t):
        k=s.k; h=s.H; p={'curl':85,'rootR':rot(X,ang(2,18,t)),'neck':ang(0,-10,t)}
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.6,s.ank+h,0]); p['footR'+d]=rot(Y,q*22); p['knee'+d]=np.array([q*.4,0,1])
        y=s.ank+h+ang(s.leg+s.shin-.2,s.shin*.93,t); p['root']=np.array([0,y+(s.root[1]-s.hip[1]),ang(0,-1.5*k,t)])
        s.hy=y; p['clav']=(-3,0)
        for d,q in(('.L',1),('.R',-1)): c=np.array([q*1.5*k,s.floor+h+7.7*k,2.7]); s.grip(p,d,c,nrm(Z),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.3,-1,-.4])
        return p
    def props(s,f):
        fl=s.floor; h=s.H; k=s.k; rt=s.p['root']; o=[box([q*1.75,fl+h/2,.45],[2.1,h,3.2]) for q in(1,-1)]
        y=rt[1]-.1; R=s.p['rootR']; ell=lambda a:rt+np.array([np.cos(a)*1.45*k,.05,np.sin(a)*1.05*k+.05]); o+=[tube([ell(a)-Y*b for a in np.linspace(0,2*np.pi,13)],.13,8) for b in(-.1,.55)]
        hook=np.array([0,s.hy-2.0,rt[2]+.2]); o+=[('wire',[ell(np.pi/2)-Y*.55,hook]),('wire',[ell(0)-Y*.55,hook]),('wire',[ell(np.pi)-Y*.55,hook]),ball(hook,.2)]
        w=hook[1]-1.0; o+=[cyl(hook,[0,w,hook[2]],.12)]+plate([0,w,hook[2]],Z,1.3,.5)
        for q in(1,-1): x=q*1.5*k; yy=fl+h+7.7*k; o+=[cyl([x,yy,1.9],[x,yy,3.4],.17),cyl([x,yy,3.4],[q*4.2,yy,2.4],.15),box([q*4.2,(yy+fl)/2,2.4],[.35,yy-fl,.35]),box([q*4.2,fl+.2,2.4],[.9,.4,2.0])]
        return o
class Adduction(SeatMachine):
    work=('adductors',); cam=(8,19,(0,-1.7,1.4),18.4,860,720); arrow=(('knee.L',),(10,-80),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':4}; s.seat(p,-10,-1.2); th=np.radians(ang(40,3,t)); s.th=th; hz=p['root'][2]; hx=s.hip[0]; hy=p['root'][1]-(s.root[1]-s.hip[1])
        for d,q in(('.L',1),('.R',-1)):
            u=np.array([q*np.sin(th),0,np.cos(th)]); K=np.array([q*hx,hy+.1,hz])+u*s.leg*.99
            p['foot'+d]=np.array([K[0],K[1]-s.shin*.97,K[2]+.25]); p['footR'+d]=rot(Y,q*np.degrees(th)*.9); p['knee'+d]=nrm(np.array([q*np.sin(th)*.6,1,np.cos(th)*.8]))
            c=np.array([q*1.75,s.sy-.35,hz+.35]); s.grip(p,d,c,-Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.5,0,-1])
        p['clav']=(-6,-4); return p
    def props(s,f):
        fl=s.floor; z=s.p0[2]; o=s.chair(h=8.0); piv=s.sy-2.4
        for d,q in(('.L',1),('.R',-1)):
            K=f.r.info['knee'+d]; A=f.r.info['ankle'+d]; u=nrm(np.array([q*np.sin(s.th),0,np.cos(s.th)])); n=np.array([-q*np.cos(s.th),0,np.sin(s.th)])
            c=K+n*.72-u*.45; o+=[box(c+Y*.15,[.42,1.35,1.5],rot(Y,q*np.degrees(s.th))),cyl(c-Y*.5,[c[0],piv,c[2]],.16),cyl([c[0],piv,c[2]],[q*.35,piv,z+.6],.18),box([A[0],A[1]-.95,A[2]+.4],[1.0,.3,1.6],rot(Y,q*np.degrees(s.th))),cyl([A[0],A[1]-1.05,A[2]+.2],[A[0],piv,A[2]+.0],.12)]
            o+=[cyl([q*1.75,s.sy-.9,z+.35],[q*1.75,s.sy+.3,z+.35],.14)]
        return o+[box([0,(piv+fl)/2,z+.6],[1.2,piv-fl,.9])]
class WedgeGoblet(Goblet):
    work=('quads','glutes'); cam=(52,9,(0,-.3,.3),20.0,860,720); arrow=(('bar',),(-200,40),0); lean0,lean1=0,7; w=1.25; out=14; deep=.9; L=.5
    def base(s,p,t):
        SquatBase.base(s,p,t)
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=p['foot'+d]+np.array([0,s.L,0]); p['footR'+d]=rot(Y,q*s.out)@rot(X,17); p['toe'+d]=-17
        top=s.leg+s.shin-.16; y=s.ank+s.L+ang(top,s.shin*s.deep,t)+(s.root[1]-s.hip[1]); p['root']=np.array([0,y,ang(.0,-1.0*s.k,t)]); R=p['rootR']; s.T_=lambda v:R@(np.asarray(v,float)-s.root)+p['root']
    def props(s,f):
        fl=s.floor; o=Goblet.props(s,f)
        y1=fl+.62; P=np.array([[-2.2,fl,-1.0],[2.2,fl,-1.0],[-2.2,y1,-1.0],[2.2,y1,-1.0],[-2.2,fl,.8],[2.2,fl,.8]])
        return o+[('wire',[P[a],P[b]]) for a,b in((0,1),(2,3),(0,2),(1,3),(0,4),(1,5),(2,4),(3,5),(4,5))]
ALL.update({'overhead-squat':OverheadSquat,'barbell-wide-squat':WideSquat,'belt-squat':BeltSquat,'hip-adduction-machine':Adduction,'heel-elevated-goblet-squat':WedgeGoblet})
# ---------- batch 3: stepping lunges
class StepLunge(Ex):
    """from feet together: step (t 0..0.5), then down"""
    work=('quads','glutes'); cam=(72,9,(0,-.1,.2),20.6,900,720); load='db'; back=False; smithy=False; H=0.; contra=False
    def pose(s,t):
        k=s.k; u=min(1,t*2); v=max(0,t*2-1); u=u*u*(3-2*u); h=s.H*k; p={'curl':85,'neck':-2,'rootR':rot(X,ang(2,7,t))}
        lift=np.sin(np.pi*u)*.8+(h*np.sin(np.pi*u)*.2)
        if s.back:
            z0=s.z0*k; f=np.array([.8,s.ank+h,z0]); b=np.array([-.8,s.ank+h*(1-u)+lift+.78*v,z0-6.0*k*u]); p['foot.L']=f; p['foot.R']=b; a=ang(0,50,max(v,u*.6)); p['footR.R']=rot(X,a); p['toe.R']=-a; p['footR.L']=rot(Y,3); b[1]=s.ank+h*(1-u)+lift+ang(0,.78,max(v,u*.6))
            hzm=z0-ang(0,2.7*k,u); hz=hzm+ang(0,-.0,v)
        else:
            z0=s.z0*k; b=np.array([-.8,s.ank+.78*v,z0]); f=np.array([.8,s.ank+lift,z0+6.0*k*u]); p['foot.L']=f; p['foot.R']=b; p['footR.R']=rot(X,50*v); p['toe.R']=-50*v; p['footR.L']=rot(Y,3)@rot(X,-12*np.sin(np.pi*u))
            hz=z0+3.1*k*u
        p['knee.L']=np.array([.06,0,1]); p['knee.R']=np.array([-.06,-.6*v,1])
        full=(s.leg+s.shin)*.978
        top=min(s.ank+h+np.sqrt(max(1,full**2-(f[2]-hz)**2)) if not (s.back is False and u<.5) else 99, b[1]+np.sqrt(max(1,full**2-(b[2]-hz)**2)) if not (s.back and u<.5) else 99, s.ank+(h if s.back else 0)+full)
        if s.back and h: top=min(top,s.ank+h+np.sqrt(max(1,full**2-(f[2]-hz)**2)))
        low=s.ank+(h*.55 if s.back else 0)+s.shin*.88
        low=max(low,s.floor+s.leg+.62)
        p['root']=np.array([0,ang(top,low,v)+(s.root[1]-s.hip[1]),hz])
        if s.load=='db': hang(s,p,.55,.1)
        elif s.load=='bar': backbar(s,p)
        else: backbar(s,p,zfix=s.z0*k-.9*k)
        return p
    def props(s,f):
        o=[]; fl=s.floor
        if s.H: h=s.H*s.k; o+=[box([0,fl+h/2,s.z0*s.k+.55],[4.2,h,3.0])]
        return o+(dbs(s) if s.load=='db' else barbell(s.bar,X) if s.load=='bar' else smithrig(s))
class BarLunge(StepLunge): load='bar'; z0=-2.8; arrow=(('ankle.L',),(30,-80),1); cam=(70,9,(0,.0,.1),21.0,920,720)
class DbForward(StepLunge): z0=-2.8; arrow=(('ankle.L',),(30,-80),1); cam=(70,9,(0,-.1,.1),20.4,920,720)
class BarReverse(StepLunge): load='bar'; back=True; z0=2.6; arrow=(('ankle.R',),(-30,-80),1); cam=(70,9,(0,.0,-.3),21.0,920,720)
class DbReverse(StepLunge): back=True; z0=2.6; arrow=(('ankle.R',),(-30,-80),1); cam=(70,9,(0,-.1,-.3),20.4,920,720)
class Deficit(StepLunge): back=True; z0=2.6; H=1.1; arrow=(('ankle.R',),(-30,-80),1); cam=(72,9,(0,.2,-.3),21.4,920,720)
class SmithReverse(StepLunge): load='smith'; back=True; z0=2.0; arrow=(('ankle.R',),(-30,-70),1); cam=(72,8,(0,.1,-.9),21.6,900,720)
class Lateral_(Ex):
    """step out to the side and sit into that leg"""
    work=('quads','glutes','adductors'); cam=(14,11,(0,-.4,.4),20.0,960,720); arrow=(('ankle.L',),(0,-78),1)
    def pose(s,t):
        k=s.k; u=min(1,t*2); v=max(0,t*2-1); u=u*u*(3-2*u); x0=-2.0*k
        xr=x0-.85; xl=x0+.85+4.4*k*u; p={'curl':85,'neck':ang(-2,-18,v),'rootR':rot(X,ang(3,36,v))}
        p['foot.L']=np.array([xl,s.ank+np.sin(np.pi*u)*.7,0]); p['foot.R']=np.array([xr,s.ank,0]); p['footR.L']=rot(Y,ang(5,18,u)); p['footR.R']=rot(Y,-5); p['knee.L']=nrm(np.array([.3*u,0,1])); p['knee.R']=np.array([-.05,0,1])
        hx=x0+1.6*k*u; full=(s.leg+s.shin)*.985; reach=lambda fx,q: s.ank+np.sqrt(max(1,full**2-(fx-(hx+q*s.hip[0]))**2))
        top=min(reach(p['foot.R'][0],-1),reach(p['foot.L'][0],1),s.ank+full)
        hxl=x0+3.2*k; hy=s.ank+s.shin*.95; hx2=ang(hx,hxl,v)
        y=ang(top,hy,v)
        # the straight leg must reach the floor
        y=min(y,s.ank+np.sqrt(max(1,((s.leg+s.shin)*.993)**2-(hx2-s.hip[0]-xr)**2)))
        p['root']=np.array([hx2,y+(s.root[1]-s.hip[1]),ang(0,-1.5*k,v)]); R=p['rootR']; p['clav']=(-3,6*v); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; a=S+np.array([q*.45,-(s.ua+s.fa)*.95-.7,.1]); b=np.array([xl+q*.95,S[1]-(s.ua+s.fa)*.97,S[2]+.3]); c=mix(a,b,v); s.h[d]=c; s.grip(p,d,c,-Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.3,0,-1])
        return p
    def props(s,f): return dbs(s)
class DbBenchSquat(Goblet):
    cam=(60,9,(0,-.3,-.1),20.2,880,720); arrow=(('bar',),(-190,30),0); lean0,lean1=2,26; deep=.95
    def props(s,f): top=s.ank+s.shin*s.deep-1.22*s.k; return Goblet.props(s,f)+seatbench(s,top,-2.6*s.k-.2)
ALL.update({'barbell-lunge':BarLunge,'forward-lunge':DbForward,'barbell-reverse-lunge':BarReverse,'reverse-lunge':DbReverse,'deficit-reverse-lunge':Deficit,'smith-machine-reverse-lunge':SmithReverse,'dumbbell-lateral-lunge':Lateral_,'dumbbell-bench-squat':DbBenchSquat})
# ---------- batch 4
class Zercher(SquatBase):
    work=('quads','glutes'); cam=(58,9,(0,-.3,.6),20.2,880,720); arrow=(('bar',),(-230,30),0); lean0,lean1=1,24; w=1.8; out=26; deep=.93
    def pose(s,t):
        k=s.k; p={'curl':80}; s.base(p,t); p['clav']=(0,8); R=p['rootR']
        for d,q in(('.L',1),('.R',-1)):
            S=s.T_([q*s.sh[0],s.sh[1],s.sh[2]]); E=S+nrm(np.array([q*.04,-1,ang(.13,.34,t)]))*s.ua*.98; f=nrm(np.array([-q*.16,.82,.55])); p['hand'+d]=E+f*s.fa; p['elbow'+d]=nrm(E-(S+E+f*s.fa)/2); p['grip'+d]=(nrm(f+Z*.2),np.array([-q,0,0]))
            if d=='.L': s.bar=np.array([0,E[1]+.42*k,E[2]+.28*k])
        return p
    def props(s,f): return barbell(s.bar,X)
class SmithSquat(Ex):
    work=('quads','glutes'); cam=(66,8,(0,.4,-.4),22.0,860,720); arrow=(('hip',),(-200,10),0); fz=.35; deep=.9; lean=(4,32); back=1.5
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':ang(-3,-18,t),'rootR':rot(X,ang(s.lean[0],s.lean[1],t))}; s.stand(p,1.45,s.fz*k,18)
        hz=ang(0,-s.back*k,t); dz=s.fz*k-hz; top=np.sqrt(max(1,((s.leg+s.shin)*.985)**2-dz*dz)); p['root']=np.array([0,s.ank+ang(top,s.shin*s.deep,t)+(s.root[1]-s.hip[1]),hz])
        if not hasattr(s,'zb'):
            q={**p,'rootR':rot(X,s.lean[0]),'root':np.array([0,s.ank+np.sqrt(((s.leg+s.shin)*.985)**2-(s.fz*k)**2)+(s.root[1]-s.hip[1]),0])}; backbar(s,q); s.zb=s.bar[2]
        backbar(s,p,zfix=s.zb); return p
    def props(s,f): return smithrig(s)
class SmithHack(SmithSquat):
    fz=1.7; lean=(1,8); back=.55; deep=.9; arrow=(('hip',),(-260,10),0); cam=(74,8,(0,.4,.1),22.0,860,720)
    def pose(s,t):
        p=SmithSquat.pose(s,t)
        for d,q in(('.L',1),('.R',-1)): p['knee'+d]=np.array([q*.3,0,1])
        return p
class BarHack(Ex):
    work=('quads','glutes','hams'); cam=(-112,9,(0,-.4,-.3),19.8,860,720); arrow=(('hip',),(200,0),0)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':ang(-3,-14,t),'rootR':rot(X,ang(3,22,t))}; p['clav']=(-4,-12)
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.25,s.ank+.25,.35]); p['footR'+d]=rot(Y,q*16)@rot(X,9); p['toe'+d]=-9; p['knee'+d]=np.array([q*.28,0,1])
        hz=ang(-.1,-.9*k,t); y=s.ank+.25+ang(np.sqrt(((s.leg+s.shin)*.985)**2-.3),s.shin*1.0,t); p['root']=np.array([0,y+(s.root[1]-s.hip[1]),hz]); R=p['rootR']
        S=R@(np.array([0,s.sh[1],s.sh[2]])-s.root)+p['root']; bz=ang(-1.65,-1.35,t)*k+hz*ang(1,.6,t); A=(s.ua+s.fa)*.99; dx=1.55*k-s.sh[0]*.9; dz=bz-S[2]
        s.bar=np.array([0,S[1]-np.sqrt(max(1,A*A-dz*dz-dx*dx))-.6,bz])
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*1.75*k,0,0]),nrm(np.array([0,-1,dz/A*.6])),Z); p['elbow'+d]=np.array([q*1,0,-.3])
        return p
    def props(s,f): return barbell(s.bar,X,r=1.6)
class SumoDb(SquatBase):
    work=('quads','glutes','adductors'); cam=(20,9,(0,-.5,.3),19.8,880,720); arrow=(('hip',),(260,0),0); lean0,lean1=4,20
    def pose(s,t):
        k=s.k; p={'curl':60,'rootR':rot(X,ang(4,20,t)),'neck':ang(0,-14,t)}; s.stand(p,2.55,0,40); w=2.55; top=np.sqrt(((s.leg+s.shin)*.985)**2-(w-s.hip[0])**2)
        p['root']=np.array([0,s.ank+ang(top,s.shin*.88,t)+(s.root[1]-s.hip[1]),ang(0,-.8*k,t)]); R=p['rootR']; p['clav']=(-6,4)
        S=R@(np.array([0,s.sh[1],s.sh[2]])-s.root)+p['root']; A=(s.ua+s.fa)*.95; c=np.array([0,S[1]-A-.35,S[2]+.55*k]); s.c=c
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,c+np.array([q*.42,0,0]),nrm(np.array([-q*.45,-1,.1])),np.array([-q,.15,0])); p['elbow'+d]=np.array([q*.6,0,-1])
        return p
    def props(s,f): c=s.c; return [cyl(c+Y*.1,c-Y*1.7,.17),cyl(c+Y*.1,c+Y*.55,.8,28),cyl(c-Y*1.9,c-Y*1.3,.8,28)]
class DbSquat(SquatBase):
    work=('quads','glutes'); cam=(56,9,(0,-.4,.3),20.0,860,720); arrow=(('hip',),(-220,10),0); lean0,lean1=2,34; w=1.7; out=20; deep=.95
    def pose(s,t):
        p={'curl':85}; s.base(p,t); p['neck']=ang(0,-24,t); p['root']=p['root']+np.array([0,0,-.35*t]); hang(s,p,.6,.15); return p
    def props(s,f): return dbs(s)
# ---------- machines: calf raises, leg press, hack squat
class StandCalfMachine(Ex):
    work=('calves',); cam=(-112,8,(0,1.2,.2),22.8,820,720); arrow=(('shoulder.R',),(120,0),1); step=1.0
    def pose(s,t):
        a=ang(-17,36,t); p={'curl':85,'neck':0}
        for d,q in(('.L',1),('.R',-1)): p['foot'+d],p['footR'+d],p['toe'+d]=foot_on_ball(s,a,q*1.0,s.step,r=2.2); p['toe'+d]=-a; p['knee'+d]=np.array([q*.08,0,1])
        p['root']=np.array([0,p['foot.L'][1]+(s.leg+s.shin)*.994+(s.root[1]-s.hip[1]),p['foot.L'][2]+.05]); p['clav']=(8,0)
        rt=p['root']; sy=rt[1]+(s.sh[1]-s.root[1]); s.pad=np.array([0,sy+.62*s.k,rt[2]+s.sh[2]-.15])
        for d,q in(('.L',1),('.R',-1)): c=np.array([q*2.0*s.k,sy-.15,rt[2]+1.85]); s.grip(p,d,c,nrm(Y+Z*.3),nrm(np.array([-q,0,.2]))); p['elbow'+d]=np.array([q*.5,-1,0])
        return p
    def block(s): fl=s.floor; return [box([0,fl+s.step/2,2.0],[4.4,s.step,2.2])]
    def props(s,f):
        fl=s.floor; o=s.block(); P=s.pad; k=s.k; z=-3.0; yc=P[1]+.15
        for q in(1,-1):
            x=q*1.45*k; o+=[cyl([x-.62*k,P[1],P[2]],[x+.62*k,P[1],P[2]],.42,22),cyl([x,yc+.2,P[2]],[x,yc+.2,z],.17),cyl([q*2.0*k,P[1]-.8,P[2]+2.0],[q*2.0*k,P[1]+.3,P[2]+1.2],.14),cyl([q*2.0*k,P[1]+.3,P[2]+1.2],[x,yc+.2,P[2]],.12),box([q*2.6,(fl+yc+1.2)/2,z-.3],[.35,yc+1.2-fl,.35]),box([q*2.6,fl+.18,z+1.0],[.8,.36,4.6])]
        return o+[box([0,yc+.2,z],[5.55,.7,.6]),box([0,yc+1.2,z-.3],[5.55,.35,.35])]+[box([0,yc-3.0-i*.55,z-.35],[2.6,.45,1.0]) for i in range(5)]
class SmithCalf(StandCalfMachine):
    cam=(-112,8,(0,1.4,.0),22.6,820,720); arrow=(('shoulder.R',),(120,0),1)
    def pose(s,t):
        p=StandCalfMachine.pose(s,t); backbar(s,p)
        if not hasattr(s,'zb'): s.zb=s.bar[2]
        backbar(s,p,zfix=s.zb); return p
    def props(s,f): return s.block()+smithrig(s,3.2)
class OneLegCalf(Ex):
    """single leg on a step, dumbbell in the working side hand, other hand on the wall post"""
    work=('calves',); cam=(-124,9,(0,1.0,.2),22.2,860,720); arrow=(('shoulder.R',),(126,0),1); step=1.0
    def pose(s,t):
        a=ang(-18,36,t); k=s.k; p={'curl':85}
        p['foot.R'],p['footR.R'],p['toe.R']=foot_on_ball(s,a,-.45,s.step,r=2.2); p['toe.R']=-a; p['knee.R']=np.array([-.05,0,1])
        p['root']=np.array([-.1,p['foot.R'][1]+(s.leg+s.shin)*.994+(s.root[1]-s.hip[1]),p['foot.R'][2]+.05])
        p['foot.L']=p['root']+np.array([.8,-(s.root[1]-s.hip[1])-s.leg-s.shin*.3,-s.shin*.82]); p['footR.L']=rot(X,70); p['knee.L']=np.array([0,-.2,1])
        hang(s,p,.55,.05,sides=('.R',)); sy=p['root'][1]+(s.sh[1]-s.root[1])
        c=np.array([3.9*k,sy-1.5,2.0]); s.cL=c; s.grip(p,'.L',c,nrm(Z+X*.2),X); p['elbow.L']=np.array([.3,-1,-.3]); p['curl']=80
        return p
    def block(s): fl=s.floor; return [box([-.3,fl+s.step/2,2.0],[3.6,s.step,2.2])]
    def props(s,f): fl=s.floor; x=s.cL[0]+.45; return s.block()+dbs(s)+[box([x,fl+8.0,s.cL[2]],[.4,16.0,.9]),box([x,fl+.18,s.cL[2]],[1.6,.36,2.6])]
class SeatedOneCalf(SeatedCalfBar):
    cam=(-64,10,(0,-2.2,.8),18.0,860,720); arrow=(('knee.R',),(-30,-90),1)
    def pose(s,t):
        p={}; s.seat_(p,t); base=s.step
        p['foot.L']=np.array([1.5,s.ank,s.hz+s.leg*.96]); p['footR.L']=rot(Y,8); p['toe.L']=0
        r=look_(s,p); K=r.info['knee.R']; c=np.array([K[0],K[1]+1.12,K[2]-.55]); s.c=c; p['clav']=(-4,4)
        s.grip(p,'.R',c+np.array([0,.05,0]),nrm(np.array([.9,0,.3])),-Y); p['elbow.R']=np.array([-1,.1,-.4])
        K2=r.info['knee.L']; s.grip(p,'.L',np.array([K2[0],K2[1]+.62,K2[2]-1.5]),nrm(Z),-Y); p['elbow.L']=np.array([.6,-.1,-1]); p['curl']=60
        return p
    def block(s): return [box([-1.05,s.floor+s.step/2,s.bz+.45],[1.9,s.step,1.7])]
    def props(s,f): c=s.c; ax=Y; return s.block()+[cyl(c-Y*.75,c+Y*.95,.15),cyl(c-Y*.75,c-Y*.2,.62,26),cyl(c+Y*.45,c+Y*1.0,.62,26)]+seatbench(s,s.sy-.62,s.hz+.1,4.4,2.6)
class PressCalf(Ex):
    """45 degree leg press, legs straight, only the ankles move"""
    work=('calves',); cam=(72,8,(0,-2.4,1.5),18.8,1000,720); arrow=(('head',),(40,-20),1)
    def pose(s,t):
        k=s.k; R=rot(X,-48); p={'rootR':R,'neck':20,'curl':80,'spine':4}; H=np.array([0,-6.0,-2.4]); p['root']=H+R@(s.root-np.array([0,s.hip[1],s.hip[2]])); s.R=R; s.p0=p['root']; u=nrm(np.array([0,.70,.71])); s.u=u
        a=ang(-20,26,t); Rf=rot(X,-112+a); s.ball=[]; D=(s.leg+s.shin)*.985
        for d,q in(('.L',1),('.R',-1)):
            N=H+u*D+np.array([q*1.15,0,0]); p['foot'+d]=N; p['footR'+d]=Rf; p['toe'+d]=-a*.8; p['knee'+d]=np.array([q*.15,.7,-.7]); s.ball.append(N+Rf@np.array([0,-.82,1.15]))
            c=H+np.array([q*2.35,1.1,.3]); s.grip(p,d,c,nrm(np.array([0,-.75,.65])),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.35,-.2,-1])
        s.H0=H; s.D=D; s.head=(s.ball[0]+s.ball[1])/2+Y*1.2; p['clav']=(-6,-6); return p
    def props(s,f):
        fl=s.floor; R=s.R; u=s.u; b=lambda v,sz: box(R@(np.asarray(v)-s.root)+s.p0,sz,R); Q=rot(X,45); m=(s.ball[0]+s.ball[1])/2; n=nrm(np.cross(X,u)); n=n if n[1]>0 else -n
        c=m+u*.3+n*.5; o=[box(c,[4.6,.4,3.6],Q),b([0,s.root[1]+3.6,-1.66*s.k-.15],[2.4,8.0,.5]),box(np.array([0,-7.55,-1.6]),[2.4,.5,2.8],rot(X,-14))]
        L=s.D+4.0
        for q in(1,-1): a0=np.array([q*2.75,-7.6,-.6]); o+=[cyl(a0,a0+u*L,.2)]+[cyl([q*2.35,-6.2,-2.1],[q*2.35,-3.8,-1.2],.14)]
        top=np.array([0,-7.6,-.6])+u*L; return o+[box([0,(top[1]+fl)/2,top[2]],[6.0,.4,.4]),box([2.75,(top[1]+fl)/2,top[2]],[.4,top[1]-fl,.4]),box([-2.75,(top[1]+fl)/2,top[2]],[.4,top[1]-fl,.4]),box([0,fl+.2,(top[2]-4.5)/2],[6.0,.4,top[2]+6.5])]+[cyl(c-X*2.75,c+X*2.75,.14)]+[q for a in(1,-1) for q in plate(c+X*a*3.3,X,.95,.5)]
class HackMachine(Ex):
    """back on the sled pad, feet forward on a slanted platform"""
    work=('quads','glutes'); cam=(70,8,(0,-.6,.3),20.4,920,720); arrow=(('hip',),(-210,-30),0)
    def pose(s,t):
        k=s.k; lean=-32; R=rot(X,lean); p={'rootR':R,'neck':14,'curl':80}; u=nrm(R@Y); s.u=u; s.R=R
        P=np.array([0,s.floor+1.7,2.3]); s.P=P; D0=(s.leg+s.shin)*.95; D1=(s.leg+s.shin)*.6
        axis=nrm(np.array([0,.80,-.6])); hip=P+axis*ang(D0,D1,t); p['root']=hip+R@(s.root-np.array([0,s.hip[1],s.hip[2]])); s.p0=p['root']; rt=p['root']; T=lambda v:R@(np.asarray(v,float)-s.root)+rt; s.T_=T
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=P+np.array([q*1.25,.1,0]); p['footR'+d]=rot(X,-22)@rot(Y,q*12); p['knee'+d]=np.array([q*.28,.5,1])
        p['clav']=(0,0)
        for d,q in(('.L',1),('.R',-1)): c=T([q*2.35*k,s.sh[1]+.35*k,1.3*k]); s.grip(p,d,c,nrm(R@np.array([0,1,.1])),np.array([-q,0,0])); p['elbow'+d]=nrm(R@np.array([q*.75,-1,.5]))
        return p
    def props(s,f):
        fl=s.floor; R=s.R; T=s.T_; u=s.u; k=s.k; P=s.P; o=[]
        pad=T([0,s.root[1]+2.7,-1.45*k-.2]); o+=[box(pad,[2.3,6.6,.45],R)]
        for q in(1,-1):
            x=q*1.45*k; sp=T([x,s.sh[1]+.75*k,-.1]); o+=[cyl(sp-X*.55*k,sp+X*.55*k,.4,20),cyl(sp,T([x,s.sh[1]+.75*k,-1.7]),.16),cyl(T([q*2.35*k,s.sh[1]+.35*k,.7*k]),T([q*2.35*k,s.sh[1]+.35*k,1.95*k]),.14),cyl(T([q*2.35*k,s.sh[1]+.35*k,.7*k]),T([x,s.sh[1]+.6,-1.7]),.12)]
            a=np.array([q*2.35,fl+.6,0]); a[2]=pad[2]-(a[1]-pad[1])*u[2]/u[1]*(-1) if False else 0
            z0=pad[2]-u[2]*3.0; y0=pad[1]-u[1]*3.0; lo=np.array([q*2.35,fl+.4,z0+u[2]/u[1]*(fl+.4-y0)-1.1]); hi=lo+u*13.5; o+=[cyl(lo,hi,.22),box([q*2.35,(hi[1]+fl)/2,hi[2]-.1],[.35,hi[1]-fl,.35]),box([q*2.35,fl+.18,(hi[2]+4.0)/2],[.5,.36,4.0-hi[2]+.6])]
        o+=[box(P+np.array([0,-1.1,.45]),[4.6,.45,3.6],rot(X,-22)),box([0,(P[1]-1.5+fl)/2,P[2]+1.0],[3.8,P[1]-1.5-fl,.5])]
        ax=T([0,s.sh[1]-.6,-2.2]); o+=[cyl(ax-X*3.4,ax+X*3.4,.16)]+plate(ax+X*3.1,X,1.5,.45)+plate(ax-X*3.1,X,1.5,.45)
        return o
ALL.update({'zercher-squat':Zercher,'smith-machine-squat':SmithSquat,'smith-hack-squat':SmithHack,'barbell-hack-squat':BarHack,'dumbbell-sumo-squat':SumoDb,'dumbbell-squat':DbSquat,'standing-calf-raise':StandCalfMachine,'smith-reverse-calf-raise':SmithCalf,'single-leg-calf-raise':OneLegCalf,'dumbbell-seated-one-leg-calf-raise':SeatedOneCalf,'leg-press-calf-raise':PressCalf,'hack-squat':HackMachine})
_d=ALL['smith-reverse-calf-raise']; _y,_p,(_a,_b,_c),_h,_W,_H=_d.cam; _d.cam=(_y,_p,(_a,_b-.5,_c),_h*1.07,_W,_H)
