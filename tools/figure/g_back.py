from props import *
from g_triceps_biceps import D, wave, mid, smallbar, prone45, pronebench, Lie, Decline
# ---------- rows ----------
class Pendlay(Row):
    lean=82; cam=(-98,9,(0,-1.6,.6),17.6,940,720); arrow=(('palm.R',),(84,0),1)
    def pose(s,t):
        k=s.k; R=rot(X,s.lean); p={'rootR':R,'neck':-34,'spine':-4,'curl':85}; s.stand(p,1.35,.3,12); hipz=-2.2*k; y=s.ank+s.leg*.62+s.shin*.93; p['root']=np.array([0,y+(s.root[1]-s.hip[1]),hipz]); p['clav']=(0,ang(10,-16,t)); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; S=T([0,s.sh[1],s.sh[2]])
        lo=np.array([0,max(s.floor+2.15,S[1]-(s.ua+s.fa)*.98),S[2]+.1]); hi=T([0,s.f.wy+1.7,1.9*k]); s.bar=mix(lo,hi,t)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.3*k,0,0]),-Y,-Z); p['elbow'+d]=np.array([q*.7,.6,-.6])
        return p
    def props(s,f): return barbell(s.bar,X,r=1.8)
class TBar(Ex):
    work=('lats','traps'); cam=(-72,12,(0,-1.6,-.6),19.0,1000,720); arrow=(('palm.R',),(90,0),1)
    def pose(s,t):
        k=s.k; R=rot(X,56); p={'rootR':R,'neck':-30,'spine':-4,'curl':85}; s.stand(p,1.75,.4,12); hipz=-2.2*k; y=s.ank+s.leg*.72+s.shin*.93; p['root']=np.array([0,y+(s.root[1]-s.hip[1]),hipz]); p['clav']=(0,ang(12,-16,t)); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; S=T([0,s.sh[1],s.sh[2]])
        lo=S+np.array([0,-(s.ua+s.fa)*.95,.1]); hi=T([0,s.f.wy+2.1,1.9*k]); s.bar=mix(lo,hi,t)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*.55,0,0]),nrm(-Y),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.5,.5,-1])
        return p
    def props(s,f):
        fl=s.floor; m=mid(f); piv=np.array([0,fl+.4,-9.5]); at=m+Y*.75; u=nrm(at-piv); end=at+u*2.6
        return [cyl(piv,end,.15),cyl(piv-X*.5,piv+X*.5,.45),box([0,fl+.2,-9.5],[1.8,.4,1.4])]+plate(at+u*1.6,u,1.55,.8)+[q for d,sg in(('.L',1),('.R',-1)) for q in(cyl(f.r.info['palm'+d]-Z*.65,f.r.info['palm'+d]+Z*.65,.15),cyl(f.r.info['palm'+d],at,.11))]
class Meadows(Ex):
    work=('lats',); cam=(-52,17,(1.4,-1.6,.4),18.6,1000,720); arrow=(('palm.R',),(84,0),1)
    def pose(s,t):
        k=s.k; R=rot(X,66); p={'rootR':R,'neck':-30,'curl':85}; hipz=-2.2*k; y=s.ank+s.leg*.66+s.shin*.93; p['root']=np.array([0,y+(s.root[1]-s.hip[1]),hipz]); p['clav.L']=(0,4); p['clav.R']=(0,ang(14,-12,t)); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']
        p['foot.L']=np.array([1.3,s.ank,.9]); p['footR.L']=rot(Y,8); p['knee.L']=np.array([.1,0,1]); p['foot.R']=np.array([-1.3,s.ank,-1.7]); p['footR.R']=rot(Y,-12); p['knee.R']=np.array([-.15,0,1])
        SR=T([-s.sh[0],s.sh[1],s.sh[2]]); lo=SR+np.array([0,-(s.ua+s.fa)*.96,.2]); hi=T([-2.6*k,s.f.wy+1.3,.6*k]); c=mix(lo,hi,t); s.grip(p,'.R',c,-Y,-Z); p['elbow.R']=np.array([-.8,.8,-.6])
        p['hand.L']=np.array([1.35*k,p['root'][1]-s.leg*.28,.55]); p['elbow.L']=np.array([1,.2,-.3]); p['grip.L']=(nrm(np.array([-.8,-.3,.5])),-Y); return p
    def props(s,f):
        fl=s.floor; c=f.r.info['palm.R']; base=np.array([11.,fl+.4,c[2]+.2]); u=nrm(c-base); end=c+u*.45
        return [cyl(base,end,.15),cyl(base-Z*.5,base+Z*.5,.45),box([11.,fl+.2,base[2]],[1.4,.4,1.8])]+plate(c-u*1.35,u,1.8,.8)
class IncRow(Ex):
    work=('lats','traps'); cam=(-112,12,(0,-.6,.6),18.4,900,720); arrow=(('palm.R',),(80,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-20}; prone45(s,p); p['clav']=(-2,ang(10,-16,t)); s.h={}
        for d,q in(('.L',1),('.R',-1)):
            S=s.T_([q*s.sh[0],s.sh[1],s.sh[2]]); lo=S+np.array([q*.45,-(s.ua+s.fa)*.95,.15]); hi=s.T_([q*(s.sh[0]+.75*k),s.sh[1]-2.2*k,.9*k]); c=mix(lo,hi,t); s.h[d]=c; s.grip(p,d,c,nrm(-Y),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.35,.6,-1])
        return p
    def props(s,f): return dumbbell(f.r.info['palm.L'],Z)+dumbbell(f.r.info['palm.R'],Z)+pronebench(s)
class ChestT(Ex):
    work=('lats','traps'); cam=(-116,14,(0,-.8,.4),18.6,940,720); arrow=(('palm.R',),(80,0),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-20}; prone45(s,p,40); p['clav']=(-2,ang(10,-16,t))
        for d,q in(('.L',1),('.R',-1)):
            S=s.T_([q*s.sh[0],s.sh[1],s.sh[2]]); lo=S+np.array([q*.1,-(s.ua+s.fa)*.94,.5]); hi=s.T_([q*(s.sh[0]+.55*k),s.sh[1]-2.0*k,1.3*k]); c=mix(lo,hi,t); s.grip(p,d,c,nrm(-Y),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.45,.6,-1])
        return p
    def props(s,f):
        fl=s.floor; m=mid(f); piv=np.array([0,fl+.4,-9.0]); at=m-Y*.7; u=nrm(at-piv); end=at+u*2.4
        o=pronebench(s)+[cyl(piv,end,.15),cyl(piv-X*.5,piv+X*.5,.45),box([0,fl+.2,-9.],[1.8,.4,1.4])]+plate(at+u*1.5,u,1.55,.55)
        for d,q in(('.L',1),('.R',-1)): c=f.r.info['palm'+d]; o+=[cyl(c-Z*.65,c+Z*.65,.15),cyl(c,np.array([0,at[1],c[2]]),.11)]
        return o
class MRow(SeatMachine):
    work=('lats','traps'); cam=(-114,13,(0,-.2,.8),18.8,940,720); arrow=(('palm.R',),(0,-70),1)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.seat(p,6,-1.0); p['clav']=(-2,ang(16,-16,t)); p['neck']=-6
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0],s.sh[1],s.sh[2]]); lo=S+np.array([-q*.1,-1.15,(s.ua+s.fa)*.95]); hi=s.torso([q*(s.sh[0]+.55*k),s.sh[1]-1.7*k,1.0*k]); s.grip(p,d,mix(lo,hi,t),Z,-Y); p['elbow'+d]=np.array([q*.7,-.3,-1])
            p['foot'+d]=np.array([q*1.5,s.ank+.6,p['root'][2]+s.leg+.8]); p['footR'+d]=rot(X,-18)
        return p
    def props(s,f):
        fl=s.floor; o=s.chair(back=False); pad=s.torso([0,s.sh[1]-1.45*s.k,1.55*s.k+.2]); front=s.p0[2]+s.leg+2.2
        o+=[box(pad,[1.7,2.0,.55],s.R),cyl(pad+Z*.3,[0,pad[1]-1.2,front],.2),cyl([0,pad[1]-1.2,front],[0,fl,front],.28),box([0,fl+.2,(front+s.p0[2])/2],[.7,.4,front-s.p0[2]+1]),box([0,s.ank-.45,s.p0[2]+s.leg+1.1],[4.6,.4,1.8],rot(X,-18))]
        for d,q in(('.L',1),('.R',-1)):
            c=f.r.info['palm'+d]; x=c[0]+q*.75; pv=np.array([x,fl+1.2,front]); e=np.array([x,c[1],c[2]]); o+=[cyl(c-X*.7,e,.17),cyl(e,pv,.2),cyl(pv-X*.22,pv+X*.22,.55,26),cyl(pv,[0,pv[1],front],.17)]
        return o
# ---------- lying pullovers ----------
class Pullover(Lie):
    work=('lats','chest'); cam=(62,22,(0,-1.4,-.8),21.0,940,720); arrow=(('palm.L',),(30,-70),1); wide=1.6
    def pose(s,t):
        s.mode='bar'; p=Lying.pose(s,1); k=s.k; a=ang(108,4,t)
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0]*.92,s.sh[1]-.1,.5]); E=S+D(a-13,q*.08)*s.ua*.98; f=D(a+15,q*(s.wide*k-s.sh[0]*.92*k-.08*s.ua)/s.fa); pn=np.array([0,np.sin(np.radians(a)),np.cos(np.radians(a))])
            p['hand'+d]=E+f*s.fa; p['elbow'+d]=E-(S+p['hand'+d])/2; p['grip'+d]=(f,nrm(pn-f*(pn@f)))
        return p
class DeclinePull(Decline):
    work=('lats','chest'); cam=(66,16,(0,-2.6,-1.4),20.0,1000,720); arrow=(('palm.L',),(28,-70),1)
    def pose(s,t):
        k=s.k; p=Decline.pose(s,1); a=ang(108,4,t)
        for d,q in(('.L',1),('.R',-1)):
            S=s.T_([q*s.sh[0]*.92,s.sh[1]-.1,.5]); f=D(a,q*(3.0*k-s.sh[0]*.92*k)/(s.ua+s.fa)); W=S+f*(s.ua+s.fa)*.985; pn=np.array([0,np.sin(np.radians(a)),np.cos(np.radians(a))]); p['hand'+d]=W; p['elbow'+d]=np.array([q*1,0,.3]); p['grip'+d]=(f,nrm(pn-f*(pn@f)))
        return p
    def props(s,f): w=smallbar(mid(f),5.6,1.35); return w+Decline.props(s,f)[len(smallbar(mid(f),5.0,1.3)):]
# ---------- pull-ups ----------
def belt_plate(s,f,H,z=1.7):
    c=H+np.array([0,-s.leg*s.drop,z*s.k]); w=H+np.array([0,.75,0]); return [('wire',[w+np.array([1.0,0,.55]),c+np.array([0,.3,0])]),('wire',[w+np.array([-1.0,0,.55]),c+np.array([0,.3,0])])]+plate(c,Z,1.55,.5)+[cyl(c-Z*.4,c+Z*.4,.3)]
PullUp.drop=.62
class WChin(ChinUp):
    cam=(-138,7,(0,1.7,0),25.0,820,720)
    def props(s,f):
        a=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2
        return ChinUp.props(s,f)+dumbbell(a+np.array([0,-.75,.25]),Y,L=.95,r=1.25,w=.8)
class WPull(PullUp):
    drop=1.3
    cam=(-126,7,(0,1.4,0),25.6,820,720)
    def props(s,f):
        fl=s.floor; b=s.by; return [cyl([-7.6,b,0],[7.6,b,0],.17)]+[q for sg in(1,-1) for q in(box([sg*7.8,(b+.6+fl)/2,0],[.6,b+.6-fl,.6]),box([sg*7.8,fl+.2,0],[.9,.4,5]))]+belt_plate(s,f,s.p['root'],1.3)
class Archer(PullUp):
    cyclic=True; arrow=None; cam=(-162,6,(0,1.9,0),24.5,900,720); w=4.3
    def pose(s,t):
        k=s.k; side=np.sin(2*np.pi*t); u=side*side; A=s.ua+s.fa; x=side*2.5*k; p={'rootR':rot(X,-7*u),'neck':-8,'curl':88}
        dx=(s.w*k-s.sh[0]); sy0=s.by-np.sqrt((A*.975)**2-dx**2); sy=ang(sy0,s.by-2.35*k,u); p['clav']=(ang(24,0,u),ang(0,-8,u)); R=p['rootR']; p['root']=np.array([x,sy,-.5*u])-R@(np.array([0,s.sh[1],0])-s.root); H=p['root']
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,np.array([q*s.w*k,s.by,0]),nrm(Y+X*q*.2),Z); p['elbow'+d]=np.array([q*.5,-1,-.2]); p['foot'+d]=H+np.array([q*.5,-s.leg-1.7,-s.shin*.84]); p['footR'+d]=rot(X,50); p['knee'+d]=np.array([0,0,1])
        return p
class Neutral(PullUp):
    w=1.45; cam=(-128,6,(0,1.9,0),24.5,820,720); work=('lats','biceps')
    def pose(s,t):
        p=PullUp.pose(s,t); k=s.k
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,np.array([q*s.w*k,s.by,0]),Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.45,-1,.7])
        return p
    def props(s,f):
        fl=s.floor; k=s.k; top=s.by+1.3; o=[cyl([-5.6,top,0],[5.6,top,0],.17)]
        for q in(1,-1): x=q*s.w*k; o+=[cyl([x,s.by,-1.0],[x,s.by,1.0],.17),cyl([x,s.by,-1.0],[x,top,0],.13),cyl([x,s.by,1.0],[x,top,0],.13)]
        return o+[box([q*5.8,(top+.6+fl)/2,0],[.6,top+.6-fl,.6]) for q in(1,-1)]+[box([q*5.8,fl+.2,0],[.9,.4,5]) for q in(1,-1)]
class Towel(PullUp):
    w=1.55; by=9.4; cam=(-140,6,(0,1.3,0),24.5,820,720); work=('lats','forearms')
    def pose(s,t):
        p=PullUp.pose(s,t); k=s.k
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,np.array([q*s.w*k,s.by,0]),nrm(np.array([-q*.15,.25,1])),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.55,-1,.55])
        return p
    def props(s,f):
        fl=s.floor; k=s.k; top=s.by+2.6; o=[cyl([-5.6,top,0],[5.6,top,0],.17)]
        for q in(1,-1):
            x=q*s.w*k; o+=[tube([[x,top-.5,-.45],[x,top+.3,0],[x,top-.5,.45],[x,s.by+.8,.08]],.2),tube([[x,top-.5,-.45],[x,s.by+.8,-.08]],.2),cyl([x,s.by+.9,0],[x,s.by-2.8,0],.33)]
        return o+[box([q*5.8,(top+.6+fl)/2,0],[.6,top+.6-fl,.6]) for q in(1,-1)]+[box([q*5.8,fl+.2,0],[.9,.4,5]) for q in(1,-1)]
class Negative(PullUp):
    cam=(-118,7,(0,1.9,.6),24.5,860,720); arrow=(('shoulder.R',),(84,0),1)
    def pose(s,t): return PullUp.pose(s,1-t)
    def props(s,f): return PullUp.props(s,f)+crate(s.floor,3.4,h=6.0,w=4.2,d=2.8)
class Commando(Ex):
    work=('lats','biceps'); cyclic=True; arrow=None; cam=(-132,6,(0,2.3,0),24.0,820,720); by=10.6
    def pose(s,t):
        k=s.k; side=np.sin(2*np.pi*t); u=side*side; A=s.ua+s.fa; x=side*1.55; p={'rootR':rot(Z,0),'neck':-6,'curl':88,'side':0}
        sy=ang(s.by-np.sqrt((A*.97)**2-s.sh[0]**2),s.by-1.95*k,u); p['clav']=(ang(22,0,u),0); p['root']=np.array([x,sy,0])-(np.array([0,s.sh[1],0])-s.root); H=p['root']
        for d,q,z in(('.L',1,.55),('.R',-1,-.55)):
            s.grip(p,d,np.array([q*.06,s.by,z]),nrm(np.array([-q*.25,1,0])),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.5,-1,z*.8]); p['foot'+d]=H+np.array([q*.5,-s.leg-1.7,-s.shin*.84]); p['footR'+d]=rot(X,50); p['knee'+d]=np.array([0,0,1])
        return p
    def props(s,f): fl=s.floor; b=s.by; return [cyl([0,b,-4.2],[0,b,4.2],.17)]+[q for z in(-4.4,4.4) for q in(box([0,(b+.6+fl)/2,z],[.6,b+.6-fl,.6]),box([0,fl+.2,z],[5,.4,.9]))]
class HighPull(PullUp):
    by=7.6; w=2.9; cam=(-118,6,(0,1.6,-.4),25.0,820,720); arrow=(('shoulder.R',),(86,0),1)
    def pose(s,t):
        k=s.k; R=rot(X,ang(0,-18,t)); p={'rootR':R,'neck':ang(-6,-8,t),'curl':88}; A=s.ua+s.fa; dy=np.sqrt((A*.97)**2-((s.w-s.sh[0]/k)*k)**2); sy=ang(s.by-dy,s.by+2.35*k,t); p['clav']=(ang(24,-8,t),ang(0,-12,t)); p['root']=np.array([0,sy,ang(0,-1.45*k,t)])-R@(np.array([0,s.sh[1],0])-s.root); H=p['root']
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,np.array([q*s.w*k,s.by,0]),nrm(mix(Y+X*q*.12,Z-Y*.3,t)),nrm(mix(Z,-Y-Z*.3,t))); p['elbow'+d]=np.array([q*.8,-1,ang(-.15,-1.2,t)]); p['foot'+d]=H+np.array([q*.5,-s.leg-1.5,-s.shin*.84]); p['footR'+d]=rot(X,50); p['knee'+d]=np.array([0,0,1])
        return p
class AssistPull(PullUp):
    w=3.0; cam=(-118,8,(0,1.6,-.6),25.6,860,720)
    def pose(s,t):
        p=PullUp.pose(s,t); H=p['root']; hy=s.root[1]-s.hip[1]
        for d,q in(('.L',1),('.R',-1)): K=H+np.array([q*.8,-hy-s.leg*.99,.35]); p['foot'+d]=K+np.array([0,.25,-s.shin*.99]); p['footR'+d]=rot(X,80); p['knee'+d]=np.array([0,-.3,1])
        return p
    def props(s,f):
        fl=s.floor; kn=(f.r.info['knee.L']+f.r.info['knee.R'])/2; y=kn[1]-.85; zc=kn[2]-.5; col=-4.6; b=s.by
        o=[cyl([-4.6,b,0],[4.6,b,0],.17),box([0,y,zc],[3.2,.55,2.2]),cyl([0,y-.3,zc],[0,y-.8,col+.3],.18),box([0,y-.8,col+.3],[.9,.9,.6]),box([0,(b+1.6+fl)/2,col],[.55,b+1.6-fl,.55]),box([0,fl+.2,col+1.4],[5.0,.4,4.0])]
        return o+[q for sg in(1,-1) for q in(cyl([sg*4.6,b,0],[sg*4.6,b+1.3,col],.17),cyl([0,b+1.3,col],[sg*4.6,b+1.3,col],.17))]
class AssistChin(PullUp):
    w=2.5; cam=(-122,8,(0,1.6,-.4),25.6,860,720)
    def pose(s,t):
        p=PullUp.pose(s,t); H=p['root']; hy=s.root[1]-s.hip[1]
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=H+np.array([q*.85,-hy-(s.leg+s.shin)*.955,.1]); p['footR'+d]=rot(Y,q*6); p['knee'+d]=np.array([q*.05,0,1])
        return p
    def props(s,f):
        fl=s.floor; a=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2; y=a[1]-.95; col=-4.6; b=s.by
        o=[cyl([-4.6,b,0],[4.6,b,0],.17),box([0,y,a[2]+.4],[3.6,.45,2.6]),cyl([0,y-.25,a[2]-.6],[0,y-.6,col+.3],.18),box([0,y-.6,col+.3],[.9,.9,.6]),box([0,(b+1.6+fl)/2,col],[.55,b+1.6-fl,.55]),box([0,fl+.15,col+1.4],[5.0,.3,4.0])]
        return o+[q for sg in(1,-1) for q in(cyl([sg*4.6,b,0],[sg*4.6,b+1.3,col],.17),cyl([0,b+1.3,col],[sg*4.6,b+1.3,col],.17))]
# ---------- bodyweight rows ----------
class Inverted(Ex):
    work=('lats','traps'); cam=(66,9,(0,-4.6,-.6),15.6,1040,720); arrow=(('shoulder.L',),(0,-100),1); extra=False
    def pose(s,t):
        k=s.k; T=s.sh[1]-s.ank; a0=np.array([0,s.floor+.75,6.4]); A=(s.ua+s.fa)*.975; by=s.floor+7.2*(1 if k==1 else .9); w=2.45*k
        S0y=by-np.sqrt(A*A-(w-s.sh[0])**2); th0=np.arcsin((S0y-a0[1])/T); th1=np.arcsin((by-1.8*k-a0[1])/T); th=ang(th0,th1,t); R=rot(X,-90+np.degrees(th)); p={'rootR':R,'neck':10,'curl':85,'clav':(0,ang(10,-14,t))}; p['root']=a0+R@np.array([0,s.root[1]-s.ank,0]); bz=a0[2]-np.cos(th0)*T+.75
        s.by=by; s.bz=bz; s.w_=w
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=a0+np.array([q*.75,0,0]); p['footR'+d]=rot(X,-62); p['knee'+d]=np.array([q*.1,1,.1]); s.grip(p,d,np.array([q*w,by,bz]),nrm(Y-Z*.3),nrm(Z+Y*.3)); p['elbow'+d]=np.array([q*1,-.5,.25])
        return p
    def props(s,f):
        fl=s.floor; b=s.by; z=s.bz; x=s.w_+1.6; return [cyl([-x,b,z],[x,b,z],.17)]+[q for sg in(1,-1) for q in(box([sg*(x+.2),(b+.6+fl)/2,z],[.5,b+.6-fl,.5]),box([sg*(x+.2),fl+.2,z],[.8,.4,3.4]))]
class WInverted(Inverted):
    def props(s,f):
        R=s.p['rootR']; T=lambda v:R@(np.asarray(v,float)-s.root)+s.p['root']; c=T([0,s.sh[1]-2.5*s.k,1.55*s.k+.25]); n=R@Z
        return Inverted.props(s,f)+plate(c,n,1.5,.55)+[cyl(c,c+n*.6,.3)]
class Lean(Ex):
    """feet by the support, body leaning back, pulling the chest forward"""
    work=('lats','traps'); b0,b1=30,9; cam=(72,9,(0,-.3,.2),20.6,900,720); arrow=(('shoulder.L',),(-20,-64),1); z0=1.6
    def pose(s,t):
        k=s.k; a0=np.array([0,s.ank,s.z0]); b=ang(s.b0,s.b1,t); R=rot(X,-b); p={'rootR':R,'neck':b*.4,'curl':85,'clav':(-3,ang(12,-14,t))}; p['root']=a0+R@np.array([0,s.root[1]-s.ank,0])
        A=(s.ua+s.fa)*.975; T=lambda v,bb:rot(X,-bb)@(np.asarray(v,float)-s.root)+a0+rot(X,-bb)@np.array([0,s.root[1]-s.ank,0]); S0=T([0,s.sh[1],s.sh[2]],s.b0); w=s.hx*k; hy=S0[1]-1.0*k; hz=S0[2]+np.sqrt(A*A-(S0[1]-hy)**2-(w-s.sh[0])**2); s.H=np.array([0,hy,hz])
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=a0+np.array([q*.8,0,0]); p['footR'+d]=rot(Y,q*6); p['knee'+d]=np.array([q*.05,0,1]); s.grip(p,d,s.H+np.array([q*w,0,0]),nrm(Z-X*q*.1),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.3,-.6,-1])
        return p
class TowelRow(Lean):
    hx=.55
    def props(s,f):
        fl=s.floor; H=s.H; pz=H[2]+2.0; h=H[1]+2.6-fl; o=[cyl([0,fl,pz],[0,fl+h,pz],.45),box([0,fl+.2,pz],[3.0,.4,2.6])]
        for q,d in((1,'.L'),(-1,'.R')): c=f.r.info['palm'+d]; o+=[tube([c-Z*.7,c+Z*.1,[q*.5,H[1],pz-.5],[q*.55,H[1],pz+.1]],.2)]
        return o+[tube([[.55,H[1],pz+.1],[0,H[1],pz+.65],[-.55,H[1],pz+.1]],.2)]
class Doorway(Lean):
    hx=2.1; b0,b1=19,4; z0=2.6; cam=(118,12,(0,.0,1.0),22.2,900,720)
    def props(s,f):
        fl=s.floor; H=s.H; x=s.hx*s.k+.28; top=s.sh[1]+3.7; o=[box([q*x,(top+fl)/2,H[2]+.15],[.4,top-fl,.55]) for q in(1,-1)]
        return o+[box([0,top+.2,H[2]+.15],[2*x+.4,.45,.55])]
# ---------- floor ----------
class ScapPush(PushUp):
    work=('traps','lats'); cam=(68,13,(0,-5.0,1.0),13.6,1080,720); arrow=(('shoulder.R',),(0,-96),1)
    def pose(s,t):
        p=PushUp.pose(s,1); k=s.k; a0=np.array([0,s.floor+1.28,-5.6]); T=s.sh[1]-s.ank; A=(s.ua+s.fa)*.985
        th=np.arcsin((s.floor+A+ang(.15,.95,t)-a0[1])/T); R=rot(X,90-np.degrees(th)); p['rootR']=R; p['root']=a0+R@np.array([0,s.root[1]-s.ank,0]); p['clav']=(0,ang(-20,18,t)); p['spine']=ang(-2,5,t); return p
class ProneEx(Ex):
    """face down on the floor, head to +z"""
    cam=(46,34,(0,-6.6,.6),15.0,1000,720); work=('traps','rear')
    def lie(s,t,lift,leg=0.,arms=None):
        k=s.k; y=s.floor+1.05*k+.05; p={'rootR':rot(X,90),'spine':-lift,'neck':-6-lift*.3,'curl':12}; p['root']=np.array([0,y,-1.2]); hy=s.root[1]-s.hip[1]
        for d,q in(('.L',1),('.R',-1)):
            a=np.radians(leg); H=np.array([q*.9*k,y,-1.2-hy]); L=(s.leg+s.shin)*.995; p['foot'+d]=H+np.array([q*.15,np.sin(a)*L-.35*(leg<3),-np.cos(a)*L]); p['footR'+d]=rot(X,128+leg); p['knee'+d]=np.array([0,-1,0]); p['hand'+d]=np.array([q*5,y,0]); p['elbow'+d]=np.array([q,1,0]); p['grip'+d]=(Z,-Y)
        s.f.r.pose(p); S={d:s.r.info['shoulder'+d].copy() for d in('.L','.R')}; return p,S
    def props(s,f): return []
class YRaise(ProneEx):
    arrow=(('palm.L',),(30,-70),1); ax=36; cam=(62,42,(0,-6.4,.8),17.0,1040,720)
    def pose(s,t):
        p,S=s.lie(t,ang(0,13,t)); A=(s.ua+s.fa)*.99
        for d,q in(('.L',1),('.R',-1)):
            a=np.radians(s.ax); h=np.array([q*np.sin(a),0,np.cos(a)]); y=ang(s.floor+.35,S[d][1]+1.15,t); dy=np.clip((y-S[d][1])/A,-.9,.9); f=h*np.sqrt(1-dy*dy)+Y*dy; p['hand'+d]=S[d]+f*A; p['elbow'+d]=np.array([q*.3,1,-.2]); pn=np.array([-q*np.cos(a),0,q*q*np.sin(a)*1.]); p['grip'+d]=(f,nrm(pn-f*(pn@f)))
        p['curl']=60; return p
class TRaise(YRaise): ax=90; arrow=(('palm.L',),(0,-74),1); cam=(56,42,(0,-6.4,.6),16.4,1040,720)
class Superman(ProneEx):
    work=('erectors','glutes'); cam=(72,14,(0,-6.2,.2),15.4,1280,720); arrow=(('palm.L','ankle.L'),(0,-66),1)
    def amount(s,t): return t
    def pose(s,t):
        u=s.amount(t); p,S=s.lie(t,19*u,leg=17*u); A=(s.ua+s.fa)*.99
        for d,q in(('.L',1),('.R',-1)):
            y=ang(s.floor+.35,S[d][1]+1.3,u); dy=np.clip((y-S[d][1])/A,-.9,.9); f=nrm(np.array([q*.1,0,1]))*np.sqrt(1-dy*dy)+Y*dy; p['hand'+d]=S[d]+f*A; p['elbow'+d]=np.array([q*1,0,0]); p['grip'+d]=(f,nrm(-Y-f*(-f[1])))
        return p
class SuperHold(Superman):
    arrow=None
    def amount(s,t): return key(t,(0,0),(.4,.96),(.7,1.0),(1,.97))
class Angel(ProneEx):
    cam=(36,46,(0,-6.6,.2),17.6,940,720); arrow=(('palm.L',),(14,-22),1); work=('traps','rear','lats')
    def pose(s,t):
        p,S=s.lie(t,11); A=(s.ua+s.fa)*.985; a=np.radians(ang(170,14,t))
        for d,q in(('.L',1),('.R',-1)):
            f=nrm(np.array([q*np.sin(a),.11+.06*np.sin(a),np.cos(a)])); p['hand'+d]=S[d]+f*A; p['elbow'+d]=np.array([q*np.cos(a),.3,-np.sin(a)]); p['grip'+d]=(f,nrm(-Y-f*(-f[1])))
        return p
class BackExt(Ex):
    work=('erectors','glutes','hams'); cam=(80,8,(0,-1.6,.2),17.6,940,720); arrow=(('head',),(40,-30),1)
    def pose(s,t):
        k=s.k; a=ang(122,45,t); R=rot(X,a); p={'rootR':R,'neck':-12,'spine':ang(6,-2,t),'curl':60}; H=np.array([0,-1.6,-.6]); u=nrm(np.array([0,1,1])); hy=s.root[1]-s.hip[1]; p['root']=H+rot(X,45)@np.array([0,hy,0]); s.H=H; L=(s.leg+s.shin)*.992
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=H+np.array([q*.95,0,0])-u*L; p['footR'+d]=rot(X,40); p['knee'+d]=np.array([q*.05,-1,1])
        T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']
        for d,q in(('.L',1),('.R',-1)): c=T([-q*.75*k,s.sh[1]-1.25*k-(.3 if q>0 else 0),1.75*k]); fd=nrm(R@np.array([-q*1,.55,0])); s.grip(p,d,c,fd,R@(-Z)); p['elbow'+d]=R@np.array([q*.8,-1,.35])
        s.f.r.pose(p); Rh,th=s.r.T['head']; s.head=Rh@s.j['head']+th
        return p
    def props(s,f):
        fl=s.floor; H=s.H; u=nrm(np.array([0,1,1])); n=nrm(np.array([0,-1,1])); R=rot(X,45); an=(f.r.info['ankle.L']+f.r.info['ankle.R'])/2
        pad=H-u*1.15+n*1.3; roll=an+n*-.8+u*.1; plate_=an-u*.85+n*.35; rail=H-u*4.+n*1.9
        return [box(pad,[3.8,1.6,.55],R),cyl(roll-X*1.8,roll+X*1.8,.42,26),box(plate_,[3.6,.4,1.8],R),cyl(pad+n*.3,rail,.22),cyl(an-u*.85+n*.6,rail,.22),cyl(rail,[0,fl,rail[2]+1.2],.25),cyl(an-u*.85+n*.6,[0,fl,an[2]-.4],.25),box([0,fl+.2,(an[2]+rail[2])/2+.4],[.7,.4,rail[2]-an[2]+3.2]),box([0,fl+.2,an[2]-.6],[4.0,.4,.7]),box([0,fl+.2,rail[2]+1.4],[4.0,.4,.7])]
class SkiErg(Ex):
    work=('lats','triceps','abs'); cam=(74,8,(0,2.2,2.0),26.0,860,720); arrow=(('palm.L',),(-80,0),1)
    def pose(s,t):
        k=s.k; lean=key(t,(0,2),(1,48)); R=rot(X,lean); p={'rootR':R,'neck':ang(-12,-18,t),'curl':85}; s.stand(p,1.15,0,8); hz=-1.9*k*t; L=(s.leg+s.shin)*ang(.992,.9,t); p['root']=np.array([0,s.ank+np.sqrt(L*L-hz*hz)+(s.root[1]-s.hip[1]),hz]); p['clav']=(ang(20,-6,t),0); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']
        a=np.radians(key(t,(0,62),(1,-112))); A=s.ua+s.fa
        for d,q in(('.L',1),('.R',-1)):
            S=T([q*s.sh[0],s.sh[1],s.sh[2]]); dr=nrm(np.array([q*.08,np.sin(a),np.cos(a)])); r=A*key(t,(0,.95),(.4,.78),(1,.96)); W=S+dr*r; s.grip(p,d,W,dr,nrm(np.array([-q,0,0]))); p['elbow'+d]=np.array([q*.45,.3*np.cos(a),-.6 if t<.6 else -1])
        return p
    def props(s,f):
        fl=s.floor; z=7.6; top=14.2; o=[box([0,(top+fl)/2,z+.3],[1.3,top-fl,.6]),cyl([-.45,7.2,z-.2],[.45,7.2,z-.2],2.0,36),cyl([-.55,7.2,z-.2],[.55,7.2,z-.2],.45,20),box([0,top,z],[3.6,.7,1.2]),box([0,fl+.2,z-1.6],[5.0,.4,5.2])]
        for d,q in(('.L',1),('.R',-1)): c=f.r.info['palm'+d]; fd,pn=s.p['grip'+d]; ax=nrm(np.cross(fd,pn)); o+=[cyl(c-ax*.6,c+ax*.6,.17),('wire',[c,[q*1.3,top,z-.5]]),cyl([q*1.15,top,z-.5],[q*1.45,top,z-.5],.45,20)]
        return o
ALL.update({'pendlay-row':Pendlay,'barbell-bent-arm-pullover':Pullover,'dumbbell-incline-row':IncRow,'chest-supported-row':ChestT,'archer-pull-up':Archer,'weighted-chin-up':WChin,'prone-y-raise':YRaise,'assisted-pull-up':AssistPull,'back-extension':BackExt,'barbell-decline-wide-grip-pullover':DeclinePull,'assisted-chin-up':AssistChin,'inverted-row':Inverted,'machine-row':MRow,'weighted-pull-up':WPull,'t-bar-row':TBar,'meadows-row':Meadows,'neutral-grip-pull-up':Neutral,'negative-pull-up':Negative,'commando-pull-up':Commando,'towel-pull-up':Towel,'towel-row':TowelRow,'scapular-push-up':ScapPush,'prone-t-raise':TRaise,'superman':Superman,'superman-hold':SuperHold,'reverse-snow-angel':Angel,'skierg':SkiErg,'doorway-row':Doorway,'weighted-inverted-row':WInverted,'high-pull-up':HighPull})
