from props import *
def D(a,x=0.): return nrm(np.array([x,np.cos(np.radians(a)),-np.sin(np.radians(a))]))   # 0 up, 90 toward the head when lying
def wave(t): return .5-.5*np.cos(2*np.pi*t)
def smallbar(m,L=5.0,r=1.2): return [cyl(m-X*L,m+X*L,.14)]+[q for s_ in(1,-1) for q in plate(m+X*s_*(L-.7),X,r,.34)]
def mid(f): return (f.r.info['palm.L']+f.r.info['palm.R'])/2
# ---------- curls ----------
class Cur(Ex):
    work=('biceps',); cam=(34,7,(0,.75,.7),20.0,760,720); arrow=(('palm.L',),(72,0),1)
    ex=1.8; fx=.12; gm='under'; bell='bar'; a0,a1=21,136
    def body(s,p,t): s.stand(p,1.25,0,14); p['clav']=(-3,-4)
    def amount(s,t,d): return t
    def pose(s,t):
        k=s.k; p={'curl':85}; s.body(p,t); o=p.get('root',s.root)-s.root; s.h={}
        for d,q in(('.L',1),('.R',-1)):
            u=s.amount(t,d); s.arm(p,d,q,u,o)
        return p
    def arm(s,p,d,q,u,o):
        k=s.k; th=np.radians(ang(s.a0,s.a1,u)); E=np.array([q*s.ex*k,s.sh[1]-s.ua*.965,s.sh[2]+.25+.35*u])+o
        f=nrm(np.array([q*s.fx,-np.cos(th),np.sin(th)])); sup=np.array([0,np.sin(th),np.cos(th)]); neu=np.array([-q,0,0.]); pro=-sup
        pn=dict(under=sup,over=pro,hammer=neu)[s.gm] if s.gm!='turn' else nrm(mix(neu,sup,min(1,u*2.2)))
        p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.12,-.15,-1]); p['grip'+d]=(f,pn); s.h[d]=nrm(np.cross(f,pn))
    def bells(s,f): return dumbbell(f.r.info['palm.L'],s.h['.L'])+dumbbell(f.r.info['palm.R'],s.h['.R'])
    def props(s,f): return barbell(mid(f),X,L=8.2,r=1.75) if s.bell=='bar' else s.bells(f)
class CloseCurl(Cur): fx=-.44; cam=(20,7,(0,.75,.7),20.0,760,720)
class WideCurl(Cur): fx=.42; ex=2.0; cam=(14,7,(0,.75,.7),20.0,800,720)
class RevCurl(Cur): gm='over'; a1=128; cam=(40,9,(0,.75,.7),20.0,760,720)
class DbRevCurl(RevCurl): bell='db'; ex=1.9; cam=(44,8,(0,.75,.7),20.0,760,720)
class DragCurl(Cur):
    cam=(68,7,(0,.75,.3),20.0,720,720); arrow=(('palm.L',),(60,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.body(p,t); S=np.array([0,s.sh[1],s.sh[2]]); lo=S+np.array([0,-(s.ua+s.fa)*.95,1.15*k]); hi=S+np.array([0,-1.55*k,1.95*k]); s.bar=mix(lo,hi,t)+np.array([0,0,.25*np.sin(np.pi*t)])
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.0*k,0,0]),nrm(mix(-Y+Z*.15,Z+Y*.45,t)),nrm(mix(Z,Y-Z*.5,t))); p['elbow'+d]=np.array([q*.15,.1,-1])
        p['clav']=(-3,ang(-4,-12,t)); return p
    def props(s,f): return barbell(mid(f),X,L=8.2,r=1.6)
class CrossHammer(Cur):
    cyclic=True; arrow=None; cam=(16,7,(0,.75,.7),20.0,760,720); bell='db'
    def pose(s,t):
        k=s.k; p={'curl':85}; s.body(p,t); s.h={}
        for d,q,u in(('.L',1,wave(min(1,2*t))),('.R',-1,wave(max(0,2*t-1)))):
            E=np.array([q*1.95*k,s.sh[1]-s.ua*.965,s.sh[2]+.2+.7*u]); lo=nrm(np.array([q*.08,-1,.18])); hi=nrm(np.array([-q*.72,.62,.42])); f=nrm(mix(lo,hi,u)+np.array([0,0,.95*np.sin(np.pi*u)])); pn=np.array([-q,0,0.]); pn=nrm(pn-f*(pn@f))
            p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.3,-.3,-1]); p['grip'+d]=(f,pn); s.h[d]=nrm(np.cross(f,pn))
        return p
class Zottman(Cur):
    cyclic=True; arrow=None; bell='db'; ex=1.95; cam=(30,8,(0,.75,.7),20.0,760,720)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.body(p,t); s.h={}
        u=key(t,(0,0),(.06,0),(.38,1),(.56,1),(.92,0),(1,0)); turn=key(t,(0,0),(.4,0),(.54,1),(.92,1),(1,0))
        for d,q in(('.L',1),('.R',-1)):
            th=np.radians(ang(8,136,u)); E=np.array([q*s.ex*k,s.sh[1]-s.ua*.965,s.sh[2]+.25+.35*u]); f=nrm(np.array([q*.1,-np.cos(th),np.sin(th)])); sup=np.array([0,np.sin(th),np.cos(th)]); side=np.array([-q,0,0.])
            a=np.pi*turn; pn=nrm(sup*np.cos(a)+side*np.sin(a)); pn=nrm(pn-f*(pn@f)); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.12,-.15,-1]); p['grip'+d]=(f,pn); s.h[d]=nrm(np.cross(f,pn))
        return p
def chairbench(s,y,z,w=2.4,d=3.0,back=False):
    fl=s.floor; o=[box([0,y,z],[w,.5,d])]+[box([q*(w/2-.25),(y-.25+fl)/2,zz],[.4,y-.25-fl,.4]) for q in(1,-1) for zz in(z-d/2+.3,z+d/2-.3)]
    if back: o+=[box([0,y+3.3,z-d/2-.1],[2.2,6.6,.5])]
    return o
class SeatedCurl(Cur):
    bell='db'; gm='turn'; a0=6; ex=2.15; fx=.14; cam=(34,9,(0,-.6,.9),18.0,800,720); arrow=(('palm.L',),(76,0),1)
    def body(s,p,t):
        s.sy=s.ank+s.shin*.98; p['root']=np.array([0,s.sy+.35,-.6]); p['clav']=(-3,-4)
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.35,s.ank,p['root'][2]+s.leg+.3]); p['footR'+d]=rot(Y,q*10); p['knee'+d]=np.array([q*.12,1,.6])
    def props(s,f): return s.bells(f)+chairbench(s,s.sy-1.0,-.7)
class InclineHammer(InclineCurl):
    hammer=True; cam=(62,11,(0,-1.4,.2),17.6,860,720)
class Stork(Cur):
    bell='db'; ex=1.9; a0=8; cam=(58,8,(0,.75,0),20.0,760,720)
    def body(s,p,t):
        k=s.k; p['root']=s.root+np.array([0,-.1,0]); hipy=s.hip[1]-.1; p['foot.L']=np.array([.7,s.ank,0]); p['footR.L']=rot(Y,8); p['knee.L']=np.array([.1,0,1])
        a=np.radians(95); ky=hipy-s.leg*.995; p['foot.R']=np.array([-.95,ky-np.cos(a)*s.shin,-np.sin(a)*s.shin+.25]); p['footR.R']=rot(X,95); p['knee.R']=np.array([-.05,-.3,1]); p['clav']=(-3,-4)
    def props(s,f): return s.bells(f)
def ballseat(s,p,z=-.4):
    s.br=(s.shin*.98+.7)/2; s.sy=s.floor+2*s.br; p['root']=np.array([0,s.sy+.5,z]); p['clav']=(-3,-4)
    for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.6,s.ank,z+s.leg*.99+.3]); p['footR'+d]=rot(Y,q*10); p['knee'+d]=np.array([q*.2,1,.6])
class BallCurl(Cur):
    cyclic=True; arrow=None; bell='db'; gm='turn'; a0=6; ex=2.2; fx=.15; cam=(32,9,(0,-.5,.9),18.0,800,720)
    def body(s,p,t): ballseat(s,p)
    def amount(s,t,d): return wave(min(1,2*t)) if d=='.R' else wave(max(0,2*t-1))
    def props(s,f): return s.bells(f)+exball([0,s.floor+s.br,-.7],s.br)
class BallCurlLeg(Cur):
    bell='db'; ex=2.2; fx=.15; a0=10; cam=(56,9,(0,-.5,2.0),18.0,900,720); arrow=(('palm.L',),(-66,6),1)
    def body(s,p,t):
        ballseat(s,p); z=p['root'][2]; p['foot.R']=np.array([-1.1,s.ank+3.1,z+s.leg+s.shin*.86]); p['footR.R']=rot(X,-25); p['knee.R']=np.array([0,1,.2])
    def props(s,f): return s.bells(f)+exball([0,s.floor+s.br,-.7],s.br)
class Conc(Ex):
    """one dumbbell, elbow on the inside of the thigh"""
    work=('biceps',); cam=(24,12,(0,-1.5,1.2),14.8,860,720); arrow=(('palm.L',),(80,10),1)
    def base(s,p,lean,zk=0):
        s.sy=s.ank+s.shin*.98; R=rot(X,lean); p['rootR']=R; p['root']=np.array([0,s.sy+.35,-1.2]); z=p['root'][2]; s.z=z
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*3.15,s.ank,z+s.leg*.84+.2]); p['footR'+d]=rot(Y,q*34); p['knee'+d]=np.array([q*.75,1,.5])
        s.T_=lambda v:R@(np.asarray(v,float)-s.root)+p['root']
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-4,'spine':8,'twist':-10}; s.base(p,34); p['rootR']=rot(X,34)@rot(Z,-6); R=p['rootR']; p['clav.L']=(-4,12); S=R@(np.array([s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']
        E=np.array([1.55*k,s.sy+1.05,s.z+s.leg*.66]); E=S+nrm(E-S)*s.ua; th=np.radians(ang(12,138,t)); f=nrm(np.array([-.22*(1-t)+.04,-np.cos(th),np.sin(th)])); pn=nrm(np.array([0,np.sin(th),np.cos(th)])); pn=nrm(pn-f*(pn@f))
        p['hand.L']=E+f*s.fa; p['elbow.L']=E-(S+p['hand.L'])/2; p['grip.L']=(f,pn); s.ax=nrm(np.cross(f,pn))
        p['hand.R']=np.array([-2.0*k,s.sy+1.15,s.z+s.leg*.72]); p['elbow.R']=np.array([-1,.2,-.4]); p['grip.R']=(nrm(np.array([.8,-.3,.6])),-Y); return p
    def props(s,f): return dumbbell(f.r.info['palm.L'],s.ax)+chairbench(s,s.sy-1.0,s.z+.1,3.2,2.8)
class BarConc(Conc):
    cam=(30,12,(0,-1.7,1.6),15.6,900,720); arrow=(('palm.L',),(30,-66),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-12,'spine':8}; s.base(p,36); R=p['rootR']; p['clav']=(-4,12); th=np.radians(ang(30,135,t))
        for d,q in(('.L',1),('.R',-1)):
            S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; E=np.array([q*1.75*k,s.sy+.7,s.z+s.leg*.84]); E=S+nrm(E-S)*s.ua; f=nrm(np.array([0,-np.cos(th),np.sin(th)])); pn=nrm(np.array([0,np.sin(th),np.cos(th)]))
            p['hand'+d]=E+f*s.fa; p['elbow'+d]=E-(S+p['hand'+d])/2; p['grip'+d]=(f,pn)
        return p
    def props(s,f): return smallbar(mid(f),4.8,1.15)+chairbench(s,s.sy-1.0,s.z+.1,3.2,2.8)
def prone45(s,p,deg=45):
    """lying face down on an incline bench, toes on the floor"""
    k=s.k; R=rot(X,deg); p['rootR']=R; hy=s.ank+.55+(s.leg+s.shin)*.80; p['root']=np.array([0,hy,-1.2]); z=p['root'][2]
    for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.3,s.ank+.55,z-(s.leg+s.shin)*.56]); p['footR'+d]=rot(X,55); p['toe'+d]=-48; p['knee'+d]=np.array([q*.1,-.4,1])
    s.T_=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; s.R=R; s.p0=p['root']
def pronebench(s):
    k=s.k; fl=s.floor; T=s.T_; c=T([0,s.root[1]+2.2,1.55*k+.2]); low=T([0,s.root[1]+.6,1.55*k+.55]); hi=T([0,s.root[1]+3.7,1.55*k+.55])
    m=(low+hi)/2; return [box(c,[1.7,4.6,.55],s.R),box([0,(m[1]+fl)/2,m[2]+.5],[.6,m[1]-fl,.6]),box([0,fl+.2,m[2]+.5],[.6,.4,4.4]),box([0,fl+.2,m[2]-1.5],[3.0,.4,.6]),box([0,fl+.2,m[2]+2.6],[3.0,.4,.6])]
class Spider(Ex):
    work=('biceps',); cam=(66,8,(0,-.8,.9),18.4,860,720); arrow=(('palm.L',),(52,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-22}; prone45(s,p); p['clav']=(-4,10); th=np.radians(ang(4,128,t))
        for d,q in(('.L',1),('.R',-1)):
            S=s.T_([q*s.sh[0]*1.04,s.sh[1],s.sh[2]+.3]); E=S+nrm(np.array([q*.05,-1,.1]))*s.ua*.98; f=nrm(np.array([q*.08,-np.cos(th),np.sin(th)])); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.1,-.1,-1]); p['grip'+d]=(f,np.array([0,np.sin(th),np.cos(th)]))
        return p
    def props(s,f): return smallbar(mid(f),4.6,.95)+pronebench(s)
class MCurl(Preacher):
    cam=(62,11,(0,-.6,1.2),17.6,860,720)
    def props(s,f):
        fl=s.floor; R=rot(X,-49.8); c=(s.S+s.E)/2; c=np.array([0,c[1]-.25,c[2]+.1])+np.array([0,-.62,-.55]); E=s.E
        o=[box(c,[4.6,3.3,.5],R),box([0,(c[1]-1+fl)/2,c[2]-.2],[.6,c[1]-1-fl,.6]),box([0,s.sy-1.05,-1.6],[2.6,.5,2.4]),box([0,(s.sy-1.3+fl)/2,-1.6],[.6,s.sy-1.3-fl,.6]),box([0,fl+.2,.2],[1.0,.4,5.6]),box([0,fl+.2,-1.9],[3.2,.4,.7]),box([0,fl+.2,2.6],[6.0,.4,.7])]
        for d,q in(('.L',1),('.R',-1)):
            h=f.r.info['palm'+d]; pv=np.array([q*3.2,E[1]-.1,E[2]]); e=np.array([q*3.2,h[1],h[2]]); o+=[cyl(h-X*.7,h+X*.7,.17),cyl(h+X*q*.7,e,.13),cyl(e,pv,.2),cyl(pv-X*.22,pv+X*.22,.75,26),cyl(pv,[q*2.3,pv[1],pv[2]],.2),cyl([q*2.3,pv[1],pv[2]],[q*2.3,c[1],c[2]],.2)]
        return o
# ---------- lying extensions ----------
class Lie(Lying):
    work=('triceps',); au=10; a0,a1=116,6; wide=1.6; kind='bar'; eb=(.1,.3,1); arrow=(('palm.L',),(30,-66),1)
    def pose(s,t):
        s.mode='bar'; p=Lying.pose(s,1); k=s.k; s.h={}; a=ang(s.a0,s.a1,t)
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0]*.92,s.sh[1]-.1,.5]); E=S+D(s.au,-q*.06)*s.ua*.98; f=D(a)
            if s.kind=='bar': f=D(a,q*(s.wide-s.sh[0]*.92*k+.06*s.ua)/s.fa); pn=np.array([0,np.sin(np.radians(a)),np.cos(np.radians(a))])
            elif s.kind=='db': f=D(a,q*.02); pn=np.array([-q,0,0.])
            else: f=D(a,-q*(s.sh[0]*.92-s.ua*.06-.45)/s.fa); pn=np.array([-q,0,0.])
            p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*s.eb[0],s.eb[1],s.eb[2]]); p['grip'+d]=(f,nrm(pn-f*(pn@f))); s.h[d]=nrm(np.cross(f,pn))
        return p
    def bench_(s,f): s.bar=mid(f); return Lying.props(s,f)[len(barbell(s.bar,X)):]
    def props(s,f):
        m=mid(f)
        if s.kind=='bar': w=smallbar(m,5.4,1.35)
        elif s.kind=='db': w=dumbbell(f.r.info['palm.L'],s.h['.L'])+dumbbell(f.r.info['palm.R'],s.h['.R'])
        else: w=dumbbell(m+Y*.0,nrm(mid(f)-(f.r.info['elbow.L']+f.r.info['elbow.R'])/2+Y*.001),L=.6,r=.8)
        return w+s.bench_(f)
class BehindHead(Lie): au=30; a0,a1=136,30; wide=1.9; cam=(58,24,(0,-1.4,-.6),20.6,900,720)
class OneDbSkull(Lie): au=20; a0,a1=136,10; kind='one'; cam=(56,26,(0,-1.4,-.4),20.6,900,720)
class DbLieExt(Lie): au=8; a0,a1=126,6; kind='db'; cam=(52,28,(0,-1.4,.0),20.6,900,720)
class JM(Lie):
    cam=(64,18,(0,-1.6,.2),19.8,900,720); wide=1.45; arrow=(('palm.L',),(52,-56),0)
    def pose(s,t):
        s.mode='bar'; p=Lying.pose(s,1); k=s.k; u=1-t; au=ang(-3,-50,u); a=ang(3,86,u)
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0]*.92,s.sh[1]-.1,.5]); E=S+D(au,-q*.04)*s.ua*.98; f=D(a,-q*(s.sh[0]*.92-.04*s.ua-s.wide*k)/s.fa); pn=np.array([0,np.sin(np.radians(a)),np.cos(np.radians(a))])
            p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.12,.1,1]); p['grip'+d]=(f,nrm(pn-f*(pn@f)))
        return p
class Incl(Lie):
    tilt=-58; au=22; a0,a1=122,14; wide=1.15; cam=(62,12,(0,-.2,-1.0),20.8,860,720)
class Tate(Lie):
    kind='db'; cam=(24,36,(0,-2.0,.6),20.6,900,720); arrow=(('palm.L',),(76,-20),1)
    def pose(s,t):
        s.mode='bar'; p=Lying.pose(s,1); k=s.k; u=1-t; s.h={}
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0]*.95,s.sh[1]-.35,.5]); d_=nrm(np.array([q*ang(-.03,.66,u),ang(1,.75,u),.04])); E=S+d_*s.ua*.98
            top=S+d_*(s.ua+s.fa)*.985; low=np.array([q*1.32,S[1]+1.55*k,E[2]-.1]); W=mix(top,low,u); f=nrm(W-E); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*1,.1,0]); pn=Z; p['grip'+d]=(f,nrm(pn-f*(pn@f))); s.h[d]=X
        return p
class CloseDbPress(Lie):
    kind='db'; work=('triceps','chest'); cam=(34,30,(0,-1.4,.2),20.6,900,720); arrow=(('palm.L','palm.R'),(0,-70),1)
    def pose(s,t):
        s.mode='bar'; p=Lying.pose(s,1); k=s.k; s.h={}; A=s.ua+s.fa
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0]*.92,s.sh[1]-.1,.5]); lo=s.torso([q*1.55*k,s.sh[1]-1.25*k,1.95*k]); hi=np.array([q*1.35*k,S[1]+A*.965,S[2]+.1]); c=mix(lo,hi,t); s.grip(p,d,c,nrm(Y-Z*.15),Z+Y*.1); p['elbow'+d]=np.array([q*.45,-.8,.45]); s.h[d]=X
        return p
    def props(s,f): return dumbbell(f.r.info['palm.L'],Z,L=.6,r=.6)+dumbbell(f.r.info['palm.R'],Z,L=.6,r=.6)+s.bench_(f)
class SmithClose(CloseBench):
    cam=(50,22,(0,-1.2,.2),21.6,900,720); work=('triceps','chest')
    def pose(s,t):
        p=Lying.pose(s,t); k=s.k; ch=s.torso([0,s.sh[1]-.8*k,1.75*k]); S=s.torso([0,s.sh[1]-.1,.5]); z=(ch[2]+S[2])/2+.2; y=ang(ch[1]+.15,S[1]+(s.ua+s.fa)*.95,t); s.bar=np.array([0,y,z])
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*1.45*k,0,0]),Y,Z+Y*.1); p['elbow'+d]=np.array([q*.45,-.75,.45])
        return p
    def props(s,f): return smith(s.bar,s.floor,h=15.)+Lying.props(s,f)[len(barbell(s.bar,X)):]
class Decline(Ex):
    work=('triceps',); cam=(66,16,(0,-2.6,-.2),18.0,1000,720); arrow=(('palm.L',),(28,-66),1); au=24; a0,a1=116,10; kind='bar'
    def pose(s,t):
        k=s.k; R=rot(X,-107); p={'rootR':R,'neck':10,'curl':85}; p['root']=np.array([0,-3.0,1.2]); H=p['root']; s.T_=lambda v:R@(np.asarray(v,float)-s.root)+H; s.R=R; s.p0=H; a=ang(s.a0,s.a1,t); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=H+np.array([q*.95,-2.5,s.leg*.82+1.6]); p['footR'+d]=rot(X,-20); p['knee'+d]=np.array([q*.1,1,.2])
            S=s.T_([q*s.sh[0]*.92,s.sh[1]-.1,.5]); E=S+D(s.au,-q*.06)*s.ua*.98
            if s.kind=='bar': f=D(a,q*(1.25-s.sh[0]*.92*k+.06*s.ua)/s.fa); pn=np.array([0,np.sin(np.radians(a)),np.cos(np.radians(a))])
            else: f=D(a,q*.02); pn=np.array([-q,0,0.])
            p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.1,.3,1]); p['grip'+d]=(f,nrm(pn-f*(pn@f))); s.h[d]=nrm(np.cross(f,pn))
        return p
    def props(s,f):
        fl=s.floor; R=s.R; k=s.k; c=s.T_([0,s.root[1]+2.6,-1.6*k-.1]); an=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; kn=(f.r.info['knee.L']+f.r.info['knee.R'])/2
        roll=an+np.array([0,.75,.45]); un=kn+np.array([0,-1.15,-.25]); w=smallbar(mid(f),5.0,1.3) if s.kind=='bar' else dumbbell(f.r.info['palm.L'],s.h['.L'])+dumbbell(f.r.info['palm.R'],s.h['.R'])
        hd=s.T_([0,s.root[1]+5.6,-1.6*k-.2]); ft=s.T_([0,s.root[1],-1.6*k-.4])
        o=[box(c,[1.8,8.0,.5],R),cyl(roll-X*1.9,roll+X*1.9,.42,26),cyl(un-X*1.7,un+X*1.7,.5,26),box([0,(hd[1]+fl)/2,hd[2]+.6],[.55,hd[1]-fl,.55]),box([0,(ft[1]+fl)/2,ft[2]],[.55,ft[1]-fl,.55]),box([0,fl+.2,(hd[2]+roll[2])/2],[.6,.4,roll[2]-hd[2]+1.2]),box([0,fl+.2,hd[2]+.4],[3.2,.4,.6]),box([0,fl+.2,roll[2]],[3.2,.4,.6])]
        o+=[box([0,(un[1]+fl)/2,un[2]],[.55,un[1]-fl,.55])]+[box([q*1.95,(roll[1]+fl)/2,roll[2]],[.3,roll[1]-fl,.4]) for q in(1,-1)]
        return w+o
class DeclineDb(Decline): kind='db'; cam=(62,18,(0,-2.6,-.2),18.0,1000,720)
# ---------- overhead ----------
class OverDb(Ex):
    """one dumbbell held in both hands, behind the head"""
    work=('triceps',); cam=(112,8,(0,1.9,0),22.6,800,720); arrow=(('palm.L',),(70,-24),1)
    def pose(s,t):
        k=s.k; p={'curl':70,'neck':6}; s.stand(p,1.15,0,10); th=ang(152,8,t); p['clav']=(20,4)
        for d,q in(('.L',1),('.R',-1)):
            S=np.array([q*s.sh[0]*.92,s.sh[1]+.45,s.sh[2]]); E=S+nrm(np.array([q*.02,1,.14]))*s.ua*.98; f=D(th,-q*(s.sh[0]*.92+.02*s.ua-.48)/s.fa); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.45,.25,1]); pn=np.array([-q,0,0.]); p['grip'+d]=(f,nrm(pn-f*(pn@f)))
        return p
    def props(s,f): m=mid(f); return dumbbell(m-Y*.75,Y,L=.62,r=.78)
class OneArmOver(Ex):
    work=('triceps',); cam=(128,8,(0,2.4,0),23.4,800,720); arrow=(('palm.L',),(80,-20),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':4}; s.stand(p,1.15,0,10); th=ang(148,6,t); p['clav.L']=(22,0)
        S=np.array([s.sh[0]*.92,s.sh[1]+.45,s.sh[2]]); E=S+nrm(np.array([-.08,1,.08]))*s.ua*.98; f=D(th,-.4*(1-t)-.05); p['hand.L']=E+f*s.fa; p['elbow.L']=np.array([.3,.2,1]); p['grip.L']=(f,nrm(np.array([-1,0,0])+f*f[0])); s.ax=nrm(np.cross(f,[-1,0,0]))
        c=np.array([-2.3*k,s.sh[1]-(s.ua+s.fa)*.96,.2]); s.grip(p,'.R',c,-Y,X); p['curl']=85; p['elbow.R']=np.array([-.2,0,-1]); return p
    def props(s,f): return dumbbell(f.r.info['palm.L'],s.ax)
class SeatedEz(SeatMachine):
    work=('triceps',); cam=(72,9,(0,.4,-.2),21.0,800,720); arrow=(('palm.L',),(104,-10),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':8}; s.seat(p,-3,-.6); p['clav']=(20,4); th=ang(138,10,t)
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0]*.92,s.sh[1]+.45,s.sh[2]]); E=S+nrm(np.array([-q*.03,1,.2]))*s.ua*.98; f=D(th,-q*(s.sh[0]*.92-.03*s.ua-.8*k)/s.fa); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.3,.3,1]); pn=np.array([0,np.sin(np.radians(th)),np.cos(np.radians(th))]); p['grip'+d]=(f,nrm(pn-f*(pn@f)))
        return p
    def props(s,f): return ezbar(mid(f),L=3.6,r=1.15)+s.chair(h=5.4)
# ---------- kickback ----------
class Kickback(Ex):
    work=('triceps',); cam=(-96,10,(0,-2.0,-.2),16.6,960,720); arrow=(('palm.R',),(0,-70),1)
    def pose(s,t):
        k=s.k; R=rot(X,76); y=-3.6; s.y=y; p={'rootR':R,'neck':-22,'curl':85}; p['root']=np.array([0,y+s.leg*.98+.25,-1.4]); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; p['clav']=(0,2)
        p['foot.R']=np.array([-1.9,s.ank,-1.7]); p['footR.R']=rot(Y,-14); p['knee.R']=np.array([-.2,0,1]); p['foot.L']=np.array([1.0,y+.55,-1.5-s.shin*.96]); p['footR.L']=rot(X,78); p['knee.L']=np.array([0,-1,.35])
        SL=T([s.sh[0],s.sh[1],s.sh[2]]); p['hand.L']=np.array([1.5,y+.55,SL[2]-.2]); p['elbow.L']=np.array([.5,0,-1]); p['grip.L']=(nrm(Z-Y*.1),-Y)
        S=T([-s.sh[0]*1.02,s.sh[1],s.sh[2]]); E=S+nrm(np.array([-.12,.04,-1]))*s.ua*.98; a=np.radians(ang(2,90,t)); f=nrm(np.array([-.04,-np.cos(a),-np.sin(a)])); p['hand.R']=E+f*s.fa; p['elbow.R']=E-(S+p['hand.R'])/2+np.array([0,.01,0]); p['grip.R']=(f,nrm(X+f*(-f[0]))); s.ax=nrm(np.cross(f,X)); return p
    def props(s,f): fl=s.floor; y=s.y; return dumbbell(f.r.info['palm.R'],s.ax)+[box([.9,y-.1,.6],[2.1,.55,10.6])]+[box([.9,(y-.4+fl)/2,z],[.5,y-.4-fl,.5]) for z in(-3.6,4.8)]+[box([.9,fl+.2,z],[3.0,.4,.6]) for z in(-3.6,4.8)]
# ---------- dips, push-ups ----------
class PlateBenchDip(BenchDip):
    cam=(50,22,(0,-2.4,2.0),17.0,900,720)
    def pose(s,t):
        p=BenchDip.pose(s,t)
        for d in('.L','.R'): p['foot'+d]=p['foot'+d]+np.array([0,0,1.3])
        return p
    def props(s,f):
        H=s.p['root']; K=(f.r.info['knee.L']+f.r.info['knee.R'])/2; u=nrm(K-H); c=H+(K-H)*.55; n=nrm(Y-u*(u@Y)); return BenchDip.props(s,f)+plate(c+n*1.1,n,1.7,.7)+[cyl(c+n*1.1,c+n*1.75,.35)]
class ChairDip(BenchDip):
    cam=(58,11,(0,-1.9,1.8),17.6,900,720)
    def pose(s,t):
        p=BenchDip.pose(s,t)
        for d in('.L','.R'): p['foot'+d]=p['foot'+d]+np.array([0,0,1.1])
        return p
    def props(s,f):
        fl=s.floor; y=s.y; o=[box([0,y-.1,-1.3],[5.0,.5,2.6])]+[box([q*2.25,(y-.35+fl)/2,z],[.4,y-.35-fl,.4]) for q in(1,-1) for z in(-.25,-2.35)]
        o+=[box([q*2.25,y+2.6,-2.5],[.4,5.0,.4]) for q in(1,-1)]+[box([0,y+4.3,-2.5],[4.9,1.6,.35])]
        return o
class TriDip(Dip):
    work=('triceps',); lean=5; cam=(44,8,(0,.4,.4),21.5,760,720)
    def props(s,f):
        H=s.p['root']; c=H+np.array([0,-s.leg*.55-.1,2.15*s.k]); w=H+np.array([0,.75,.0])
        return Dip.props(s,f)+[('wire',[w+np.array([1.0,0,.55]),c+np.array([0,.2,.25])]),('wire',[w+np.array([-1.0,0,.55]),c+np.array([0,.2,.25])])]+plate(c,Z,1.55,.5)+[cyl(c-Z*.1,c+Z*.4,.3)]
class MachineDip(SeatMachine):
    work=('triceps',); cam=(60,11,(0,.0,.4),19.6,860,720); arrow=(('palm.L',),(66,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.seat(p,-4,-.8); p['clav']=(ang(8,-6,t),-6)
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0],s.sh[1],s.sh[2]]); x=q*(s.sh[0]+.85*k); hi=np.array([x,S[1]-s.ua*.62,S[2]+.45]); lo=np.array([x,S[1]-(s.ua+s.fa)*.955,S[2]+.15]); s.grip(p,d,mix(hi,lo,t),nrm(Z-Y*.12),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.2,.1,-1])
        return p
    def props(s,f):
        fl=s.floor; o=s.chair(h=7.6); z=s.p0[2]-2.6
        for d,q in(('.L',1),('.R',-1)):
            h=f.r.info['palm'+d]; x=h[0]+q*.55; e=np.array([x,h[1],h[2]]); pv=np.array([x,s.sy+2.3,z]); o+=[cyl(h-Z*.7,h+Z*.7,.17),cyl(h-Z*.65,e-Z*.65,.14),cyl(e-Z*.65,pv,.19),cyl(pv-X*.22,pv+X*.22,.6,26),box([x,(pv[1]+fl)/2,z],[.5,pv[1]-fl,.5]),box([x,fl+.2,z+1.2],[.7,.4,3.6])]
        return o+[cyl([-s.sh[0]-1.9,fl+.2,z],[s.sh[0]+1.9,fl+.2,z],.22)]
class MachineExt(Ex):
    work=('triceps',); cam=(62,17,(0,-.2,1.2),18.4,860,720); arrow=(('palm.L',),(30,-66),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'rootR':rot(X,8),'neck':2}; s.sy=s.ank+s.shin*.98; p['root']=np.array([0,s.sy+.35,-1.6]); p['clav']=(2,8); R=p['rootR']; th=np.radians(ang(194,68,t))
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=np.array([q*1.7,s.ank,1.2]); p['footR'+d]=rot(Y,q*14); p['knee'+d]=np.array([q*.5,.8,1]); S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; u=nrm(np.array([-q*.1,-.4,.92])); E=S+u*s.ua*.98; f=nrm(np.array([-q*.02,-np.cos(th),np.sin(th)])); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([0,-1,0]); pn=np.array([-q,0,0.]); p['grip'+d]=(f,pn)
        s.S=S; s.E=E; return p
    def props(s,f):
        fl=s.floor; S=s.S; E=s.E; u=nrm(E-S); R=rot(X,np.degrees(np.arcsin(-u[1]))); n=R@Y; c=(S+E)/2+u*.35; c=np.array([0,c[1],c[2]])-n*.95
        o=[box(c,[4.4,.4,2.2],R),box([0,(c[1]-.3+fl)/2,c[2]+.2],[.6,c[1]-.3-fl,.6]),box([0,s.sy-1.05,-1.6],[2.6,.5,2.4]),box([0,(s.sy-1.3+fl)/2,-1.6],[.6,s.sy-1.3-fl,.6]),box([0,fl+.2,.2],[1.0,.4,5.6]),box([0,fl+.2,-1.9],[3.2,.4,.7]),box([0,fl+.2,2.8],[6.4,.4,.7])]
        for d,q in(('.L',1),('.R',-1)):
            h=f.r.info['palm'+d]; el=f.r.info['elbow'+d]; fd,pn=s.p['grip'+d]; ax=nrm(np.cross(fd,pn)); pv=np.array([q*3.2,el[1],el[2]]); e=np.array([q*3.2,h[1],h[2]]); o+=[cyl(h-ax*.65,h+ax*.65,.17),cyl(h,e,.13),cyl(e,pv,.2),cyl(pv-X*.2,pv+X*.2,.42,26),cyl(pv,[q*2.3,pv[1],pv[2]],.2),cyl([q*2.3,pv[1],pv[2]],[q*2.3,c[1],c[2]],.2)]
        return o
class Diamond(PushUp):
    work=('triceps','chest'); cam=(64,11,(0,-5.3,1.0),13.4,1080,720)
    def pose(s,t):
        p=PushUp.pose(s,t); k=s.k; z=p['hand.L'][2]
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=np.array([q*.95*k,s.floor+.55,z-.1]); p['grip'+d]=(nrm(np.array([-q*.62,-.1,1])),np.array([0,-1.,0])); p['elbow'+d]=np.array([q*.55,.4,-1]); p['curl']=0
        return p
class BwExt(Ex):
    work=('triceps',); cam=(72,10,(0,-5.0,1.6),14.0,1120,720); arrow=(('shoulder.L',),(0,-110),1)
    def pose(s,t):
        k=s.k; a0=np.array([0,s.floor+1.28,-6.4]); T=s.sh[1]-s.ank
        def body(hh): th=np.arcsin((hh-a0[1])/T); return th,a0+np.array([0,np.sin(th),np.cos(th)])*T
        h0=s.floor+s.ua+.72; _,S0=body(h0); zw=S0[2]+s.fa*.93; A=(s.ua+s.fa)*.99; x=s.sh[0]*.95
        def build(hh):
            th,S=body(hh); R=rot(X,90-np.degrees(th)); p={'rootR':R,'neck':-14,'curl':6,'clav':(0,6)}; p['root']=a0+R@np.array([0,s.root[1]-s.ank,0])
            for d,q in(('.L',1),('.R',-1)): p['foot'+d]=a0+np.array([q*.7,0,0]); p['footR'+d]=rot(X,62); p['toe'+d]=-52; p['knee'+d]=np.array([q*.1,-1,.1]); p['hand'+d]=np.array([q*x,s.floor+.55,zw]); p['elbow'+d]=np.array([q*.12,-1,-.5]); p['grip'+d]=(Z,-Y)
            return p
        lo_,hi_=h0,h0+4.
        for _i in range(14):
            m_=(lo_+hi_)/2; s.f.r.pose(build(m_))
            if np.linalg.norm(s.r.info['shoulder.L']-np.array([x,s.floor+.55,zw]))<A: lo_=m_
            else: hi_=m_
        return build(ang(h0,lo_,t))
    def props(s,f): return []
class Wrist(Ex):
    work=('forearms',); cam=(46,18,(0,-2.2,1.6),14.4,900,720); arrow=(('palm.L',),(84,-20),1); over=False; bell='bar'; hx=1.2
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-4,'spine':8}; s.sy=s.ank+s.shin*.98; R=rot(X,36); p['rootR']=R; p['root']=np.array([0,s.sy+.35,-1.2]); z=p['root'][2]; s.z=z; p['clav']=(-4,10); a=np.radians(ang(-52,52,t)); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=np.array([q*1.25,s.ank,z+s.leg*.93]); p['footR'+d]=rot(Y,q*8); p['knee'+d]=np.array([q*.08,1,.6])
            S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; W=np.array([q*s.hx*k,s.sy+1.2,z+s.leg*.97+.55]); E=np.array([q*(s.hx+.3)*k,s.sy+1.3,W[2]-s.fa]); E=S+nrm(E-S)*s.ua; f=nrm(W-E); W=E+f*s.fa
            fd=nrm(np.array([0,np.sin(a),np.cos(a)])); up=np.array([0,np.cos(a),-np.sin(a)]); p['hand'+d]=W; p['elbow'+d]=E-(S+W)/2; p['grip'+d]=(fd,-up if s.over else up)
        return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; o=smallbar(mid(f),3.6,.68) if s.bell=='bar' else dumbbell(a,X,L=.55,r=.6,w=.4)+dumbbell(b,X,L=.55,r=.6,w=.4)
        return o+chairbench(s,s.sy-1.0,s.z+.1,3.2,2.8)
class RevWrist(Wrist): over=True
class DbWrist(Wrist): bell='db'; hx=1.55; cam=(36,20,(0,-2.2,1.6),14.4,900,720)
class Gripper(Ex):
    work=('forearms',); cam=(40,6,(-.9,2.4,.6),13.2,760,720); arrow=None
    def pose(s,t):
        k=s.k; p={'curl':ang(34,84,t)}; s.stand(p,1.25,0,12)
        E=np.array([-s.sh[0]-.75*k,s.sh[1]-s.ua*.97,.0]); f=nrm(np.array([-.06,-.05,1])); p['hand.R']=E+f*s.fa; p['elbow.R']=np.array([-.15,0,-1]); p['grip.R']=(f,np.array([1.,0,0]))
        S=np.array([s.sh[0],s.sh[1],s.sh[2]]); p['hand.L']=S+nrm(np.array([.18,-1,.04]))*(s.ua+s.fa)*.97; p['elbow.L']=np.array([0,0,-1]); s.t=t; return p
    def props(s,f):
        c=f.r.info['palm.R']; t=s.t; fd,pn=s.p['grip.R']; up=nrm(np.cross(pn,fd)); up=up if up[1]>0 else -up
        coil=c+up*1.25+fd*.05; o=[tube([coil+fd*.34*np.cos(a)+up*.34*np.sin(a) for a in np.linspace(0,2*np.pi,12)],.11,8)]
        for q in(1,-1):
            off=fd*q*ang(.78,.30,t); o+=[tube([coil+fd*q*.2,c+up*.3+off*.8,c-up*1.0+off],.12),cyl(c+up*.45+off*.88,c-up*1.05+off,.2)]
        return o
ALL.update({'concentration-curl':Conc,'dumbbell-overhead-tricep-extension':OverDb,'assisted-dip':MachineDip,'drag-curl':DragCurl,'spider-curl':Spider,'reverse-curl':RevCurl,'ball-seated-curl':BallCurl,'barbell-concentration-curl':BarConc,'ball-curl-leg-raised':BallCurlLeg,'barbell-close-grip-curl':CloseCurl,'dumbbell-close-grip-press':CloseDbPress,'weighted-bench-dip':PlateBenchDip,'decline-close-grip-skull-press':Decline,'machine-triceps-extension':MachineExt,'smith-close-grip-bench-press':SmithClose,'weighted-dip':TriDip,'dumbbell-skull-crusher':DeclineDb,'jm-press':JM,'tricep-kickback':Kickback,'diamond-push-up':Diamond,'barbell-behind-head-triceps-extension':BehindHead,'single-dumbbell-skullcrusher':OneDbSkull,'single-arm-dumbbell-tricep-extension':OneArmOver,'chair-dip':ChairDip,'wrist-extension':RevWrist,'wrist-curl':Wrist,'barbell-incline-triceps-extension':Incl,'dumbbell-lying-triceps-extension':DbLieExt,'barbell-seated-overhead-triceps-extension':SeatedEz,'tate-press':Tate,'cross-body-hammer-curl':CrossHammer,'seated-dumbbell-curl':SeatedCurl,'wide-grip-barbell-curl':WideCurl,'zottman-curl':Zottman,'machine-biceps-curl':MCurl,'dumbbell-reverse-curl':DbRevCurl,'handgrip':Gripper,'incline-hammer-curl':InclineHammer,'stork-stance-curl':Stork,'bodyweight-tricep-extension':BwExt,'dumbbell-wrist-curl':DbWrist})
_d=ALL['concentration-curl']; _y,_p,(_a,_b,_c),_h,_W,_H=_d.cam; _d.cam=(_y,_p,(_a,_b-.8,_c),_h*1.1,_W,_H)
