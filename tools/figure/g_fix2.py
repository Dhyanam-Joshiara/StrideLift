"""after the test users: clearer pushdowns and cable presses"""
from g_cable_band import *
import m_chest,m_upper
import g_cable_band as gc
class BarPush(gc.PushBase):
    """straight bar, palms down"""
    view=(84,10)
    def arms(s,p,d,S,f,t): s.arm(p,d,S,(.05,-1,-.05),f+V3(.05,0,0),(0,-f[2],f[1]))
    def gear(s,f): u=s.pul(); return s.bar(f,u,1.0)+s.station(u,(0,0,1))
class RopePush(gc.PushBase):
    """rope: hands together, ends apart at the bottom"""
    view=(48,12); arrow=(('palm.L',),(84,0),1)
    def arms(s,p,d,S,f,t):
        th=np.radians(ang(100,20,t)); f=V3(0,-np.cos(th),np.sin(th)); u=max(0.,(t-.45)/.55); u=u*u*(3-2*u); g=1 if d=='.L' else -1
        s.arm(p,d,S,(.05,-1,-.05),f+V3(ang(-.27,.05,u),0,0),(-1,-.55*np.sin(th),-.55*np.cos(th)))   # palms a little down
    def gear(s,f): u=s.pul(); return s.rope(f,u,1.7)+s.station(u,(0,0,1))
class StandPress2(m_chest.StandPress):
    """both pulleys behind the back, hands press straight forward"""
    work=('chest',); cam=(62,14,(0,.4,-.4),22.0,1060,720); arrow=(('palm.L',),(0,-70),1); lo=(-.7,.55); hi=(-.3,4.9)
    def props(s,f):
        o=[]
        for d,q in(('.L',1),('.R',-1)):
            c=f.r.info['palm'+d]; pul=np.array([q*3.7*s.k,s.sh[1]-.6,-6.6]); u=nrm(pul-c); ring=c+u*.95; fd,pn=s.p['grip'+d]; ax=nrm(np.cross(fd,pn)); fl=s.floor; top=s.sh[1]+4.2
            o+=[cyl(c-ax*.62,c+ax*.62,.16),('wire',[c-ax*.6,ring]),('wire',[c+ax*.6,ring]),('wire',[ring,pul]),box([pul[0],(top+fl)/2,-7.2],[.6,top-fl,.6]),cyl(pul-X*.16,pul+X*.16,.55,28),box([pul[0],fl+.2,-7.2],[2.6,.4,2.0])]
        return o+[box([0,top+.1,-7.2],[7.4*s.k+.6,.45,.6])]
class Cross2(gc.CrossBody): view=(38,9)
ALL.update({'bar-pushdown':BarPush,'rope-pushdown':RopePush,'cable-press':StandPress2,'cable-cross-body-triceps-extension':Cross2})
import g_back,m_legs,g_core
class ScapPush2(g_back.ScapPush):
    """arms stay straight: the body rises exactly as far as the shoulder blades move"""
    def pose(s,t):
        p=g_back.ScapPush.pose(s,t); a0=np.array([0,s.floor+1.28,-5.6]); T=s.sh[1]-s.ank; A=(s.ua+s.fa)*.998; lo,hi=8.,40.
        for _ in range(22):
            th=np.radians((lo+hi)/2); p['rootR']=rot(X,90-np.degrees(th)); p['root']=a0+p['rootR']@np.array([0,s.root[1]-s.ank,0]); s.r.pose(p); S=s.r.info['shoulder.L']; d=np.linalg.norm(S-p['hand.L'])
            if d<A: lo=np.degrees(th)
            else: hi=np.degrees(th)
        return p
class HangRaise2(m_legs.HangRaise):
    """legs straight from the hip to the foot"""
    def pose(s,t):
        p=m_legs.HangRaise.pose(s,t); th=np.radians(ang(4,93,t)); L=(s.leg+s.shin)*.997
        for d,q in(('.L',1),('.R',-1)):
            H=p['root']+p['rootR']@(s.j['upperleg01'+d]-s.root); p['foot'+d]=H+nrm(np.array([q*.02,-np.cos(th),np.sin(th)]))*L; p['footR'+d]=rot(X,34-np.degrees(th))
        return p
class BirdDog2(g_core.BirdDog): work=('abs','obliques','erectors','glutes')
ALL.update({'scapular-push-up':ScapPush2,'hanging-leg-raise':HangRaise2,'bird-dog':BirdDog2})

import m_upper as _mu; ALL['dumbbell-shrug']=_mu.Shrug
