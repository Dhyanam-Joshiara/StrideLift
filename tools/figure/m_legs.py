from m_upper import *
class SquatBase(Ex):
    """squat with something in front; keeps the hips over the feet"""
    work=('quads','glutes'); cam=(34,9,(0,-.3,.3),20.0,860,720); arrow=(('hip',),(150,0),0); lean0,lean1=2,20; deep=.97; w=1.6; out=24
    def base(s,p,t):
        R=rot(X,ang(s.lean0,s.lean1,t)); p['rootR']=R; p['neck']=ang(0,-16,t); s.stand(p,s.w,0,s.out); top=s.leg+s.shin-.16; y=s.ank+ang(top,s.shin*s.deep,t)+(s.root[1]-s.hip[1]); S=R@(np.array([0,s.sh[1],s.sh[2]])-s.root); p['root']=np.array([0,y,.35-S[2]*.62]); s.T_=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; s.R=R; s.r.info={}; s.hipz=p['root']
class FrontSquat(SquatBase):
    work=('quads',); cam=(30,9,(0,-.1,.3),20.8,860,720); arrow=(('bar',),(-280,40),0); lean1=16
    def pose(s,t):
        k=s.k; p={'curl':60}; s.base(p,t); p['clav']=(8,12); s.bar=s.T_([0,s.sh[1]+.62*k,s.sh[2]+1.35*k])
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=s.bar+np.array([-q*.1,.12,-.35])+np.array([q*.0,0,.0]); p['elbow'+d]=np.array([q*.55,.25,1]); p['grip'+d]=(nrm(np.array([-q*1,.12,.15])),np.array([0,-1.,0])); p['hand'+d]=s.bar+np.array([q*.25,.38,.12])
        return p
    def props(s,f): return barbell(s.bar,X)
class Goblet(SquatBase):
    work=('quads','glutes'); arrow=(('bar',),(-190,40),0)
    def pose(s,t):
        k=s.k; p={'curl':50}; s.base(p,t); p['clav']=(0,8); s.bar=s.T_([0,s.sh[1]-1.75*k,s.sh[2]+2.2*k])
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=s.bar+np.array([q*.78,.05,-.2]); p['elbow'+d]=np.array([q*.45,-1,.1]); p['grip'+d]=(nrm(np.array([-q*.25,.9,.25])),nrm(np.array([-q,-.2,0])))
        return p
    def props(s,f): b=s.bar; return [cyl(b+Y*-.95,b+Y*.75,.17),cyl(b+Y*.6,b+Y*1.15,.82,28),cyl(b-Y*1.5,b-Y*.95,.82,28)]
class Hinge(Ex):
    work=('hams','glutes'); cam=(56,9,(0,-.3,.6),20.4,900,720); arrow=(('bar',),(96,0),0); knee=.955; lean=68; top=2; w=1.2; zb=-2.3
    def pose(s,t):
        k=s.k; lean=ang(s.top,s.lean,t); R=rot(X,lean); p={'rootR':R,'neck':ang(0,-24,t),'spine':ang(0,-3,t),'curl':85}; s.stand(p,s.w,0,10); hz=ang(0,s.zb*k,t); L=(s.leg+s.shin)*ang(.993,s.knee,t); p['root']=np.array([0,s.ank+np.sqrt(L*L-hz*hz)+(s.root[1]-s.hip[1]),hz]); p['clav']=(-6,ang(0,8,t)); S=R@(np.array([0,s.sh[1],s.sh[2]])-s.root)+p['root']; A=(s.ua+s.fa)*.985; zt=ang(1.35*k,.62,t); dz=np.clip(zt-S[2],-A*.9,A*.9); wx=1.95*k-s.sh[0]; s.bar=np.array([0,S[1]-np.sqrt(A*A-dz*dz-wx*wx)-.72,zt])
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*1.95*k,0,0]),nrm(np.array([0,-1,dz/A])),nrm(-Z)); p['elbow'+d]=np.array([q*.3,0,-1])
        return p
    def props(s,f): return barbell(s.bar,X,r=2.3)
class Rdl(Hinge): pass
class Deadlift(Hinge): work=('glutes','hams','erectors'); knee=.735; lean=58; zb=-2.75; arrow=(('bar',),(120,0),0)
class Lunge(Ex):
    work=('quads','glutes'); cam=(62,9,(0,-.2,.3),19.8,900,720); arrow=(('hip',),(-150,10),0); fz,bz=2.7,-3.6; up=0
    def pose(s,t):
        k=s.k; p={'curl':85,'rootR':rot(X,4)}; f=np.array([.75,s.ank,s.fz*k]); b=np.array([-.75,s.ank+.55+s.up,s.bz*k]); p['foot.L']=f; p['foot.R']=b; p['footR.L']=rot(Y,3); p['footR.R']=rot(X,34 if not s.up else 95); p['toe.R']=-34 if not s.up else 0; p['knee.L']=np.array([.05,0,1]); p['knee.R']=np.array([-.05,-.35,1]); mid=(f[2]+b[2])/2+(.35 if not s.up else 1.2); L=(s.leg+s.shin)*.985; hy=s.ank+np.sqrt(L*L-(f[2]-mid)**2)-.25; p['root']=np.array([0,ang(hy,s.ank+s.shin*1.0+.35,t)+(s.root[1]-s.hip[1]),mid-.1]); R=p['rootR']; p['clav']=(-4,0); s.h={}
        for d,q in(('.L',1),('.R',-1)): S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; c=S+np.array([q*.45,-(s.ua+s.fa)*.95-.7,.1]); s.h[d]=c; s.grip(p,d,c,-Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.2,0,-1])
        return p
    def props(s,f): return dumbbell(s.h['.L'],Z)+dumbbell(s.h['.R'],Z)
class Bulgarian(Lunge):
    up=3.9; fz,bz=1.9,-4.4; cam=(64,9,(0,-.2,-.6),19.8,900,720)
    def props(s,f): fl=s.floor; y=s.ank+s.up-.35; z=s.bz*s.k-.5; return Lunge.props(s,f)+[box([0,y,z],[4.6,.55,1.8]),box([1.7,(y-.3+fl)/2,z],[.4,y-.3-fl,1.3]),box([-1.7,(y-.3+fl)/2,z],[.4,y-.3-fl,1.3])]
class LegPress(Ex):
    work=('quads','glutes'); cam=(74,8,(0,-2.3,1.9),19.0,1000,720); arrow=(('ankle.L',),(20,-92),1)
    def pose(s,t):
        k=s.k; R=rot(X,-48); p={'rootR':R,'neck':20,'curl':80,'spine':4}; H=np.array([0,-6.0,-1.9]); p['root']=H+R@(s.root-np.array([0,s.hip[1],s.hip[2]])); s.R=R; s.p0=p['root']; u=nrm(np.array([0,.70,.71])); s.u=u; D=(s.leg+s.shin)*ang(.60,.965,t); s.pl=H+u*D
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=s.pl+np.array([q*1.35,.15,0]); p['footR'+d]=rot(X,-128)@rot(Y,q*8); p['knee'+d]=np.array([q*.35,1,-.6]); c=H+np.array([q*2.35,1.1,.3]); s.grip(p,d,c,nrm(np.array([0,-.75,.65])),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.35,-.2,-1])
        p['clav']=(-6,-6); return p
    def props(s,f):
        fl=s.floor; R=s.R; u=s.u; b=lambda v,sz: box(R@(np.asarray(v)-s.root)+s.p0,sz,R); Q=rot(X,45); c=s.pl+u*1.05; n=np.array([0,-.71,.70]); o=[box(c,[4.6,.4,4.4],Q),b([0,s.root[1]+3.6,-1.66*s.k-.15],[2.4,8.0,.5]),box(np.array([0,-7.55,-1.1]),[2.4,.5,2.8],rot(X,-14))]
        for q in(1,-1): a0=np.array([q*2.75,-7.6,-.2]); o+=[cyl(a0,a0+u*13.2,.2),cyl(np.array([q*2.35,-6.2,-1.6]),np.array([q*2.35,-4.2,-1.6])+np.array([0,0,.9]),.14)]
        top=np.array([0,-7.6,-.2])+u*13.2; return o+[box([0,(top[1]+fl)/2,top[2]],[6.0,.5,.5]),box([2.75,(top[1]+fl)/2,top[2]],[.5,top[1]-fl,.5]),box([-2.75,(top[1]+fl)/2,top[2]],[.5,top[1]-fl,.5]),box([0,fl+.2,(top[2]-4)/2],[6.0,.4,top[2]+6])]+plate(c+u*1.7+X*2.9,X,1.25,.5)+plate(c+u*1.7-X*2.9,X,1.25,.5)
class LegExt(SeatMachine):
    work=('quads',); cam=(66,10,(0,-1.0,1.6),18.0,900,720); arrow=(('ankle.L',),(-50,-50),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.seat(p,-12,-1.0); K=np.array([0,s.sy+.55,p['root'][2]+s.leg*.99]); th=np.radians(ang(-8,84,t)); s.K=K; s.th=th
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*.95,K[1]-np.cos(th)*s.shin*.99,K[2]+np.sin(th)*s.shin*.99]); p['footR'+d]=rot(X,-np.degrees(th)*.95); p['knee'+d]=nrm(np.array([q*.05,1,.6])); c=np.array([q*1.75,s.sy-.35,p['root'][2]+.5]); s.grip(p,d,c,-Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.3,0,-1])
        p['clav']=(-6,-4); return p
    def props(s,f):
        o=s.chair(h=7.0); a=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; u=nrm(np.array([0,np.sin(s.th),np.cos(s.th)])); r=a+u*.85+np.array([0,np.cos(s.th),-np.sin(s.th)])*.45; pv=np.array([2.15,s.K[1]-.3,s.K[2]]); e=np.array([2.15,r[1],r[2]]); return o+[cyl(r-X*1.75,r+X*1.75,.42,26),cyl(e,pv,.17),cyl(r+X*1.7,e+X*.1,.12),cyl(pv-X*.2,pv+X*.25,.55,26)]+[cyl([q*1.75,s.sy-.9,s.p0[2]+.5],[q*1.75,s.sy+.3,s.p0[2]+.5],.14) for q in(1,-1)]
class LegCurl(Ex):
    work=('hams',); cam=(-112,16,(0,-3.6,-1.4),15.4,1040,720); arrow=(('ankle.R',),(30,-60),1)
    def pose(s,t):
        k=s.k; y=-4.2; s.y=y; R=rot(X,90); p={'rootR':R,'neck':-24,'curl':85}; p['root']=np.array([0,y+1.25*k,0]); Kz=-s.leg*.985+.0; K=np.array([0,y+.95*k,p['root'][2]-(s.root[1]-s.hip[1])-s.leg*.985]); th=np.radians(ang(4,112,t)); s.th=th; s.K=K
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*.95,K[1]+np.sin(th)*s.shin*.97,K[2]-np.cos(th)*s.shin*.97]); p['footR'+d]=rot(X,90+np.degrees(th)*.96-18); p['knee'+d]=np.array([0,-1,-.15]); c=np.array([q*1.55,y-.9,p['root'][2]+s.sh[1]-s.root[1]+1.9]); s.grip(p,d,c,nrm(-Y+Z*.3),np.array([-q,0,0])); p['elbow'+d]=np.array([q*1,.1,.2])
        p['clav']=(16,8); return p
    def props(s,f):
        fl=s.floor; y=s.y; a=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; n=np.array([0,np.cos(s.th),np.sin(s.th)]); u=np.array([0,np.sin(s.th),-np.cos(s.th)]); r=a+n*.82-u*.35; pv=np.array([2.2,s.K[1],s.K[2]]); e=np.array([2.2,r[1],r[2]]); return [box([0,y-.25,1.9],[2.7,.55,9.6]),cyl(r-X*1.8,r+X*1.9,.4,26),cyl(e,pv,.17),cyl(pv-X*.25,pv+X*.25,.55,26),box([0,(y-.5+fl)/2,-1.6],[.6,y-.5-fl,.6]),box([0,(y-.5+fl)/2,5.0],[.6,y-.5-fl,.6]),box([0,fl+.2,1.6],[1.0,.4,9.0]),box([0,fl+.2,-1.6],[3.2,.4,.7]),box([0,fl+.2,5.0],[3.2,.4,.7])]+[cyl([q*1.55,y-1.5,s.root[1]*0+s.sh[1]-s.root[1]+1.9],[q*1.55,y-.3,s.sh[1]-s.root[1]+1.9],.14) for q in(1,-1)]
class HipThrust(Ex):
    work=('glutes','hams'); cam=(66,10,(0,-4.6,.4),14.6,1000,720); arrow=(('bar',),(0,-96),1); bar_=True; bench=True
    def pose(s,t):
        k=s.k; by=-4.4 if s.bench else s.floor-.2; s.by=by; T=s.sh[1]-.75*k-s.root[1]; back=np.array([0,by+.95*k,-3.4]); a=np.radians(ang(-34,1,t) if s.bench else ang(2,33,t)); u=np.array([0,np.sin(a),np.cos(a)]); R=rot(X,-90)@np.eye(3); R=rot(X,-90-np.degrees(a)); p={'rootR':R,'neck':ang(18,30,t),'curl':85 if s.bar_ else 10}; p['root']=back+u*T+np.array([0,0,0]); H=p['root']; hy=(s.root[1]-s.hip[1])
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.35,s.ank,back[2]+T+s.leg*.93+(.2 if s.bench else -1.0)]); p['footR'+d]=rot(Y,q*12); p['knee'+d]=np.array([q*.2,1,.25])
        s.bar=H+R@np.array([0,-.55,1.55*k]); p['clav']=(0,0)
        for d,q in(('.L',1),('.R',-1)):
            if s.bar_: s.grip(p,d,s.bar+np.array([q*2.35*k,0,0]),nrm(Z-Y*.1),-Y); p['elbow'+d]=np.array([q*.8,-.3,-.6])
            else: S=R@(np.array([q*s.sh[0],s.sh[1],0])-s.root)+H; p['hand'+d]=np.array([q*2.5*k,s.floor+.42,back[2]+3.6]); p['elbow'+d]=np.array([q*1,.2,0]); p['grip'+d]=(nrm(Z),-Y)
        return p
    def props(s,f):
        fl=s.floor; o=barbell(s.bar,X,r=2.0) if s.bar_ else []
        if s.bench: o+=[box([0,s.by-.0,-4.3],[7.6,.6,2.6]),box([2.6,(s.by-.3+fl)/2,-4.3],[.5,s.by-.3-fl,1.7]),box([-2.6,(s.by-.3+fl)/2,-4.3],[.5,s.by-.3-fl,1.7])]
        return o
class GluteBridge(HipThrust): bar_=False; bench=False; arrow=(('hip',),(0,-190),1); cam=(66,10,(0,-6.0,.6),12.6,1040,720)
class Calf(Ex):
    work=('calves',); cam=(-140,8,(0,1.7,0),22.4,760,720); arrow=(('shoulder.R',),(104,0),1)
    def pose(s,t):
        k=s.k; a=ang(-14,40,t); p={'curl':85}; r=2.0; s.step=.95; toe=np.array([0,s.floor+s.step,1.35]); lift=np.sin(np.radians(a))*r; 
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.0,s.ank+s.step+lift,1.35-np.cos(np.radians(a))*1.35]); p['footR'+d]=rot(X,a); p['toe'+d]=-a if a>0 else 0; p['knee'+d]=np.array([q*.1,0,1])
        p['root']=np.array([0,p['foot.L'][1]+(s.leg+s.shin)*.992+(s.root[1]-s.hip[1]),p['foot.L'][2]+.1]); p['clav']=(-5,0); s.h={}
        for d,q in(('.L',1),('.R',-1)): c=np.array([q*2.45*k,p['root'][1]+s.sh[1]-s.root[1]-(s.ua+s.fa)*.95-.8,p['root'][2]+.3]); s.h[d]=c; s.grip(p,d,c,-Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.2,0,-1])
        return p
    def props(s,f): return [box([0,s.floor+s.step/2-.1,2.0],[5.4,s.step,2.4])]
class Plank(Ex):
    work=('abs','obliques'); cam=(60,12,(0,-5.6,1.4),13.6,1120,720); arrow=(('hip',),(0,-9999),1)
    def pose(s,t):
        k=s.k; a0=np.array([0,s.floor+1.28,-5.8]); T=s.sh[1]-s.ank; hh=s.floor+s.ua+.72+ang(0,.16,t); th=np.arcsin((hh-a0[1])/T); u=np.array([0,np.sin(th),np.cos(th)]); R=rot(X,90-np.degrees(th)); p={'rootR':R,'neck':-16,'curl':85}; p['root']=a0+R@np.array([0,s.root[1]-s.ank,0]); S=a0+u*T
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=a0+np.array([q*.7,0,0]); p['footR'+d]=rot(X,62); p['toe'+d]=-52; p['knee'+d]=np.array([q*.1,-1,.1]); p['hand'+d]=np.array([q*s.sh[0]*.85,s.floor+.5,S[2]+s.fa*.93]); p['elbow'+d]=np.array([q*.1,-1,-.35]); p['grip'+d]=(Z,np.array([-q,0,0]))
        p['clav']=(0,6); return p
    def props(s,f): return []
class Crunch(Ex):
    work=('abs',); cam=(70,12,(0,-6.2,.6),12.2,1040,720); arrow=(('head',),(-30,-60),1)
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,-88),'spine':ang(-2,46,t),'neck':ang(10,16,t),'curl':20}; p['root']=np.array([0,s.floor+1.3*k,.4]); p['clav']=(16,4)
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.2,s.ank,p['root'][2]+s.leg*.86+.6]); p['footR'+d]=rot(Y,q*8); p['knee'+d]=np.array([q*.15,1,.2])
        s.f.r.pose({**p,'hand.L':[3,-6,-5],'hand.R':[-3,-6,-5],'elbow.L':[1,0,0],'elbow.R':[-1,0,0]}); Rh,th=s.r.T['head']; hd=s.j['head']
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=Rh@(hd+np.array([q*1.0,.55,-.35]))+th; p['elbow'+d]=nrm(Rh@np.array([q*1,.25,-.1])); p['grip'+d]=(nrm(Rh@np.array([-q*.75,.25,-.6])),nrm(Rh@np.array([-q*.5,0,.85])))
        s.r.info['head']=Rh@hd+th; s.head=s.r.info['head']; return p
    def props(s,f): return []
class HangRaise(Ex):
    work=('abs',); cam=(40,6,(0,1.6,.6),24.5,820,720); arrow=(('ankle.L',),(-120,20),1); by=11.2
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,ang(3,-20,t)),'spine':ang(0,14,t),'curl':88,'neck':ang(0,6,t)}; A=s.ua+s.fa; w=2.2*k; sy=s.by-np.sqrt((A*.985)**2-(w-s.sh[0])**2)-.85; p['clav']=(24,0); p['root']=np.array([0,sy-(s.sh[1]-s.root[1]),ang(.0,-.5,t)]); H=p['root']; th=np.radians(ang(4,96,t))
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,np.array([q*w,s.by,0]),nrm(Y+X*q*.05),Z); p['elbow'+d]=np.array([q*1,0,-.2]); L=(s.leg+s.shin)*.985; p['foot'+d]=H+np.array([q*.6,-.5-np.cos(th)*L,.2+np.sin(th)*L]); p['footR'+d]=rot(X,30-np.degrees(th)); p['knee'+d]=nrm(np.array([0,np.sin(th),np.cos(th)]))
        return p
    def props(s,f): return PullUp.props(s,f)
class Twist(Ex):
    work=('obliques','abs'); cam=(14,34,(0,-3.7,0),16.4,900,720); arrow=(('bar',),(0,110),1)
    def pose(s,t):
        k=s.k; tw=ang(-44,44,t); p={'rootR':rot(X,-34),'twist':tw,'spine':10,'look':-tw*.4,'curl':60}; p['root']=np.array([0,s.floor+1.5*k,-1.6]); p['clav']=(0,8); 
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*.75,s.ank+1.5,p['root'][2]+s.leg+2.1]); p['footR'+d]=rot(X,-22); p['knee'+d]=np.array([q*.15,1,.1])
        a=np.radians(ang(-68,68,t)); C=np.array([0,s.floor+5.0*k,-2.4]); s.bar=C+np.array([np.sin(a)*3.6*k,-.75*abs(np.sin(a)),np.cos(a)*3.5*k])
        ax=nrm(np.array([np.cos(a),0,-np.sin(a)])); s.ax=ax
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=s.bar+ax*q*.42-nrm(np.array([np.sin(a),0,np.cos(a)]))*.45; p['elbow'+d]=np.array([q*.7,-1,0]); p['grip'+d]=(nrm(np.array([np.sin(a),0,np.cos(a)])),-ax*q)
        return p
    def props(s,f): return []
class DbRow2(Row):
    def pose(s,t):
        p=Row.pose(s,t); s.h={}
        for d,q in(('.L',1),('.R',-1)): c=s.bar+np.array([q*ang(1.75,2.25,t)*s.k,0,0]); s.h[d]=c; s.grip(p,d,c,-Y,np.array([-q,0,0]))
        return p
    def props(s,f): return dumbbell(s.h['.L'],Z)+dumbbell(s.h['.R'],Z)
ALL.update({'db-row-two':DbRow2,'front-squat':FrontSquat,'goblet-squat':Goblet,'romanian-deadlift':Rdl,'deadlift':Deadlift,'lunge':Lunge,'bulgarian-squat':Bulgarian,'leg-press':LegPress,'leg-extension':LegExt,'leg-curl':LegCurl,'hip-thrust':HipThrust,'glute-bridge':GluteBridge,'calf-raise':Calf,'plank':Plank,'crunch':Crunch,'hanging-leg-raise':HangRaise,'russian-twist':Twist})
_op=path
