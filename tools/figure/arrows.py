"""arrows.py : takes hooks and kinks out of the movement arrows, run after make2 and before pack"""
import pickle,glob,os,numpy as np
STRAIGHT={'push-press','lying-hamstring-walkout','frog-stand','doorway-chest-stretch'}
def turn(q): s=np.diff(q,axis=0); return np.degrees(np.abs(np.diff(np.unwrap(np.arctan2(s[:,1],s[:,0])))).max())
def fix(name,q):
    n=len(q); u=np.linspace(0,1,n)[:,None]
    if name=='scapular-push-up': a=np.array([q[0][0],q[:,1].max()]); return a+u*np.array([0,-85.])   # the body rises
    if name in STRAIGHT:
        lo=q[np.argmax(q[:,1])] if name=='push-press' else q[0]; v=q[-1]-lo; v*=max(1,75/max(np.linalg.norm(v),1)); return lo+u*v
    if turn(q)<=38: return q
    c=[np.polyfit(u[:,0],q[:,k],2) for k in(0,1)]; return np.stack([np.polyval(k,u[:,0]) for k in c],1)
if __name__=='__main__':
    ch=[]
    for p in sorted(glob.glob('lf2/*.pkl')):
        d=pickle.load(open(p,'rb')); A=[np.asarray(q,float) for q in d.get('arrow0',d['arrow'])]; B=[fix(p[4:].split('.')[0],q) for q in A]
        if any(np.abs(a-b).max()>.5 for a,b in zip(A,B)): d['arrow0']=A; d['arrow']=B; pickle.dump(d,open(p+'.t','wb')); os.replace(p+'.t',p); ch.append(p[4:-4])
    print(len(ch),ch)
