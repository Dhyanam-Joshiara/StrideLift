"""make.py <drawing>:<male|female>[:<module>] computes the moments of one repetition"""
import sys,pickle,importlib; a=sys.argv[1].split(':'); name,sex=a[:2]; importlib.import_module(a[2] if len(a)>2 else 'm_legs'); from moves import *; from moves import ALL; import lines
def ease(x): return x*x*x*(x*(6*x-15)+10)
e=ALL[name](fig(sex)); cyc=getattr(e,'cyclic',False); N=36 if cyc else 25; y,p,c,h,W,H=e.cam; cam=Cam(y,p,c,h,int(W*1.25),int(H*1.25)); fr=[]
for i in range(N): e.p=e.pose(i/N if cyc else ease(i/(N-1))); fr.append(lines.frame(e.f,e.p,e.props,cam,e.work))
P=[] if cyc or getattr(e,'arrow',None) is None else [q*1000/H for q in path(name,sex,1.)]; pickle.dump(dict(w=1000*W/H,frames=fr,arrow=P,up=True if cyc else (e.arrow[2] if getattr(e,'arrow',None) else 1),cyclic=cyc),open('lf/%s.%s.pkl'%(name,sex),'wb')); print(name,sex,'ok')
