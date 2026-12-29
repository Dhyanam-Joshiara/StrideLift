from props import *
def chair_(s,fl,sy,h=6.6,z=-1.0):
    return [box([0,sy-1.05,z+.4],[2.4,.55,3.0]),box([0,sy+h/2-.7,z-1.95],[2.2,h,.5],rot(X,-6)),box([0,(sy-1.3+fl)/2,z+.1],[.7,sy-1.3-fl,.7]),box([0,fl+.2,z+.1],[3.4,.4,4.2])]
def smith_(bar,fl,h): b=np.asarray(bar,float); return smith(b,fl,h=h)+[box([0,fl+h,b[2]],[11.1,.35,.35])]
# ---------------- presses ----------------
class StandingDb(Press): kind='db'; cam=(28,8,(0,2.6,.3),24.6,900,720); arrow=(('palm.L','palm.R'),(0,-64),1)
class OneArmPress(Press):
    kind='db'; cam=(24,8,(0,2.4,.3),24.6,880,720); arrow=(('palm.L',),(60,-20),1)
    def pose(s,t):
        p=Press.pose(s,t); p['clav.R']=(-3,0); c=np.array([-2.45*s.k,s.sh[1]-(s.ua+s.fa)*.95-.7,.2]); s.h['.R']=c; s.grip(p,'.R',c,-Y,X); p['elbow.R']=np.array([-.2,0,-1]); p['side']=0; return p
    def props(s,f): return dumbbell(s.h['.L'],X)+dumbbell(s.h['.R'],Z)
class Arnold(Press):
    kind='db'; seated=True; cam=(34,8,(0,1.1,0),22.0,860,720); arrow=(('palm.L',),(56,-20),1)
    def pose(s,t):
        k=s.k; p=Press.pose(s,t); S=s.T_([0,s.sh[1],s.sh[2]]); A=s.ua+s.fa; s.h={}; s.ax={}
        for d,q in(('.L',1),('.R',-1)):
            lo=S+np.array([q*(s.sh[0]-.3*k),.15,2.1*k]); m=S+np.array([q*(s.sh[0]+1.9*k),1.9,1.0]); hi=S+np.array([q*1.35,A*.95+1.0,.25]); c=lo*(1-t)**2+m*2*t*(1-t)+hi*t*t; a=np.radians(key(t,(0,0),(.45,125),(1,180))); pn=np.array([-q*np.sin(a),0,-np.cos(a)]); s.grip(p,d,c,Y,pn); s.h[d]=c; s.ax[d]=nrm(np.cross(Y,pn)); p['elbow'+d]=nrm(key(t,(0,[q*.05,-1,.55]),(.45,[q*.9,-.8,.25]),(1,[q*1,-1,.15])))
        s.bar=(s.h['.L']+s.h['.R'])/2; return p
    def props(s,f): return dumbbell(s.h['.L'],s.ax['.L'])+dumbbell(s.h['.R'],s.ax['.R'])+Press.props(s,f)[len(dumbbell([0,0,0],X))*2:]
class SeatedBar(Press): seated=True; cam=(36,9,(0,1.4,0),23.0,880,720)
class SmithPress(Press):
    seated=True; cam=(52,9,(0,1.2,0),24.4,880,720)
    def pose(s,t):
        k=s.k; p=Press.pose(s,t); S=s.T_([0,s.sh[1],s.sh[2]]); A=s.ua+s.fa; lo=S+np.array([0,.3,1.55*k]); hi=S+np.array([0,np.sqrt((A*.97)**2-(1.55*k)**2-(.7*k)**2)+.3,0]); hi[2]=lo[2]=1.3*k; s.bar=mix(lo,hi,t)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.55*k,0,0]),Y,Z)
        return p
    def props(s,f): return smith_(s.bar,s.floor,20.5)+chair_(s,s.floor,s.sy)
class MachinePress(Press):
    seated=True; kind='m'; cam=(42,9,(0,1.0,0),22.4,880,720); arrow=(('palm.L',),(62,-20),1)
    def pose(s,t):
        k=s.k; p=Press.pose(s,0); p['neck']=ang(-4,0,t); p['clav']=(ang(2,20,t),0); S=s.T_([0,s.sh[1],s.sh[2]]); A=s.ua+s.fa
        for d,q in(('.L',1),('.R',-1)):
            c=mix(S+np.array([q*(s.sh[0]+1.45*k),.9,.45]),S+np.array([q*1.6,A*.95+.95,.35]),t); s.grip(p,d,c,Y,Z); p['elbow'+d]=np.array([q*1,-1,.15])
        s.bar=S; return p
    def props(s,f):
        o=chair_(s,s.floor,s.sy,h=7.4); zb=-4.4; py=s.sy+3.3; fl=s.floor
        for d,q in(('.L',1),('.R',-1)):
            c=f.r.info['palm'+d]; e=c+np.array([q*1.0,0,0]); pv=np.array([q*3.7,py,zb]); o+=[cyl(c-X*.7,e,.17),cyl(e,pv,.19),cyl(pv-X*.3,pv+X*.3,.5,20),box([q*3.7,(py+fl)/2,zb],[.5,py-fl,.6]),box([q*3.7,fl+.2,zb],[.9,.4,3.6])]
        return o+[cyl([-3.7,py,zb],[3.7,py,zb],.2)]
# ---------------- shrugs and upright rows ----------------
class BarShrug(Ex):
    work=('traps',); cam=(-146,9,(0,.9,0),21.0,800,720); arrow=(('shoulder.R',),(105,-30),1); smithy=False
    def pose(s,t):
        k=s.k; p={'curl':85}; s.stand(p,1.2,0,12); p['clav']=(ang(-10,32,t),0); y=s.sh[1]-(s.ua+s.fa)*.945-.75+ang(-.1,1.0,t); s.bar=np.array([0,y,1.35*k])
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.4*k,0,0]),-Y,-Z); p['elbow'+d]=np.array([q*.2,0,-1])
        return p
    def props(s,f): return smith_(s.bar,s.floor,19.0) if s.smithy else barbell(s.bar,X,r=1.9)
class SmithShrug(BarShrug): smithy=True; cam=(-122,10,(0,1.2,0),22.6,860,720)
class Upright(Ex):
    work=('delts','traps'); cam=(30,8,(0,.9,.5),20.8,860,720); arrow=(('bar',),(250,0),1); w=1.3; kind='bar'
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':0}; s.stand(p,1.2,0,12); A=s.ua+s.fa; p['clav']=(ang(-3,14,t),ang(0,-4,t)); Sy=s.sh[1]; s.h={}
        y=ang(Sy-A*.94,Sy-.85*k,t); z=ang(1.5,1.95,t)*k; s.bar=np.array([0,y,z])
        for d,q in(('.L',1),('.R',-1)):
            x=ang(s.w if s.kind=='bar' else 1.9,s.w if s.kind=='bar' else 1.35,t)*k; c=np.array([q*x,y,z]); s.h[d]=c; fd=nrm(mix([0,-1,0],[-q*.75,-.66,0],t)); s.grip(p,d,c,fd,-Z); p['elbow'+d]=nrm(mix([q*.6,0,-1],[q*1,.55,-.25],min(1,t*2)))
        return p
    def props(s,f): return barbell(s.bar,X,r=1.6)
class SmithUpright(Upright):
    cam=(42,8,(0,1.0,.5),22.6,880,720); arrow=(('bar',),(250,0),1)
    def pose(s,t):
        p=Upright.pose(s,t); k=s.k; s.bar[2]=1.8*k
        for d,q in(('.L',1),('.R',-1)): fd,pn=p['grip'+d]; s.grip(p,d,s.bar+np.array([q*s.w*k,0,0]),fd,pn)
        return p
    def props(s,f): return smith_(s.bar,s.floor,19.0)
class DbUpright(Upright):
    kind='db'; arrow=(('palm.L',),(80,0),1)
    def props(s,f): return dumbbell(s.h['.L'],X,L=.5,r=.6,w=.4)+dumbbell(s.h['.R'],X,L=.5,r=.6,w=.4)
# ---------------- front raises ----------------
class FrontBar(Ex):
    work=('delts',); cam=(52,9,(0,.95,.9),21.2,900,720); arrow=(('bar',),(20,-72),1); gx=2.0; top=92
    def pose(s,t):
        k=s.k; p={'curl':85,'rootR':rot(X,-2),'neck':0}; s.stand(p,1.2,0,12); p['clav']=(ang(-4,8,t),0); a=np.radians(ang(14,s.top,t)); A=(s.ua+s.fa)*.975; W=[]
        for d,q in(('.L',1),('.R',-1)):
            S=np.array([q*s.sh[0],s.sh[1],s.sh[2]]); dx=s.gx*k-s.sh[0]*1; r=np.sqrt(A*A-dx*dx); dr=np.array([0,-np.cos(a),np.sin(a)]); c=S+dr*(r+.6)+np.array([q*dx,0,0]); s.grip(p,d,c,dr,np.array([0,-np.sin(a),-np.cos(a)])); p['elbow'+d]=np.array([q*.6,0,-1]); W.append(c)
        s.bar=(W[0]+W[1])/2; return p
    def props(s,f): return barbell(s.bar,X,L=8.2,r=1.6)
class PlateRaise(FrontBar):
    gx=1.55; top=104; cam=(46,9,(0,1.1,.9),21.2,900,720); arrow=(('palm.L',),(30,-72),1)
    def pose(s,t):
        p=FrontBar.pose(s,t); k=s.k
        for d,q in(('.L',1),('.R',-1)): fd,pn=p['grip'+d]; s.grip(p,d,s.bar+np.array([q*1.42*k,0,0]),fd,np.array([-q,0,0])); p['elbow'+d]=np.array([q*1,0,-.5])
        p['curl']=60; return p
    def props(s,f): return [cyl(s.bar-Z*.22,s.bar+Z*.22,1.45*s.k,44),cyl(s.bar-Z*.3,s.bar+Z*.3,.35,20)]
# ---------------- rear delts ----------------
class RearRow(Row):
    work=('rear','traps'); lean=64; cam=(-134,28,(0,-1.2,.8),18.6,900,720); arrow=(('palm.R',),(95,0),1); w=3.1; smithy=False
    def pose(s,t):
        k=s.k; R=rot(X,s.lean); p={'rootR':R,'neck':-24,'spine':-5,'curl':85}; s.stand(p,1.2,.35,10); hipz=-2.0*k; y=s.ank+np.sqrt(max(1,(s.leg+s.shin)**2*.93-hipz**2)); p['root']=np.array([0,y+(s.root[1]-s.hip[1]),hipz]); p['clav']=(0,ang(10,-18,t)); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; S=T([0,s.sh[1],s.sh[2]]); A=s.ua+s.fa; dx=s.w*k-s.sh[0]
        lo=S+np.array([0,-np.sqrt((A*.97)**2-dx**2)-.3,.15]); hi=T([0,s.sh[1]-.9*k,2.35*k])
        if s.smithy: z=lo[2]*.5+hi[2]*.5; lo[2]=hi[2]=z
        s.bar=mix(lo,hi,t)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*s.w*k,0,0]),-Y,-Z); p['elbow'+d]=np.array([q*1,.45,-.15])
        return p
    def props(s,f): return smith_(s.bar,s.floor,15.0) if s.smithy else barbell(s.bar,X,r=1.8)
class SmithRearRow(RearRow): smithy=True; cam=(-122,20,(0,-1.0,.8),19.4,920,720)
class LyingRear(Ex):
    work=('rear',); cam=(48,22,(0,-4.2,-1.4),17.6,1040,720); arrow=(('palm.L','palm.R'),(0,-64),1)
    def pose(s,t):
        k=s.k; fl=s.floor; R=rot(X,90); p={'rootR':R,'neck':-20,'curl':85}; y=fl+6.4*k; p['root']=np.array([0,y,-1.0]); s.y=y; T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; p['clav']=(0,ang(10,-14,t)); L=(s.leg+s.shin)*.99; dy=y-(fl+1.28); bz=p['root'][2]-np.sqrt(max(1,L*L-dy*dy)); s.h={}
        a=np.radians(ang(5,88,t))
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=np.array([q*1.1,fl+1.28,bz]); p['footR'+d]=rot(X,62); p['toe'+d]=-55; p['knee'+d]=np.array([q*.05,-1,.2])
            S=T([q*s.sh[0],s.sh[1],s.sh[2]]); dr=np.array([q*np.sin(a),-np.cos(a),.06]); c=S+nrm(dr)*(s.ua+s.fa)*.96; fwd=np.array([0,0,1.]); pn=nrm(np.array([-q*np.cos(a),-np.sin(a),0])); s.grip(p,d,c,nrm(dr),pn); s.h[d]=c; p['elbow'+d]=nrm(np.array([q*np.cos(a)*.8,np.sin(a)*.8,-.5]))
        return p
    def props(s,f):
        fl=s.floor; top=s.y-1.55*s.k; z0=-1.2; z1=2.9*s.k
        return dumbbell(s.h['.L'],Z,L=.6,r=.6,w=.45)+dumbbell(s.h['.R'],Z,L=.6,r=.6,w=.45)+[box([0,top-.25,(z0+z1)/2],[1.7,.5,z1-z0])]+[q for z in(z0+.5,z1-.5) for q in(box([0,(top-.5+fl)/2,z],[.5,top-.5-fl,.5]),box([0,fl+.2,z],[3.0,.4,.6]))]
class ReverseDeck(SeatMachine):
    work=('rear','traps'); cam=(-146,22,(0,.0,1.0),19.6,900,720); arrow=(('palm.R',),(0,-72),1)
    def pose(s,t):
        p={'curl':85,'neck':-4}; s.seat(p,3,-1.0); p['clav']=(0,ang(14,-16,t)); A=(s.ua+s.fa)*.955
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0],s.sh[1]-.3,s.sh[2]]); a=np.radians(ang(92,-4,t)); dr=np.array([q*np.cos(a),-.02,np.sin(a)]); p['hand'+d]=S+dr*A; inw=np.array([-q*np.sin(a),0,np.cos(a)]); p['grip'+d]=(nrm(dr+inw*.1),inw); p['elbow'+d]=nrm(-inw+np.array([0,-.5,0]))
        return p
    def props(s,f):
        o=s.chair(back=False); fl=s.floor; pad=s.torso([0,s.sh[1]-1.9*s.k,2.35*s.k]); top=s.torso([0,s.sh[1],0])[1]+2.6; pz=pad[2]+1.3
        o+=[box(pad,[1.8,3.4,.6]),cyl(pad+Z*.3,[0,pad[1],pz],.22),box([0,(top+fl)/2,pz],[.8,top-fl,.8]),box([0,fl+.2,pz-.8],[3.4,.4,3.4]),box([0,top,pz-.2],[2.8,.5,1.2])]
        for d,q in(('.L',1),('.R',-1)): c=f.r.info['palm'+d]; y=pad[1]-.4; pv=np.array([q*1.0,y,pz]); o+=[cyl(c-Y*.8,c+Y*.8,.17),cyl(c-Y*.8,[c[0],y,c[2]],.17),cyl([c[0],y,c[2]],pv,.19),cyl(pv-Y*.3,pv+Y*.3,.5,20)]
        return o
class MachineLateral(SeatMachine):
    work=('delts',); cam=(20,11,(0,.0,.6),19.4,900,720); arrow=(('elbow.L','elbow.R'),(0,-90),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-3}; s.seat(p,-2,-1.0); p['clav']=(ang(-4,6,t),0); a=np.radians(ang(10,86,t)); s.E={}
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0],s.sh[1],s.sh[2]]); E=S+nrm(np.array([q*np.sin(a),-np.cos(a),.12]))*s.ua; f=nrm(np.array([q*.05,-.05,1])); p['hand'+d]=E+f*s.fa*.96; p['elbow'+d]=nrm(np.array([q*np.cos(a)*.3+q*np.sin(a),-np.cos(a),-.8])); p['grip'+d]=(f,np.array([-q*np.cos(a),-np.sin(a),0])); s.E[d]=(E,S)
        return p
    def props(s,f):
        o=s.chair(h=8.0); zb=s.p0[2]-2.3
        for d,q in(('.L',1),('.R',-1)):
            E=f.r.info['elbow'+d]; S=f.r.info['shoulder'+d]; u=nrm(E-S); out=nrm(np.array([-u[1]*q,u[0]*q,0])); out=out if out[0]*q>0 or out[1]>0 else -out; pc=E+out*.75-u*.2
            pv=np.array([S[0],S[1],zb]); back=np.array([pc[0],pc[1],zb]); R=frame(u,Z)
            o+=[box(pc,[1.9,.55,1.3],R),cyl(pc,back,.17),cyl(back,pv,.17),cyl(pv-Z*.3,pv+Z*.3,.55,26),cyl(pv,[0,S[1],zb],.2)]
        return o+[box([0,(s.torso([0,s.sh[1],0])[1]+s.floor)/2,zb-.4],[.8,s.torso([0,s.sh[1],0])[1]-s.floor+.6,.6]),box([0,s.floor+.2,zb],[3.4,.4,3.0])]
# ---------------- pike push-ups ----------------
class Pike(Ex):
    work=('delts','triceps'); cam=(60,17,(0,-3.8,.6),17.6,960,720); arrow=(('shoulder.R',),(0,-110),1); fy=0
    def pose(s,t):
        k=s.k; fl=s.floor; L=(s.leg+s.shin)*.985; tor=s.sh[1]-s.root[1]; A=s.ua+s.fa; y0=fl+.55; ay=fl+s.fy+1.28
        d=lambda a: np.array([np.cos(np.radians(a)),np.sin(np.radians(a))])
        if s.fy: a1,a0,arm=170,158,d(180)
        else: a1,a0,arm=137,142,np.array([-.75,.66])
        S1=np.array([y0,0])-arm*A*.985; hip1=S1-tor*d(a1); hz=np.sqrt(max(1,L*L-(hip1[0]-ay)**2)); H=hz-hip1[1]; S1=S1+[0,H]; hip1=hip1+[0,H]
        S0=np.array([y0+2.0*k,H-(1.6 if not s.fy else .2)*k]); hip0=S0-tor*d(a0); hip0[1]=min(hip0[1],np.sqrt(max(1,L*L-(hip0[0]-ay)**2)))
        hip=mix(hip0,hip1,t); a=ang(a0,a1,t); fz=-H*.55
        p={'rootR':rot(X,a),'neck':ang(-34,-12,t),'curl':6}; p['root']=np.array([0,hip[0],fz+hip[1]]); s.fz=fz; s.ay=ay
        for dd,q in(('.L',1),('.R',-1)):
            p['foot'+dd]=np.array([q*1.0,ay,fz]); p['footR'+dd]=rot(X,55 if not s.fy else 80); p['toe'+dd]=-48 if not s.fy else -70; p['knee'+dd]=np.array([q*.1,-.2,1]) if not s.fy else np.array([q*.1,-.6,1])
            p['hand'+dd]=np.array([q*s.sh[0]*1.75,y0,fz+H]); p['elbow'+dd]=np.array([q*.7,.1,-1]); p['grip'+dd]=(nrm(np.array([q*.08,-.12,1])),np.array([0,-1.,0]))
        return p
    def props(s,f): return []
class PikeHigh(Pike):
    fy=3.8; cam=(60,16,(0,-2.5,.4),18.6,900,720)
    def props(s,f): fl=s.floor; y=fl+s.fy; z=s.fz-.1; return [box([0,y-.3,z],[5.0,.6,2.4])]+[box([q*2.0,(y-.6+fl)/2,z],[.5,y-.6-fl,1.6]) for q in(1,-1)]
# ---------------- scapular work on bars ----------------
class Support(Ex):
    work=('traps',); cam=(-148,8,(0,1.1,0),22.8,760,720); arrow=(('head',),(125,0),1); by=1.9; hold=False
    def lift(s,t): return ang(27,-9,t)
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.99; c=s.lift(t); p={'rootR':rot(X,3),'curl':85,'neck':0,'clav':(c,0),'root':np.array([0,1.0,0])}; x=2.0*k
        def fill(H):
            for d,q in(('.L',1),('.R',-1)):
                p['foot'+d]=H+np.array([q*.45,-(s.leg+s.shin)*.993,-.45]); p['footR'+d]=rot(X,28); p['knee'+d]=np.array([0,0,1.]); s.grip(p,d,np.array([q*x,s.by,.1]),nrm(-Y+Z*.25),np.array([-q,0,0])); p['elbow'+d]=np.array([q*.35,.1,-1])
        fill(p['root']); s.f.r.pose(p); S=s.r.info['shoulder.L']; w=p['hand.L']; dx=abs(w[0]-S[0]); T=w[1]+np.sqrt(max(1,A*A-dx*dx)); sh=np.array([0,T-S[1],w[2]-S[2]]); p['root']=p['root']+sh; fill(p['root'])
        s.f.r.pose(p); s.head=s.r.T['head'][0]@s.j['head']+s.r.T['head'][1]; return p
    def props(s,f): return bars(s.floor,s.by,x=2.0*s.k)
class Hold(Support):
    work=('delts','triceps'); cam=(32,8,(0,1.1,0),22.8,760,720); arrow=None
    def lift(s,t): return float(key(t,(0,14),(.45,-7),(.72,-9),(1,-7)))
class ScapPull(Ex):
    work=('traps','lats'); cam=(-162,5,(0,1.3,0),26.0,820,720); arrow=(('head',),(120,0),1); by=11.2
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.99; x=2.7*k; R=rot(X,ang(0,-6,t)); p={'rootR':R,'curl':88,'neck':ang(8,-6,t),'clav':(ang(30,-12,t),ang(4,-8,t)),'root':np.array([0,0.,0])}
        def fill(H):
            for d,q in(('.L',1),('.R',-1)):
                s.grip(p,d,np.array([q*x,s.by,0]),nrm(Y+X*q*.1),Z); p['elbow'+d]=np.array([q*1,0,-.2]); p['foot'+d]=H+np.array([q*.5,-s.leg-s.shin*.92,-1.1]); p['footR'+d]=rot(X,40); p['knee'+d]=np.array([0,0,1.])
        fill(p['root']); s.f.r.pose(p); S=s.r.info['shoulder.L']; w=p['hand.L']; dx=abs(w[0]-S[0]); T=w[1]-np.sqrt(max(1,A*A-dx*dx)); p['root']=p['root']+np.array([0,T-S[1],w[2]-S[2]-ang(0,.55,t)]); fill(p['root'])
        s.f.r.pose(p); s.head=s.r.T['head'][0]@s.j['head']+s.r.T['head'][1]; return p
    def props(s,f): return highbar(s.by,s.floor)
ALL.update({'standing-dumbbell-press':StandingDb,'arnold-press':Arnold,'shrug':BarShrug,'reverse-pec-deck':ReverseDeck,'plate-front-raise':PlateRaise,'machine-shoulder-press':MachinePress,'barbell-rear-delt-row':RearRow,'smith-rear-delt-row':SmithRearRow,
'smith-shoulder-press':SmithPress,'barbell-seated-overhead-press':SeatedBar,'upright-row':Upright,'machine-lateral-raise':MachineLateral,'pike-push-up':Pike,'feet-elevated-pike-push-up':PikeHigh,'scapula-dips':Support,'scapular-pull-up':ScapPull,'smith-shrug':SmithShrug,
'parallel-bar-support-hold':Hold,'smith-upright-row':SmithUpright,'dumbbell-upright-row':DbUpright,'lying-rear-lateral-raise':LyingRear,'single-arm-dumbbell-shoulder-press':OneArmPress,'barbell-front-raise':FrontBar})
