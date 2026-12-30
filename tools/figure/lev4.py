import sys; N=sys.argv[1:]; sys.argv=['x','0','1','zz']; from angle2 import *
for nm in N:
    RR=[ready(nm,s) for s in('male','female')]; c=ALL[nm](fig('male')).cam; r=[]; m0=motion(RR[0],Cam(c[0],c[1],c[2],c[3]*1.1,c[4]//4,c[5]//4))
    for y in range(56,112,6):
        for p in(3,14,28,40):
            C=Cam(y,p,c[2],c[3]*1.1,c[4]//4,c[5]//4); a=min(rate(R,C)[:,0].mean() for R in RR)*100; r.append((round(min(a,.9)-abs(((y-c[0]+180)%360)-180)*.0035-abs(p-c[1])*.005-1.5*max(0,.8-motion(RR[0],C)/m0),2),round(float(a),2),y,p,round(motion(RR[0],C)/m0,2)))
    r.sort(reverse=True); print(nm,c[:2],sorted(r,key=lambda x:-x[1])[:12],flush=True)
