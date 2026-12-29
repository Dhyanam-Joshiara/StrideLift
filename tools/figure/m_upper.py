from m_chest import *
def tower(x,z,fl,h=20.5,y=None): return [box([x,fl+h/2,z],[.8,h,.8]),box([x,fl+.2,z],[2.2,.4,3.0])]
class Curl(Ex):
    """standing or seated curls. ax: axis of the weight, hold: palm at the bottom -> top"""
    work=('biceps',); cam=(34,7,(0,.75,.7),20.0,760,720); arrow=(('palm.L',),(70,0),1); kind='bar'; both=True; hammer=False; low=False; cable=False
    def body(s,p,t): s.stand(p,1.25,0,14); p['clav']=(-3,-4)
    def pose(s,t):
        k=s.k; p={'curl':85}; s.body(p,t); th=np.radians(ang(21 if s.kind=='bar' else 8,136,t)); s.h={}; o=s.off if hasattr(s,'off') else np.zeros(3)
        for d,q in(('.L',1),('.R',-1)):
            E=np.array([q*(1.86 if s.kind!='bar' else 1.8)*k,s.sh[1]-s.ua*.965,s.sh[2]+.25+.35*t])+o; tt=th if s.both or q>0 else np.radians(10); f=nrm(np.array([q*(.12 if s.kind=='bar' else .05),-np.cos(tt),np.sin(tt)])); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.12,-.15,-1]); n=np.array([0,np.sin(tt),np.cos(tt)]); pn=np.array([-q,0,.0]) if s.hammer else n; p['grip'+d]=(f,pn); s.h[d]=nrm(np.cross(f,pn))
        return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2
        if s.kind=='bar': return barbell(m,X,L=8.2,r=1.75) if not s.cable else [cyl(m-X*3.0,m+X*3.0,.15),cyl(m,m+nrm(np.array([0,-7.2,3.4])-m)*.7,.1),('wire',[m,[0,s.floor+1.0,4.2]]),cyl([-.18,s.floor+1.0,4.2],[.18,s.floor+1.0,4.2],.55,26)]+tower(0,5.2,s.floor)
        return dumbbell(a,s.h['.L'])+dumbbell(b,s.h['.R'])
class BarCurl(Curl): pass
class DbCurl(Curl): kind='db'
class Hammer(Curl): kind='db'; hammer=True; cam=(58,7,(0,.75,.9),20.0,760,720)
class CableCurl(Curl): cable=True; cam=(62,8,(0,.9,1.8),21.6,820,720); arrow=(('palm.L',),(-64,20),1)
class InclineCurl(Curl):
    kind='db'; cam=(66,10,(0,-1.4,.2),17.6,860,720)
    def body(s,p,t):
        k=s.k; R=rot(X,-38); p['rootR']=R; p['root']=np.array([0,-2.3,1.0]); s.p0=p['root']; p['neck']=16; p['clav']=(-3,-8); S=R@(np.array([0,s.sh[1],s.sh[2]])-s.root)+p['root']; s.off=S-np.array([0,s.sh[1],s.sh[2]])+np.array([0,0,-.45]); s.R=R
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.7,s.ank,5.0*k+.4]); p['footR'+d]=rot(Y,q*12); p['knee'+d]=np.array([q*.35,1,.5])
    def props(s,f): b=lambda v,sz: box(s.R@(np.asarray(v)-s.root)+s.p0,sz,s.R); fl=s.floor; y=s.p0[1]-1.62; return Curl.props(s,f)+[b([0,s.root[1]+3.6,-1.62*s.k-.1],[1.7,7.6,.5]),box([0,y,2.0],[1.7,.5,3.0]),box([0,(y+fl)/2,2.2],[.5,y-fl,.5]),box([0,fl+.2,2.2],[3,.4,.6]),box([0,(y+fl)/2,-2.0],[.5,y-fl+1.4,.5]),box([0,fl+.2,-2.0],[3,.4,.6]),box([0,fl+.5,0],[.4,.4,4.4])]
class Preacher(Curl):
    cam=(56,10,(0,-.6,1.2),17.6,820,720); arrow=(('palm.L',),(-30,-74),1)
    def pose(s,t):
        k=s.k; p={'curl':85,'rootR':rot(X,10),'neck':6}; s.sy=s.ank+s.shin*.98; p['root']=np.array([0,s.sy+.35,-1.6]); p['clav']=(2,10); R=p['rootR']; s.h={}
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=np.array([q*1.7,s.ank,1.2]); p['footR'+d]=rot(Y,q*14); p['knee'+d]=np.array([q*.5,.8,1]); S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+p['root']; u=nrm(np.array([-q*.1,-.78,.66])); E=S+u*s.ua*.99; s.E=E; tt=np.radians(ang(58,176,t)); f=nrm(np.array([0,-np.cos(tt),np.sin(tt)])); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([0,-1,-.6]); p['grip'+d]=(f,np.array([0,np.sin(tt),np.cos(tt)]))
        s.S=S; return p
    def props(s,f):
        m=(f.r.info['palm.L']+f.r.info['palm.R'])/2; R=rot(X,-49.8); c=(s.S+s.E)/2; c=np.array([0,c[1]-.25,c[2]+.1])+np.array([0,-.62,-.55]); fl=s.floor; return barbell(m,X,L=7.0,r=1.5)[:1]+barbell(m,X,L=7.0,r=1.5)[1:]+[box(c,[4.6,3.3,.5],R),box([0,(c[1]-1+fl)/2,c[2]-.2],[.6,c[1]-1-fl,.6]),box([0,s.sy-1.05,-1.6],[2.6,.5,2.4]),box([0,(s.sy-1.3+fl)/2,-1.6],[.6,s.sy-1.3-fl,.6]),box([0,fl+.2,.2],[1.0,.4,5.6]),box([0,fl+.2,-1.9],[3.2,.4,.7])]
class BarPushdown(Pushdown):
    work=('triceps',)
    def pose(s,t):
        p=Pushdown.pose(s,t); th=np.radians(ang(112,23,t))
        for d,q in(('.L',1),('.R',-1)): f=np.array([-q*.14,-np.cos(th),np.sin(th)]); E=np.array([q*1.78*s.k,s.sh[1]-s.ua*.955,s.sh[2]+.62]); p['hand'+d]=E+nrm(f)*s.fa; p['grip'+d]=(nrm(f),nrm(np.array([0,-np.sin(th),-np.cos(th)])))
        return p
    def props(s,f): m=(f.r.info['palm.L']+f.r.info['palm.R'])/2; return [cyl(m-X*2.6,m+X*2.6,.16),cyl(m,m+Y*.8,.1),('wire',[m+Y*.8,[0,12.4,2.7]])]
class OverheadRope(Ex):
    work=('triceps',); cam=(74,8,(0,1.6,.6),22.0,900,720); arrow=(('palm.L',),(30,-66),1)
    def pose(s,t):
        k=s.k; R=rot(X,24); p={'rootR':R,'neck':-10,'curl':80}; p['root']=s.root+np.array([0,-.5,.2]); s.stand(p,.85,0,6,zl=(2.4,-1.9)); p['clav']=(20,6); s.t=t; th=np.radians(ang(-62,62,t)); up=nrm(np.array([0,.62,.78]))
        for d,q in(('.L',1),('.R',-1)):
            S=R@(np.array([q*s.sh[0]*.92,s.sh[1]+.35,s.sh[2]])-s.root)+p['root']; E=S+nrm(up+np.array([-q*.05,0,0]))*s.ua*.98; f=nrm(np.array([q*(.05+.2*t),np.cos(th),np.sin(th)])) if t>.0 else nrm(np.array([q*.05,np.cos(th),np.sin(th)])); p['hand'+d]=E+f*s.fa; p['elbow'+d]=nrm(np.array([q*.25,.4,1])); p['grip'+d]=(f,np.array([-q,0,.1]))
        return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; top=np.array([0,5.6,-9.2]); u=nrm(top-m); knot=m+u*1.3; o=[('wire',[knot,top]),ball(knot,.2),cyl(top-X*.16,top+X*.16,.55,26)]+tower(0,-9.9,s.floor)
        for q,c in((1,a),(-1,b)): fd=s.p['grip'+('.L' if q>0 else '.R')][0]; w=nrm(np.cross(np.array([q,0,0]),fd)); w=w if w@u>0 else -w; o+=[tube([knot,mix(knot,c,.55)+X*q*.1,c+w*.4,c-w*.6],.14),ball(c-w*.7,.24)]
        return o
class Skull(Lying):
    work=('triceps',); arrow=(('palm.L',),(30,-70),1)
    def pose(s,t):
        s.mode='bar'; p=Lying.pose(s,1); k=s.k; th=np.radians(ang(118,8,t)); 
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0]*.92,s.sh[1]-.1,.5]); E=S+nrm(np.array([-q*.08,1,-.2]))*s.ua*.98; f=nrm(np.array([0,np.cos(th),-np.sin(th)])); p['hand'+d]=E+f*s.fa; p['elbow'+d]=np.array([q*.12,.3,1]); p['grip'+d]=(f,nrm(np.array([0,np.sin(th),np.cos(th)])))
        s.skull=True; return p
    def props(s,f): m=(f.r.info['palm.L']+f.r.info['palm.R'])/2; s.bar=m; return barbell(m,X,L=7.4,r=1.5)+Lying.props(s,f)[len(barbell(m,X)):]
class BenchDip(Ex):
    work=('triceps',); cam=(62,10,(0,-2.4,1.6),16.6,860,720); arrow=(('shoulder.L',),(96,0),1)
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.985; y=-4.1; p={'rootR':rot(X,-3),'curl':20}; sy=y+.45+ang(A*.56,A,t); p['root']=np.array([0,sy,1.25*k])-(np.array([0,s.sh[1],s.sh[2]])-s.root); s.y=y; p['clav']=(ang(14,-4,t),-10)
        for d,q in(('.L',1),('.R',-1)): p['hand'+d]=np.array([q*1.9*k,y+.55,-.1]); p['elbow'+d]=np.array([q*.2,.2,-1]); p['grip'+d]=(nrm(Z-Y*.35),nrm(-Y-Z*.35)); p['foot'+d]=np.array([q*.8,s.ank+.25,p['root'][2]+s.leg*.92+.9]); p['footR'+d]=rot(X,-12); p['knee'+d]=np.array([q*.15,1,.3])
        return p
    def props(s,f): fl=s.floor; y=s.y; return [box([0,y-.1,-1.1],[9.0,.55,2.2])]+[box([q*3.4,(y-.4+fl)/2,-1.1],[.5,y-.4-fl,1.6]) for q in(1,-1)]
class Row(Ex):
    """bent over rows"""
    work=('lats',); cam=(-128,12,(0,-.9,.6),18.6,900,720); arrow=(('palm.R',),(84,0),1); lean=58; kind='bar'
    def pose(s,t):
        k=s.k; R=rot(X,s.lean); p={'rootR':R,'neck':-26,'spine':-6,'curl':85}; s.stand(p,1.2,.35,10); hipz=-2.0*k; y=s.ank+np.sqrt(max(1,(s.leg+s.shin)**2*.93-hipz**2)); p['root']=np.array([0,y+(s.root[1]-s.hip[1]),hipz]); p['clav']=(0,ang(10,-16,t)); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; S=T([0,s.sh[1],s.sh[2]]); lo=S+np.array([0,-(s.ua+s.fa)*.97,.15]); hi=T([0,s.wy_(),1.95*k]); s.bar=mix(lo,hi,t)
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.1*k,0,0]),nrm(-Y),-Z); p['elbow'+d]=np.array([q*.45,.6,-.8])
        return p
    def wy_(s): return s.f.wy+1.1
    def props(s,f): return barbell(s.bar,X)
class DbRow(Ex):
    work=('lats',); cam=(-128,14,(0,-1.6,.8),17.6,900,720); arrow=(('palm.R',),(92,0),1)
    def pose(s,t):
        k=s.k; R=rot(X,72)@rot(Y,ang(0,-6,t)); y=-3.6; s.y=y; p={'rootR':R,'neck':-20,'curl':85}; p['root']=np.array([0,y+s.leg*.98+.25,-1.4]); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; p['clav']=(0,2); p['clav.R']=(0,ang(12,-14,t))
        p['foot.R']=np.array([-1.9,s.ank,-1.7]); p['footR.R']=rot(Y,-14); p['knee.R']=np.array([-.2,0,1]); p['foot.L']=np.array([1.0,y+.55,-1.5-s.shin*.96]); p['footR.L']=rot(X,78); p['knee.L']=np.array([0,-1,.35])
        SL=T([s.sh[0],s.sh[1],s.sh[2]]); p['hand.L']=np.array([1.5,y+.55,SL[2]-.2]); p['elbow.L']=np.array([.5,0,-1]); p['grip.L']=(nrm(Z-Y*.1),-Y); SR=T([-s.sh[0],s.sh[1],s.sh[2]]); lo=SR+np.array([0,-(s.ua+s.fa)*.97,.3]); hi=T([-1.95*k,s.f.wy+1.0,.9*k]); s.c=mix(lo,hi,t); s.grip(p,'.R',s.c,-Y,X); p['elbow.R']=np.array([-.25,.8,-.9]); return p
    def props(s,f): fl=s.floor; y=s.y; return dumbbell(s.c,Z)+[box([.9,y-.1,.6],[2.1,.55,10.6])]+[box([.9,(y-.4+fl)/2,z],[.5,y-.4-fl,.5]) for z in(-3.6,4.8)]+[box([.9,fl+.2,z],[3.0,.4,.6]) for z in(-3.6,4.8)]
class CableRow(Ex):
    work=('lats',); cam=(-118,14,(0,-2.2,2.6),17.0,980,720); arrow=(('palm.R',),(0,-86),1)
    def pose(s,t):
        k=s.k; y=-5.2; s.y=y; R=rot(X,ang(20,-6,t)); p={'rootR':R,'neck':ang(-12,0,t),'spine':ang(6,-4,t),'curl':85}; p['root']=np.array([0,y+1.55*k,-1.0]); p['clav']=(0,ang(16,-16,t)); T=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; S=T([0,s.sh[1],s.sh[2]]); lo=S+np.array([0,-1.5,(s.ua+s.fa)*.93]); hi=np.array([0,p['root'][1]+1.9*k,p['root'][2]+2.05*k]); s.bar=mix(lo,hi,t)
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.1,y+.6,p['root'][2]+(s.leg+s.shin)*.955]); p['footR'+d]=rot(X,-14); p['knee'+d]=np.array([q*.15,1,0]); s.grip(p,d,s.bar+np.array([q*.75,0,0]),Z,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.3,-.55,-1])
        return p
    def props(s,f): fl=s.floor; y=s.y; b=s.bar; fz=s.p['foot.L'][2]+1.0; e=[0,b[1]*.35-2.6,fz+3.0]; return [cyl(b+[q*.75,-.7,0],b+[q*.75,.7,0],.16) for q in(1,-1)]+[cyl(b+[q*.75,0,.1],b+[0,0,1.6],.1) for q in(1,-1)]+[('wire',[b+[0,0,1.6],e]),cyl(np.array(e)-X*.16,np.array(e)+X*.16,.55,26),box([0,y-.1,.0],[2.4,.55,7.6]),box([0,(y-.4+fl)/2,-2.6],[.6,y-.4-fl,.6]),box([0,(y-.4+fl)/2,2.8],[.6,y-.4-fl,.6]),box([0,y+.75,fz+.15],[4.2,2.9,.35],rot(X,-14)),box([0,fl+.2,3.6],[1,.4,14]),box([0,fl+6.5,fz+3.9],[.9,13,.9])]
class PullUp(Ex):
    work=('lats',); cam=(-150,6,(0,1.9,0),24.5,820,720); arrow=(('shoulder.R',),(78,0),1); by=11.2; under=False; w=3.5
    def pose(s,t):
        k=s.k; R=rot(X,ang(0,-14,t)); p={'rootR':R,'neck':ang(-6,-16,t),'curl':88}; A=s.ua+s.fa; dy=np.sqrt(max(1,(A*.97)**2-((s.w-s.sh[0]/k)*k)**2)); sy=s.by-ang(dy+.9,1.95*k,t); p['clav']=(ang(24,-4,t),ang(0,-10,t)); p['root']=np.array([0,sy,ang(0,-.75,t)])-R@(np.array([0,s.sh[1],0])-s.root); H=p['root']
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,np.array([q*s.w*k,s.by,0]),nrm(Y+X*q*.12),-Z if s.under else Z); p['elbow'+d]=np.array([q*(.9 if not s.under else .3),-1,-.15 if not s.under else .6]); p['foot'+d]=H+np.array([q*.5,-s.leg-1.7,-s.shin*.84]); p['footR'+d]=rot(X,50); p['knee'+d]=np.array([0,0,1])
        return p
    def props(s,f): fl=s.floor; return [cyl([-5.6,s.by,0],[5.6,s.by,0],.17)]+[box([q*5.8,(s.by+.6+fl)/2,0],[.6,s.by+.6-fl,.6]) for q in(1,-1)]+[box([q*5.8,fl+.2,0],[.9,.4,5]) for q in(1,-1)]
class ChinUp(PullUp): under=True; w=1.75; work=('lats','biceps')
class Straight(Ex):
    work=('lats',); cam=(-112,8,(0,1.5,1.4),21.5,900,720); arrow=(('palm.R',),(76,0),1)
    def pose(s,t):
        k=s.k; R=rot(X,22); p={'rootR':R,'neck':-12,'curl':85}; s.stand(p,1.2,.1,10); p['root']=s.root+np.array([0,-.5,-1.1]); p['clav']=(ang(12,-6,t),4); S=R@(np.array([0,s.sh[1],s.sh[2]])-s.root)+p['root']; a=np.radians(ang(28,-74,t)); dr=np.array([0,np.sin(a),np.cos(a)]); s.bar=S+dr*(s.ua+s.fa)*.99
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*1.7*k,0,0]),dr,nrm(np.array([0,-np.cos(a),np.sin(a)]))); p['elbow'+d]=np.array([q*.8,.2*np.cos(a)+.2,-.5])
        return p
    def props(s,f): m=s.bar; top=[0,11.6,6.4]; return [cyl(m-X*3,m+X*3,.16),('wire',[m,top]),cyl(np.array(top)-X*.16,np.array(top)+X*.16,.55,26)]+tower(0,7.2,s.floor)
class FacePull(Ex):
    work=('rear','traps'); cam=(-128,10,(0,1.2,1.4),20.6,900,720); arrow=(('palm.R',),(0,-70),1)
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,-5),'curl':80}; s.stand(p,1.1,0,10,zl=(1.2,-1.2)); p['root']=s.root+np.array([0,-.2,0]); p['clav']=(4,ang(14,-16,t)); s.t=t; hy=s.j['head'][1]+.35
        for d,q in(('.L',1),('.R',-1)): lo=np.array([q*.55,s.sh[1]+.3,s.sh[2]+(s.ua+s.fa)*.95+.4]); hi=np.array([q*2.05*k,hy+.45,1.55]); p['hand'+d]=mix(lo,hi,t)+np.array([q*.5*np.sin(np.pi*t),0,0]); p['elbow'+d]=np.array([q*1,.18,-.35]); p['grip'+d]=(nrm(mix(Z,Y*.9+X*q*.25-Z*.1,t)),nrm(mix(np.array([-q,0,0]),np.array([-q*.5,0,1]),t)))
        return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; top=np.array([0,s.sh[1]+1.4,9.6]); u=nrm(top-m); knot=m+u*(1.2+.7*s.t); o=[('wire',[knot,top]),ball(knot,.2),cyl(top-X*.16,top+X*.16,.55,26)]+tower(0,10.3,s.floor)
        for q,c in((1,a),(-1,b)): fd,pn=s.p['grip'+('.L' if q>0 else '.R')]; ax=nrm(np.cross(fd,pn)); ax=ax if ax@(knot-c)>0 else -ax; o+=[tube([knot,mix(knot,c,.6),c+ax*.35,c-ax*.6],.14),ball(c-ax*.7,.24)]
        return o
class Press(Ex):
    """overhead press"""
    work=('delts',); cam=(26,8,(0,2.6,.3),25.0,900,720); arrow=(('bar',),(0,-60),1); kind='bar'; seated=False
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':ang(-8,0,t),'rootR':rot(X,ang(-7,-1,t))}
        if s.seated:
            s.sy=s.ank+s.shin*.98; p['root']=np.array([0,s.sy+.35,-1.0])
            for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.7,s.ank,s.leg-.6]); p['footR'+d]=rot(Y,q*12); p['knee'+d]=np.array([q*.35,1,.6])
        else: s.stand(p,1.35,0,14)
        rt=p.get('root',s.root); R=p['rootR']; T=lambda v:R@(np.asarray(v,float)-s.root)+rt; s.T_=T; S=T([0,s.sh[1],s.sh[2]]); A=s.ua+s.fa; p['clav']=(ang(2,20,t),0); s.h={}
        if s.kind=='bar':
            lo=S+np.array([0,.35,1.6*k]); hi=S+np.array([0,A*.97+1.0,.15]); s.bar=mix(lo,hi,t)+np.array([0,0,.35*np.sin(np.pi*t)])
            for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*2.55*k,0,0]),nrm(Y-Z*.15),Z); p['elbow'+d]=np.array([q*.45,-1,.45])
        else:
            for d,q in(('.L',1),('.R',-1)): lo=S+np.array([q*(s.sh[0]+s.ua*.72),1.15,.55]); hi=S+np.array([q*1.35,A*.95+1.0,.25]); c=mix(lo,hi,t)+np.array([q*.3*np.sin(np.pi*t),0,0]); s.h[d]=c; s.grip(p,d,c,nrm(Y),Z); p['elbow'+d]=np.array([q*1,-1,.15])
            s.bar=(s.h['.L']+s.h['.R'])/2
        s.p0=rt; return p
    def props(s,f):
        o=barbell(s.bar,X) if s.kind=='bar' else dumbbell(s.h['.L'],X)+dumbbell(s.h['.R'],X); fl=s.floor
        if s.seated: o+=[box([0,s.sy-1.05,-.6],[2.4,.55,3.0]),box([0,s.sy+2.6,-2.95],[2.2,6.6,.5],rot(X,-6)),box([0,(s.sy-1.3+fl)/2,-.9],[.7,s.sy-1.3-fl,.7]),box([0,fl+.2,-.9],[3.4,.4,4.2])]
        return o
class DbPress(Press): kind='db'; seated=True; cam=(26,8,(0,1.1,0),22.0,860,720); arrow=(('palm.L','palm.R'),(0,-64),1)
class Raise(Ex):
    work=('delts',); cam=(22,8,(0,.95,.4),20.6,900,720); arrow=(('palm.L','palm.R'),(0,-66),1); plane=(1,.22); lean=5; a=(-80,4); bend=.965
    def pose(s,t):
        k=s.k; R=rot(X,s.lean); p={'rootR':R,'curl':85,'neck':-s.lean*.4}; s.stand(p,1.2,.1,12); 
        if s.lean>20: hz=-1.9*k; p['root']=np.array([0,s.ank+np.sqrt((s.leg+s.shin)**2*.93-hz**2)+(s.root[1]-s.hip[1]),hz])
        rt=p.get('root',s.root); p['clav']=(ang(-4,8,t),0); s.h={}; an=np.radians(ang(s.a[0],s.a[1],t)); dn=-Y; out=nrm(np.array([s.plane[0],0,s.plane[1]]))
        for d,q in(('.L',1),('.R',-1)):
            S=R@(np.array([q*s.sh[0],s.sh[1],s.sh[2]])-s.root)+rt; o=np.array([q*out[0],0,out[2]]); dr=o*np.cos(an)+Y*np.sin(an); c=S+dr*(s.ua+s.fa)*s.bend; inw=nrm(-(-o*np.sin(an)+Y*np.cos(an))); front=s.plane[0]<.5; ax=X if front else np.array([0,0,1.])
            s.h[d]=(c,nrm(ax-np.dot(ax,dr)*dr)); s.grip(p,d,c,dr,inw); p['elbow'+d]=nrm(np.array([q*.3,.35,-1])) if not front else np.array([q*1,.1,-.3])
        return p
    def props(s,f): return dumbbell(*s.h['.L'])+dumbbell(*s.h['.R'])
class Lateral(Raise): pass
class Front(Raise): plane=(.0,1); a=(-82,6); cam=(52,8,(0,.95,.9),20.6,900,720); arrow=(('palm.L',),(-20,-72),1)
class RearRaise(Raise): work=('rear',); lean=66; a=(-86,2); plane=(1,0); cam=(-152,24,(0,-1.0,.6),18.4,940,720)
class Shrug(Ex):
    work=('traps',); cam=(-154,8,(0,.95,0),20.4,760,720); arrow=(('shoulder.R',),(104,-30),1)
    def pose(s,t):
        p={'curl':85}; s.stand(p,1.2,0,12); p['clav']=(ang(-10,32,t),0); s.h={}
        for d,q in(('.L',1),('.R',-1)): c=np.array([q*2.45*s.k,s.sh[1]-(s.ua+s.fa)*.95-.7+ang(-.15,1.0,t),.25]); s.h[d]=c; s.grip(p,d,c,-Y,np.array([-q,0,0])); p['elbow'+d]=np.array([q*.2,0,-1])
        return p
    def props(s,f): return dumbbell(s.h['.L'],Z,L=.8,r=.75)+dumbbell(s.h['.R'],Z,L=.8,r=.75)
ALL.update({'barbell-curl':BarCurl,'db-curl':DbCurl,'hammer-curl':Hammer,'cable-curl':CableCurl,'incline-curl':InclineCurl,'preacher-curl':Preacher,'bar-pushdown':BarPushdown,'overhead-rope':OverheadRope,'skull-crusher':Skull,'bench-dip':BenchDip,'barbell-row':Row,'db-row':DbRow,'cable-row':CableRow,'pull-up':PullUp,'chin-up':ChinUp,'straight-arm-pulldown':Straight,'face-pull':FacePull,'overhead-press':Press,'db-shoulder-press':DbPress,'lateral-raise':Lateral,'front-raise':Front,'rear-raise':RearRaise,'shrug':Shrug})
