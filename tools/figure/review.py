"""review.py module out n1,n2,... : per exercise man at start, middle with arrow, end, woman at middle"""
import sys,importlib; mod,out=sys.argv[1:3]; importlib.import_module(mod); from moves import *; from moves import ALL; import lines
import cams; cams.apply()
G=__import__('json').load(open('group_%s.json'%mod[2:])); N=[]
for r in G:
    a=r['art'] or r['id']
    if a in ALL and a not in N: N.append(a)
nm={(r['art'] or r['id']):r['name'] for r in G}
if len(sys.argv)>3 and ':' in sys.argv[3]: a,b=map(int,sys.argv[3].split(':')); N=N[a:b]
elif len(sys.argv)>3: N=sys.argv[3].split(',')
cells=[]
for n in N:
    for sx,t in(('male',0),('male',.55),('male',1),('female',.75)):
        e=ALL[n](fig(sx)); e.f.only=cams.SIDE.get(n); y,p,c,h,W,H=e.cam; e.p=e.pose(t); fr=lines.frame(e.f,e.p,e.props,Cam(y,p,c,h,int(W*.6),int(H*.6)),e.work,least=12); im=lines.paint(fr,int(W*.31),int(H*.31),w=5)
        if t==.55 and getattr(e,'arrow',None) and not getattr(e,'cyclic',False): im=arrow(im,path(n,sx,.31),1,.4)
        s=min(232/im.shape[1],1); im=cv2.resize(im,None,fx=s,fy=s,interpolation=cv2.INTER_AREA); o=np.zeros((224,234,3),np.uint8); o[:]=(26,36,56); y0=(224-im.shape[0])//2; x0=(234-im.shape[1])//2; o[y0:y0+im.shape[0],x0:x0+im.shape[1]]=im; o[:,-1]=(50,66,95); cells.append(o)
    cv2.putText(cells[-4],nm.get(n,n)[:34],(4,13),cv2.FONT_HERSHEY_SIMPLEX,.4,(120,255,180),1,cv2.LINE_AA)
R=[np.hstack(cells[i:i+8]+[cells[0]*0]*(8-len(cells[i:i+8]))) for i in range(0,len(cells),8)]; cv2.imwrite(out,np.vstack(R)[...,::-1]); print(out,len(N))
