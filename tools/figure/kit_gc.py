"""own helpers for g_glutes_ham and g_core"""
from props import *
def ori(down,toe):
    """rotation of a foot: down = direction of the shin (knee -> ankle), toe = where the toes point"""
    down=nrm(down); toe=np.asarray(toe,float); toe=nrm(toe-down*(toe@down)); return frame(down,toe)@frame(-Y,Z).T
class Kit(Ex):
    def Rm(s,p): return p.get('rootR',np.eye(3))
    def T(s,p,v):
        """rest point of the pelvis block -> world"""
        return s.Rm(p)@(np.asarray(v,float)-s.root)+p.get('root',s.root)
    def hipw(s,p,d): q=1 if d=='.L' else -1; return s.T(p,[q*s.hip[0],s.hip[1],s.hip[2]])
    def put_hip(s,p,H):
        """place the pelvis so that the middle between the hip joints is at H"""
        p['root']=np.asarray(H,float)-s.Rm(p)@(np.array([0,s.hip[1],s.hip[2]])-s.root)
    def probe(s,p):
        """pose with dummy limbs: shoulders, head, transforms"""
        q=dict(p)
        for d,g in(('.L',1),('.R',-1)):
            q.setdefault('hand'+d,[g*4,-3,0]); q.setdefault('elbow'+d,[g,0,-1]); q.setdefault('foot'+d,[g,s.ank,0]); q.setdefault('knee'+d,[0,0,1])
        s.r.pose(q); R,t=s.r.T['head']; o=dict(head=R@s.j['head']+t,hR=R,ht=t)
        for d in('.L','.R'): o[d]=s.r.info['shoulder'+d].copy()
        o['mid']=(o['.L']+o['.R'])/2; R,t=s.r.T['s1']; o['s1R']=R; o['s1t']=t; return o
    def leg2(s,p,d,td,sd,toe=None,pole=None):
        """leg by the directions of thigh and shin"""
        H=s.hipw(p,d); td=nrm(td); sd=nrm(sd); K=H+td*s.leg; F=K+sd*s.shin; pl=K-(H+F)/2
        if np.linalg.norm(pl)<.15: pl=np.asarray(pole if pole is not None else s.Rm(p)@Z,float)
        elif pole is not None: pl=np.asarray(pole,float)
        p['foot'+d]=F; p['knee'+d]=nrm(pl); p['footR'+d]=ori(sd,toe if toe is not None else s.Rm(p)@Z); return F
    def legto(s,p,d,F,pole,toe=None):
        p['foot'+d]=np.asarray(F,float); p['knee'+d]=nrm(pole)
        if toe is not None: p['footR'+d]=rot(Y,toe)
    def arm2(s,p,d,S,ud,fd,palm,pole=None):
        """arm by the directions of upper arm and forearm"""
        ud=nrm(ud); fd=nrm(fd); E=S+ud*s.ua; W=E+fd*s.fa; pl=E-(S+W)/2
        if np.linalg.norm(pl)<.12 or pole is not None: pl=np.asarray(pole if pole is not None else -s.Rm(p)@Z,float)
        p['hand'+d]=W; p['elbow'+d]=nrm(pl); pn=np.asarray(palm,float); p['grip'+d]=(fd,nrm(pn-fd*(pn@fd))); return W
    def reach(s,p,d,W,pole,fd,palm):
        fd=nrm(fd); pn=np.asarray(palm,float); p['hand'+d]=np.asarray(W,float); p['elbow'+d]=nrm(pole); p['grip'+d]=(fd,nrm(pn-fd*(pn@fd)))
SIDES=(('.L',1),('.R',-1))
def cush(c,sz,R=np.eye(3)): return box(c,sz,R)
def stand_(x,z,top,fl,w=.5): return [box([x,(top+fl)/2,z],[w,top-fl,w]),box([x,fl+.2,z],[w*3,.4,w*5])]
def fours(s,p,knee=.55,flat=True):
    k=s.k; yh=s.floor+s.leg+knee*k; ys=s.floor+(s.ua+s.fa)*.975+.5*k; T=s.sh[1]-s.hip[1]; th=np.degrees(np.arcsin(np.clip((ys-yh)/T,-.6,.6))); p['rootR']=rot(X,90-th); p['neck']=-22; p['curl']=10; p['clav']=(0,8)
    s.put_hip(p,[0,yh,-1.8*k]); o=s.probe(p)
    for d,q in SIDES:
        S=o[d]; s.grip(p,d,np.array([q*abs(S[0])*1.04,s.floor+.3,S[2]+.35]),Z,-Y); p['elbow'+d]=np.array([q*.3,0,-1])
        s.leg2(p,d,[q*.03,-1,0],[0,-.03,-1],toe=[0,-1,0]); p['footR'+d]=rot(X,160)
    return o
