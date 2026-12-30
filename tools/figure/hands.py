"""hands.py out.png name.sex@t[.L|.R] ... : both hands close up, shaded 3D, from the camera of the drawing"""
import sys; from refine import *
import warnings; warnings.filterwarnings('ignore')
def close(nm,sx,t,W=330,rad=1.9,cam=None):
    e=ALL[nm](fig(sx)); p='lf/%s.%s.pkl'%(nm,sx); d=pickle.load(open(p,'rb')) if os.path.exists(p) else {}; c=d.get('cam') or e.cam; e.p=e.pose(t); f=e.f; V=f.r.pose(e.p); F=f.F; Vb,Fb,_=lines.finer(V,F); Vs=[Vb];Fs=[Fb];L=[np.zeros(len(Fb),int)];S=[np.ones(len(Fb),bool)];o=len(Vb)
    for q in e.props(f):
        if isinstance(q[0],str): continue
        Vs.append(q[0]);Fs.append(q[1]+o);o+=len(q[0]);L.append(np.full(len(q[1]),1));S.append(np.full(len(q[1]),bool(q[2])))
    out=[]
    for h in('.L','.R'):
        ctr=f.r.info['palm'+h]; ims=[]
        for y,pp in((c[0],c[1]),)+(() if cam is None else cam):
            cm=Cam(y,pp,tuple(ctr),rad*2,W,W); b=cast(cm,np.vstack(Vs),np.vstack(Fs),np.concatenate(L),np.concatenate(S)); n=b['n']; l=nrm(cm.r*-.5+cm.u*.6-cm.f*.6); s=np.clip(n@l,0,1)*.8+.18; col=np.where((b['L']==1)[...,None],np.array([90,170,235]),np.array([200,215,235])); im=(col*s[...,None]); im[~b['hit']]=(40,28,22); E=edges(b); im[E]=(20,20,20); ims.append(im.astype(np.uint8))
        out.append(np.vstack(ims))
    im=np.hstack(out).copy(); cv2.putText(im,'%s %s %.1f'%(nm,sx[0],t),(5,14),0,.45,(80,230,255),1,cv2.LINE_AA); return im
if __name__=='__main__':
    load(); I=[]
    for a in sys.argv[2:]:
        a,_,t=a.partition('@'); nm,sx=a.rsplit('.',1); I.append(close(nm,{'m':'male','f':'female'}[sx],float(t or .5)))
    c=3; I+=[np.zeros_like(I[0])]*(-len(I)%c); cv2.imwrite(sys.argv[1],np.vstack([np.hstack(I[i:i+c]) for i in range(0,len(I),c)]))
