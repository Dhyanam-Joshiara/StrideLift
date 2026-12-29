import glob,pickle,numpy as np,os
def area(l): l=np.asarray(l); return abs(np.sum(l[:-1,0]*l[1:,1]-l[1:,0]*l[:-1,1]))/2
R=[]
for p in glob.glob('lf/*.pkl'):
    d=pickle.load(open(p,'rb')); a=[sum(area(l) for l in f[2] if len(l)>2) for f in d['frames']]; P=np.vstack([l for f in d['frames'] for l in f[0]]); box=np.prod(P.max(0)-P.min(0)); n=np.mean([x>0 for x in a]); R.append((n,np.median(a)/box*100,os.path.basename(p)[:-4]))
print('visible in less than 70% of the pictures'); 
for r in sorted(R):
    if r[0]<.7: print('%.2f %.2f %s'%r)
print('very small'); 
for r in sorted(R,key=lambda r:r[1])[:26]:
    if r[0]>=.7: print('%.2f %.2f %s'%r)
