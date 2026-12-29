"""outdoor cycling and swimming"""
import g_mobility_cardio as mc
from g_mobility_cardio import *
from g_mobility_cardio import tb,circle,seg,dashes,smo,SIDES,Cycle,SwimBench,cs
class RoadBike(Cycle):
    """a road bike: wheels turn, the road runs backwards"""
    lean=46; cam=(82,8,(0,-1.0,1.1),18.8,1060,720)
    def props(s,f):
        fl=s.floor; C=s.C; b=s.bar; H=s.H; R=2.75; rw=np.array([0,fl+R,C[2]-4.35]); fw=np.array([0,fl+R,max(C[2]+5.2,b[2]+.9)]); sad=np.array([0,H[1]-1.05*s.k,H[2]-.15]); st=sad+(C-sad)*.16; hd=np.array([0,b[1]-.75,b[2]-.55]); hl=hd+nrm(fw-hd)*1.5
        o=s.crank()+[box(sad,[1.0,.32,1.9]),tb(sad,C,.2),tb(st,hd,.19),tb(C,hl,.24),tb(C,rw,.15),tb(st,rw,.13),tb(hd,fw,.18),tb(hd,[0,b[1],b[2]],.17),cyl(b-X*1.75*s.k,b+X*1.75*s.k,.17)]
        o+=[tb(b+X*q*1.75*s.k,b+X*q*1.75*s.k+np.array([0,-.1,.75]),.17) for q in(1,-1)]
        ph=2*np.pi*s.t
        for w in(rw,fw):
            o+=[cyl(w-X*.3,w+X*.3,.3,16)]+circle(w,R,49)+circle(w,R-.32,49)
            for i in range(6): a=ph+i*np.pi/3; u=np.array([0,np.cos(a),np.sin(a)]); o+=seg(w+u*.35,w+u*(R-.32))
        return o+circle(C+X*.4,.85,25)+dashes(s,s.t*3.4*3,x=2.3,z0=-6.4,z1=8.8,gap=3.4)
class Crawl(SwimBench):
    """front crawl: one arm pulls under water, the other comes forward over it"""
    work=('lats','delts','triceps'); cam=(58,24,(0,-1.4,.4),17.0,1160,680)
    def pose(s,t):
        k=s.k; y=s.floor+5.2; s.y=y; s.t=t; roll=26*np.sin(2*np.pi*(t-.02)); p={'rootR':rot(Z,-roll)@rot(X,90),'neck':-14,'curl':12,'clav':(0,0)}; s.put_hip(p,[0,y,-2.2])
        for d,q in SIDES:
            u=np.sin(2*np.pi*3*t+(0 if q>0 else np.pi)); s.leg2(p,d,[q*.05,-.05+.13*u,-1],[q*.04,.0+.13*np.sin(2*np.pi*3*t-.9+(0 if q>0 else np.pi)),-1],toe=[0,-1,-.1],pole=[0,-1,.2]); p['footR'+d]=rot(X,158)
        A=s.ua+s.fa; ph={'.L':t%1,'.R':(t+.5)%1}; p['clav.L']=(10*np.cos(2*np.pi*ph['.L']),0); p['clav.R']=(10*np.cos(2*np.pi*ph['.R']),0); o=s.probe(p)
        for d,q in SIDES:
            u=ph[d]; pull=u<.55; S=o[d]
            if pull: a=np.radians(ang(-3,172,smo(u/.55))); e=np.sin(a); rad=A*(.97-.17*max(0,e)); side=.25+.35*max(0,e)
            else: w=smo((u-.55)/.45); a=np.radians(ang(172,357,w)); e=max(0,-np.sin(a)); rad=A*(.97-.42*e); side=.25+1.15*e
            v=np.array([q*side,-np.sin(a)*rad*(1 if pull else .62),np.cos(a)*rad]); v*=min(1.,A*.985/np.linalg.norm(v)); p['hand'+d]=S+v
            p['elbow'+d]=nrm(np.array([q*1,.5,0]) if pull else np.array([q*(1-.5*e),.3+1.4*e,-.1])); fd=nrm(v if pull else mix(v,[0,-.35,1],min(1,e*1.2))); pn=np.array([0,-np.cos(a),-np.sin(a)]) if pull else np.array([0,-1,-.1]); p['grip'+d]=(fd,nrm(pn-fd*(pn@fd)))
        return p
    def props(s,f):
        y=s.y+.35*s.k; o=[]; zs=np.linspace(-10.5,8.8,60)
        for x,a0,m in((6.6,0,(8,52)),(-6.0,1.2,(0,60)),(8.4,2.3,(20,46))): o+=[('wire',[np.array([x,y+.16*np.sin(2*np.pi*(z/3.86+2*s.t)+a0),z]) for z in zs[m[0]:m[1]]])]
        return o
ALL.update({'outdoor-cycling':RoadBike,'swim':Crawl})
