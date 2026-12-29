"""film.py module name sex out n: n moments of one movement, large"""
import sys,importlib,numpy as np,cv2; m,name,sex,out,n=sys.argv[1:6]; n=int(n); importlib.import_module(m); from m_legs import *; from moves import ALL; import lines
from fit import plan
e=ALL[name](fig(sex)); c=plan(e)[0]; y,p,ce,h,W,H=c; cam=Cam(y,p,ce,h,W,H); R=[]
for i in range(n): e.p=e.pose(i/n if getattr(e,'cyclic',0) else i/(n-1)); R.append(cv2.resize(np.asarray(lines.paint(lines.frame(e.f,e.p,e.props,cam,e.work),W,H)),(W//2,H//2),interpolation=cv2.INTER_AREA))
k=4; R+= [np.zeros_like(R[0])]*((-n)%k); cv2.imwrite(out,np.vstack([np.hstack(R[i:i+k]) for i in range(0,len(R),k)])[...,::-1])
