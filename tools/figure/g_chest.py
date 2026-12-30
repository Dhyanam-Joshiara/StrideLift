from props import *
# ---------------- lying presses: bench flat / incline / decline / floor ----------------
class Bed(Ex):
    kind='flat'; work=('chest',); cam=(38,33,(0,-1.4,.2),21.0,900,720); arrow=(('bar',),(0,-62),1)
    def body(s,p):
        k=s.k; fl=s.floor; tilt={'flat':-90,'inc':-55,'dec':-107,'floor':-90}[s.kind]; R=rot(X,tilt); s.R=R; p.update({'rootR':R,'curl':85,'neck':8,'spine':-3})
        p['root']=np.array({'flat':[0,-3.7+1.62*k+.05,1.6],'inc':[0,-2.3,1.0],'dec':[0,fl+5.3*k,1.4],'floor':[0,fl+1.45*k,.4]}[s.kind],float); s.p0=p['root']
        for d,q in(('.L',1),('.R',-1)):
            if s.kind=='dec': p['foot'+d]=p['root']+np.array([q*1.25,-3.1*k,4.5*k]); p['footR'+d]=rot(Y,q*8); p['knee'+d]=np.array([q*.25,1,.5])
            else:
                z={'flat':5.2*k+.5,'inc':5.0*k+.3,'floor':p['root'][2]+4.6*k}[s.kind]; p['foot'+d]=np.array([q*(2.05 if s.kind!='floor' else 1.5),s.ank,z]); p['footR'+d]=rot(Y,q*14); p['knee'+d]=np.array([q*.3,1,.4])
        s.torso=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; s.A=s.ua+s.fa
    def S(s,q,dz=.3,dy=-.2): return s.torso([q*s.sh[0],s.sh[1]+dy,dz])
    def frame_(s,f):
        k=s.k; fl=s.floor; R=s.R; w=1.7; p0=s.p0; b=lambda v,sz: box(R@(np.asarray(v)-s.root)+p0,sz,R)
        leg=lambda z,y1,x=0: [box([x,(y1+fl)/2,z],[.5,y1-fl,.5]),box([x,fl+.2,z],[3.0,.4,.6])]
        if s.kind=='floor': return []
        if s.kind=='flat': y=p0[1]-1.62*k-.28; z0=getattr(s,'head_end',-7.7); return [box([0,y,(z0+3.3)/2],[w,.5,3.3-z0])]+leg(2.4,y-.25)+leg(z0+1.1,y-.25)
        if s.kind=='inc':
            y0=p0[1]-1.9; return [b([0,s.root[1]+3.7,-1.62*k-.1],[w,8.6,.5]),box([0,p0[1]-1.62,2.15],[w,.5,3.0])]+leg(2.6,y0)+leg(-2.6,y0+.6)+[box([0,fl+.55,0],[.4,.4,5.2])]
        # decline: board under back, ankle rollers
        o=[b([0,s.root[1]+3.0,-1.62*k-.15],[w,8.4,.5])]; ft=np.array([0,p0[1]-3.1*k,p0[2]+4.5*k]); roll=ft+np.array([0,.75,.55]); under=np.array([0,p0[1]-.55,p0[2]+2.4*k])
        for c in(roll,under): o+=[cyl(c-X*2.0,c+X*2.0,.45,22)]
        hipb=s.torso([0,s.root[1]-.3,-1.62*k-.4]); head=s.torso([0,s.root[1]+6.6,-1.62*k-.4])
        o+=[cyl(hipb,under,.2),cyl(under,roll,.2),cyl(hipb,[0,fl+.3,hipb[2]+.6],.22),cyl(head,[0,fl+.3,head[2]+.4],.22),box([0,fl+.2,hipb[2]+.6],[3.2,.4,.7]),box([0,fl+.2,head[2]+.4],[3.2,.4,.7]),box([0,fl+.2,(hipb[2]+head[2])/2+.5],[.4,.4,hipb[2]-head[2]+.2])]
        return o
class BarPress(Bed):
    wide=3.0; low=.8; under=False; smithy=False; hold=None
    def pose(s,t):
        k=s.k; p={}; s.body(p); p['clav']=(-4,ang(-10,2,t))
        ch=s.torso([0,s.sh[1]-s.low*k,1.75*k]); tp=s.S(1,.5,-.1 if not s.under else -.7)*[0,1,1]+np.array([0,s.A*.975,0]); tp[2]=s.torso([0,s.sh[1]-(.1 if not s.under else .7),.5])[2]+.15
        if s.smithy: z=(ch[2]+tp[2])/2+.1; ch[2]=tp[2]=z; ch[1]+=.1; tp[1]-=.15
        s.bar=mix(ch,tp,t)+np.array([0,.12,0 if s.smithy else .14*np.sin(np.pi*t)]); up=nrm(Y-Z*.12)
        for d,q in(('.L',1),('.R',-1)):
            s.grip(p,d,s.bar+np.array([q*s.wide*k,0,0]),up,-Z+Y*.1 if s.under else Z+Y*.1); p['elbow'+d]=nrm(s.R@np.array([q*(.3 if s.under else 1.0),-.72,-.5]))
        return p
    def props(s,f): o=(smith(s.bar,s.floor,h=s.post_h)+[box([0,s.floor+s.post_h,s.bar[2]],[11.1,.35,.35])] if s.smithy else barbell(s.bar,X)); return o+s.frame_(f)
class Decline(BarPress): kind='dec'; low=1.25; work=('lowchest',); cam=(56,27,(0,-1.8,0),19.2,900,720)
class DeclineWide(Decline): wide=4.1; cam=(22,40,(0,-1.6,0),20.0,900,720)
class WideBench(BarPress): wide=4.15; cam=(14,44,(0,-1.4,.2),20.5,900,720)
class ReverseBench(BarPress): wide=1.95; low=1.3; under=True; work=('chest','triceps'); cam=(52,30,(0,-1.4,.2),21.0,900,720)
class SmithBench(BarPress): smithy=True; post_h=12.5; cam=(42,30,(0,-1.7,-.2),21.6,900,720)
class SmithIncline(SmithBench): kind='inc'; low=.6; post_h=15.5; work=('upchest',); cam=(48,18,(0,.1,-.2),21.0,880,720)
class FloorBar(BarPress):
    kind='floor'; wide=2.9; cam=(62,20,(0,-4.3,.8),15.0,1040,720)
    def pose(s,t):
        k=s.k; p={}; s.body(p); p['clav']=(-4,ang(-10,2,t)); w=s.wide*k
        S=s.S(1); ey=s.floor+.55; dx=w-S[0]; lo=np.array([0,ey+s.fa*.99,S[2]+np.sqrt(max(.4,s.ua**2-(S[1]-ey)**2-(dx*.8)**2))]); hi=np.array([0,S[1]+np.sqrt(s.A**2*.96-dx**2),S[2]+.15]); s.bar=mix(lo,hi,t)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*w,0,0]),Y,Z); p['elbow'+d]=nrm(np.array([q*.8,-.75,.45]))
        return p
    def props(s,f): return barbell(s.bar,X,r=1.7)
class FloorNeutral(Bed):
    kind='floor'; cam=(62,24,(0,-4.3,.8),15.0,1040,720); arrow=(('palm.L',),(30,-55),1)
    def pose(s,t):
        k=s.k; p={}; s.body(p); p['clav']=(-4,ang(-10,2,t)); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            S=s.S(q); ey=s.floor+.5; dy=S[1]-ey; r=np.sqrt(max(.5,s.ua**2-dy**2)); E=np.array([S[0]+q*r*.7,ey,S[2]+r*.72]); lo=E+np.array([-q*.1,s.fa,-.1]); hi=S+np.array([-q*.25,s.A*.975,.1]); W=mix(lo,hi,t)
            p['hand'+d]=W; p['grip'+d]=(Y,np.array([-q,0,0.])); p['elbow'+d]=nrm(np.array([q*.75,-.75,.5])); s.h[d]=W+Y*s.hl*.9+np.array([-q*.3,0,0])
        s.bar=(s.h['.L']+s.h['.R'])/2; return p
    def props(s,f): return dumbbell(f.r.info['palm.L'],Z)+dumbbell(f.r.info['palm.R'],Z)
# ---------------- dumbbells on benches ----------------
class DbDecline(Bed):
    kind='dec'; work=('lowchest',); cam=(52,28,(0,-2.0,.2),18.4,900,720); arrow=(('palm.L','palm.R'),(0,-70),1)
    def pose(s,t):
        k=s.k; p={}; s.body(p); p['clav']=(-4,ang(-10,2,t)); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            lo=s.torso([q*(s.sh[0]+s.ua*.86),s.sh[1]-1.25*k,1.05*k]); hi=s.torso([q*1.42,s.sh[1]-.6,.5])*[1,1,1]+np.array([0,s.A*.96,0]); c=mix(lo,hi,t)+np.array([q*.35*np.sin(np.pi*t),0,0]); s.h[d]=c; s.grip(p,d,c,Y,Z); p['elbow'+d]=nrm(s.R@np.array([q*1.0,-.55,-.7]))
        s.bar=(s.h['.L']+s.h['.R'])/2; return p
    def props(s,f): return dumbbell(s.h['.L'],X)+dumbbell(s.h['.R'],X)+s.frame_(f)
class Fly_(Bed):
    cam=(20,36,(0,-2.3,.2),20.6,940,720); arrow=(('palm.L','palm.R'),(0,-78),1)
    def pose(s,t):
        p={}; s.body(p); p['clav']=(-4,ang(-10,2,t)); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            S=s.S(q,.45,-.25); a=np.radians(ang(6,93,t)); dr=nrm(np.array([q*np.cos(a),0,0])+Y*np.sin(a)+Z*.06); c=S+dr*s.A*ang(.9,.975,t); inw=nrm(np.array([-q*np.sin(a),0,0])+Y*np.cos(a)); s.h[d]=(c,nrm(s.R@Y)); s.grip(p,d,c,dr,inw); p['elbow'+d]=nrm(-inw+np.array([0,0,.05]))
        s.bar=(s.h['.L'][0]+s.h['.R'][0])/2; return p
    def props(s,f): return dumbbell(*s.h['.L'])+dumbbell(*s.h['.R'])+s.frame_(f)
class DeclineFly(Fly_): kind='dec'; work=('lowchest',); cam=(18,40,(0,-2.0,.2),18.6,940,720)
class InclineFly(Fly_): kind='inc'; work=('upchest',); cam=(30,20,(0,-1.4,-.2),22.0,940,720)
class Hammer_(Bed):
    kind='inc'; work=('upchest','triceps'); cam=(44,16,(0,-1.4,-.3),21.4,860,720); arrow=(('palm.L','palm.R'),(0,-70),1)
    def pose(s,t):
        k=s.k; p={}; s.body(p); p['clav']=(-4,ang(-10,2,t)); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            lo=s.torso([q*(s.sh[0]+.55),s.sh[1]-.9*k,1.9*k]); hi=s.S(q,.5,-.1)+np.array([-q*.2,s.A*.965,.15]); c=mix(lo,hi,t); s.h[d]=c; pn=np.array([-q,0,0.]); s.grip(p,d,c,Y,pn); p['elbow'+d]=nrm(s.R@np.array([q*.55,-.75,-.6]))
        s.bar=(s.h['.L']+s.h['.R'])/2; return p
    def props(s,f): return dumbbell(s.h['.L'],s.R@Y*.25+Z)+dumbbell(s.h['.R'],s.R@Y*.25+Z)+s.frame_(f)
class OneArmBench(Bed):
    cam=(34,34,(0,-2.1,.2),21.0,900,720); arrow=(('palm.L',),(70,-20),1)
    def pose(s,t):
        k=s.k; p={}; s.body(p); p['clav']=(-4,0); p['clav.L']=(-4,ang(-10,2,t))
        lo=s.torso([(s.sh[0]+s.ua*.8),s.sh[1]-.75*k,1.05*k]); hi=s.torso([1.45,s.sh[1]-.15,.5])+np.array([0,s.A*.965,.15]); s.c=mix(lo,hi,t); s.grip(p,'.L',s.c,Y,Z); p['elbow.L']=nrm(s.R@np.array([1.0,-.55,-.7]))
        belly=s.torso([-.75,s.root[1]+1.1,1.45*k]); s.grip(p,'.R',belly,nrm(np.array([1,.1,0])),-Y); p['elbow.R']=nrm(np.array([-1,0,0])); p['curl']=85; return p
    def props(s,f): return dumbbell(s.c,X)+s.frame_(f)
class Pullover(Bed):
    head_end=-6.5
    cam=(68,22,(0,-1.4,-1.6),18.4,960,720); arrow=(('bar',),(0,-60),0)
    def pose(s,t):
        k=s.k; p={}; s.body(p); ph=np.radians(ang(2,116,t)); d_=s.R@np.array([0,np.sin(ph),np.cos(ph)]); p['clav']=(ang(-4,18,t),0); C=s.torso([0,s.sh[1],.35])+d_*s.A*.93; s.C=C; s.d=d_
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,C+X*q*.36,-X*q+d_*.25,d_); p['elbow'+d]=nrm(np.array([q*1.0,0,0])+s.R@np.array([0,np.cos(ph),-np.sin(ph)])*.35)
        p['curl']=45; s.bar=C; p['neck']=2; return p
    def props(s,f): return dumbbell(s.C-s.d*.45,s.d,L=.75,r=.8,w=.6)+s.frame_(f)
class Around(Bed):
    cam=(56,42,(0,-2.0,-1.8),20.0,960,720); arrow=(('head',),(0,0),1); work=('chest','lats')
    def pose(s,t):
        p={}; s.body(p); s.h={}; p['neck']=2
        for d,q in(('.L',1),('.R',-1)):
            v=nrm(key(t,(0,[q*.06,0,1]),(.33,[q*.82,0,.57]),(.6,[q*1,.35,.05]),(1,[q*.2,1,-.05]))); dr=s.R@v; pn=s.R@nrm(key(t,(0,[-q,0,0]),(.33,[-q*.57,0,.82]),(.6,[0,0,1]),(1,[-q*.6,0,.8]))); p['clav'+d]=(key(t,(0,-4),(.6,0),(1,20)),0)
            S=s.S(q,.4,-.2); c=S+dr*s.A*.93; pn=nrm(pn-np.dot(pn,dr)*dr); s.grip(p,d,c,dr,pn); p['elbow'+d]=nrm(-pn); s.h[d]=(c,nrm(np.cross(dr,pn)))
        a=np.radians(ang(0,88,t)); s.head=s.S(1,.4,-.2)+s.R@np.array([np.cos(a),np.sin(a),0])*s.A*1.12; s.bar=(s.h['.L'][0]+s.h['.R'][0])/2; return p
    def props(s,f): return dumbbell(*s.h['.L'],L=.6,r=.55,w=.45)+dumbbell(*s.h['.R'],L=.6,r=.55,w=.45)+s.frame_(f)
class RaisePull(Ex):
    work=('chest','delts'); cam=(68,9,(0,2.0,.2),23.6,900,720); arrow=(('bar',),(150,-20),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':key(t,(0,0),(.7,6),(1,14))}; s.stand(p,1.2,0,12); u=np.radians(key(t,(0,9),(.35,92),(.68,170),(1,180))); f=np.radians(key(t,(0,14),(.35,92),(.68,176),(1,252))); p['clav']=(key(t,(0,-2),(.35,2),(.68,24),(1,24)),0); W=[]
        for d,q in(('.L',1),('.R',-1)):
            S=np.array([q*s.sh[0],s.sh[1]+key(t,(0,0),(.68,.5),(1,.5)),s.sh[2]]); E=S+nrm(np.array([q*.08,-np.cos(u),np.sin(u)]))*s.ua; v=nrm(np.array([q*.02,-np.cos(f),np.sin(f)])); H=E+v*s.fa; p['hand'+d]=H; p['elbow'+d]=nrm(np.array([q*.3,0,-1])) if t<.35 else nrm(np.array([q*.6,np.sin(u),np.cos(u)])); p['grip'+d]=(v,np.array([0,-np.sin(f),-np.cos(f)]))
        return p
    def props(s,f): s.bar=(f.r.info['palm.L']+f.r.info['palm.R'])/2; return barbell(s.bar,X,L=7.2,r=1.25)
    def pose_(s,t): pass
def _rp(cls):
    o=cls.pose
    def pose(s,t):
        p=o(s,t); s.f.r.pose(p); s.bar=(s.r.info['palm.L']+s.r.info['palm.R'])/2; return p
    cls.pose=pose; return cls
_rp(RaisePull)
# ---------------- machines ----------------
class Machine(ChestPressMachine):
    lean=-4; lo_=(1.35,-.55,1.55); dr_=(-.02,-.05,1.0); cam=(62,10,(0,.1,1.2),20.6,920,720)
    def pose(s,t):
        p={'curl':85}; s.seat(p,s.lean); p['clav']=(-3,ang(-12,8,t)); A=(s.ua+s.fa)*.965; dr=nrm(np.array(s.dr_,float))
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0],s.sh[1]-.5,s.sh[2]]); lo=S+np.array([q*s.lo_[0],s.lo_[1],s.lo_[2]*s.k]); hi=S+dr*[q,1,1]*A; s.grip(p,d,mix(lo,hi,t),nrm(np.array([0,-dr[1],dr[2]])) if dr[1] else Z,-Y if s.dr_[1]<.3 else nrm(np.array([0,-1,.5]))); p['elbow'+d]=np.array([q*.95,-.25,-.6])
        s.p=p; return p
class DeclineMachine(Machine):
    lean=-2; lo_=(1.35,-1.75,1.6); dr_=(-.02,-.52,.85); work=('lowchest','triceps'); cam=(58,11,(0,-.8,1.8),20.6,940,720); arrow=(('palm.L',),(20,-70),1)
    def props(s,f):
        o=s.chair(h=8.6); fl=s.floor; z=s.p0[2]+8.4
        for d,q in(('.L',1),('.R',-1)): c=f.r.info['palm'+d]; e=c+np.array([q*1.1,0,0]); pv=np.array([q*3.3,fl+1.5,z]); o+=[cyl(c-X*.75,e,.17),cyl(e,pv,.19),cyl(pv-X*.3,pv+X*.3,.5,20),box([q*3.3,fl+.8,z],[.6,1.4,.6]),box([q*3.3,fl+.2,z],[.9,.4,2.4])]
        return o+[cyl([-3.3,fl+1.5,z],[3.3,fl+1.5,z],.2)]
class InclineMachine(Machine):
    lean=-20; lo_=(1.35,-.05,1.5); dr_=(-.02,.62,.79); work=('upchest','triceps'); cam=(72,10,(0,.8,1.0),21.4,900,720); arrow=(('palm.L',),(-30,-64),1)
    def props(s,f):
        o=s.chair(h=8.6); fl=s.floor; z=s.p0[2]-1.6; y=s.sy-.6
        for d,q in(('.L',1),('.R',-1)): c=f.r.info['palm'+d]; e=c+np.array([q*1.1,0,0]); pv=np.array([q*3.3,y,z]); o+=[cyl(c-X*.75,e,.17),cyl(e,pv,.19),cyl(pv-X*.3,pv+X*.3,.5,20),box([q*3.3,(y+fl)/2,z],[.5,y-fl,.5]),box([q*3.3,fl+.2,z],[.9,.4,3.6])]
        return o+[cyl([-3.3,y,z],[3.3,y,z],.2)]
# ---------------- dips ----------------
class AssistedDip(Dip):
    cam=(62,9,(0,.2,-.6),21.5,860,720); arrow=(('shoulder.L',),(96,0),1)
    def pose(s,t):
        p=Dip.pose(s,t); H=p['root']
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=H+np.array([q*.6,-s.leg*.9,-s.shin*.97]); p['footR'+d]=rot(X,78); p['knee'+d]=np.array([0,-.3,1])
        return p
    def props(s,f):
        k=s.k; fl=s.floor; by=s.by; kn=(f.r.info['knee.L']+f.r.info['knee.R'])/2; an=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; u=nrm(an-kn); n=nrm(np.cross(X,u)); n=n if n[1]<0 else -n; c=kn+u*1.1+n*.95; R=frame(u,X); zc=-6.2
        o=[box(c,[3.0,.45,2.6],rot(X,np.degrees(np.arctan2(-u[1],-u[2])))),cyl(c+n*.2,[0,c[1]-.5,zc],.22),box([0,c[1]-.5,zc],[1.0,1.2,.9])]
        for q in(1,-1): o+=[cyl([q*1.95*k,by,-1.6],[q*1.95*k,by,1.4],.2),cyl([q*1.95*k,by,-1.6],[q*2.6,by,zc],.18)]
        o+=[box([q*2.6,(by+1.4+fl)/2,zc],[.5,by+1.4-fl,.6]) for q in(1,-1)]+[box([0,by+1.4,zc],[5.7,.5,.6]),box([0,fl+.2,zc+1.2],[6.4,.4,3.4]),box([0,fl+2.0,zc-.5],[2.6,3.2,.8])]
        return o
class NegDip(Dip):
    cam=(40,8,(0,.4,.2),21.5,760,720)
    def pose(s,t): return Dip.pose(s,1-t)
# ---------------- push-up family ----------------
class PU(Ex):
    """straight body turning about the toes (or knees); hands on a support"""
    work=('chest','triceps'); cam=(58,16,(0,-5.0,.8),13.6,1080,720); arrow=(('shoulder.R',),(0,-105),1)
    hy=0; fy=0; knees=False; low=1.75; top=.985; wide=1.22; elb=(.85,.35,-.75); feet=.75
    def setup(s):
        fl=s.floor; s.HY=fl+s.hy+.55; s.a0=np.array([0,fl+s.fy+(.55 if s.knees else 1.28),-4.6 if not s.knees else -2.6]); s.piv=s.j['lowerleg01.L'][1] if s.knees else s.ank; s.T=s.sh[1]-s.piv
    def body(s,p,hh,yaw=0,off=(0,0,0)):
        a0=s.a0+np.asarray(off,float); th=np.arcsin(np.clip((hh-a0[1])/s.T,-.9,.95)); R=rot(Y,yaw)@rot(X,90-np.degrees(th)); p.update({'rootR':R,'neck':-14,'curl':6,'spine':0}); p['root']=a0+R@np.array([0,s.root[1]-s.piv,0]); s.R=R
        s.Tb=lambda v:R@(np.asarray(v,float)-s.root)+p['root']
        for d,q in(('.L',1),('.R',-1)):
            if s.knees: K=a0+np.array([q*.85,0,0]); p['foot'+d]=K+nrm(np.array([0,.7,-.72]))*s.shin*.98; p['footR'+d]=rot(X,125); p['knee'+d]=np.array([0,-1,0.])
            else: p['foot'+d]=np.array([q*s.feet,a0[1],s.a0[2]]); p['footR'+d]=rot(X,62); p['toe'+d]=-52; p['knee'+d]=np.array([q*.1,-1,.1])
        return th
    def shz(s,hh): th=np.arcsin(np.clip((hh-s.a0[1])/s.T,-.9,.95)); return s.a0[2]+s.T*np.cos(th)
    def heights(s): A=s.ua+s.fa; w=max(0,s.wide-1)*s.sh[0]; return s.HY+s.low, s.HY+np.sqrt((A*s.top)**2-w**2)
    def hands(s,p,z,pts=None):
        for d,q in(('.L',1),('.R',-1)):
            p['hand'+d]=np.array([q*s.sh[0]*s.wide,s.HY,z]); p['elbow'+d]=np.array([q*s.elb[0],s.elb[1],s.elb[2]]); p['grip'+d]=(nrm(np.array([q*.08,-.12,1])),np.array([0,-1.,0]))
    def pose(s,t):
        s.setup(); lo,hi=s.heights(); p={}; s.body(p,ang(lo,hi,t)); s.hands(p,s.shz(lo)+.25); p['clav']=(0,ang(-14,8,t)); return p
    def props(s,f): return []
class Incl(PU):
    hy=4.1; low=1.9; cam=(70,12,(0,-3.3,.4),15.6,1040,720)
    def props(s,f): fl=s.floor; y=s.HY-.55; z=s.shz(s.HY+1.9)+.5; return [box([0,y-.3,z],[7.6,.6,2.4])]+[box([q*3.0,(y-.6+fl)/2,z],[.5,y-.6-fl,1.8]) for q in(1,-1)]
class Decl(PU):
    fy=3.9; cam=(70,12,(0,-3.6,.4),16.0,1040,720); work=('upchest','triceps')
    def props(s,f): fl=s.floor; y=fl+s.fy; z=s.a0[2]+.1; return [box([0,y-.3,z],[5.4,.6,2.2])]+[box([q*2.1,(y-.6+fl)/2,z],[.5,y-.6-fl,1.6]) for q in(1,-1)]
class Knee(PU):
    knees=True; wide=1.1; elb=(.55,.3,-.85); cam=(72,14,(0,-5.2,.6),12.4,1080,720)
class Wide(PU):
    wide=2.25; elb=(1,.55,-.15); cam=(24,30,(0,-6.2,1.2),15.0,1000,720); top=.99; low=1.9
class Weighted(PU):
    cam=(62,20,(0,-5.0,1.7),14.4,1080,720)
    def props(s,f):
        n=s.R@np.array([0,0,-1.]); c=s.Tb([0,s.sh[1]-1.15*s.k,-.95 if s.f.sex=='male' else -.71]); return [cyl(c-n*.05,c+n*.45,1.55*s.k,40),cyl(c+n*.45,c+n*.62,.42,24)]
class Negative(PU):
    cam=(78,11,(0,-4.9,1.9),14.0,1080,720); arrow=(('shoulder.R',),(0,-100),1); elb=(.55,.3,-.85); wide=1.08
    def pose(s,t): return PU.pose(s,1-t)
class OneArm(PU):
    cam=(52,24,(0,-5.2,.8),13.8,1080,720); feet=2.3; arrow=(('shoulder.L',),(20,-100),1); low=2.0
    def pose(s,t):
        s.setup(); A=s.ua+s.fa; lo,hi=s.HY+s.low,s.HY+A*.94; p={}; hh=ang(lo,hi,t); s.body(p,hh); p['twist']=ang(12,3,t); p['clav']=(0,ang(-8,6,t)); z=s.shz(lo)+.2
        p['hand.L']=np.array([.75,s.HY,z]); p['elbow.L']=np.array([.5,.25,-.85]); p['grip.L']=(nrm(np.array([0,-.12,1])),np.array([0,-1.,0]))
        s.f.r.pose({**p,'hand.R':p['root']+np.array([-3,0,0]),'elbow.R':[-1,0,0]}); c=s.Tb([.1,s.root[1]+1.5,-1.55*s.k]); fd=s.R@nrm(np.array([1,.2,0])); pn=s.R@np.array([0,0,1.]); s.grip(p,'.R',c,fd,pn); p['elbow.R']=nrm(s.R@np.array([-1,.1,-.7])); p['curl']=8; return p
class Tap(PU):
    top=.97
    cam=(-32,18,(0,-5.6,1.0),14.0,1000,720); feet=1.5; arrow=(('palm.R',),(60,-30),1); wide=1.2
    def pose(s,t):
        s.setup(); lo,hi=s.heights(); p={}; hh=key(t,(0,hi),(.4,lo),(.72,hi),(1,hi)); s.body(p,hh); s.hands(p,s.shz(lo)+.25); p['clav']=(0,0)
        u=key(t,(0,0.),(.72,0.),(1,1.))
        if u>0:
            s.f.r.pose(p); a=p['hand.R']; g=p['grip.R']; c=s.Tb([-.1,s.sh[1]-1.15*s.k,1.95*s.k]); fd=nrm(s.R@np.array([1,.35,0])); pn=nrm(s.R@np.array([0,0,-1.])); b=s.wrist(c,fd,pn); p['hand.R']=mix(a,b,u)+np.array([-.9*np.sin(np.pi*u),0,0]); p['grip.R']=(nrm(mix(g[0],fd,u)),nrm(mix(g[1],pn,u))); p['elbow.R']=nrm(mix([-.85,.35,-.75],[-1,.4,-.4],u))
        return p
class Clap(PU):
    cam=(52,18,(0,-4.4,.8),14.8,1080,720); arrow=(('shoulder.R',),(0,-110),1)
    def pose(s,t):
        s.setup(); lo,hi=s.heights(); air=hi+1.0; p={}; hh=key(t,(0,lo),(.5,hi),(1,air)); s.body(p,hh); z=s.shz(lo)+.25; s.hands(p,z); p['clav']=(0,ang(-12,10,t)); u=key(t,(0,0.),(.5,0.),(1,1.))
        for d,q in(('.L',1),('.R',-1)):
            S=s.Tb([q*s.sh[0],s.sh[1],s.sh[2]]); fd=nrm(np.array([-q*.25,-.3,1])); b=np.array([q*.3,S[1]-3.3,S[2]+1.0]); p['hand'+d]=mix(p['hand'+d],b,u)+np.array([q*.6*np.sin(np.pi*u),.5*np.sin(np.pi*u),0]); p['grip'+d]=(nrm(mix(p['grip'+d][0],fd,u)),nrm(mix([0,-1,0],[-q,0,0],u))); p['elbow'+d]=np.array([q*.95,.3,-.5])
        p['curl']=4; return p
class Archer(PU):
    wide=2.6; low=1.85; cam=(14,34,(0,-6.4,2.0),16.0,1080,720); arrow=(('shoulder.L',),(20,-105),1); shift=2.3
    def off(s,p,hh,dx):
        yaw=np.degrees(np.arctan2(dx,s.T)); s.body(p,hh,yaw=yaw)
        z=s.shz(s.HY+s.low)+.25
        for d,q in(('.L',1),('.R',-1)):
            h=np.array([q*s.sh[0]*s.wide,s.HY,z]); p['hand'+d]=h; bent=(q*dx)>0; a=np.clip(abs(dx)/s.shift,0,1); p['elbow'+d]=nrm(np.array([q*.6,.6,-.6])) if (q*dx)>=0 else nrm(mix([q*.6,.6,-.6],[0,1,.1],a)); p['grip'+d]=(nrm(np.array([q*(.15+.6*(0 if bent else a)),-.12,1])),np.array([0,-1.,0]))
    def pose(s,t):
        s.setup(); A=s.ua+s.fa; w=s.sh[0]*(s.wide-1); hi=s.HY+np.sqrt(max(1,(A*.98)**2-w**2)); p={}; s.off(p,ang(hi-.25,s.HY+s.low,t),ang(0,s.shift*s.k**2,t)); return p
class Typewriter(Archer):
    arrow=(('shoulder.L',),(0,-105),1); shift=2.2
    def pose(s,t):
        s.setup(); p={}; s.off(p,s.HY+s.low+.15*np.sin(np.pi*t),ang(s.shift,-s.shift,t)*s.k**2); return p
class Hindu(Ex):
    work=('chest','delts','triceps'); cam=(80,10,(0,-4.2,.3),16.6,1040,720); arrow=(('shoulder.R',),(0,-90),1)
    def pose(s,t):
        k=s.k; fl=s.floor; leg=s.leg+s.shin; tor=s.sh[1]-s.root[1]; A=s.ua+s.fa; fz=-5.6*k; hy=fl+.55
        # hip height/forward and trunk angle at: hips high, chest low, chest up
        hip=np.array(key(t,(0,[fl+1.3+leg*.74,leg*.62]),(.3,[fl+1.3+leg*.45,leg*.72]),(.55,[fl+2.9*k,leg*.78]),(.78,[fl+2.2*k,leg*.91]),(1,[fl+1.85*k,leg*.935])))
        ang_=key(t,(0,128),(.3,115),(.55,98),(.78,68),(1,42)); sp=key(t,(0,0),(.55,-4),(1,-28))
        p={'rootR':rot(X,ang_),'spine':float(sp),'neck':float(key(t,(0,12),(.55,-24),(1,-18))),'curl':6}
        p['root']=np.array([0,hip[0],fz+hip[1]]); hz=fz+leg*.62+tor*.82+A*.45-.5*k
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=np.array([q*1.25,fl+1.28,fz]); tl=float(key(t,(0,35),(.55,60),(1,75))); p['footR'+d]=rot(X,tl); p['toe'+d]=-min(tl,62); p['knee'+d]=np.array([q*.1,-.3,1]) if t<.2 else np.array([q*.1,-1,.3])
            p['hand'+d]=np.array([q*s.sh[0]*1.15,hy,hz]); p['elbow'+d]=np.array([q*.5,.35,-.85]); p['grip'+d]=(nrm(np.array([q*.08,-.12,1])),np.array([0,-1.,0]))
        return p
    def props(s,f): return []
class WallPU(Ex):
    work=('chest','triceps'); cam=(87,7,(0,-.6,3.4),21.0,860,720); arrow=(('shoulder.R',),(10,-100),1)
    def pose(s,t):
        k=s.k; T=s.sh[1]-s.ank; a0=np.array([0,s.ank,-1.0]); ph=ang(27,15.5,t); R=rot(X,ph); p={'rootR':R,'neck':-8,'curl':6}; p['root']=a0+R@np.array([0,s.root[1]-s.ank,0])
        r=np.radians(27); Slo=np.array([0,s.ank+T*np.cos(r),-1.0+T*np.sin(r)]); A=s.ua+s.fa; wz=Slo[2]+1.25+1.6*k; s.wz=wz
        r2=np.radians(15.5); Shi=np.array([0,s.ank+T*np.cos(r2),-1.0+T*np.sin(r2)]); dz=wz-.3-Shi[2]; hy=Shi[1]-np.sqrt(max(.2,(A*.975)**2-dz**2-(s.sh[0]*.22)**2))
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=a0+np.array([q*.95,0,0]); p['footR'+d]=rot(Y,q*6); p['knee'+d]=np.array([q*.05,0,1])
            p['hand'+d]=np.array([q*s.sh[0]*1.22,min(hy+.3,Slo[1]-.2),wz-.32]); p['elbow'+d]=np.array([q*.7,-.8,-.3]); p['grip'+d]=(nrm(np.array([q*.1,1,.12])),np.array([0,0,1.]))
        return p
    def props(s,f): return [box([0,s.floor+8.6,s.wz+.25],[5.0,17.2,.4])]
ALL.update({'decline-bench-press':Decline,'dumbbell-pullover':Pullover,'assisted-dip-kneeling':AssistedDip,'archer-push-up':Archer,'weighted-push-up':Weighted,'barbell-decline-wide-grip-press':DeclineWide,'barbell-front-raise-and-pullover':RaisePull,
'decline-dumbbell-press':DbDecline,'dumbbell-decline-fly':DeclineFly,'push-up-shoulder-tap':Tap,'smith-machine-bench-press':SmithBench,'explosive-push-up':Clap,'barbell-wide-bench-press':WideBench,'incline-push-up':Incl,'knee-push-up':Knee,'wide-push-up':Wide,
'decline-push-up':Decl,'typewriter-push-up':Typewriter,'hindu-push-up':Hindu,'wall-push-up':WallPU,'negative-dip':NegDip,'incline-dumbbell-hammer-press':Hammer_,'incline-dumbbell-fly':InclineFly,'single-arm-dumbbell-bench-press':OneArmBench,
'smith-incline-bench-press':SmithIncline,'decline-chest-press-machine':DeclineMachine,'incline-chest-press-machine':InclineMachine,'reverse-grip-bench-press':ReverseBench,'neutral-grip-floor-press':FloorNeutral,'dumbbell-around-pullover':Around,
'negative-push-up':Negative,'one-arm-push-up':OneArm,'barbell-floor-press':FloorBar})
_d=ALL['decline-push-up']; _y,_p,(_a,_b,_c),_h,_W,_H=_d.cam; _d.cam=(_y,_p,(_a,_b,_c+.7),_h*1.08,_W,_H)
ALL['hindu-push-up'].arrow=None
