"""strip.py out.png name.sex:index ... six pictures around that moment"""
import sys,pickle,numpy as np,cv2; from lines import paint
R=[]
for a in sys.argv[2:]:
    n,i=a.split(':'); i=int(i); d=pickle.load(open('lf/%s.pkl'%n,'rb')); N=len(d['frames']); H=200; row=[]
    for j in range(i-2,i+5):
        j2=j%N if d.get('cyclic') else min(max(j,0),N-1); im=paint(d['frames'][j2],int(d['w']*H/1000),H); im=np.asarray(im); im=im if im.shape[0]==H else cv2.resize(im,(int(d['w']*H/1000),H),interpolation=cv2.INTER_AREA); im=im.copy(); cv2.putText(im,'%s %d'%(n[:22] if j==i-2 else '',j2),(4,12),0,.38,(120,255,190),1); row.append(im)
    r=np.hstack(row); R.append(r)
W=max(r.shape[1] for r in R); R=[np.pad(r,((0,4),(0,W-r.shape[1]),(0,0))) for r in R]; cv2.imwrite(sys.argv[1],np.vstack(R)[...,::-1]); print(W)
