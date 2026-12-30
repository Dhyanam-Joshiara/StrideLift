"""show2.py out.png name.sex[@frame]... : stills with yellow and blue"""
import sys,numpy as np,cv2; from refine import *; import os
def paint2(fr,W,H,w=3.4,ss=2,bg=(26,36,56),ink_=(238,242,251),acc=(255,214,64),hel=(92,140,255),box=None):
    k=H/1000*ss; off=np.zeros(2)
    if box is not None: x0,y0,x1,y1=box; k=min(W/(x1-x0+40),H/(y1-y0+40))*ss; off=np.array([(x0+x1)/2-W*ss/k/2,(y0+y1)/2-H*ss/k/2])
    im=np.zeros((H*ss,W*ss,3),np.float32); im[:]=bg; q=lambda l:((lines.curve(l)-off)*k*16).round().astype(np.int32).reshape(-1,1,2)
    for L,c,a in((fr[3],hel,.62),(fr[2],acc,.78)):
        m=np.zeros(im.shape[:2],np.uint8)
        if L: cv2.fillPoly(m,[q(l) for l in L],255,cv2.LINE_AA,4)
        a_=(m/255.*a)[...,None]; im=im*(1-a_)+np.array(c)*a_
    im=im.astype(np.uint8).copy(); th=lambda x:max(1,round(x*ss*.62)); 
    ov=im.copy(); cv2.polylines(ov,[q(l) for l in fr[4]],False,(120,86,10),th(w*.6),cv2.LINE_AA,4); im=cv2.addWeighted(ov,.6,im,.4,0)
    for L,ww in((fr[1],w*.55),(fr[0],w)): cv2.polylines(im,[q(l) for l in L],False,ink_,th(ww),cv2.LINE_AA,4)
    return cv2.resize(im,(W,H),interpolation=cv2.INTER_AREA)
if __name__=='__main__':
    load(); ims=[]
    for a in sys.argv[2:]:
        a,_,i=a.partition('@'); nm,sx=a.rsplit('.',1); sx={'m':'male','f':'female'}[sx]; d0=pickle.load(open('lf/%s.%s.pkl'%(nm,sx),'rb')); N=len(d0['frames']); i=int(i) if i else (N//3); fr=refine(nm,sx,[i])['frames'][0]; P=np.vstack(fr[0]); im=paint2(fr,560,560,box=(*P.min(0),*P.max(0))); cv2.putText(im,a,(8,20),0,.55,(150,170,210),1,cv2.LINE_AA); ims.append(im)
    c=4 if len(ims)>3 else len(ims); ims+=[np.zeros_like(ims[0])]*(-len(ims)%c); cv2.imwrite(sys.argv[1],np.vstack([np.hstack(ims[i:i+c]) for i in range(0,len(ims),c)])[...,::-1])
