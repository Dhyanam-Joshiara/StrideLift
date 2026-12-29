import sys,importlib,numpy as np,cv2; m,n,out=sys.argv[1:4]; importlib.import_module(m) if m!='m_legs' else None; from m_legs import *; from moves import ALL; import lines
V=[tuple(map(float,a.split(','))) for a in sys.argv[4:]]; R=[]
for sx in('male','female'):
    r=[]
    for y,p in V:
        e=ALL[n](fig(sx)); c0=e.cam
        for t in(.15,.8): e.p=e.pose(t); cam=Cam(y,p,c0[2],c0[3]*1.12,560,480); r.append(cv2.resize(np.asarray(lines.paint(lines.frame(e.f,e.p,e.props,cam,e.work),560,480)),(300,257),interpolation=cv2.INTER_AREA))
    R.append(np.hstack(r))
cv2.imwrite(out,np.vstack(R)[...,::-1])
