from moves import *
def dumbbell(c,ax,L=.72,r=.62,w=.55): c=np.asarray(c,float); ax=nrm(ax); return [cyl(c-ax*(L+w),c+ax*(L+w),.15)]+[cyl(c+ax*q*L,c+ax*q*(L+w),r,26) for q in(1,-1)]
class Lying(Ex):
    tilt=-90; mode='bar'; work=('chest',); cam=(38,33,(0,-1.4,.2),21.0,900,720); arrow=(('bar',),(0,-62),1); wide=3.0; narrow=False
    def pose(s,t):
        k=s.k; R=rot(X,s.tilt); inc=s.tilt>-85; p={'rootR':R,'curl':85,'neck':8,'spine':-3}; seat=-3.35-(.35 if not inc else 0); p['root']=np.array([0,seat+(1.05 if inc else 1.62*k+.05),1.0 if inc else 1.6]); p['clav']=(-4,ang(-10,2,t)); s.p0=p['root']
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*2.05,s.ank,(5.0*k+.3) if inc else 5.2*k+.5]); p['footR'+d]=rot(Y,q*14); p['knee'+d]=np.array([q*.45,1,.55])
        s.torso=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; A=s.ua+s.fa; ch=s.torso([0,s.sh[1]-.8*k,1.75*k]); tp=s.torso([0,s.sh[1]-.1,.5])+np.array([0,A*.985,.2]); s.hands={}
        up=nrm(Y-Z*.12*(s.tilt/-90)); 
        if s.mode=='bar':
            s.bar=mix(ch,tp,t)+np.array([0,.12,.14*np.sin(np.pi*t)]); w=1.35 if s.narrow else s.wide
            for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*w*k,0,0]),up,Z+Y*.1); p['elbow'+d]=nrm(R@np.array([q*(.35 if s.narrow else 1.0),-.72,-.5]))
        elif s.mode=='db':
            for d,q in(('.L',1),('.R',-1)):
                lo=s.torso([q*(s.sh[0]+s.ua*.86),s.sh[1]-.75*k,1.05*k]); hi=s.torso([q*1.42,s.sh[1]-.15,.5])+np.array([0,A*.97,.15]); c=mix(lo,hi,t)+np.array([q*.35*np.sin(np.pi*t),0,0]); s.hands[d]=(c,X); s.grip(p,d,c,up,Z+Y*.1); p['elbow'+d]=nrm(R@np.array([q*1.0,-.55,-.7]))
            s.bar=(s.hands['.L'][0]+s.hands['.R'][0])/2
        else:
            for d,q in(('.L',1),('.R',-1)):
                S=s.torso([q*s.sh[0]*1.0,s.sh[1]-.25,.45]); a=np.radians(ang(6,93,t)); fw=nrm(R@Z*.0+Y); dr=np.array([q*np.cos(a),0,0])+fw*np.sin(a)+Z*.04; c=S+nrm(dr)*A*ang(.9,.985,t); inw=nrm(np.array([-q*np.sin(a),0,0])+fw*np.cos(a)); ax=nrm(R@Y); s.hands[d]=(c,ax); s.grip(p,d,c,nrm(dr),inw); p['elbow'+d]=nrm(-inw+np.array([0,0,.05]))
            s.bar=(s.hands['.L'][0]+s.hands['.R'][0])/2
        return p
    def props(s,f):
        R=rot(X,s.tilt); fl=s.floor; w=1.7; o=barbell(s.bar,X) if s.mode=='bar' else dumbbell(*s.hands['.L'])+dumbbell(*s.hands['.R'])
        if s.tilt>-85:
            seat=box([0,s.p0[1]-1.62,2.15],[w,.5,3.0]); y0=s.p0[1]-1.9; b=lambda v,sz: box(R@(np.asarray(v)-s.root)+s.p0,sz,R); return o+[b([0,s.root[1]+3.7,-1.62*s.k-.1],[w,8.6,.5]),seat,box([0,(y0+fl)/2,2.6],[.5,y0-fl,.5]),box([0,fl+.2,2.6],[3.0,.4,.6]),box([0,(y0+fl)/2-.1,-2.6],[.5,y0-fl+1.2,.5]),box([0,fl+.2,-2.6],[3.0,.4,.6]),box([0,fl+.55,0],[.4,.4,5.2])]
        y=s.p0[1]-1.62*s.k-.28; return o+[box([0,y,-2.2],[w,.5,11.0]),box([0,(y+fl)/2,2.4],[.5,y-fl-.3,.5]),box([0,fl+.2,2.4],[3.0,.4,.6]),box([0,(y+fl)/2,-6.6],[.5,y-fl-.3,.5]),box([0,fl+.2,-6.6],[3.0,.4,.6])]
class Bench(Lying): pass
class CloseBench(Lying): narrow=True; work=('triceps','chest')
class DbBench(Lying): mode='db'; arrow=(('palm.L','palm.R'),(0,-70),1)
class DbIncline(Lying): mode='db'; tilt=-58; work=('upchest',); cam=(36,18,(0,-.95,-.3),20.2,860,720); arrow=(('palm.L','palm.R'),(0,-70),1)
class DbFly(Lying): mode='fly'; cam=(28,32,(0,-1.7,.2),19.6,940,720); arrow=(('palm.L','palm.R'),(0,-78),1)
class CableStand(Ex):
    """high/low cable towers, fly or press"""
    work=('chest',); cam=(16,7,(0,1.0,.6),21.4,900,720); arrow=(('palm.L','palm.R'),(0,74),1); py=9.3; a0,a1=16,-107; b0,b1=14,40; press=False
    def pose(s,t):
        p={'rootR':rot(X,12 if s.py>5 else 5),'neck':-6,'curl':80,'spine':4 if s.py>5 else 0}; p['root']=s.root+np.array([0,-.35,.1]); s.stand(p,.95,0,8,zl=(1.7,-1.6)); p['clav']=(ang(4,-3,t),ang(-8,16,t)); sh=np.array([0,s.sh[1]-.45,.95 if s.py>5 else .55]); A=s.ua+s.fa
        for d,q in(('.L',1),('.R',-1)):
            S=np.array([q*s.sh[0]*.98,sh[1],sh[2]-.2])
            if s.press:
                W=mix(S+np.array([q*(s.ua*.72),s.lo[0],s.lo[1]]),np.array([q*.75,sh[1]+s.hi[0],sh[2]+s.hi[1]]),t); dr=nrm(np.array([-q*.12,s.hi[0],s.hi[1]])); p['hand'+d]=W; p['elbow'+d]=np.array([q*.95,.25 if s.hi[0]<-1 else -.1,-.8]); p['grip'+d]=(dr,nrm(np.array([0,-abs(dr[2])-.01,dr[1]])))
            else:
                a=np.radians(ang(s.a0,s.a1,t)); e=np.radians(ang(s.b0,s.b1,t)); dr=np.array([q*np.cos(a)*np.cos(e),np.sin(a)*np.cos(e),np.sin(e)]); sg=1 if s.a1<s.a0 else -1; W=S+dr*A*.95; p['hand'+d]=W; p['elbow'+d]=np.array([q*.9,(.55*(1-t)+.1)*sg,-.6]); inw=nrm(sg*np.array([q*np.sin(a),-np.cos(a),.0])); inw=nrm(inw+np.array([0,0,.35*(1-t)])); p['grip'+d]=(nrm(dr+inw*.12),inw)
        return p
    def props(s,f):
        o=[]
        for d,q in(('.L',1),('.R',-1)):
            c=f.r.info['palm'+d]; pul=np.array([q*8.9,s.py,-1.3]); u=nrm(pul-c); ring=c+u*.95; fd,pn=s.p['grip'+d]; ax=nrm(np.cross(fd,pn)); o+=[cyl(c-ax*.62,c+ax*.62,.16),('wire',[c-ax*.6,ring]),('wire',[c+ax*.6,ring]),('wire',[ring,pul]),box([q*9.35,.6,-1.3],[.7,18.2,.7]),cyl(pul+np.array([0,0,-.16]),pul+np.array([0,0,.16]),.55,28),box([q*9.35,s.floor+.2,-1.3],[2.0,.4,4.2])]
        return o
class LowHigh(CableStand): work=('upchest',); py=-6.6; a0,a1=-62,104; b0,b1=10,62; arrow=(('palm.L','palm.R'),(0,-74),1)
class Crossover(CableStand): py=6.2; a0,a1=2,-2; b0,b1=6,104; cam=(24,16,(0,.6,.9),21.4,940,720); arrow=(('palm.L','palm.R'),(0,80),1)
class HighLowPress(CableStand): press=True; lo=(-.35,.75); hi=(-3.3,3.4); work=('lowchest',); cam=(40,9,(0,1.0,.6),21.4,980,720); arrow=(('palm.L',),(120,40),1)
class StandPress(CableStand): press=True; py=4.6; lo=(-.75,.9); hi=(-.35,4.75); cam=(48,10,(0,1.0,1.0),21.4,980,720); arrow=(('palm.L',),(0,-66),1)
class PushUp(Ex):
    work=('chest','triceps'); cam=(58,14,(0,-5.3,1.0),13.2,1080,720); arrow=(('shoulder.R',),(0,-110),1)
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.985; a0=np.array([0,s.floor+1.28,-5.6]); T=s.sh[1]-s.ank; h=ang(2.35,A+.72,t); hh=s.floor+h; th=np.arcsin((hh-a0[1])/T); u=np.array([0,np.sin(th),np.cos(th)]); R=rot(X,90-np.degrees(th)); p={'rootR':R,'neck':-14,'curl':6,'spine':0}
        p['root']=a0+R@np.array([0,s.root[1]-s.ank,0]); sz=(a0+u*T)[2]; z1=a0[2]+np.sqrt(T*T-(s.floor+A+.72-a0[1])**2)
        for d,q in(('.L',1),('.R',-1)):
            p['foot'+d]=a0+np.array([q*.75,0,0]); p['footR'+d]=rot(X,62); p['toe'+d]=-52; p['knee'+d]=np.array([q*.1,-1,.1]); p['hand'+d]=np.array([q*s.sh[0]*1.22,s.floor+.55,z1-.35]); p['elbow'+d]=np.array([q*.85,.35,-.75]); p['grip'+d]=(nrm(np.array([q*.08,-.12,1])),np.array([0,-1.,0]))
        p['clav']=(0,ang(-14,8,t)); return p
    def props(s,f): return [('wire',[[-3.2,s.floor-.05,6.6],[3.2,s.floor-.05,6.6]])][:0]
class Dip(Ex):
    work=('lowchest','triceps'); cam=(40,8,(0,.4,.2),21.5,760,720); arrow=(('shoulder.L',),(92,0),1); by=1.0; lean=22
    def pose(s,t):
        k=s.k; A=(s.ua+s.fa)*.975; p={'rootR':rot(X,ang(s.lean+8,s.lean*.55,t)),'curl':85,'neck':-10}; R=p['rootR']; sy=s.by+ang(2.75,A+.15,t); S=np.array([0,sy,ang(.9,.45,t)]); p['root']=S-R@(np.array([0,s.sh[1],s.sh[2]])-s.root); p['clav']=(ang(12,-6,t),4); H=p['root']
        for d,q in(('.L',1),('.R',-1)):
            s.grip(p,d,np.array([q*1.95*k,s.by,.1]),nrm(-Y+Z*.25),np.array([-q,0,0])*1.); p['elbow'+d]=np.array([q*.35,.2,-1]); p['foot'+d]=H+np.array([q*.55,-s.leg*.95-1.2,-s.shin*.86]); p['footR'+d]=rot(X,55); p['knee'+d]=np.array([q*.1,-.2,1])
        return p
    def props(s,f): o=[]; k=s.k; return [cyl([q*1.95*k,s.by,-3.4],[q*1.95*k,s.by,2.6],.17) for q in(1,-1)]+[cyl([q*1.95*k,s.by,z],[q*1.95*k,s.floor,z],.17) for q in(1,-1) for z in(-3.4,2.6)]+[box([q*1.95*k,s.floor+.15,-.4],[1.2,.3,7.4]) for q in(1,-1)]
class SeatMachine(Ex):
    def seat(s,p,lean=-4,z=-1.0):
        s.sy=s.ank+s.shin*.98; R=rot(X,lean); p['rootR']=R; p['root']=np.array([0,s.sy+.35,z]); s.torso=lambda v:R@(np.asarray(v,float)-s.root)+p['root']; s.p0=p['root']; s.R=R
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.6,s.ank,z+s.leg+.35]); p['footR'+d]=rot(Y,q*12); p['knee'+d]=np.array([q*.3,1,.6])
    def chair(s,back=True,h=6.6):
        fl=s.floor; z=s.p0[2]; o=[box([0,s.sy-1.05,z+.45],[2.6,.55,3.2]),box([0,(s.sy-1.3+fl)/2,z],[.7,s.sy-1.3-fl,.7]),box([0,fl+.2,z],[3.6,.4,4.6])]
        if back: o+=[box(s.torso([0,s.root[1]+h/2+.6,-1.6*s.k-.1]),[2.2,h,.5],s.R)]
        return o
class PecDeck(SeatMachine):
    work=('chest',); cam=(26,16,(0,.4,.6),19.6,860,720); arrow=(('palm.L','palm.R'),(0,66),1)
    def pose(s,t):
        p={'curl':82}; s.seat(p); p['clav']=(-3,ang(-14,14,t)); A=(s.ua+s.fa)*.95
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0],s.sh[1]-.35,s.sh[2]+.3]); a=np.radians(ang(-4,101,t)); dr=np.array([q*np.cos(a),-.04,np.sin(a)]); p['hand'+d]=S+dr*A; inw=np.array([-q*np.sin(a),0,np.cos(a)]); p['elbow'+d]=nrm(-inw+np.array([0,-.35,0])); p['grip'+d]=(nrm(dr+inw*.1),inw)
        return p
    def props(s,f):
        o=s.chair(h=8.6); top=s.torso([0,s.root[1]+9.6,-1.9]); 
        for d,q in(('.L',1),('.R',-1)): c=f.r.info['palm'+d]; pv=np.array([q*1.3,top[1]+.3,top[2]-.2]); up=np.array([c[0],pv[1],c[2]]); o+=[cyl(c-Y*.9,c+Y*.9,.17),cyl(c+Y*.9,up,.17),cyl(up,pv,.17)]
        return o+[box([0,(top[1]+.3+s.floor)/2,top[2]-.6],[.9,top[1]+.3-s.floor,.8]),box([0,top[1]+.35,top[2]-.3],[3.2,.6,.8])]
class ChestPressMachine(SeatMachine):
    work=('chest','triceps'); cam=(52,12,(0,.1,1.2),19.6,900,720); arrow=(('palm.L',),(0,-64),1)
    def pose(s,t):
        p={'curl':85}; s.seat(p); p['clav']=(-3,ang(-12,8,t)); A=(s.ua+s.fa)*.97
        for d,q in(('.L',1),('.R',-1)):
            S=s.torso([q*s.sh[0],s.sh[1]-.5,s.sh[2]]); lo=S+np.array([q*1.35,-.55,1.55*s.k]); hi=S+np.array([-q*.1,-.25,A]); s.grip(p,d,mix(lo,hi,t),nrm(Z+Y*.05),-Y); p['elbow'+d]=np.array([q*.95,-.25,-.6])
        return p
    def props(s,f):
        o=s.chair(h=8.6); top=s.torso([0,s.root[1]+9.6,-1.9])
        for d,q in(('.L',1),('.R',-1)): c=f.r.info['palm'+d]; pv=np.array([q*3.3,top[1]+.4,top[2]+.6]); e=c+np.array([q*1.0,.0,0]); o+=[cyl(c-X*.75,e+X*q*.0+X*.0,.17),cyl(e,np.array([q*3.3,e[1]+1.2,e[2]-.5]),.17),cyl(np.array([q*3.3,e[1]+1.2,e[2]-.5]),pv,.2)]
        return o+[box([0,(top[1]+.3+s.floor)/2,top[2]-.6],[.9,top[1]+.3-s.floor,.8]),cyl([-3.5,top[1]+.4,top[2]+.6],[3.5,top[1]+.4,top[2]+.6],.22)]
ALL.update({'bench':Bench,'close-bench':CloseBench,'db-bench':DbBench,'db-incline':DbIncline,'db-fly':DbFly,'low-to-high-fly':LowHigh,'crossover':Crossover,'high-to-low-press':HighLowPress,'cable-press':StandPress,'push-up':PushUp,'chest-dip':Dip,'pec-deck':PecDeck,'chest-press-machine':ChestPressMachine,'high-to-low-fly':CableStand})
CableStand.work=('lowchest',); Incline.work=('upchest',)
