from props import *
"""cable and band exercises: forward kinematics for arms/legs, real cable stations, camera fitted to figure + gear"""
V3=lambda *a: np.array(a,float)
def mv(v,q): return np.array([q*v[0],v[1],v[2]],float)
def seg(a,b,t): return nrm(mix(a,b,t))
class C(Ex):
    view=(25,9); arrow=(('palm.L',),(70,0),1); work=('chest',); margin=1.07; wmin,wmax=700,1120
    # ---------- camera ----------
    @property
    def cam(s):
        if getattr(s,'_cam',None) is None:
            s._cam=(s.view[0],s.view[1],(0,0,0),22,900,720); y,p=s.view; c=Cam(y,p,(0,0,0),1,100,100); pts=[]
            for t in ((0,.25,.5,.75) if getattr(s,'cyclic',False) else (0,.35,.7,1)):
                s.p=s.pose(t); V=s.f.r.pose(s.p); s.seen=[]; o=s.props(s.f); pts.append(V[::6])
                for q in o:
                    if not isinstance(q[0],str) and id(q[0]) not in s.hidden: pts.append(q[0])
                if s.seen: pts.append(np.array(s.seen))
                if s.f.sex=='female': pts.append(ponytail(s.f)[0])
            P=np.vstack(pts); cen=P.mean(0)
            for i in range(4):
                eye=cen-c.f*60; v=P-eye; z=v@c.f; a=(v@c.r)*60/z; b=(v@c.u)*60/z; cen=cen+c.r*(a.max()+a.min())/2+c.u*(b.max()+b.min())/2; bw,bh=a.max()-a.min(),b.max()-b.min()
            W=int(np.clip(720*bw/bh*1.04,s.wmin,s.wmax)); h=max(bh,bw*720/W)*s.margin; s._cam=(y,p,tuple(cen),h,W,720)
        return s._cam
    hidden=()
    # ---------- body ----------
    def up(s,p,w=1.25,z=0,out=12,drop=.12,zl=None,zr=0):
        s.stand(p,w,z,out,zl=zl); p['root']=s.root+V3(0,-drop,zr)
    def hipj(s,p,d): return p.get('root',s.root)+p.get('rootR',np.eye(3))@(s.j['upperleg01'+d]-s.root)
    def T(s,p,v): return p.get('rootR',np.eye(3))@(np.asarray(v,float)-s.root)+p.get('root',s.root)
    def sho(s,p):
        q=dict(p)
        for d,g in(('.L',1),('.R',-1)):
            q.setdefault('hand'+d,V3(g*4,-1,2)); q.setdefault('elbow'+d,V3(g,0,-1)); q.setdefault('foot'+d,V3(g,s.ank,0)); q.setdefault('knee'+d,V3(0,0,1))
        s.r.pose(q); return {d:s.r.info['shoulder'+d].copy() for d in('.L','.R')}
    def arm(s,p,d,S,ud,fd,pn,hint=(.3,-.2,-1),curl=None):
        """ud upper arm, fd forearm, pn palm; all written for the left side (+x = outwards)"""
        g=1 if d=='.L' else -1; ud=nrm(mv(ud,g)); fd=nrm(mv(fd,g)); pn=mv(pn,g); E=S+ud*s.ua; W=E+fd*s.fa; pole=E-(S+W)/2
        if np.linalg.norm(pole)<.22: pole=pole+mv(hint,g)*.4
        p['hand'+d]=W; p['elbow'+d]=nrm(pole); pn=nrm(pn-np.dot(pn,fd)*fd); p['grip'+d]=(fd,pn)
    def hand(s,p,d,c,fd,pn,elbow):
        g=1 if d=='.L' else -1; s.grip(p,d,c,mv(fd,g),mv(pn,g)); p['elbow'+d]=nrm(mv(elbow,g))
    def rest(s,p,d,S,out=.14):
        """free arm hanging"""
        s.arm(p,d,S,(out,-1,0),(out*.4,-1,.12),(-1,0,0))
    def on_hip(s,p,d):
        g=1 if d=='.L' else -1; h=s.hipj(p,d); c=h+V3(g*.75,1.45,-.05); s.grip(p,d,c,V3(-g*.3,-.5,.8),V3(-g,0,0)); p['elbow'+d]=nrm(V3(g,.1,-.45))
    def leg_fk(s,p,d,td,sd,hint=(0,0,1)):
        H=s.hipj(p,d); K=H+nrm(td)*s.leg; A=K+nrm(sd)*s.shin; pole=K-(H+A)/2
        if np.linalg.norm(pole)<.15: pole=pole+nrm(hint)*.3
        p['foot'+d]=A; p['knee'+d]=nrm(pole)
    def kneel(s,p,down=('.L',),x=1.0,drop=0.):
        hy=s.floor+.72+s.leg*.985; p['root']=V3(0,hy+(s.root[1]-s.hip[1])-drop,0)
        for d,g in(('.L',1),('.R',-1)):
            if d in down: p['foot'+d]=V3(g*x,s.floor+.78,-s.shin*.99); p['footR'+d]=rot(X,78); p['knee'+d]=V3(g*.03,-.5,1)
            else: p['foot'+d]=V3(g*x,s.ank,s.leg*.97); p['footR'+d]=rot(Y,g*6); p['knee'+d]=V3(g*.05,.6,1)
    def allfours(s,p,z=0.,knee=1.0,arch=0.):
        T=s.sh[1]-s.hip[1]; hh=s.floor+.62+s.leg*.985; sh=s.floor+.52+(s.ua+s.fa)*.975; th=90-np.degrees(np.arcsin(np.clip((sh-hh)/T,-.6,.6))); R=rot(X,th); p['rootR']=R; p['neck']=-18; p['curl']=8; p['spine']=arch
        p['root']=V3(0,hh,z)-R@(V3(0,s.hip[1],s.hip[2])-s.root)
        for d,g in(('.L',1),('.R',-1)):
            H=s.hipj(p,d); p['foot'+d]=V3(g*knee,s.floor+.72,H[2]-s.shin*.985); p['footR'+d]=rot(X,82); p['knee'+d]=V3(0,-1,.25)
        S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)):
            p['hand'+d]=V3(g*s.sh[0]*1.05,s.floor+.5,S[d][2]+.05); p['grip'+d]=(nrm(V3(0,-.1,1)),V3(0,-1,0)); p['elbow'+d]=V3(g*.3,0,-1)
        return S
    def lie(s,p,z=0.,h=1.05):
        """on the back on the floor, head towards -z"""
        p['rootR']=rot(X,-90); p['root']=V3(0,s.floor+h*s.k,z); p['neck']=8
    def H(s,f): return s.floor+f*(s.sh[1]-s.floor)
    # ---------- gear ----------
    def station(s,pul,away,top=None,stack=True):
        pul=np.asarray(pul,float); a=nrm(mv(away,1)*V3(1,0,1)); fl=s.floor; col=pul+a*1.05; top=max(pul[1]+.8,fl+6.0) if top is None else top; n=nrm(np.cross(-a,Y)); yw=np.degrees(np.arctan2(a[0],a[2])); R=rot(Y,yw)
        parts=[box([col[0],(fl+top)/2,col[2]],[.55,top-fl,.55],R),box([col[0],fl+.18,col[2]],[2.2,.36,2.2],R),cyl([col[0],pul[1]+.05,col[2]],pul+V3(0,.05,0),.14)]
        if stack:
            c=col+a*.85; parts+=[box([c[0],fl+.66+i*.52,c[2]],[1.7,.34,1.0],R) for i in range(5)]+[box([c[0]+q*R[0,0]*1.05,(fl+4.4)/2+fl/2-fl/2,c[2]+q*R[2,0]*1.05],[.16,.01,.16]) for q in ()]
        s.hidden=set(s.hidden)|{id(q[0]) for q in parts}
        s.seen+= [pul+Y*.9,pul-Y*.7,col+a*1.4*(1 if stack else 0),V3(col[0],fl,col[2])]
        return parts+[cyl(pul-n*.13,pul+n*.13,.62,30),cyl(pul-n*.3,pul+n*.3,.17,14)]
    def ax(s,d): fd,pn=s.p['grip'+d]; return nrm(np.cross(fd,pn))
    def dh(s,f,d,pul):
        """D handle in one hand, cable to the pulley"""
        return handle(f.r.info['palm'+d],s.ax(d),pul)
    def bar(s,f,pul,ext=1.0,link=.9,r=.15):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; x=nrm(a-b); u=nrm(pul-m); k=m+u*link
        return [cyl(a+x*ext,b-x*ext,r),cyl(m,k,.1),ball(k,.2),('wire',[k,pul])]
    def rope(s,f,pul,reach=1.55,hands=('.L','.R')):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; u=nrm(pul-m); knot=m+u*reach; o=[('wire',[knot,pul]),ball(knot,.24)]
        for d in('.L','.R'):
            c=f.r.info['palm'+d]; w=s.ax(d); w=w if w@(knot-c)>0 else -w; o+=[tube([knot,mix(knot,c+w*.45,.55),c+w*.45,c-w*.55],.14),ball(c-w*.68,.25)]
        return o
    def post(s,x,z,top,hook):
        """post that a band is tied to; hook = the point on it"""
        fl=s.floor; hook=np.asarray(hook,float); s.seen+=[hook+Y*.7,V3(x,fl,z)]
        parts=[box([x,(fl+top)/2,z],[.5,top-fl,.5]),box([x,fl+.18,z],[2.0,.36,2.0]),cyl([x,hook[1],z],hook,.12)]
        s.hidden=set(s.hidden)|{id(q[0]) for q in parts}; return parts+[ball(hook,.26)]
    def band(s,*pts,wide=.2):
        """flat band: two close lines"""
        y,p=np.radians(s.view[0]),np.radians(s.view[1]); fw=V3(np.sin(y)*np.cos(p),np.sin(p),np.cos(y)*np.cos(p)); P=[np.asarray(q,float) for q in pts]; A=[];B=[]
        for i,c in enumerate(P):
            d=nrm(P[min(i+1,len(P)-1)]-P[max(i-1,0)]); n=nrm(np.cross(d,fw))*wide/2; A.append(c+n); B.append(c-n)
        return [('wire',A),('wire',B)]
    def cuff(s,c,r=.55):
        t=np.linspace(0,2*np.pi,13); P=[c+V3(r*np.cos(a),0,r*np.sin(a)) for a in t]; return [tube(P,.17,8)]
    def props(s,f):
        if not hasattr(s,'seen'): s.seen=[]
        return s.gear(f)
    def gear(s,f): return []
    def mat(s,z0,z1,x=2.6): return [('wire',[[-x,s.floor,z0],[x,s.floor,z0],[x,s.floor,z1],[-x,s.floor,z1],[-x,s.floor,z0]])]

# =================== pushdowns ===================
class PushBase(C):
    work=('triceps',); view=(94,8); arrow=(('palm.L',),(-70,6),1); pul_z=3.4; hi=(.0,-.45,1.0); single=False
    def pose(s,t):
        p={'rootR':rot(X,8),'neck':2,'curl':82}; s.up(p,1.1,-.05,10,.2); p['root']=p['root']+V3(0,0,-.3); p['clav']=(-3,3); S=s.sho(p)
        th=np.radians(ang(100,8,t))
        for d in (('.L',) if s.single else ('.L','.R')): s.arms(p,d,S[d],V3(0,-np.cos(th),np.sin(th)),t)
        if s.single: s.on_hip(p,'.R')
        return p
    def pul(s): return V3(0,s.H(1.42),s.pul_z)
class SinglePushdown(PushBase):
    single=True; view=(80,9)
    def arms(s,p,d,S,f,t): s.arm(p,d,S,(.04,-1,-.05),f+V3(.0,0,0),(0,f[2],-f[1]))
    def gear(s,f): u=s.pul(); return s.dh(f,'.L',u)+s.station(u,(0,0,1))
class ReversePushdown(PushBase):
    def arms(s,p,d,S,f,t): s.arm(p,d,S,(.05,-1,-.05),f+V3(.06,0,0),(0,f[2],-f[1]))
    def gear(s,f): u=s.pul(); return s.bar(f,u,1.0)+s.station(u,(0,0,1))
class VPushdown(PushBase):
    view=(68,12); arrow=(('palm.L',),(80,0),1)
    def arms(s,p,d,S,f,t): s.arm(p,d,S,(.02,-1,-.02),f+V3(-.19,0,0),(-.45,-f[2],f[1]))
    def gear(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; u=s.pul(); top=m+V3(0,.9,.1); o=[cyl(top,a+V3(.5,-.3,0),.19),cyl(top,b+V3(-.5,-.3,0),.19),cyl(top,top+Y*.5,.12),ball(top+Y*.55,.22),('wire',[top+Y*.55,u])]
        return o+s.station(u,(0,0,1))
# =================== curls ===================
class RopeHammer(C):
    work=('biceps','forearms'); view=(56,8); arrow=(('palm.L',),(-72,10),1)
    def pose(s,t):
        p={'curl':85,'neck':0}; s.up(p,1.25,0,14,.18); p['clav']=(-3,-4); S=s.sho(p); th=np.radians(ang(14,138,t))
        for d in('.L','.R'): s.arm(p,d,S[d],(.03,-1,.04+.06*t),(-.16+.2*t,-np.cos(th),np.sin(th)),(-1,0,0))
        return p
    def gear(s,f): u=V3(0,s.floor+.9,5.0); return s.rope(f,u,1.6)+s.station(u,(0,0,1))
class SingleCurl(C):
    """side-on to the stack, one hand"""
    work=('biceps',); view=(34,8); arrow=(('palm.L',),(70,-6),1)
    def pose(s,t):
        p={'curl':85}; s.up(p,1.15,0,10,.1); p['clav']=(-3,-4); S=s.sho(p); th=np.radians(ang(22,140,t))
        s.arm(p,'.L',S['.L'],(.16,-1,.02),(.2-.1*t,-np.cos(th),np.sin(th)),(0,np.sin(th),np.cos(th))); s.on_hip(p,'.R'); return p
    def gear(s,f): u=V3(6.0,s.floor+.9,.8); return s.dh(f,'.L',u)+s.station(u,(1,0,0))
class Bayesian(C):
    work=('biceps',); view=(70,9); arrow=(('palm.L',),(-60,-20),1)
    def pose(s,t):
        p={'curl':85,'rootR':rot(X,5)}; s.up(p,1.05,0,8,.3,zl=(-1.3,1.7)); p['clav']=(-3,-10); S=s.sho(p); th=np.radians(ang(-22,112,t))
        s.arm(p,'.L',S['.L'],(.12,-1,-.36),(.06,-np.cos(th),np.sin(th)),(0,np.sin(th),np.cos(th))); s.rest(p,'.R',S['.R']); return p
    def gear(s,f): u=V3(2.2,s.floor+.8,-6.2); return s.dh(f,'.L',u)+s.station(u,(0,0,-1))
class HighCurl(C):
    work=('biceps',); view=(14,8); arrow=(('palm.L',),(10,66),1)
    def pose(s,t):
        p={'curl':85,'neck':-2}; s.up(p,1.2,0,12,.1); p['clav']=(2,0); S=s.sho(p); th=np.radians(ang(6,128,t))
        for d in('.L','.R'): s.arm(p,d,S[d],(1,.02,.1),(np.cos(th),np.sin(th),.1),(-np.sin(th),np.cos(th),0),hint=(0,-1,0))
        return p
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=V3(g*8.2,s.sh[1]+3.1,.3); o+=s.dh(f,d,u)+s.station(u,(g,0,0),stack=False)
        return o
class LyingCurl(C):
    work=('biceps',); view=(64,20); arrow=(('palm.L',),(34,-30),1); grip_x=1.45; top=128
    def pose(s,t):
        L=Lying(s.f); L.mode='bar'; p=L.pose(1); s.L_=L; p['neck']=10; S=s.sho(p); th=np.radians(ang(6,s.top,t))
        for d,g in(('.L',1),('.R',-1)):
            u=nrm(V3(.06,-.16,1)); E=S[d]+mv(u,g)*s.ua; c=V3(g*s.grip_x*s.k,E[1]+np.sin(th)*s.fa,E[2]+np.cos(th)*s.fa); f=nrm(c-E); p['hand'+d]=c; p['elbow'+d]=V3(g*.15,-1,0); p['grip'+d]=(f,nrm(V3(0,np.cos(th),-np.sin(th))))
        return p
    def pul(s): return V3(0,s.floor+1.0,9.4)
    def gear(s,f): u=s.pul(); return s.bar(f,u,.9)+s.station(u,(0,0,1),stack=False)+s.L_.props(f)[len(barbell(V3(0,0,0),X)):]
class LyingCloseCurl(LyingCurl):
    view=(50,30); grip_x=.68; top=116
# =================== triceps ===================
class KneeExtension(C):
    work=('triceps',); view=(-48,13); arrow=(('palm.R',),(60,0),1)
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,30),'spine':14,'neck':-14,'curl':82}; s.sy=s.ank+s.shin*.92; p['root']=V3(0,s.sy+.4,-1.4); p['twist']=-6
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*2.3,s.ank,s.leg-1.2); p['footR'+d]=rot(Y,g*20); p['knee'+d]=V3(g*.45,.8,1)
        S=s.sho(p); s.r.pose({**p,'hand.L':V3(3,0,3),'elbow.L':V3(1,0,0),'hand.R':V3(-3,0,3),'elbow.R':V3(-1,0,0)}); K=s.r.info['knee.R']
        E=K+V3(.55,.35,-.45); ud=nrm(E-S['.R']); E=S['.R']+ud*s.ua; th=np.radians(ang(128,30,t)); f=nrm(V3(.16,-np.cos(th),np.sin(th))); p['hand.R']=E+f*s.fa; p['elbow.R']=nrm(E-(S['.R']+p['hand.R'])/2); p['grip.R']=(f,nrm(V3(.2,np.sin(th),np.cos(th))))
        c=s.r.info['knee.L']+V3(0,.55,-.7); s.grip(p,'.L',c,V3(-.1,-.5,1),V3(0,-1,-.4)); p['elbow.L']=V3(1,0,-.3); return p
    def gear(s,f):
        u=V3(-1.2,s.H(1.35),6.6); fl=s.floor
        return s.dh(f,'.R',u)+s.station(u,(0,0,1))+[box([0,s.sy-.95,-1.8],[3.6,.55,3.0]),box([1.2,(s.sy-1.2+fl)/2,-1.8],[.45,s.sy-1.2-fl,2.2]),box([-1.2,(s.sy-1.2+fl)/2,-1.8],[.45,s.sy-1.2-fl,2.2])]
class OverheadBar(C):
    work=('triceps',); view=(72,8); arrow=(('palm.L',),(60,34),1)
    def pose(s,t):
        R=rot(X,20); p={'rootR':R,'neck':-10,'curl':82}; s.up(p,1.0,0,8,.45,zl=(2.0,-1.7)); p['clav']=(18,4); S=s.sho(p); th=np.radians(ang(-68,58,t))
        for d in('.L','.R'): s.arm(p,d,S[d],(.05,.62,.78),(-.05,np.cos(th),np.sin(th)),(0,-np.sin(th),np.cos(th)),hint=(0,1,0))
        return p
    def gear(s,f): u=V3(0,s.floor+1.4,-7.0); return s.bar(f,u,.8,.8)+s.station(u,(0,0,-1),stack=False)
class LyingExtension(C):
    work=('triceps',); view=(74,13); arrow=(('palm.L',),(30,-24),1)
    def pose(s,t):
        L=Lying(s.f); L.mode='bar'; p=L.pose(1); s.L_=L; S=s.sho(p); th=np.radians(ang(8,112,1-t))
        for d in('.L','.R'): s.arm(p,d,S[d],(-.02,1,-.22),(-.1,np.cos(th),-np.sin(th)),(0,np.sin(th),np.cos(th)),hint=(0,0,1))
        return p
    def gear(s,f): u=V3(0,s.floor+1.6,-10.6); return s.bar(f,u,.7)+s.station(u,(0,0,-1),stack=False)+s.L_.props(f)[len(barbell(V3(0,0,0),X)):]
class CrossBody(C):
    work=('triceps',); view=(16,9); arrow=(('palm.L',),(60,20),1)
    def pose(s,t):
        p={'curl':82}; s.up(p,1.25,0,12,.12); p['clav']=(-2,6); S=s.sho(p)
        E=S['.L']+nrm(V3(-.02,-1,.22))*s.ua; c0=S['.R']+V3(.7,-.5,1.7); a=nrm(c0-E); a1=nrm(V3(.55,-.83,.12)); f=seg(a,a1,t); f=nrm(f+V3(0,0,.3*np.sin(np.pi*t)))
        p['hand.L']=E+f*s.fa; p['elbow.L']=nrm(V3(.5,-.5,-.7)); p['grip.L']=(f,nrm(np.cross(f,V3(0,0,1))*(1)+V3(0,0,-.3))); s.on_hip(p,'.R'); return p
    def gear(s,f): u=V3(-6.6,s.sh[1]+2.8,.8); return s.dh(f,'.L',u)+s.station(u,(-1,0,0))
class Kickback(C):
    work=('triceps',); view=(72,12); arrow=(('palm.L',),(10,-76),1)
    def pose(s,t):
        p={'rootR':rot(X,82),'neck':-22,'curl':84}; y=s.floor+3.9; s.y=y; hz=-1.2; p['root']=V3(0,s.floor+s.shin*.55+s.leg*.93,0)-p['rootR']@(V3(0,s.hip[1],s.hip[2])-s.root)+V3(0,0,hz)
        p['foot.L']=V3(1.25,s.ank,s.hipj(p,'.L')[2]+.55); p['footR.L']=rot(Y,8); p['knee.L']=V3(.05,0,1)
        H=s.hipj(p,'.R'); s.by=y; K=H+nrm(V3(0,-1,.1))*s.leg; p['foot.R']=K+V3(0,.05,-s.shin*.99); p['footR.R']=rot(X,82); p['knee.R']=V3(0,-1,.25); s.pad=K[1]-.75
        S=s.sho(p); th=np.radians(ang(0,88,t))
        s.arm(p,'.L',S['.L'],(.1,.06,-1),(.06,-np.cos(th),-np.sin(th)),(-1,0,0),hint=(0,1,0))
        p['hand.R']=V3(-s.sh[0]*.95,s.pad+.45,S['.R'][2]+.3); p['grip.R']=(Z.copy(),-Y); p['elbow.R']=V3(-.2,0,-1); return p
    def gear(s,f):
        u=V3(1.6,s.floor+.9,8.0); fl=s.floor; y=s.pad; z0=s.p['foot.R'][2]-.6; z1=s.p['hand.R'][2]+1.2
        return s.dh(f,'.L',u)+s.station(u,(0,0,1))+[box([-1.35,y-.25,(z0+z1)/2],[2.0,.5,z1-z0])]+[box([-1.35,(y-.5+fl)/2,z],[.45,y-.5-fl,.45]) for z in(z0+.8,z1-.8)]+[box([-1.35,fl+.18,z],[2.2,.36,.6]) for z in(z0+.8,z1-.8)]
# =================== raises and shoulders ===================
class LateralCable(C):
    work=('delts',); view=(12,9); arrow=(('palm.L',),(30,-66),1)
    def pose(s,t):
        p={'curl':85,'rootR':rot(X,4)}; s.up(p,1.15,0,10,.12); p['clav']=(ang(-4,8,t),0); S=s.sho(p); a=np.radians(ang(-101,-4,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),np.sin(a),.2+.12*(1-t)); s.arm(p,d,S[d],dr,dr+V3(0,.03,.06),(np.sin(a),-np.cos(a),0),hint=(0,.2,-1))
        return p
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=V3(-g*6.6,s.floor+.9,1.6+g*.25); o+=s.dh(f,d,u)+s.station(u,(-g,0,0),stack=False)
        return o
class YRaise(C):
    work=('delts','traps'); view=(10,8); arrow=(('palm.L',),(46,-46),1)
    def pose(s,t):
        p={'curl':85,'neck':-4}; s.up(p,1.15,0,10,.12); p['clav']=(ang(-4,24,t),0); S=s.sho(p); a=np.radians(ang(-103,56,t)); fw=.22+.25*np.sin(np.pi*t)
        for d in('.L','.R'):
            dr=V3(np.cos(a),np.sin(a),fw); s.arm(p,d,S[d],dr,dr+V3(0,0,.05),(np.sin(a)*(1),-np.cos(a),.2),hint=(0,0,-1))
        return p
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=V3(-g*6.4,s.floor+.9,1.7+g*.25); o+=s.dh(f,d,u)+s.station(u,(-g,0,0),stack=False)
        return o
class FrontCable(C):
    work=('delts',); view=(66,8); arrow=(('palm.L',),(-20,-70),1)
    def pose(s,t):
        p={'curl':85,'rootR':rot(X,-2)}; s.up(p,1.15,0,10,.12); p['clav']=(ang(-4,6,t),0); S=s.sho(p); a=np.radians(ang(-72,4,t))
        for d in('.L','.R'):
            dr=V3(-.03,np.sin(a),np.cos(a)); s.arm(p,d,S[d],dr,dr+V3(0,.03,0),(0,-np.cos(a),np.sin(a)),hint=(.6,.2,-.6))
        return p
    def gear(s,f): u=V3(0,s.floor+.9,7.0); return s.bar(f,u,.8)+s.station(u,(0,0,1))
class ShoulderPressCable(C):
    work=('delts','triceps'); view=(20,8); arrow=(('palm.L',),(56,-30),1)
    def pose(s,t):
        p={'curl':85,'neck':-3}; s.up(p,1.3,0,14,.15); p['clav']=(ang(2,20,t),0); S=s.sho(p)
        for d in('.L','.R'):
            s.arm(p,d,S[d],seg((.8,-.55,.22),(.3,.95,.08),t),seg((-.06,1,.06),(-.14,1,.02),t),(0,0,1),hint=(1,0,0))
        return p
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=V3(g*5.6,s.floor+.9,-.9); o+=s.dh(f,d,u)+s.station(u,(g,0,0),stack=False)
        return o
class ShrugCable(C):
    work=('traps',); view=(156,12); arrow=(('shoulder.L',),(-40,-60),1)
    def pose(s,t):
        p={'curl':85}; s.up(p,1.2,0,10,.1); p['clav']=(ang(-10,32,t),0); S=s.sho(p)
        for d in('.L','.R'): s.arm(p,d,S[d],(.14,-1,.05),(.1,-1,.08),(-1,0,0))
        return p
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=V3(g*4.6,s.floor+.9,1.2); o+=s.dh(f,d,u)+s.station(u,(g,0,0),stack=False)
        return o
class UprightBase(C):
    work=('delts','traps'); view=(28,9); arrow=(('palm.L',),(108,0),1); gx=1.0
    def pose(s,t):
        p={'curl':85}; s.up(p,1.2,0,12,.12); p['clav']=(ang(-4,20,t),0); S=s.sho(p)
        lo=V3(s.gx*s.k,s.sh[1]-(s.ua+s.fa)*.94,1.15); hi=V3(s.gx*s.k,s.sh[1]-.15,1.6*s.k+.25)
        for d,g in(('.L',1),('.R',-1)):
            c=mix(lo,hi,t)*V3(g,1,1); s.grip(p,d,c,nrm(mix((-g*.1,-1,.05),(-g*1,-.45,.05),t)),V3(0,0,-1)); p['elbow'+d]=nrm(mix((g,0,-.4),(g,.75,-.1),t))
        return p
class UprightCable(UprightBase):
    def gear(s,f): u=V3(0,s.floor+.9,4.2); return s.bar(f,u,.9)+s.station(u,(0,0,1))
class UprightBand(UprightBase):
    gx=1.15; view=(20,8)
    def gear(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; fl=s.floor+.12; l=s.p['foot.L']; r=s.p['foot.R']
        a=a+Z*.4; b=b+Z*.4; return s.band(a,V3(l[0]+.1,fl,l[2]+.75),V3(r[0]-.1,fl,r[2]+.75),b)
class BentRearRaise(C):
    work=('rear','traps'); view=(28,13); arrow=(('palm.L',),(56,-46),1)
    def pose(s,t):
        k=s.k; R=rot(X,74); p={'rootR':R,'neck':-30,'spine':-5,'curl':85}; hz=-2.2*k; s.stand(p,1.35,0,10); p['root']=V3(0,s.ank+np.sqrt((s.leg+s.shin)**2*.92-hz**2)+(s.root[1]-s.hip[1]),hz); p['clav']=(0,ang(10,-8,t)); S=s.sho(p); a=np.radians(ang(-99,-2,t))
        dr=V3(np.cos(a),np.sin(a),.05); s.arm(p,'.L',S['.L'],dr,dr+V3(0,-.06,.14),(np.sin(a),-np.cos(a),0),hint=(0,.3,-1))
        kn=V3(-1.25,s.ank+s.shin*1.08,.35); s.grip(p,'.R',kn,V3(.25,-.8,.5),V3(.2,-.3,-1)); p['elbow.R']=V3(-1,.3,-.4); return p
    def gear(s,f): u=V3(-6.6,s.floor+.9,1.6); return s.dh(f,'.L',u)+s.station(u,(-1,0,0))
class ReverseFlyCable(C):
    work=('rear','traps'); view=(-154,27); arrow=(('palm.R',),(30,-62),1)
    def pose(s,t):
        p={'curl':82}; s.up(p,1.35,0,12,.15,zl=(.9,-.9)); p['clav']=(0,ang(16,-18,t)); S=s.sho(p); a=np.radians(ang(100,-3,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),.02,np.sin(a)); s.arm(p,d,S[d],dr+V3(0,-.03,0),V3(np.cos(a+.16),.03,np.sin(a+.16)),(-np.sin(a),0,np.cos(a)),hint=(0,-1,0))
        return p
    def gear(s,f):
        o=[]
        for d,g in(('.L',1),('.R',-1)): u=V3(-g*7.2,s.sh[1]+(.15 if g>0 else -.15),4.0); o+=s.dh(f,d,u)+s.station(u,(-g,0,0),stack=False)
        return o
class RearRow(C):
    work=('rear','traps'); view=(-124,22); arrow=(('elbow.R',),(30,-66),1)
    def pose(s,t):
        p={'curl':85,'rootR':rot(X,-3)}; s.up(p,1.1,0,10,.15,zl=(1.2,-1.2)); p['clav']=(2,ang(14,-16,t)); S=s.sho(p)
        for d in('.L','.R'):
            s.arm(p,d,S[d],seg((-.1,-.02,1),(1,.0,-.28),t),seg((-.14,-.02,1),(-.45,-.04,.9),t),seg((-1,0,0),(0,-1,0),t),hint=(1,0,0))
        return p
    def gear(s,f): u=V3(0,s.sh[1]-.8,8.6); return s.rope(f,u,1.9)+s.station(u,(0,0,1))
class BandReverseFly(C):
    work=('rear','traps'); view=(-144,24); arrow=(('palm.R',),(30,-66),1)
    def pose(s,t):
        p={'curl':82}; s.up(p,1.15,0,12,.2); p['clav']=(0,ang(14,-18,t)); S=s.sho(p); a=np.radians(ang(94,2,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),-.03,np.sin(a)); s.arm(p,d,S[d],dr,V3(np.cos(a+.18),-.02,np.sin(a+.18)),(-np.sin(a),0,np.cos(a)),hint=(0,-1,0))
        return p
    def gear(s,f):
        h=V3(0,s.sh[1]-.9,7.2); a,b=f.r.info['palm.L'],f.r.info['palm.R']; return s.band(a,h)+s.band(b,h)+s.post(0,7.9,s.sh[1]+.3,h)
class PullApart(C):
    work=('rear','delts','traps'); view=(24,16); arrow=(('palm.L',),(10,-76),1)
    def pose(s,t):
        p={'curl':85}; s.up(p,1.2,0,12,.1); p['clav']=(-3,ang(12,-18,t)); S=s.sho(p); a=np.radians(ang(94,4,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),-.04,np.sin(a)); s.arm(p,d,S[d],dr,V3(np.cos(a+.08),-.02,np.sin(a+.08)),(0,-1,0),hint=(0,-1,0))
        return p
    def gear(s,f): a,b=f.r.info['palm.L'],f.r.info['palm.R']; x=nrm(a-b); return s.band(a+x*.75+Y*.05,a,b,b-x*.75+Y*.05)
class OverheadPullApart(C):
    work=('traps','rear','delts'); view=(-158,8); arrow=(('palm.R',),(64,0),1)
    def pose(s,t):
        p={'curl':85,'neck':8}; s.up(p,1.2,0,12,.1); p['clav']=(ang(26,4,t),ang(0,-12,t)); S=s.sho(p); a=np.radians(ang(80,18,t))
        for d in('.L','.R'):
            dr=V3(np.cos(a),np.sin(a),-.05-.32*t); s.arm(p,d,S[d],dr,dr+V3(.02,.02,0),(0,0,1),hint=(0,0,-1))
        return p
    def gear(s,f): a,b=f.r.info['palm.L'],f.r.info['palm.R']; x=nrm(a-b); return s.band(a+x*.7,a,b,b-x*.7)
class BandFacePull(C):
    work=('rear','traps'); view=(-124,14); arrow=(('palm.R',),(20,56),1)
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,-5),'curl':82}; s.up(p,1.1,0,10,.2,zl=(1.2,-1.2)); p['clav']=(4,ang(14,-16,t)); S=s.sho(p); hy=s.j['head'][1]+.35
        for d,g in(('.L',1),('.R',-1)):
            lo=V3(g*.6,s.sh[1]+.3,s.sh[2]+(s.ua+s.fa)*.95+.3); hi=V3(g*2.15*k,hy+.4,1.45); p['hand'+d]=mix(lo,hi,t)+V3(g*.5*np.sin(np.pi*t),0,0); p['elbow'+d]=V3(g,.18,-.35); p['grip'+d]=(nrm(mix(Z,Y*.9+X*g*.25-Z*.1,t)),nrm(mix(V3(-g,0,0),V3(-g*.5,0,1),t)))
        return p
    def gear(s,f):
        h=V3(0,s.sh[1]+1.6,9.0); a,b=f.r.info['palm.L'],f.r.info['palm.R']; return s.band(a,h)+s.band(b,h)+s.post(0,9.7,s.sh[1]+2.7,h)
# =================== back ===================
class PullBase(C):
    work=('lats','biceps'); view=(-146,11); arrow=(('palm.R',),(78,0),1); lean0,lean1=-4,-15
    def seat_(s,t):
        lean=ang(s.lean0,s.lean1,t); p={'rootR':rot(X,lean),'curl':86,'neck':ang(-10,2,t),'spine':ang(0,-6,t)}; s.sy=s.ank+s.shin*.98; p['root']=V3(0,s.sy+.35,-1.2); p['clav']=(ang(20,-6,t),ang(0,-14,t))
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*1.5,s.ank,s.leg-1.0); p['footR'+d]=rot(Y,g*10); p['knee'+d]=V3(g*.25,1,.6)
        return p
    def hi(s): return V3(0,s.sy+(s.sh[1]-s.root[1])+(s.ua+s.fa)*.93+.9,.35)
    def machine(s,f,attach):
        fl=s.floor; kn=(f.r.info['knee.L']+f.r.info['knee.R'])/2; py=kn[1]+1.05*s.k; u=V3(0,s.sy+(s.sh[1]-s.root[1])+s.ua+s.fa+3.4,1.3)
        o=[('wire',[attach,u])]+s.station(u,(0,0,1),top=u[1]+1.0,stack=False)
        return o+[box([0,s.sy-1.05,-1.0],[2.7,.55,3.0]),box([0,(s.sy-1.3+fl)/2,-1.0],[.6,s.sy-1.3-fl,.6]),cyl(V3(-2.5,py,kn[2]-1.2),V3(2.5,py,kn[2]-1.2),.5,28),box([0,(py+fl)/2-.2,kn[2]+1.2],[.6,py-fl,.6]),cyl([0,py,kn[2]-1.2],[0,py-.4,kn[2]+1.2],.18),box([0,fl+.2,1.6],[1.0,.4,7.4])]
class WidePulldown(PullBase):
    work=('lats',)
    def pose(s,t):
        p=s.seat_(t); lo=s.T(p,[0,s.sh[1]-.1*s.k,1.75*s.k]); s.m=mix(s.hi(),lo,t); s.sho(p)
        for d,g in(('.L',1),('.R',-1)): s.grip(p,d,s.m+V3(g*3.9*s.k,-.12,0),nrm(Y+X*g*.28-Z*.05),Z); p['elbow'+d]=V3(g*.75,-1,-.25-.35*t)
        return p
    def gear(s,f):
        b=(f.r.info['palm.L']+f.r.info['palm.R'])/2+Y*.12; L=3.9*s.k+.8
        return [tube([b+V3(-L-.7,-.75,0),b+V3(-L,-.12,0),b+V3(-2,0,0),b+V3(2,0,0),b+V3(L,-.12,0),b+V3(L+.7,-.75,0)],.15),cyl(b,b+V3(0,.8,0),.11)]+s.machine(f,b+V3(0,.8,0))
class ClosePulldown(PullBase):
    view=(-124,13); arrow=(('palm.R',),(86,0),1); lean0,lean1=-6,-20
    def pose(s,t):
        p=s.seat_(t); lo=s.T(p,[0,s.sh[1]-.75*s.k,2.05*s.k]); s.m=mix(s.hi()+V3(0,0,.3),lo,t); s.sho(p)
        for d,g in(('.L',1),('.R',-1)): s.grip(p,d,s.m+V3(g*.62,0,0),nrm(mix((0,1,.1),(-g*.05,.75,-.65),t)),V3(-g,0,0)); p['elbow'+d]=nrm(mix((g*.6,-.5,.5),(g*.4,-1,-.55),t))
        return p
    def gear(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; top=m+Y*1.25; o=[]
        for c in(a,b): o+=[cyl(c-Z*.55,c+Z*.55,.17),('wire',[c-Z*.5,top]),('wire',[c+Z*.5,top])]
        return o+[ball(top,.22)]+s.machine(f,top)
class ReversePulldown(PullBase):
    view=(-118,11); arrow=(('palm.R',),(90,0),1)
    def pose(s,t):
        p=s.seat_(t); lo=s.T(p,[0,s.sh[1]-.45*s.k,1.95*s.k]); s.m=mix(s.hi()+V3(0,0,.3),lo,t); s.sho(p)
        for d,g in(('.L',1),('.R',-1)): s.grip(p,d,s.m+V3(g*1.65*s.k,0,0),nrm(mix((g*.05,1,.1),(-g*.05,.7,-.7),t)),-Z); p['elbow'+d]=nrm(mix((g*.25,-.5,1),(g*.25,-1,-.6),t))
        return p
    def gear(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; x=nrm(a-b)
        return [cyl(a+x*1.0,b-x*1.0,.16),cyl(m,m+Y*.8,.11)]+s.machine(f,m+Y*.8)
class KneelPulldown(C):
    work=('lats',); view=(-112,12); arrow=(('elbow.L',),(-80,0),1)
    def pose(s,t):
        p={'curl':85,'rootR':rot(X,ang(10,3,t)),'neck':-10}; s.kneel(p,('.L',)); p['clav.L']=(ang(24,-6,t),ang(8,-8,t)); p['clav.R']=(0,0); S=s.sho(p)
        s.arm(p,'.L',S['.L'],seg((.12,.82,.56),(.42,-.88,-.22),t),seg((.06,.86,.5),(-.05,.62,.78),t),seg((-.3,-.3,1),(-1,0,0),t),hint=(.6,-.6,-.3))
        s.r.pose({**p,'hand.R':V3(-3,0,3),'elbow.R':V3(-1,0,0)}); c=s.r.info['knee.R']+V3(.1,.62,-.8); s.grip(p,'.R',c,V3(.1,-.45,1),V3(0,-1,-.4)); p['elbow.R']=V3(-1,0,-.5); return p
    def gear(s,f): u=V3(.9,s.H(1.45)+.6,7.0); return s.dh(f,'.L',u)+s.station(u,(0,0,1))
class SeatRowOne(C):
    work=('lats','biceps'); view=(68,13); arrow=(('elbow.L',),(0,80),1)
    def pose(s,t):
        k=s.k; y=s.floor+2.4; s.y=y; R=rot(X,ang(12,-4,t)); p={'rootR':R,'neck':ang(-8,0,t),'spine':ang(4,-3,t),'twist':ang(-8,14,t),'curl':85}; p['root']=V3(0,y+1.55*k,-1.0); p['clav.L']=(0,ang(18,-18,t)); p['clav.R']=(0,0)
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*1.15,y+.2,p['root'][2]+(s.leg+s.shin)*.90); p['footR'+d]=rot(X,-20); p['knee'+d]=V3(g*.15,1,0)
        S=s.sho(p); SL=S['.L']; lo=SL+V3(-.3,-1.6,(s.ua+s.fa)*.91); hi=V3(1.75*k,p['root'][1]+1.7*k,p['root'][2]+1.25*k)
        c=mix(lo,hi,t); s.grip(p,'.L',c,V3(0,0,1),V3(-1,0,0)); p['elbow.L']=V3(.25,-.35,-1)
        s.r.pose({**p,'hand.R':V3(-3,0,3),'elbow.R':V3(-1,0,0)}); kn=s.r.info['knee.R']+V3(0,.6,-.2); s.grip(p,'.R',kn,V3(.05,-.4,1),V3(0,-1,-.3)); p['elbow.R']=V3(-1,0,-.4); return p
    def gear(s,f):
        fl=s.floor; y=s.y; fz=s.p['foot.L'][2]+.95; u=V3(1.2,y-.2,fz+2.6)
        return s.dh(f,'.L',u)+s.station(u,(0,0,1),top=y+3.6)+[box([0,y-.1,-.2],[2.4,.55,6.8]),box([0,(y-.4+fl)/2,-2.6],[.6,y-.4-fl,.6]),box([0,(y-.4+fl)/2,2.4],[.6,y-.4-fl,.6]),box([0,y-.35,fz+.35],[4.0,2.2,.35],rot(X,-20)),box([0,(y-1.4+fl)/2,fz+.6],[.6,y-1.4-fl,.6]),box([0,fl+.2,2.4],[1,.4,11])]
class BandRow(C):
    work=('lats','traps'); view=(74,14); arrow=(('elbow.L',),(10,88),1)
    def pose(s,t):
        k=s.k; y=s.floor+1.5*k; s.y=y; p={'rootR':rot(X,ang(4,-5,t)),'neck':ang(-4,0,t),'spine':ang(3,-3,t),'curl':85}; p['root']=V3(0,y,-2.6); p['clav']=(0,ang(16,-18,t))
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*.75,s.floor+1.15,p['root'][2]+(s.leg+s.shin)*.985); p['footR'+d]=rot(X,-6); p['knee'+d]=V3(g*.05,1,0)
        S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)):
            lo=S[d]+V3(-g*.35,-2.0,(s.ua+s.fa)*.89); hi=V3(g*1.6*k,y+2.0*k,p['root'][2]+1.0*k); s.grip(p,d,mix(lo,hi,t),V3(0,0,1),V3(-g,0,0)); p['elbow'+d]=V3(g*.3,-.35,-1)
        return p
    def gear(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; l=s.p['foot.L']+V3(.1,.1,1.0); r=s.p['foot.R']+V3(-.1,.1,1.0)
        return s.band(a,l,r,b)+s.mat(-4.6,s.p['foot.L'][2]+1.8)
class BandPulldown(C):
    work=('lats','biceps'); view=(-152,9); arrow=(('palm.R',),(78,0),1)
    def pose(s,t):
        p={'curl':85,'neck':ang(-8,0,t),'rootR':rot(X,-3)}; s.kneel(p,('.L','.R'),x=1.15); p['clav']=(ang(26,-4,t),ang(0,-12,t)); S=s.sho(p)
        for d in('.L','.R'):
            s.arm(p,d,S[d],seg((.45,.89,.15),(.8,-.58,-.12),t),seg((.4,.91,.1),(-.02,1,.12),t),(0,0,1),hint=(1,0,0))
        return p
    def gear(s,f):
        h=V3(0,s.p['root'][1]+(s.sh[1]-s.root[1])+s.ua+s.fa+2.2,2.6); a,b=f.r.info['palm.L'],f.r.info['palm.R']; top=h[1]+.6
        return s.band(a,h)+s.band(b,h)+s.post(0,3.7,top,h)+s.mat(-4.2,1.2)
ALL.update({'single-arm-cable-pushdown':SinglePushdown,'reverse-grip-triceps-pushdown':ReversePushdown,'v-bar-pushdown':VPushdown,'rope-hammer-curl':RopeHammer,'single-arm-cable-curl':SingleCurl,'bayesian-cable-curl':Bayesian,'high-cable-curl':HighCurl,'cable-lying-curl':LyingCurl,'cable-lying-close-grip-curl':LyingCloseCurl,
 'cable-kneeling-concentration-extension':KneeExtension,'cable-incline-triceps-extension':OverheadBar,'cable-lying-triceps-extension':LyingExtension,'cable-cross-body-triceps-extension':CrossBody,'cable-triceps-kickback':Kickback,
 'cable-lateral-raise':LateralCable,'cable-y-raise':YRaise,'cable-front-raise':FrontCable,'cable-shoulder-press':ShoulderPressCable,'cable-shrug':ShrugCable,'cable-upright-row':UprightCable,'band-upright-row':UprightBand,'cable-bent-over-rear-delt-raise':BentRearRaise,'cable-rear-delt-fly':ReverseFlyCable,'cable-rear-delt-row':RearRow,'band-reverse-fly':BandReverseFly,'band-pull-apart':PullApart,'banded-overhead-pull-apart':OverheadPullApart,'banded-face-pull':BandFacePull,
 'wide-grip-lat-pulldown':WidePulldown,'close-grip-lat-pulldown':ClosePulldown,'reverse-grip-lat-pulldown':ReversePulldown,'half-kneeling-cable-pulldown':KneelPulldown,'single-arm-cable-row':SeatRowOne,'banded-row':BandRow,'banded-lat-pulldown':BandPulldown})
import g_cable_band2
