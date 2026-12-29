import sys,pickle; from moves import *; import m_legs; import lines
def ease(x): return x*x*x*(x*(6*x-15)+10)
N=25; name,sex=sys.argv[1].split(':'); e=ALL[name](fig(sex)); y,p,c,h,W,H=e.cam; cam=Cam(y,p,c,h,int(W*1.25),int(H*1.25)); fr=[]
for i in range(N): e.p=e.pose(ease(i/(N-1))); fr.append(lines.frame(e.f,e.p,e.props,cam,e.work))
P=[q*1000/H for q in path(name,sex,1.)]; pickle.dump(dict(w=1000*W/H,frames=fr,arrow=P,up=e.arrow[2]),open('lf/%s.%s.pkl'%(name,sex),'wb')); print(name,sex,'ok')
