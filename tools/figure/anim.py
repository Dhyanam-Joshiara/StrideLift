import sys; from moves import *
from PIL import Image
def ease(x): return x*x*x*(x*(6*x-15)+10)
SC=.78; N=26
def one(name,sex):
    A=[shot(name,sex,ease(i/(N-1)),SC)[:2] for i in range(N)]; P=path(name,sex,SC); up=ALL[name].arrow[2]
    fr=[]; seq=[(0,0)]*8+[(i,1 if up else 0) for i in range(N)]+[(N-1,0)]*8+[(i,0 if up else 1) for i in range(N-1,-1,-1)]
    if not up: seq=seq
    cnt=0
    for i,e in seq:
        a,f=A[i]; im=compose(a,f,amount=.62 if e else .42); 
        cnt=min(1,cnt+.25) if e else max(0,cnt-.25); fr.append(arrow(im,P,cnt,SC))
    return fr
name=sys.argv[1]; m=one(name,'male'); w=one(name,'female'); fr=[np.hstack([a,b]) for a,b in zip(m,w)]
np.save('an_%s.npy'%name,np.array(fr)); cv2.imwrite('mid_%s.png'%name,np.vstack([fr[12+12],fr[36]])[...,::-1]); print(name,len(fr),fr[0].shape)
