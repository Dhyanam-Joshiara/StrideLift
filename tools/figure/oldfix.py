import cv2,json,numpy as np,subprocess,sys,os,re
from skimage.morphology import skeletonize
from lines import trace,join,smooth
R=json.load(open('oldm.json')); OUT='oldnew/'; os.makedirs(OUT,exist_ok=True); LINE={'squat'}
def load(n,i): return cv2.imread('oldfix/%s_%d.png'%(n,i),0)
def restroke(a,w):
    m=cv2.morphologyEx((a>110).astype(np.uint8),cv2.MORPH_CLOSE,cv2.getStructuringElement(cv2.MORPH_ELLIPSE,(5,5))); sk=skeletonize(m>0); L=[smooth(l,2.2) for l in join(trace(sk)) if len(l)>7]; c=np.zeros((1024,1024),np.uint8)
    for l in L: cv2.polylines(c,[(l*16).round().astype(np.int32).reshape(-1,1,2)],False,255,max(1,int(round(w))),cv2.LINE_AA,4)
    big=(cv2.distanceTransform(m,cv2.DIST_L2,5)>w*1.7).astype(np.uint8)
    return c
def fit(a,b,y0,box):
    """size and place of b so that its feet cover the feet of a: score, scale, dx, dy (half resolution)"""
    H=512; A=cv2.resize(cv2.dilate((a>110).astype(np.float32),np.ones((7,7))),(H,H),interpolation=cv2.INTER_AREA); A[:y0//2-6]=0; FA=np.fft.rfft2(A,(1024,1024)); y1=int(box[3]); hb=box[3]-box[1]; B0=(b>110).astype(np.float32); B0[:int(y1-hb*.17)]=0; best=None; base=None
    for sc in(1,.84,.88,.92,.96,1.04,1.08,1.12,1.17):
        B=cv2.warpAffine(B0,np.float32([[sc/2,0,0],[0,sc/2,0]]),(H,H),flags=cv2.INTER_AREA); n=B.sum()+1; C=np.fft.irfft2(FA*np.conj(np.fft.rfft2(B,(1024,1024))),(1024,1024))/n; R_=70; W=np.vstack([np.hstack([C[-R_:,-R_:],C[-R_:,:R_]]),np.hstack([C[:R_,-R_:],C[:R_,:R_]])]); i=int(W.argmax()); dy,dx=divmod(i,2*R_); q=float(W.max()); r=(q,sc,(dx-R_)*2,(dy-R_)*2)
        if sc==1: base=float(C[0,0]); same=r
        if best is None or q>best[0]: best=r
    if best[1]!=1 and not (best[0]>=.9 and same[0]<.72): best=same
    return best,base
def svg(im,dx=0,dy=0):
    big=cv2.resize(im,(2048,2048),interpolation=cv2.INTER_CUBIC); big=cv2.GaussianBlur(big,(0,0),1.1); cv2.imwrite('t_%d.pgm'%os.getpid(),255-big); s=subprocess.run(['potrace','-b','svg','--flat','-a','1.15','-O','0.6','-t','14','-k','0.5','-o','-','t_%d.pgm'%os.getpid()],capture_output=True,text=True).stdout; return s
def path(im):
    s=svg(im); d=' '.join(re.findall(r' d="([^"]*)"',s)); 
    # potrace units: 0.1 of a pixel, y up; 2048 px = 512 units
    t=re.findall(r'[MmLlCcZzHhVv]|-?\d+(?:\.\d+)?',d); out=[]; cmd=''; k=.025; i=0; 
    while i<len(t):
        if t[i].isalpha(): cmd=t[i]; i+=1; 
        if cmd in 'zZ': out.append('z'); cmd=''; continue
        n={'m':2,'l':2,'c':6}[cmd.lower()]; v=list(map(float,t[i:i+n])); i+=n; r=[]
        for j,x in enumerate(v): r.append(x*k if j%2==0 else (-x*k if cmd.islower() else 512-x*k))
        out.append(cmd+' '.join(('%.1f'%q).rstrip('0').rstrip('.') or '0' for q in r)); 
        if cmd=='M': cmd='L'
        elif cmd=='m': cmd='l'
    return ''.join(out)
def work(n):
    w,b=R[n]; F=[load(n,i) for i in range(len(w))]; lines=[l.strip() for l in open('/home/user/Gym/assets/art/%s.txt'%n) if l.strip()]; idx=list(range(len(F))); note=[]
    if len(F)==3 and w[1]>1.7*max(w[0],w[2]): idx=[0,2]; note.append('middle left out')
    if any(q[2]>=1020 or q[3]>=1020 or q[0]<=1 or q[1]<=1 for q in b): return None
    inkn=[(F[i]>60).sum() for i in range(len(F))]; bad=[i for i in idx if inkn[i]<.15*max(inkn)]
    if bad and len(idx)-len(bad)>=2: idx=[i for i in idx if i not in bad]; note.append('empty picture left out')
    ws=[w[i] for i in idx]; ref=None
    if max(ws)/min(ws)>1.3: ref=max(sorted(ws)[0] if len(ws)==2 else sorted(ws)[1] if sorted(ws)[1]<1.35*min(ws) else min(ws),4.0)
    ch=set()
    if ref:
        for i in idx:
            if w[i]>ref*1.25 or w[i]<ref*.75: F[i]=restroke(F[i],ref); ch.add(i); note.append('line %d'%i)
    base=max(idx,key=lambda i:b[i][3]-b[i][1]); hb=b[base][3]-b[base][1]; y0=int(b[base][3]-hb*.17)
    for i in idx:
        if i==base: continue
        top=b[base][1]; ye=int(top+hb*.17); At=cv2.dilate((F[base][top:ye]>110).astype(np.uint8),np.ones((9,9))); Bt=(F[i][top:ye]>110).astype(np.uint8)
        if Bt.sum()>200 and (At*Bt).sum()/Bt.sum()>.55: continue
        (q,sc,dx,dy),q0=fit(F[base],F[i],max(0,y0),b[i])
        if q>.66 and q-q0>.1 and (sc!=1 or dx or dy): F[i]=cv2.warpAffine(F[i],np.float32([[sc,0,dx],[0,sc,dy]]),(1024,1024),flags=cv2.INTER_CUBIC); ch.add(i); note.append('%d: x%.2f %+d%+d %.2f>%.2f'%(i,sc,dx,dy,q0,q))
    if not note: return None
    X=[np.where(F[i]>110)[1] for i in idx]; out=[path(F[i]) if i in ch else lines[i] for i in idx]; open(OUT+n+'.txt','w').write('\n'.join(out)+'\n'); return n,note
if __name__=='__main__':
    for n in sys.argv[1:]:
        try: print(work(n))
        except Exception as e: print('FAIL',n,repr(e))
