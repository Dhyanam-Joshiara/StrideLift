"""still2.py k n [names]: two moments of every finished drawing, with arrow -> st/"""
import sys; from make2 import *; from show2 import paint2
load(); cams.apply(); os.makedirs('st',exist_ok=True); k,n=int(sys.argv[1]),int(sys.argv[2])
J=[q.partition('.')[::2] for q in sys.argv[3:]] or [(q,'m' if i%3 else 'f') for i,q in enumerate(json.load(open('names.json')))]
for nm,s in J[k::n]:
    sx={'m':'male','f':'female'}[s or 'm']
    try:
        e,w=ready(nm,sx); c_,N,cut,big=plan(e,gear='all' if nm in cams.WHOLE else nm in cams.A or (nm in ANG and ANG[nm]['now'][:2]!=ANG[nm]['was'][:2])); y,p,c,h,W,H=c_; cam=Cam(y,p,c,h,int(W*1.25),int(H*1.25)); fr=[]
        for t in(.22,.8): e.p=e.pose(t); fr.append(picture(e,cam,w))
        A=[]
        if not getattr(e,'cyclic',False) and getattr(e,'arrow',None) is not None: old=ALL[nm].cam; ALL[nm].cam=c_; A=[q*1000/H for q in path(nm,sx,1.)]; ALL[nm].cam=old
        P=np.vstack([l for f in fr for l in f[0]]+A); box=(*P.min(0),*P.max(0)); im=np.hstack([paint2(f,400,400,box=box,w=2.8) for f in fr]).copy()
        x0,y0,x1,y1=box; kk=min(400/(x1-x0+40),400/(y1-y0+40)); off=np.array([(x0+x1)/2-200/kk,(y0+y1)/2-200/kk])
        for a in A: cv2.polylines(im,[((a-off)*kk*16).astype(np.int32).reshape(-1,1,2)],False,(255,214,64),2,cv2.LINE_AA,4); cv2.circle(im,tuple(int(v) for v in (a[-1]-off)*kk),4,(255,214,64),-1)
        cv2.putText(im,nm,(4,13),0,.42,(170,190,230),1,cv2.LINE_AA); cv2.imwrite('st/%s.png'%nm,im[...,::-1])
    except Exception as x: print('FAIL',nm,repr(x),flush=True)
print('done',k)
