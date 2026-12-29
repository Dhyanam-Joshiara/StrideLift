import cv2,glob,re,collections,numpy as np,json
G=collections.defaultdict(dict)
for f in glob.glob('oldfix/*_?.png'): m=re.match(r'oldfix/(.*)_(\d)\.png',f); G[m[1]][int(m[2])]=f
R={}
for n,d in G.items():
    w=[];b=[]
    for i in sorted(d):
        a=cv2.imread(d[i],0)>127; t=cv2.distanceTransform(a.astype(np.uint8),cv2.DIST_L2,5); s=t[(t>0)&(t>=cv2.dilate(t,np.ones((3,3)))-1e-3)]; w.append(round(float(np.median(s))*2,1)); y,x=np.where(a); b.append((int(x.min()),int(y.min()),int(x.max()),int(y.max())))
    R[n]=(w,b)
json.dump(R,open('oldm.json','w')); k=[max(w)/min(w) for w,_ in R.values()]; print(len(R),'ratio>1.3:',sum(x>1.3 for x in k),'>1.6:',sum(x>1.6 for x in k)); print(collections.Counter(int(np.argmax(w)) for (w,_),x in zip(R.values(),k) if x>1.3)); print([ (n,w) for n,(w,b) in list(R.items())[:12]]); edge=[n for n,(w,b) in R.items() if any(q[2]>=1022 or q[3]>=1022 for q in b)]; print('outside',len(edge),edge[:8])
