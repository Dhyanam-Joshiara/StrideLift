"""upper.py out.png name.sex@t ... : new arms close up, shaded, from the camera of the drawing and from a second side"""
import sys; from hbef import *
def tile(a,W=300,h=8.2):
    a,_,t=a.partition('@'); nm,sx=a.rsplit('.',1); t=float(t or .5); sx={'m':'male','f':'female'}[sx]; e=ALL[nm](fig(sx)); p='lf/%s.%s.pkl'%(nm,sx); c=(pickle.load(open(p,'rb')).get('cam') if os.path.exists(p) else None) or e.cam; arms.Arms(e,nm); A,ctr=pic(e,t,c,None,W,h); B,_=pic(e,t,(c[0]+75,12),ctr,W,h); cv2.putText(A,'%s %.2f'%(nm,t),(4,13),0,.42,(80,230,255),1,cv2.LINE_AA); return np.vstack([A,B])
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    load(); cams.apply()
    with ProcessPoolExecutor(4) as X: I=list(X.map(tile,sys.argv[2:]))
    c=8; I+=[np.zeros_like(I[0])]*(-len(I)%c); cv2.imwrite(sys.argv[1],np.vstack([np.hstack(I[i:i+c]) for i in range(0,len(I),c)]))
