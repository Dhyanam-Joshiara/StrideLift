"""make.py <drawing>:<male|female>[:<module>] computes the moments of one repetition"""
import sys,pickle,importlib; a=sys.argv[1].split(':'); name,sex=a[:2]; importlib.import_module(a[2] if len(a)>2 else 'm_legs'); from moves import *; from moves import ALL; import lines
from fit import plan,ease
import cams; cams.apply()
e=ALL[name](fig(sex)); e.f.only=cams.SIDE.get(name); cyc=getattr(e,'cyclic',False); c_,N,cut,big=plan(e,gear='all' if name in cams.WHOLE else name in cams.A); ALL[name].cam=c_; e.__dict__.pop('cam',None); y,p,c,h,W,H=e.cam; cam=Cam(y,p,c,h,int(W*1.25),int(H*1.25)); fr=[]
for i in range(N): e.p=e.pose(i/N if cyc else ease(i/(N-1))); fr.append(lines.frame(e.f,e.p,e.props,cam,e.work))
P=[] if cyc or getattr(e,'arrow',None) is None else [q*1000/H for q in path(name,sex,1.)]; pickle.dump(dict(w=1000*W/H,frames=fr,arrow=P,up=True if cyc else (e.arrow[2] if getattr(e,'arrow',None) else 1),cyclic=cyc,cam=c_,big=big),open('lf/%s.%s.pkl'%(name,sex),'wb')); print(name,sex,'ok',N,'wider' if cut else '','%.1f'%big)
