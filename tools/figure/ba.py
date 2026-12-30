"""ba.py out.png name@t ... : raw pose above, natural arms below, camera of the drawing"""
import sys; from hbef import *; from make2 import ready
def one(a):
    nm,_,t=a.partition('@'); t=float(t); e,w=ready(nm,'male'); A=e.pose.__self__; e.pose=A.raw; P,c=pic(e,t,e.cam,None,300,9.); e.pose=A.pose; N_,_=pic(e,t,e.cam,c,300,9.); cv2.putText(P,'%s %.2f'%(nm,t),(4,13),0,.4,(80,230,255),1,cv2.LINE_AA); return np.vstack([P,N_])
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    load(); cams.apply()
    with ProcessPoolExecutor(4) as X: I=list(X.map(one,sys.argv[2:]))
    c=8; I+=[np.zeros_like(I[0])]*(-len(I)%c); cv2.imwrite(sys.argv[1],np.vstack([np.hstack(I[i:i+c]) for i in range(0,len(I),c)]))
