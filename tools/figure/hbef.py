"""hbef.py out.png name.sex@t ... : whole upper body, before and after, shaded"""
import sys; from hands import *; import arms
def pic(e,t,cam,ctr,W=420,h=9.5):
    e.p=e.pose(t); f=e.f; V=f.r.pose(e.p); F=f.F; Vb,Fb,_=lines.finer(V,F); Vs=[Vb];Fs=[Fb];L=[np.zeros(len(Fb),int)];S=[np.ones(len(Fb),bool)];o=len(Vb)
    for q in e.props(f):
        if isinstance(q[0],str): continue
        Vs.append(q[0]);Fs.append(q[1]+o);o+=len(q[0]);L.append(np.full(len(q[1]),1));S.append(np.full(len(q[1]),bool(q[2])))
    if ctr is None: ctr=(f.r.info['palm.L']+f.r.info['palm.R'])*.3+(f.r.info['shoulder.L']+f.r.info['shoulder.R'])*.2
    cm=Cam(cam[0],cam[1],tuple(ctr),h,W,W); b=cast(cm,np.vstack(Vs),np.vstack(Fs),np.concatenate(L),np.concatenate(S)); n=b['n']; l=nrm(cm.r*-.5+cm.u*.6-cm.f*.6); s=np.clip(n@l,0,1)*.8+.18; im=np.where((b['L']==1)[...,None],np.array([90,170,235]),np.array([200,215,235]))*s[...,None]; im[~b['hit']]=(40,28,22); im[edges(b)]=(20,20,20); return im.astype(np.uint8).copy(),ctr
if __name__=='__main__':
    load(); cams.apply(); I=[]
    for a in sys.argv[2:]:
        a,_,t=a.partition('@'); nm,sx=a.rsplit('.',1); t=float(t or .5); e=ALL[nm](fig({'m':'male','f':'female'}[sx])); p='lf/%s.%s.pkl'%(nm,{'m':'male','f':'female'}[sx]); c=(pickle.load(open(p,'rb')).get('cam') if os.path.exists(p) else None) or e.cam; A,ctr=pic(e,t,c,None); arms.Arms(e,nm); B,_=pic(e,t,c,ctr); cv2.putText(A,nm+' '+str(t),(5,14),0,.45,(80,230,255),1,cv2.LINE_AA); I.append(np.vstack([A,B]))
    c=5; I+=[np.zeros_like(I[0])]*(-len(I)%c); cv2.imwrite(sys.argv[1],np.vstack([np.hstack(I[i:i+c]) for i in range(0,len(I),c)]))
