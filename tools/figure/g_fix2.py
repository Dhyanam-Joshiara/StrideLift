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
    view=(62,10); arrow=(('palm.L',),(84,0),1)
    def arms(s,p,d,S,f,t):
        u=max(0.,(t-.45)/.55); s.arm(p,d,S,(.05,-1,-.05),f+V3(ang(-.27,.12,u*u*(3-2*u)),0,0),(-1,0,0))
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
