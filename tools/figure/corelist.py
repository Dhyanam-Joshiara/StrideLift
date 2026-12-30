"""which drawings with yellow belly need the side wall coloured: belly alone too small from the chosen camera"""
import sys; from angle2 import *; import json
A={}
for k in range(4): A.update(json.load(open('ang_%d.json'%k)))
out=[]
for nm in sorted(A):
    if 'absFront' not in shares.of(nm)[0]: continue
    e,w,o,M,H=ready(nm,'male'); f=e.f; f.core=False; M=np.zeros(len(f.V),bool)
    for q in w[0]: M|=anat.part(f,f.A,q,f.only)
    c=e.cam; v=rate((e,w,o,M,H),Cam(A[nm]['now'][0],A[nm]['now'][1],c[2],c[3]*1.1,c[4]//4,c[5]//4))[:,0]; print(nm,'%.2f'%(v.mean()*100))
    if v.mean()<.0065: out.append(nm)
json.dump(out,open('core.json','w')); print(out)
