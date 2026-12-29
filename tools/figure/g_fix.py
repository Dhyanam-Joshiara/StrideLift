"""three exercises that shared the drawing of another one"""
import g_kettle_power as kp
from g_kettle_power import *
from g_kettle_power import key,SH,V,put,free,base,rackpos,lockpos,RACKD,LOCKD,REG
from g_back import Inverted
class HighPull(Ex):
    """hips back, snap up, elbows high until the bar is at the chest"""
    work=('traps','delts','glutes'); cam=(48,8,(0,.4,.3),21.6,900,720); arrow=(('bar',),(-215,0),1); w=1.75
    def pose(s,t):
        k=s.k; p={'curl':85}; lean=key(t,(0,38),(.4,2),(.55,-5),(1,0)); base(s,p,key(t,(0,.93),(.4,.985),(.55,.997),(1,.99)),lean,key(t,(0,-1.7),(.4,.1),(1,0)),1.15,12); p['neck']=-lean*.45
        p['clav']=(key(t,(0,-3),(.4,2),(.6,14),(1,16)),key(t,(0,0),(1,-4))); S=(SH(s,p,1)+SH(s,p,-1))/2; A=s.ua+s.fa; w=s.w*k; hz=p['root'][2]
        dn=A*.95; c=key(t,(0,S+V(0,-dn,.25*k)),(.4,V(0,S[1]-dn*.985,hz+1.35*k)),(.6,V(0,S[1]-dn*.72,hz+1.75*k)),(1,V(0,S[1]-1.15*k,hz+2.0*k))); s.bar=c
        for d,q in(('.L',1),('.R',-1)):
            put(s,p,d,c+X*q*w,nrm(key(t,(0,V(0,-1,0)),(.4,V(0,-1,.05)),(1,V(-q*.45,-.75,.25)))),-Z,key(t,(0,V(q*.7,0,-1)),(.4,V(q*.9,.1,-.7)),(.65,V(q*1,.4,-.3)),(1,V(q*1,.6,-.2))))
        return p
    def props(s,f): return barbell(s.bar,X,r=1.6)
class KbPushPress(kp.SideMil):
    """a short dip of the knees, then legs and arm push together"""
    work=('delts','triceps','quads')
    def pose(s,t):
        k=s.k; p={'curl':85,'neck':-4}; base(s,p,key(t,(0,.99),(.34,.875),(.58,.995),(1,.99)),key(t,(0,0),(.34,2),(.6,-2),(1,0)),0,1.25,12); u=key(t,(0,0.),(.44,0.),(1,1.)); u=float(u); p['clav.R']=(ang(0,16,u),0); p['clav.L']=(0,0)
        c=mix(rackpos(s,p,-1),lockpos(s,p,-1,.9),u)+V(-.8*np.sin(np.pi*u)*k,0,0); s.bar=c; s.dr=nrm(mix(RACKD(-1),LOCKD(-1),u))
        put(s,p,'.R',c,nrm(mix(V(.35,1,.1),V(0,1,0),u)),nrm(mix(V(1,0,-.25),V(.4,0,1),u)),mix(V(-.25,-1,.1),V(-1,0,.1),u)); free(s,p,'.L',.55,.1); return p
s_=open('g_back.py').read(); i=s_.index('class Inverted(Ex):'); j=s_.index('\nclass ',i+5); src=s_[i:j]; assert src.count('w=2.45*k')==1
import g_back; ns=dict(vars(g_back)); exec(src.replace('class Inverted(Ex)','class WideRow(Ex)').replace('w=2.45*k','w=3.35*k'),ns); WideRow=ns['WideRow']
ns=dict(vars(g_back)); exec(src.replace('w=2.45*k','w=1.85*k'),ns); Narrow=ns['Inverted']
ALL.update({'kettlebell-high-pull':HighPull,'kettlebell-push-press':KbPushPress,'wide-row':WideRow,'inverted-row':Narrow})
