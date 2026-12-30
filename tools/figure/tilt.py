import sys; from make2 import *
load(); cams.apply(); k=int(sys.argv[1]); out=[]
for n in json.load(open('names.json'))[k::3]:
    e,w=ready(n,'female'); f=e.f; h=f.r.j['head']; m=0
    for t in(0,.25,.5,.75,1.):
        f.r.pose(e.pose(t)); R=f.r.T['head'][0]; up=R[1,1]; b=-R[1,2]; m=max(m,np.clip((.9-up)/.28,0,1)*(1-np.clip((-b-.3)/.35,0,1)))
    if m>.04: out.append(n)
json.dump(out,open('tilt%d.json'%k,'w')); print(len(out))
