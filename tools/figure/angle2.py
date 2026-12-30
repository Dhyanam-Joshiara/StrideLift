"""angle2.py k n : for every drawing the camera from which the yellow muscle is seen best, as near as possible to the angle it had -> ang_<k>.json"""
import sys,warnings; warnings.filterwarnings('ignore'); from refine import *; import arms; from draw import scene
load(); cams.apply(); k,n=int(sys.argv[1]),int(sys.argv[2]); O={}; NEED=.0095
def ready(nm,sx,ts=(.08,.5,.94)):
    e=ALL[nm](fig(sx)); f=e.f; f.only=cams.SIDE.get(nm); w=shares.of(nm); set_aim(f,w); arms.Arms(e,nm); out=[]
    for t in ts:
        e.p=e.pose(t); V=f.r.pose(e.p).copy(); Vs=[V];Fs=[f.F];o=len(V)
        for q in e.props(f):
            if not isinstance(q[0],str): Vs.append(q[0]);Fs.append(np.asarray(q[1])+o);o+=len(q[0])
        VV,FF=np.vstack(Vs),np.vstack(Fs); out.append((VV,FF,scene(VV,FF),vnorm(VV,FF),V,np.array([f.r.info['palm.L'],f.r.info['palm.R']])))
    M=np.zeros(len(f.V),bool); H=M.copy(); A=f.A
    f.core='absFront' in w[0]
    for q in w[0]: M|=anat.part(f,A,q,f.only)
    for q in w[1]: H|=anat.part(f,A,q,f.only)
    return e,w,out,M,H&~M
def rate(R,cam):
    e,w,out,M,H=R; F=e.f.F; r=[]
    for VV,FF,sc,NN,V,P in out:
        b=cast(cam,VV,FF,np.zeros(len(FF),int),np.ones(len(FF),bool),sc,NN); on=b['hit']&(b['tri']<len(F)); f_=F[b['tri'][on]]; q=cam.px(V); box=np.prod(q.max(0)-q.min(0)); r.append((M[f_].mean(1).round().sum()/box,H[f_].mean(1).round().sum()/box))
    return np.array(r)
def motion(R,cam):
    P=[cam.px(o[4])/cam.H for o in R[2]]; return float(np.mean([np.sqrt(((P[a]-P[b])**2).sum(1)).mean() for a,b in((0,1),(1,2),(0,2))]))
def set_aim(f,w):
    f.aim='up' if 'chestUpper' in w[0] and 'chestMiddle' not in w[0] else 'low' if 'chestLower' in w[0] and 'chestMiddle' not in w[0] else None; f.core=False
if __name__=='__main__':
    names=sys.argv[3:] or sorted(set(os.path.basename(p).rsplit('.',2)[0] for p in glob.glob('lf/*.pkl')))[k::n]
    for nm in names:
        try:
            R=ready(nm,'male'); e=R[0]; p='lf/%s.male.pkl'%nm; c=pickle.load(open(p,'rb')).get('cam') or e.cam; y,pi,ct,h,W,H=c; w0=shares.of(nm)[0]; only=not w0
            def val(yy,pp):
                a=rate(R,Cam(yy,pp,ct,h*1.1,W//4,H//4)); m=a[:,1] if only else a[:,0]; return m.mean()*.6+m.min()*.4,a
            b0,a0=val(y,pi); m0=motion(R,Cam(y,pi,ct,h*1.1,W//4,H//4)); lost=lambda yy,pp: .02*max(0,.88-motion(R,Cam(yy,pp,ct,h*1.1,W//4,H//4))/max(m0,1e-4)) if m0>.012 else 0; best=(b0,y,pi); tried=False
            if b0<NEED:
                tried=True; top=min(b0,NEED)
                for dy in(-20,20,-40,40,-60,60,-85,85,-115,115,150,180):
                    for pp in sorted({pi,4,22,36}):
                        v,a=val(y+dy,pp); s=min(v,NEED)-.00006*abs(dy)-.00009*abs(pp-pi)-lost(y+dy,pp)
                        if s>top: top=s; best=(v,y+dy,pp)
                for pp in(2,22,36,46):
                    v,a=val(y,pp); s=min(v,NEED)-.00009*abs(pp-pi)-lost(y,pp)
                    if s>top: top=s; best=(v,y,pp)
            O[nm]=dict(core='absFront' in w0,was=[y,pi,float(b0)],now=[float(best[1]),float(best[2]),float(best[0])])
            if tried: print(nm,(y,pi),'%.2f'%(b0*100),'->',best[1:],'%.2f'%(best[0]*100),flush=True)
        except Exception as x: print('FAIL',nm,repr(x),flush=True)
    json.dump(O,open('ang_%d.json'%k,'w')); print('done',k)
