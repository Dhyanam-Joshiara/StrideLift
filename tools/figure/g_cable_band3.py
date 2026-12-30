from g_cable_band2 import *
# =================== legs and glutes, standing ===================
class PullThrough(C):
    """facing away from a low pulley, rope between the legs"""
    work=('glutes','hams'); view=(70,9); arrow=(('hip',),(130,-20),1)
    def pose(s,t):
        lean=ang(62,2,t); R=rot(X,lean); p={'rootR':R,'neck':ang(-26,0,t),'spine':ang(-4,0,t),'curl':86}; s.stand(p,1.75,0,18); hz=ang(-2.1,.1,t)*s.k; L=(s.leg+s.shin)*ang(.93,.985,t); p['root']=V3(0,s.ank+np.sqrt(L*L-hz*hz)+(s.root[1]-s.hip[1]),hz); S=s.sho(p)
        H=s.hipj(p,'.L'); lo=V3(0,H[1]-1.9,H[2]+1.0); hi=V3(0,p['root'][1]+.35,p['root'][2]+1.55*s.k); s.c=mix(lo,hi,t)
        for d,g in(('.L',1),('.R',-1)): c=s.c+V3(g*.45,0,0); dr=nrm(c-S[d]); s.grip(p,d,c,dr,V3(-g,0,0)); p['elbow'+d]=V3(g,0,-.2)
        return p
    def gear(s,f): u=V3(0,s.floor+1.1,-7.6); return s.rope(f,u,1.7)+s.station(u,(0,0,-1))
class CableRdl(C):
    """facing the low pulley, straight bar"""
    work=('hams','glutes'); view=(68,9); arrow=(('palm.L',),(84,0),0)
    def pose(s,t):
        lean=ang(2,66,t); R=rot(X,lean); p={'rootR':R,'neck':ang(0,-26,t),'spine':ang(0,-4,t),'curl':86}; s.stand(p,1.15,0,8); hz=ang(0,-2.3,t)*s.k; L=(s.leg+s.shin)*ang(.99,.95,t); p['root']=V3(0,s.ank+np.sqrt(L*L-hz*hz)+(s.root[1]-s.hip[1]),hz); S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)):
            zt=ang(1.5*s.k,1.15,t); A=(s.ua+s.fa)*.96; dz=np.clip(zt-S[d][2],-A*.8,A*.8); c=V3(g*1.6*s.k,S[d][1]-np.sqrt(A*A-dz*dz)-.6,zt); s.grip(p,d,c,nrm(V3(0,-1,dz/A)),-Z); p['elbow'+d]=V3(g*.3,0,-1)
        return p
    def gear(s,f): u=V3(0,s.floor+1.0,6.4); return s.bar(f,u,.8,.8)+s.station(u,(0,0,1))
class CableSquat(C):
    work=('quads','glutes','adductors'); view=(56,11); arrow=(('hip',),(150,0),0)
    def pose(s,t):
        k=s.k; p={'rootR':rot(X,ang(3,27,t)),'neck':ang(0,-18,t),'curl':86}; s.stand(p,2.35*k,0,34); top=np.sqrt((s.leg+s.shin-.2)**2-(2.35*k-s.hip[0])**2); y=s.ank+ang(top,s.shin*.92,t)+(s.root[1]-s.hip[1]); p['root']=V3(0,y,ang(0,-1.6,t)*k); S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)):
            c=V3(g*.45,S[d][1]-(s.ua+s.fa)*.92-.5,ang(1.6,1.7,t)*k); s.grip(p,d,c,nrm(c-S[d]),V3(-g,0,-.3)); p['elbow'+d]=V3(g,0,-.3)
        return p
    def gear(s,f): u=V3(0,s.floor+.8,5.8); return s.rope(f,u,1.6)+s.station(u,(0,0,1))
class Adduction(C):
    """working leg next to the machine, pulled across"""
    work=('adductors',); view=(8,9); arrow=(('ankle.L',),(10,40),1)
    def pose(s,t):
        p={'curl':80,'side':0}; a=np.radians(ang(30,-11,t)); hy=s.floor+.82+(s.leg+s.shin)*.985; p['root']=V3(0,hy+(s.root[1]-s.hip[1]),0); p['rootR']=rot(X,3)
        p['foot.R']=V3(-1.0,s.ank,0); p['knee.R']=V3(-.1,0,1); p['footR.R']=rot(Y,-8)
        H=s.hipj(p,'.L'); d=V3(np.sin(a),-np.cos(a),.02+.2*np.clip(t*2-1,0,1)); d=nrm(d); A=H+d*(s.leg+s.shin)*.975; A[1]=max(A[1],s.ank+.15); p['foot.L']=A; p['knee.L']=V3(0,0,1); p['footR.L']=rot(Z,np.degrees(a))
        S=s.sho(p); s.grip(p,'.L',V3(3.7,s.H(.82),.3),V3(1,0,.1),V3(0,-1,0)); p['elbow.L']=V3(0,-1,-.4); s.on_hip(p,'.R'); return p
    def gear(s,f):
        a=f.r.info['ankle.L']+Y*.25; u=V3(7.0,s.floor+.9,-.2); fl=s.floor
        return s.cuff(a)+[('wire',[a+V3(.55,0,0),u])]+s.station(u,(1,0,0))+[cyl([3.7,s.H(.82),-.8],[3.7,s.H(.82),.9],.17),cyl([3.7,s.H(.82),-.8],[3.7,fl,-.8],.17),box([3.7,fl+.15,-.6],[1.4,.3,1.8])]
class Abduction(C):
    """working leg away from the machine, lifted out"""
    work=('abductors','glutes'); view=(8,9); arrow=(('ankle.L',),(46,50),1); band_=False
    def pose(s,t):
        a=np.radians(ang(-9,36,t)); hy=s.floor+.82+(s.leg+s.shin)*.985; p={'curl':80,'root':V3(0,hy+(s.root[1]-s.hip[1]),0),'rootR':rot(Z,ang(0,3,t)),'side':ang(0,-3,t)}
        p['foot.R']=V3(-1.0,s.ank,0); p['knee.R']=V3(-.1,0,1); p['footR.R']=rot(Y,-8)
        H=s.hipj(p,'.L'); d=nrm(V3(np.sin(a),-np.cos(a),.2*(1-t))); A=H+d*(s.leg+s.shin)*.975; A[1]=max(A[1],s.ank+.12); p['foot.L']=A; p['knee.L']=V3(.1,0,1); p['footR.L']=rot(Z,np.degrees(a)*.8)
        S=s.sho(p); s.grip(p,'.R',V3(-3.5,s.H(.82),.3),V3(-1,0,.1),V3(0,-1,0)); p['elbow.R']=V3(0,-1,-.4); s.on_hip(p,'.L'); return p
    def rail(s):
        fl=s.floor; y=s.H(.82); return [cyl([-3.5,y,-.8],[-3.5,y,.9],.17),cyl([-3.5,y,-.8],[-3.5,fl,-.8],.17),box([-3.5,fl+.15,-.6],[1.4,.3,1.8])]
    def gear(s,f):
        a=f.r.info['ankle.L']+Y*.25; u=V3(-6.4,s.floor+.9,.9)
        return s.cuff(a)+[('wire',[a+V3(-.4,0,.35),u])]+s.station(u,(-1,0,0))+s.rail()
class BandAbduction(Abduction):
    def gear(s,f):
        a=f.r.info['ankle.L']+Y*.2; b=f.r.info['ankle.R']+Y*.2; return s.cuff(a,.6)+s.cuff(b,.6)+s.band(a+V3(-.55,0,.2),b+V3(.55,0,.2),wide=.24)+s.rail()
class HipExt(C):
    """facing the machine, leg straight back"""
    work=('glutes','hams'); view=(80,9); arrow=(('ankle.L',),(20,62),1); band_=False
    def pose(s,t):
        p={'curl':84,'rootR':rot(X,ang(12,24,t)),'neck':-10}; hy=s.floor+.82+(s.leg+s.shin)*.98; p['root']=V3(0,hy+(s.root[1]-s.hip[1]),0)
        p['foot.R']=V3(-.9,s.ank,.1); p['knee.R']=V3(0,0,1); p['footR.R']=rot(Y,-6)
        a=np.radians(ang(8,-40,t)); H=s.hipj(p,'.L'); d=V3(0,-np.cos(a),np.sin(a)); A=H+d*(s.leg+s.shin)*.975; A[1]=max(A[1],s.ank+.25); p['foot.L']=A; p['knee.L']=V3(0,0,1); p['footR.L']=rot(X,-np.degrees(a)*.7)
        S=s.sho(p)
        for d_,g in(('.L',1),('.R',-1)): s.grip(p,d_,V3(g*1.6,s.H(.86),4.45),V3(0,-.2,1),V3(-g,0,0)); p['elbow'+d_]=V3(g*.4,-1,-.2)
        return p
    def frame_(s,z):
        fl=s.floor; y=s.H(.86); return [cyl([-2.2,y,z],[2.2,y,z],.17)]+[cyl([q*2.2,y,z],[q*2.2,fl,z],.17) for q in(1,-1)]
    def gear(s,f):
        a=f.r.info['ankle.L']+Y*.25; u=V3(.9,s.floor+.9,5.4)
        return s.cuff(a)+[('wire',[a+V3(0,0,.55),u])]+s.station(u,(0,0,1))+s.frame_(4.45)
class BandKickback(HipExt):
    def gear(s,f):
        a=f.r.info['ankle.L']+Y*.25; u=V3(.9,s.floor+.7,5.6)
        return s.cuff(a,.6)+s.band(a+V3(0,0,.6),u)+s.post(.9,6.1,s.floor+2.4,u)+s.frame_(4.45)
class SeatedAbduction(C):
    work=('abductors','glutes'); view=(38,24); arrow=(('knee.L',),(10,-62),1)
    def pose(s,t):
        p={'curl':70,'rootR':rot(X,6),'neck':-4}; s.sy=s.ank+s.shin*.98; p['root']=V3(0,s.sy+.35,-1.0); w=ang(1.15,2.9,t)*s.k
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*ang(1.25,2.2,t)*s.k,s.ank,s.leg-1.4); p['footR'+d]=rot(Y,g*ang(5,24,t)); p['knee'+d]=V3(g*ang(.05,1.4,t),1,.5)
        S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)): s.grip(p,d,V3(g*1.9*s.k,s.sy-.3,-1.1),V3(0,-1,.1),V3(-g,0,0)); p['elbow'+d]=V3(g*.4,0,-1)
        return p
    def gear(s,f):
        a,b=f.r.info['knee.L'],f.r.info['knee.R']; fl=s.floor; h=s.hipj(s.p,'.L'); h2=s.hipj(s.p,'.R'); A=mix(a,h,.18)+Y*.05; B=mix(b,h2,.18)+Y*.05
        return loopband(A,B,.62)+[box([0,s.sy-1.05,-1.2],[4.6,.55,2.4])]+[box([q*1.8,(s.sy-1.3+fl)/2,-1.2],[.45,s.sy-1.3-fl,1.8]) for q in(1,-1)]
class BandSquat(SquatBase,C):
    work=('quads','glutes'); view=(32,9); arrow=(('hip',),(150,0),0)
    def pose(s,t):
        p={'curl':60}; s.w=1.6; s.out=22; SquatBase.base(s,p,t); S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)):
            c=s.T_([g*.35,s.sh[1]-1.9*s.k,s.sh[2]+2.3*s.k]); s.grip(p,d,c,nrm(V3(-g*.8,.5,.4)),V3(-g,-.2,-.2)); p['elbow'+d]=V3(g*.7,-1,0)
        return p
    def gear(s,f):
        a,b=f.r.info['knee.L'],f.r.info['knee.R']; h=s.hipj(s.p,'.L'); h2=s.hipj(s.p,'.R'); return loopband(mix(a,h,.2),mix(b,h2,.2),.62)
class BandCalf(C):
    work=('calves',); view=(118,8); arrow=(('shoulder.L',),(96,0),1)
    def pose(s,t):
        a=ang(0,42,t); p={'curl':85}
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*.95,s.ank+np.sin(np.radians(a))*2.0,1.35-np.cos(np.radians(a))*1.35); p['footR'+d]=rot(X,a); p['toe'+d]=-a; p['knee'+d]=V3(g*.1,0,1)
        p['root']=V3(0,p['foot.L'][1]+(s.leg+s.shin)*.992+(s.root[1]-s.hip[1]),p['foot.L'][2]+.1); p['clav']=(-2,0); S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)): c=S[d]+V3(g*.55,-.35,1.45); s.grip(p,d,c,V3(0,.9,.2),V3(0,0,-1)); p['elbow'+d]=nrm(V3(g*.5,-1,.35))
        return p
    def gear(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; y=s.floor+.1
        return s.band(a+V3(.1,-.3,.2),V3(1.55,y+.3,1.4),V3(.95,y,1.5),V3(-.95,y,1.5),V3(-1.55,y+.3,1.4),b+V3(-.1,-.3,.2))
class BandCurl(C):
    """one arm after the other"""
    work=('biceps',); view=(30,8); cyclic=True; arrow=None
    def pose(s,t):
        p={'curl':85}; s.up(p,1.25,0,12,.14); p['clav']=(-3,-4); S=s.sho(p); w=np.sin(2*np.pi*t)
        for d,u in(('.L',max(0,w)**2),('.R',max(0,-w)**2)):
            th=np.radians(ang(12,140,u**.8 if u>0 else 0)); s.arm(p,d,S[d],(.12,-1,.04),(.2-.08*u,-np.cos(th),np.sin(th)),(0,np.sin(th),np.cos(th)))
        return p
    def gear(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; y=s.floor+.12; l=s.p['foot.L']; r=s.p['foot.R']
        return s.band(a,V3(l[0]+.2,y,l[2]+.8),V3(r[0]-.2,y,r[2]+.8),b)
# =================== floor work with bands ===================
def knees(s,f,fr=.2):
    a,b=f.r.info['knee.L'],f.r.info['knee.R']; return mix(a,s.hipj(s.p,'.L'),fr),mix(b,s.hipj(s.p,'.R'),fr)
class BandBridge(C):
    work=('glutes','hams'); view=(58,17); arrow=(('hip',),(0,-84),1)
    def pose(s,t):
        G=GluteBridge(s.f); p=G.pose(t)
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=p['foot'+d]+V3(g*.15,0,0); p['knee'+d]=V3(g*.55,1,.25)
        return p
    def gear(s,f): A,B=knees(s,f,.18); return loopband(A,B,.62)+s.mat(-7.5,4.6)
    def pose_(s): pass
class BandThrust(C):
    work=('glutes','hams'); view=(60,14); arrow=(('hip',),(0,-96),1)
    def pose(s,t):
        H=HipThrust(s.f); H.bar_=False; p=H.pose(t); s.by=H.by; s.bz=p['root'][2]
        for d,g in(('.L',1),('.R',-1)): p['hand'+d]=V3(g*3.0*s.k,s.by+.75,-4.2); p['elbow'+d]=V3(g*.6,.2,-1); p['grip'+d]=(nrm(V3(g*.6,0,-1)),V3(0,-1,0))
        return p
    def gear(s,f):
        fl=s.floor; y=s.by; R=s.p['rootR']; H=s.p['root']; top=H+R@V3(0,-.3,1.75*s.k); o=[box([0,y,-4.3],[7.6,.6,2.6])]+[box([q*2.6,(y-.3+fl)/2,-4.3],[.5,y-.3-fl,1.7]) for q in(1,-1)]
        V=s.f.r.pose(s.p); z=top[2]; P=[]
        for x in (1.6,1.1,.55,0,-.55,-1.1,-1.6):
            m=(np.abs(V[:,0]-x*s.k)<.28)&(np.abs(V[:,2]-z)<.3); P.append(V3(x*s.k,V[m][:,1].max()+.16 if m.any() else top[1],z))
        o+=s.band(V3(2.9,fl+.1,z),*P,V3(-2.9,fl+.1,z),wide=.36)
        return o+[box([q*2.9,fl+.2,z],[.7,.4,.9]) for q in(1,-1)]
class FrogPump(C):
    work=('glutes','hams'); view=(34,34); arrow=(('hip',),(0,-90),1)
    def pose(s,t):
        p={'curl':60,'neck':ang(14,26,t)}; k=s.k; T=s.sh[1]-.6*k-s.root[1]; back=V3(0,s.floor+1.05*k,-2.6); a=np.radians(ang(2,27,t)); u=V3(0,np.sin(a),np.cos(a)); R=rot(X,-90-np.degrees(a)); p['rootR']=R; p['root']=back+u*T
        H=s.hipj(p,'.L'); z=p['root'][2]+s.leg*.62+1.0
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*.55,s.floor+.62,z); p['footR'+d]=rot(Z,g*62)@rot(Y,g*12); p['knee'+d]=V3(g*1,.3,.15)
        S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)): p['hand'+d]=V3(g*2.7*k,s.floor+.45,S[d][2]+3.4); p['elbow'+d]=V3(g,.2,0); p['grip'+d]=(Z.copy(),-Y)
        return p
    def gear(s,f): A,B=knees(s,f,.16); u=nrm(A-B); return s.band(A+u*.45+Y*.3,B-u*.45+Y*.3,wide=.36)+s.mat(-7.0,4.8,3.2)
class Clamshell(C):
    """on the right side, top (left) knee opens like a shell"""
    work=('abductors','glutes'); view=(46,22); arrow=(('knee.L',),(44,-52),1)
    def pose(s,t):
        k=s.k; p={'curl':30,'side':0}; R=rot(Z,90); p['rootR']=R; p['root']=V3(0,s.floor+1.25*k,0); p['neck']=0; p['spine']=0
        HL=s.hipj(p,'.L'); HR=s.hipj(p,'.R'); 
        K=HR+nrm(V3(.82,-.04,.57))*s.leg; AR=K+nrm(V3(.4,.0,-.92))*s.shin; AR[1]=s.floor+.55; p['foot.R']=AR; p['knee.R']=V3(.2,0,1); p['footR.R']=rot(Z,90)@rot(X,20)
        AL=AR+V3(-.05,.55,.0); ax=nrm(AL-HL); mid=HL+ax*((AL-HL)@ax); K0=HL+nrm(V3(.82,-.1,.57))*s.leg; v=K0-mid; v=v-ax*(v@ax); w=nrm(np.cross(ax,v)); w=w if w[1]>0 else -w; a=np.radians(ang(0,52,t)); pole=nrm(v)*np.cos(a)+w*np.sin(a)
        p['foot.L']=AL; p['knee.L']=pole; p['footR.L']=rot(Z,90)@rot(X,20)
        S=s.sho(p); hd=s.T(p,s.j['head'])
        p['hand.R']=V3(S['.R'][0]-s.fa*.55,s.floor+.45,S['.R'][2]+1.6); p['elbow.R']=V3(-1,-.2,0); p['grip.R']=(nrm(V3(-.3,0,1)),-Y)
        s.arm_to=None; p['hand.L']=V3(S['.L'][0]+1.6,s.floor+.6,S['.L'][2]+1.9); p['elbow.L']=V3(0,1,.3); p['grip.L']=(nrm(V3(.2,-.5,1)),-Y); return p
    def gear(s,f):
        A,B=knees(s,f,.18); u=nrm(A-B); return [('wire',[A+u*.5,B-u*.5]),('wire',[A+u*.5+X*.35,B-u*.5+X*.35])]+s.mat_side()
    def mat_side(s): fl=s.floor; return [('wire',[[-7.5,fl,-2],[6.5,fl,-2],[6.5,fl,4],[-7.5,fl,4],[-7.5,fl,-2]])]
class DonkeyKick(C):
    work=('glutes','hams'); view=(78,11); arrow=(('ankle.L',),(-20,-66),1)
    def pose(s,t):
        p={}; S=s.allfours(p,0,1.0); a=np.radians(ang(0,96,t)); H=s.hipj(p,'.L'); K=H+nrm(V3(.02,-np.cos(a),-np.sin(a)))*s.leg; b=np.radians(ang(-90,6,t)); A=K+V3(0,np.cos(b),np.sin(b))*s.shin if t>0 else p['foot.L']
        if t>0: p['foot.L']=A; p['knee.L']=nrm(K-(H+A)/2); p['footR.L']=rot(X,ang(82,0,t)) if t<1 else rot(X,0)
        return p
    def gear(s,f):
        a=f.r.info['ankle.L']; h=f.r.info['palm.L']; h2=f.r.info['palm.R']; u=nrm(a-f.r.info['knee.L']); R=s.p['footR.L']; sole=a+R@V3(0,-.55,.75)
        return s.band(sole,h+Y*.15,wide=.22)+s.mat(-7.0,6.0)
class FireHydrant(C):
    work=('abductors','glutes'); view=(166,16); arrow=(('knee.L',),(-20,-66),1)
    def pose(s,t):
        p={}; S=s.allfours(p,0,1.05); a=np.radians(ang(0,66,t)); H=s.hipj(p,'.L'); d=V3(np.sin(a),-np.cos(a),.08); K=H+nrm(d)*s.leg; A=K+V3(.1*t,0,-1)*s.shin*.985
        if t>0: A[1]=max(A[1],s.floor+.72); p['foot.L']=A; p['knee.L']=nrm(K-(H+A)/2)
        return p
    def gear(s,f): A,B=knees(s,f,.16); u=nrm(A-B); return s.band(A+u*.5+Y*.1,B-u*.5+Y*.1,wide=.3)+s.mat(-6.0,6.0)
class Nordic(C):
    """kneeling, ankles held, body straight from knee to head, band from high behind"""
    work=('hams',); view=(78,9); arrow=(('shoulder.L',),(10,-70),1)
    def pose(s,t):
        k=s.k; a=np.radians(ang(2,60,t)); K0=s.floor+.95; u=V3(0,np.cos(a),np.sin(a)); R=rot(X,np.degrees(a)); p={'rootR':R,'neck':ang(0,-14,t),'curl':20}; kz=-1.2; H=V3(0,K0,kz)+u*s.leg; p['root']=H-R@(V3(0,s.hip[1],s.hip[2])-s.root)
        for d,g in(('.L',1),('.R',-1)): p['foot'+d]=V3(g*1.0,s.floor+.8,kz-s.shin*.99); p['footR'+d]=rot(X,80); p['knee'+d]=V3(0,-.3,1)
        S=s.sho(p)
        for d,g in(('.L',1),('.R',-1)):
            lo=S[d]+V3(g*.1,-2.0,1.7*k); hi=V3(g*1.5,max(s.floor+.6,S[d][1]-2.9),S[d][2]+2.4); c=mix(lo,hi,max(0,t-.3)/.7); p['hand'+d]=c; p['elbow'+d]=V3(g*.6,-.6,-.5); p['grip'+d]=(nrm(mix((0,.8,.6),(0,.2,1),t)),nrm(mix((0,-.3,1),(0,-1,.1),t)))
        s.R=R; return p
    def gear(s,f):
        fl=s.floor; R=s.R; c=s.p['root']+R@V3(0,2.55*s.k,.9*s.k); h=V3(0,s.floor+11.0,-5.2); a=s.p['foot.L']; z=a[2]+.15
        o=s.band(c,h,wide=.3)+s.band(c+R@V3(1.0,0,-.1),c,c+R@V3(-1.0,0,-.1),wide=.3)+s.post(0,-5.9,h[1]+.8,h)
        return o+[box([0,fl+.25,-1.3],[3.6,.5,2.2]),cyl([-2.0,a[1]+.85,z],[2.0,a[1]+.85,z],.42),cyl([-2.3,a[1]+.85,z],[-2.3,fl,z],.17),cyl([2.3,a[1]+.85,z],[2.3,fl,z],.17),cyl([-2.3,a[1]+.85,z],[2.3,a[1]+.85,z],.13),box([0,fl+.15,z],[5.4,.3,.8])]
ALL.update({'cable-pull-through':PullThrough,'cable-romanian-deadlift':CableRdl,'cable-squat':CableSquat,'cable-standing-hip-adduction':Adduction,'cable-standing-hip-abduction':Abduction,'banded-standing-hip-abduction':BandAbduction,'cable-kickback':HipExt,'banded-kickback':BandKickback,'banded-seated-hip-abduction':SeatedAbduction,'banded-squat':BandSquat,'band-calf-raise':BandCalf,'band-biceps-curl':BandCurl,
 'banded-glute-bridge':BandBridge,'banded-hip-thrust':BandThrust,'banded-frog-pump':FrogPump,'banded-clamshell':Clamshell,'banded-donkey-kick':DonkeyKick,'banded-fire-hydrant':FireHydrant,'nordic-hamstring-curl':Nordic})
