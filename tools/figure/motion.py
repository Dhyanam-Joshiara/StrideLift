"""motion.py part of: biggest step between two neighbouring pictures against the usual step of that movement"""
import pickle,glob,numpy as np,os,sys
from scipy.spatial import cKDTree
k,n_=int(sys.argv[1]),int(sys.argv[2])
for p in sorted(glob.glob('lf/*.pkl'))[k::n_]:
    d=pickle.load(open(p,'rb'))
    if 'cam' not in d: continue
    f=[np.vstack(x[0])[::2] for x in d['frames']]; n=len(f); st=[]
    for i in range(n if d.get('cyclic') else n-1):
        a,b=f[i],f[(i+1)%n]; st.append(np.percentile(cKDTree(b).query(a)[0],95)/10)
    st=np.array(st); m=[len(x[0]) for x in d['frames']]; i=int(st.argmax()); near=np.median(np.r_[st[max(0,i-4):i],st[i+1:i+5]])
    print('%.2f %.2f %.2f %s %d/%d'%(st.max(),near,np.median(st),os.path.basename(p)[:-4],i,n))
