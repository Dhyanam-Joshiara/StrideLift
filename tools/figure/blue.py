"""blue.py k n : works out only the blue layer again, for drawings whose helper muscles changed"""
import sys; from make2 import *; import json
load(); cams.apply(); k,n=int(sys.argv[1]),int(sys.argv[2])
def old(nm):
    a=shares.MAP.get(nm,nm); l=shares.D[a]; e=next((x for x in l if x['id']==a),l[0]); return [p for p in e['shares'] if e['shares'][p]<1]
J=[q for q in json.load(open('names.json')) if shares.D[shares.MAP.get(q,q)] and next((x for x in shares.D[shares.MAP.get(q,q)] if x['id']==shares.MAP.get(q,q)),shares.D[shares.MAP.get(q,q)][0])['shares'] and set(shares.of(q)[1])!=set(old(q))]
if k==0: print(len(J),'drawings',flush=True)
for nm in J[k::n]:
    for sx in('male','female'):
        p='lf2/%s.%s.pkl'%(nm,sx); d=pickle.load(open(p,'rb'))
        if d.get('blue'): continue
        e,w=ready(nm,sx); f=e.f; F=f.F; y,pi,c,h,W,H=d['cam']; full=Cam(y,pi,c,h,int(W*1.25),int(H*1.25)); N=len(d['frames']); fr=[]
        for i in range(N):
            e.p=e.pose(i/N if d['cyclic'] else ease(i/(N-1))); V=f.r.pose(e.p); Vs=[V];Fs=[F];o=len(V); pr=list(e.props(f))
            if f.sex=='female': pr.append(ponytail(f))
            for q in pr:
                if not isinstance(q[0],str): Vs.append(q[0]);Fs.append(np.asarray(q[1])+o);o+=len(q[0])
            q_=full.px(V); lo=np.clip(np.floor(q_.min(0)).astype(int)-8,0,[full.W-40,full.H-40]); hi=np.clip(np.ceil(q_.max(0)).astype(int)+8,lo+40,[full.W,full.H]); cam=full.window(lo[0],lo[1],hi[0],hi[1]); VV,FF=np.vstack(Vs),np.vstack(Fs); b=cast(cam,VV,FF,np.zeros(len(FF),int),np.ones(len(FF),bool)); on=b['hit']&(b['tri']<len(F)); g=F[b['tri'][on]]; u,v=b['u'][on][:,None],b['v'][on][:,None]; A=f.A[g[:,0]]*(1-u-v)+f.A[g[:,1]]*u+f.A[g[:,2]]*v; ms=[]
            for names in w:
                a=np.zeros(len(A),bool); m=np.zeros(on.shape,bool)
                for q in names: a|=anat.part(f,A,q,f.only)
                m[on]=a; ms.append(SOFT(m,on))
            sc=1000/full.H; org=np.array([cam.x0-full.x0,cam.y0-full.y0],float)*sc; a=d['frames'][i]; fr.append((a[0],a[1],a[2],rings(np.where(ms[0]>.5,0,ms[1]),sc,org),a[4]))
        d['frames']=fr; d['blue']=1; pickle.dump(d,open(p+'.t','wb')); os.replace(p+'.t',p)
    print(nm,flush=True)
print('done')
