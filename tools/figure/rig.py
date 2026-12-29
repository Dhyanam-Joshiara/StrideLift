import numpy as np
from body import body
def nrm(v): v=np.asarray(v,float); return v/(np.linalg.norm(v,axis=-1,keepdims=True)+1e-12)
def frame(a,b):
    a=nrm(a); c=nrm(np.cross(a,b)); return np.stack([a,np.cross(c,a),c],1)
def rot(ax,deg):
    ax=nrm(ax); t=np.radians(deg); K=np.array([[0,-ax[2],ax[1]],[ax[2],0,-ax[0]],[-ax[1],ax[0],0]]); return np.eye(3)+np.sin(t)*K+(1-np.cos(t))*K@K
def q_of(R):
    w=np.sqrt(max(0,1+R[0,0]+R[1,1]+R[2,2]))/2
    if w>1e-3: return np.array([w,(R[2,1]-R[1,2])/(4*w),(R[0,2]-R[2,0])/(4*w),(R[1,0]-R[0,1])/(4*w)])
    i=int(np.argmax(np.diag(R))); j,k=(i+1)%3,(i+2)%3; s=np.sqrt(max(1e-12,1+R[i,i]-R[j,j]-R[k,k]))*2; q=np.zeros(4); q[1+i]=s/4; q[0]=(R[k,j]-R[j,k])/s; q[1+j]=(R[j,i]+R[i,j])/s; q[1+k]=(R[k,i]+R[i,k])/s; return q
def qm(a,b):
    w1,x1,y1,z1=a; w2,x2,y2,z2=b
    return np.array([w1*w2-x1*x2-y1*y2-z1*z2,w1*x2+x1*w2+y1*z2-z1*y2,w1*y2-x1*z2+y1*w2+z1*x2,w1*z2+x1*y2-y1*x2+z1*w2])
SP=['s5','s4','s3','s2','s1']
def reduce_name(b):
    side=b[-2:] if b[-2:] in('.L','.R') else ''
    n=b[:-2] if side else b
    if n in('root','pelvis'): return [('root',1)]
    if n.startswith('spine0'): return [('s'+n[-1],1)]
    if n=='breast': return [('s2',1)]
    if n.startswith('neck'): return [(n,1)]
    if n=='clavicle': return [('clav'+side,1)]
    if n=='shoulder01': return [('clav'+side,.45),('uarm'+side,.55)]
    if n.startswith('upperarm'): return [('uarm'+side,1)]
    if n=='lowerarm01': return [('farm'+side,1)]
    if n=='lowerarm02': return [('ftw'+side,1)]
    if n=='wrist' or n.startswith('metacarpal'): return [('hand'+side,1)]
    if n.startswith('finger'): return [('f%s%s'%(n[6:],side),1)]
    if n.startswith('upperleg'): return [('uleg'+side,1)]
    if n.startswith('lowerleg'): return [('lleg'+side,1)]
    if n=='foot': return [('foot'+side,1)]
    if n.startswith('toe'): return [('toe'+side,1)]
    return [('head',1)]
class Rig:
    def __init__(s,sex):
        V,F,G,B,J,W=body(sex); s.sex=sex; s.V=V; s.F=F; s.G=G
        s.j={}
        for b in B:
            s.j[b]=J[B[b]['head']]; s.j[b+'^']=J[B[b]['tail']]
        s.names=['root']+SP+['neck01','neck02','neck03','head']+[x+d for d in('.L','.R') for x in ['clav','uarm','farm','ftw','hand','uleg','lleg','foot','toe']+['f%d-%d'%(i,k) for i in range(1,6) for k in(1,2,3)]]
        ix={n:i for i,n in enumerate(s.names)}
        M=np.zeros((len(V),len(s.names)))
        for b,l in W.items():
            for r,k in reduce_name(b):
                for v,w in l: M[v,ix[r]]+=w*k
        M/=M.sum(1,keepdims=True)+1e-12; s.M=M; s.ix=ix
    def L(s,a,b): return np.linalg.norm(s.j[a]-s.j[b])
    def pose(s,p):
        j=s.j; T={}
        def put(n,R,rest,to): T[n]=(R,np.asarray(to)-R@rest)
        def at(n,x): R,t=T[n]; return R@x+t
        R=p.get('rootR',np.eye(3)); put('root',R,j['root'],p.get('root',j['root']))
        fl=p.get('spine',0)/5; tw=p.get('twist',0)/5; sd=p.get('side',0)/5; prev='root'; Rc=R
        for n in ['5','4','3','2','1']:
            h=j['spine0'+n]; Rc=Rc@rot([1,0,0],fl)@rot([0,1,0],tw)@rot([0,0,1],sd); put('s'+n,Rc,h,at(prev,h)); prev='s'+n
        Rn=Rc
        for i,n in enumerate(['neck01','neck02','neck03','head']):
            Rn=Rn@rot([1,0,0],p.get('neck',0)/4)@rot([0,1,0],p.get('look',0)/4); put(n,Rn,j[n],at(prev,j[n])); prev=n
        s.info={}
        for d,sg in(('.L',1),('.R',-1)):
            cl=p.get('clav'+d,p.get('clav',(0,0))); Rk=Rc@rot([0,0,1],sg*cl[0])@rot([0,1,0],-sg*cl[1])
            put('clav'+d,Rk,j['clavicle'+d],at('s1',j['clavicle'+d]))
            S0,E0,W0=j['upperarm01'+d],j['lowerarm01'+d],j['wrist'+d]
            S=at('clav'+d,S0); tgt=np.asarray(p['hand'+d],float); pole=np.asarray(p['elbow'+d],float)
            E,Wp=s.ik(S,tgt,np.linalg.norm(E0-S0),np.linalg.norm(W0-E0),pole)
            def seg(A0,B0,A,B,ref0,ref): return frame(B-A,ref)@frame(B0-A0,ref0).T
            ax0=np.cross(E0-S0,W0-E0); ax=np.cross(E-S,Wp-E)
            if np.linalg.norm(ax)<1e-3: ax=np.cross(E-S,-pole)
            ax=nrm(ax); lastax=ax
            Ru=seg(S0,E0,S,E,np.cross(ax0,E0-S0),np.cross(ax,E-S)); put('uarm'+d,Ru,S0,S)
            Rf=seg(E0,W0,E,Wp,np.cross(ax0,W0-E0),np.cross(ax,Wp-E)); put('farm'+d,Rf,E0,E)
            H0=j['finger3-1'+d]; fd0=nrm(H0-W0); pn0=nrm(np.cross(j['finger2-1'+d]-W0,j['finger5-1'+d]-W0))*sg
            hd=p.get('grip'+d)
            Rh=Rf if hd is None else frame(hd[0],hd[1])@frame(fd0,pn0).T
            put('hand'+d,Rh,W0,Wp)
            a=nrm(Wp-E); r0=nrm(np.cross(a,Rf@pn0)); r1=np.cross(a,Rh@pn0); r1=nrm(r1)
            ang=np.degrees(np.arctan2(np.dot(np.cross(r0,r1),a),np.dot(r0,r1)))
            put('ftw'+d,rot(a,ang*.6)@Rf,j['lowerarm02'+d],at('farm'+d,j['lowerarm02'+d]))
            curl=p.get('curl',75)
            for i in range(1,6):
                pv='hand'+d; Rg=Rh
                for k in(1,2,3):
                    h=j['finger%d-%d%s'%(i,k,d)]
                    if i==1: axl=np.cross(j['finger1-2'+d]-j['finger1-1'+d],j['finger3-1'+d]-j['finger1-1'+d]); c=curl*.45*(k>1)+curl*.12
                    else: axl=np.cross(fd0,-pn0) if False else np.cross(j['finger%d-2%s'%(i,d)]-j['finger%d-1%s'%(i,d)],pn0); c=curl*(1.0 if k<3 else .7)
                    Rg=Rg@rot(axl,c); put('f%d-%d%s'%(i,k,d),Rg,h,at(pv,h)); pv='f%d-%d%s'%(i,k,d)
            s.info['palm'+d]=at('hand'+d,W0+(H0-W0)*.95+pn0*.32)
            s.info['elbow'+d]=E; s.info['wrist'+d]=Wp; s.info['shoulder'+d]=S
            A0,K0,N0=j['upperleg01'+d],j['lowerleg01'+d],j['foot'+d]
            A=at('root',A0); K,N=s.ik(A,np.asarray(p['foot'+d],float),np.linalg.norm(K0-A0),np.linalg.norm(N0-K0),np.asarray(p['knee'+d],float))
            f0=np.array([0,0,1.]); 
            def legref(up,lo): 
                a=np.cross(nrm(K-A),nrm(N-K)); 
                pl=np.asarray(p['knee'+d],float); lat=nrm(np.cross(pl,N-A)); return lat
            lat=legref(0,0); lat0=nrm(np.cross(f0,N0-A0))
            put('uleg'+d,frame(K-A,lat)@frame(K0-A0,lat0).T,A0,A); put('lleg'+d,frame(N-K,lat)@frame(N0-K0,lat0).T,K0,K)
            Rt=p.get('footR'+d,np.eye(3)); put('foot'+d,Rt,N0,N); t0=j['toe2-1'+d]; put('toe'+d,Rt@rot([1,0,0],p.get('toe'+d,0)),t0,at('foot'+d,t0))
            s.info['ankle'+d]=N; s.info['knee'+d]=K
        s.T=T; return s.skin(T)
    @staticmethod
    def ik(S,T,a,b,pole):
        v=T-S; L=np.linalg.norm(v); u=v/L; L=min(L,(a+b)*.9995); L=max(L,abs(a-b)*1.02); T=S+u*L
        x=(a*a-b*b+L*L)/(2*L); h=np.sqrt(max(0,a*a-x*x)); pp=nrm(pole-np.dot(pole,u)*u); return S+u*x+pp*h,T
    def skin(s,T):
        Q=[];D=[]
        for n in s.names:
            R,t=T[n]; q=q_of(R); Q.append(q); D.append(.5*qm(np.array([0,*t]),q))
        Q=np.array(Q);D=np.array(D); piv=s.M.argmax(1); M=s.M; sg=np.sign(np.einsum('ik,jk->ij',Q[piv],Q)); sg[sg==0]=1
        q=(M*sg)@Q; d=(M*sg)@D; n=np.linalg.norm(q,axis=1,keepdims=True); q/=n; d/=n
        v=s.V; w=q[:,:1]; r=q[:,1:]; out=v+2*np.cross(r,np.cross(r,v)+w*v)
        t=2*(w*d[:,1:]-d[:,:1]*r+np.cross(r,d[:,1:])); return out+t
