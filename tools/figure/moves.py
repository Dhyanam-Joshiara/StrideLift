from figure import *
X=np.array([1.,0,0]);Y=np.array([0,1.,0]);Z=np.array([0,0,1.])
def mix(a,b,t): return np.asarray(a,float)*(1-t)+np.asarray(b,float)*t
def ang(a,b,t): return a+(b-a)*t
class Ex:
    def __init__(s,fig): s.f=fig; s.r=fig.r; s.j=fig.r.j; j=s.j; s.sh=j['upperarm01.L']; s.ua=s.r.L('upperarm01.L','lowerarm01.L'); s.fa=s.r.L('lowerarm01.L','wrist.L'); s.leg=s.r.L('upperleg01.L','lowerleg01.L'); s.shin=s.r.L('lowerleg01.L','foot.L'); s.ank=j['foot.L'][1]; s.floor=s.ank-(.82); s.hl=s.r.L('wrist.L','finger3-1.L'); s.k=1 if fig.sex=='male' else .86; s.root=j['root']; s.hip=j['upperleg01.L']
    def wrist(s,c,fd,pn): return np.asarray(c)-nrm(fd)*s.hl*.95-nrm(pn)*.32
    def grip(s,p,d,c,fd,pn): fd=nrm(fd); pn=nrm(np.asarray(pn,float)-np.dot(pn,fd)*fd); p['hand'+d]=s.wrist(c,fd,pn); p['grip'+d]=(fd,pn)
    def stand(s,p,w=1.35,z=0,out=16,zl=None):
        for d,q in(('.L',1),('.R',-1)):
            zz=z if zl is None else zl[0 if q>0 else 1]; p['foot'+d]=np.array([q*w,s.ank,zz]); p['footR'+d]=rot(Y,q*out); p['knee'+d]=np.array([q*np.sin(np.radians(out)),0,1.])
class Pushdown(Ex):
    work=('triceps',); cam=(82,7,(0,.75,1.0),20.6,860,720); arrow=(('palm.L',),(-66,6),1)
    def pose(s,t):
        p={'rootR':rot(X,7),'neck':4,'curl':80}; p['root']=s.root+np.array([0,-.12,-.25]); s.stand(p,1.25,-.05,14); p['clav']=(-3,4); k=s.k
        s.t=t; th=np.radians(ang(112,9,t)); sp=.35+.65*t**2
        for d,q in(('.L',1),('.R',-1)):
            E=np.array([q*1.78*k,s.sh[1]-s.ua*.955,s.sh[2]+.62]); f=np.array([-q*(.52-.42*t)*.62,-np.cos(th),np.sin(th)]); W=E+nrm(f)*s.fa; p['hand'+d]=W; p['elbow'+d]=np.array([q*.12,-.2,-1]); p['grip'+d]=(nrm(f+np.array([0,-.12*t,0])),np.array([-q,0,.12]))
        return p
    def props(s,f):
        a,b=f.r.info['palm.L'],f.r.info['palm.R']; m=(a+b)/2; knot=m+np.array([0,1.45-.25*s.t,.18]); top=np.array([0,12.4,2.7]); o=[('wire',[knot,top]),ball(knot,.2)]
        for q,c in((1,a),(-1,b)): o+= [tube([knot,mix(knot,c,.55)+np.array([q*.12,0,.02]),c+np.array([0,.45,0]),c+np.array([0,-.62,0])],.14),ball(c+np.array([0,-.72,0]),.24)]
        return o
class HighLow(Ex):
    work=('chest',); cam=(16,7,(0,1.0,.6),21.4,900,720); arrow=(('palm.L','palm.R'),(0,74),1)
    def pose(s,t):
        p={'rootR':rot(X,12),'neck':-6,'curl':80,'spine':4}; p['root']=s.root+np.array([0,-.35,.1]); s.stand(p,.95,0,8,zl=(1.7,-1.6)); p['clav']=(ang(4,-3,t),ang(-8,16,t)); k=s.k; s.t=t; sh=np.array([0,s.sh[1]-.45,.95])
        for d,q in(('.L',1),('.R',-1)):
            a=np.radians(ang(16,-107,t)); e=np.radians(ang(14,40,t)); r=(s.ua+s.fa)*.95; dr=np.array([q*np.cos(a)*np.cos(e),np.sin(a)*np.cos(e),np.sin(e)]); W=np.array([q*s.sh[0]*.98,sh[1],sh[2]-.2])+dr*r; p['hand'+d]=W; p['elbow'+d]=np.array([q*.9,.55*(1-t)+.1,-.6]); inw=nrm(np.array([q*np.sin(a),-np.cos(a),.0])); p['grip'+d]=(nrm(dr+inw*.12),inw)
        return p
    def props(s,f):
        o=[]
        for d,q in(('.L',1),('.R',-1)):
            c=f.r.info['palm'+d]; w=f.r.info['wrist'+d]; pul=np.array([q*8.9,9.3,-1.3]); u=nrm(pul-c); ring=c+u*.95; fd,pn=s.p['grip'+d]; ax=nrm(np.cross(fd,pn)); o+=[cyl(c-ax*.62,c+ax*.62,.16),('wire',[c-ax*.6,ring]),('wire',[c+ax*.6,ring]),('wire',[ring,pul])]
            o+=[box([q*9.35,.6,-1.3],[.7,18.2,.7]),cyl(pul+np.array([0,.0,-.16]),pul+np.array([0,0,.16]),.55,28),box([q*9.35,s.floor+.2,-1.3],[2.0,.4,4.2])]
        return o
def plate(c,ax,r,th): c=np.asarray(c,float); return [cyl(c-ax*th/2,c+ax*th/2,r,44)]
def barbell(c,ax,L=9.6,r=2.15,k=1):
    ax=nrm(ax); o=[cyl(c-ax*L,c+ax*L,.14)]
    for q in(1,-1): o+=plate(c+ax*q*7.15,ax,r,.42)+plate(c+ax*q*7.72,ax,r*.72,.34)+[cyl(c+ax*q*6.7,c+ax*q*6.92,.32)]
    return o
class Squat(Ex):
    work=('quads','glutes'); cam=(24,9,(0,-.3,.2),20.8,860,720); arrow=(('bar',),(-300,60),0)
    def pose(s,t):
        k=s.k; lean=ang(6,38,t); p={'curl':85,'neck':ang(-4,-26,t),'spine':ang(0,-4,t)}; R=rot(X,lean); p['rootR']=R; s.stand(p,1.65,0,24); top=s.leg+s.shin-.16; y=s.ank+ang(top,s.shin*.97,t)+(s.root[1]-s.hip[1]); p['root']=np.array([0,y,0.]); p['clav']=(6,-14); s.f.r.pose({**p,**{'hand.L':[4,5,0],'hand.R':[-4,5,0],'elbow.L':[0,-1,-1],'elbow.R':[0,-1,-1]}}); T=s.r.T['s1']; bar0=s.j['spine01']+np.array([0,.62*k,-1.22*k]); bar=T[0]@bar0+T[1]; dz=.55-bar[2]; p['root']=p['root']+np.array([0,0,dz]); bar=bar+np.array([0,0,dz]); bar[0]=0; s.bar=bar
        up=R@Y; fw=R@Z
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,bar+np.array([q*3.1*k,0,0]),nrm(Y*.95-fw*.12),nrm(Z+Y*.1)); p['elbow'+d]=np.array([q*.3,-1,-.5])
        return p
    def props(s,f): return barbell(s.bar,X)
class Incline(Ex):
    work=('chest',); cam=(36,18,(0,-.75,-.5),21.4,860,720); arrow=(('bar',),(0,-62),1)
    def pose(s,t):
        k=s.k; s.tilt=-58; R=rot(X,s.tilt); p={'rootR':R,'curl':85,'neck':8,'spine':-3}; seat=-3.35; p['root']=np.array([0,seat+1.05,1.0]); p['clav']=(-4,ang(-10,2,t)); s.p0=p['root']
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*2.05,s.ank,5.0*k+.3]); p['footR'+d]=rot(Y,q*14); p['knee'+d]=np.array([q*.45,1,.55])
        def torso(v): return R@(np.asarray(v)-s.root)+p['root']
        ch=torso([0,s.sh[1]-.75*k,1.75*k]); tp=torso([0,s.sh[1]+.05,.5])+np.array([0,(s.ua+s.fa)*.985,.25]); t2=t; bar=mix(ch,tp,t2)+np.array([0,.12,.35*np.sin(np.pi*t2)*.4]); s.bar=bar
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,bar+np.array([q*2.95*k,0,0]),nrm(Y-Z*.12),nrm(Z*1.+Y*.1)); p['elbow'+d]=nrm(R@np.array([q*1.0,-.72,-.5]))
        return p
    def props(s,f):
        R=rot(X,s.tilt); w=1.7; b=lambda v,sz: box(R@(np.asarray(v)-s.root)+s.p0,sz,R); fl=s.floor; back=b([0,s.root[1]+3.7,-1.62*s.k-.1],[w,8.6,.5]); seat=box([0,s.p0[1]-1.62,2.15],[w,.5,3.0]); y0=s.p0[1]-1.9
        return barbell(s.bar,X)+[back,seat,box([0,(y0+fl)/2,2.6],[.5,y0-fl,.5]),box([0,fl+.2,2.6],[3.0,.4,.6]),box([0,(y0+fl)/2-.1,-2.6],[.5,y0-fl+1.2,.5]),box([0,fl+.2,-2.6],[3.0,.4,.6]),box([0,fl+.55,0],[.4,.4,5.2])]
class Pulldown(Ex):
    work=('lats',); cam=(-146,10,(0,1.15,.4),20.8,860,720); arrow=(('palm.R',),(74,0),1)
    def pose(s,t):
        k=s.k; lean=ang(-4,-15,t); R=rot(X,lean); p={'rootR':R,'curl':85,'neck':ang(-10,2,t),'spine':ang(0,-6,t)}; s.seat=s.ank+s.shin*.98; p['root']=np.array([0,s.seat+.35,-1.2]); p['clav']=(ang(20,-6,t),ang(0,-14,t))
        for d,q in(('.L',1),('.R',-1)): p['foot'+d]=np.array([q*1.5,s.ank,s.leg-1.0]); p['footR'+d]=rot(Y,q*10); p['knee'+d]=np.array([q*.25,1,.6])
        def torso(v): return R@(np.asarray(v)-s.root)+p['root']
        hi=np.array([0,s.seat+(s.sh[1]-s.root[1])+(s.ua+s.fa)*.93+1.0,.35]); lo=torso([0,s.sh[1]-.1*k,1.75*k]); s.bar=mix(hi,lo,t); 
        for d,q in(('.L',1),('.R',-1)): s.grip(p,d,s.bar+np.array([q*3.9*k,-.12,0]),nrm(Y+X*q*.28-Z*.05),Z); p['elbow'+d]=np.array([q*.75,-1,-.25-.35*t])
        return p
    def props(s,f):
        b=s.bar; k=s.k; fl=s.floor; L=4.7*k; kn=(f.r.info['knee.L']+f.r.info['knee.R'])/2; py=kn[1]+1.15*k
        return [tube([b+[-L-.7,-.75,0],b+[-L,-.12,0],b+[-2,0,0],b+[2,0,0],b+[L,-.12,0],b+[L+.7,-.75,0]],.15),cyl(b,b+[0,.8,0],.11),('wire',[b+[0,.8,0],[0,13.5,b[2]*.6+.5]]),box([0,s.seat-1.05,-1.0],[2.7,.55,3.0]),box([0,(s.seat-1.3+fl)/2,-1.0],[.6,s.seat-1.3-fl,.6]),cyl(np.array([-2.5,py,kn[2]-1.2]),np.array([2.5,py,kn[2]-1.2]),.5,28),box([0,(py+fl)/2-.2,kn[2]+1.1],[.6,py-fl,.6]),box([0,fl+.2,.9],[1.0,.4,7.5])]
ALL={'rope-pushdown':Pushdown,'high-to-low-fly':HighLow,'squat':Squat,'incline-bench':Incline,'lat-pulldown':Pulldown}
_f={}
def fig(sex):
    if sex not in _f: _f[sex]=Figure(sex).anatomy().finer_lines()
    return _f[sex]
def shot(name,sex,t,scale=1.):
    e=ALL[name](fig(sex)); e.p=e.pose(t); y,p,c,h,W,H=e.cam; W,H=int(W*scale),int(H*scale); a,f=render(e.f,e.p,e.props,Cam(y,p,c,h,W,H),e.work,width=3.4*scale); return a,f,e

def path(name,sex,scale=1.):
    e=ALL[name](fig(sex)); y,p,c,h,W,H=e.cam; cam=Cam(y,p,c,h,int(W*scale),int(H*scale)); ks,off,d=e.arrow; out={k:[] for k in ks}
    for t in np.linspace(0,1,13):
        e.p=e.pose(t); e.f.r.pose(e.p)
        for k in ks: out[k].append(cam.px((e.bar if k=='bar' else e.head if k=='head' else e.p['root'] if k=='hip' else e.r.info[k])[None])[0])
    res=[]
    for k in ks:
        P=np.array(out[k])+np.array(off)*scale; P=P if d else P[::-1]; n_=np.linalg.norm(P[-1]-P[0]); P=P if n_>70*scale else P.mean(0)+(P-P.mean(0))*(70*scale/max(n_,1)); L=np.r_[0,np.cumsum(np.linalg.norm(np.diff(P,axis=0),axis=1))]; u=np.linspace(.12,.88,30)*L[-1]; res.append(np.stack([np.interp(u,L,P[:,0]),np.interp(u,L,P[:,1])],1))
    return res
def arrow(im,paths,alpha,scale=1.,col=(255,200,50)):
    if alpha<=.01: return im
    m=np.zeros(im.shape[:2],np.uint8); w=max(2,int(round(5*scale)))
    for P in paths:
        q=(P*16).astype(int); cv2.polylines(m,[q.reshape(-1,1,2)],False,255,w,cv2.LINE_AA,4); d=nrm(P[-1]-P[-4]); n=np.array([-d[1],d[0]]); a=15*scale; h=np.array([P[-1]+n*a-d*a,P[-1]+d*2*scale,P[-1]-n*a-d*a]); cv2.polylines(m,[(h*16).astype(int).reshape(-1,1,2)],False,255,w,cv2.LINE_AA,4)
    k=(m.astype(np.float32)/255*alpha)[...,None]; return (im*(1-k)+np.array(col,np.float32)*k).astype(np.uint8)
