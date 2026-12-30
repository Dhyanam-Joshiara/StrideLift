"""times.py out.png name.sex n : shaded upper body at n moments"""
import sys; from hbef import *; from make2 import ready
def one(a):
    nm,sx,t=a; e,w=ready(nm,{'m':'male','f':'female'}[sx]); A,_=pic(e,t,e.cam,None,300,9.); cv2.putText(A,'%s %.2f'%(nm,t),(4,13),0,.42,(80,230,255),1,cv2.LINE_AA); return A
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    load(); cams.apply(); n=int(sys.argv[2]); J=[(x.split('.')[0],x.split('.')[1],i/n) for x in sys.argv[3:] for i in range(n)]
    for x in sys.argv[3:]: ready(x.split('.')[0],{'m':'male','f':'female'}[x.split('.')[1]])
    with ProcessPoolExecutor(4) as X: I=list(X.map(one,J,chunksize=3))
    cv2.imwrite(sys.argv[1],np.vstack([np.hstack(I[i:i+n]) for i in range(0,len(I),n)]))
