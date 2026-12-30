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
        # for the skin only: the upper part of the arm follows the arm but hardly its twist, so the shoulder never wrings
        s.bones=s.names+['uar.L','uar.R']; B2=np.zeros((len(V),2))
        for b,l in W.items():
            for k,d in enumerate(('.L','.R')):
                if b in('upperarm01'+d,'shoulder01'+d):
                    for v,w in l: B2[v,k]+=w*(1 if b[0]=='u' else .55)
        tot=np.zeros(len(V))
        for b,l in W.items():
            for r_,k in reduce_name(b):
                for v,w in l: tot[v]+=w*k
        B2/=tot[:,None]+1e-12; s.S=np.c_[M,B2]
        for k,d in enumerate(('.L','.R')): s.S[:,ix['uarm'+d]]=np.maximum(0,s.S[:,ix['uarm'+d]]-B2[:,k])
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
            hold=p.get('hold'+d); psi=p.get('psi'+d,0.); L1,L2=np.linalg.norm(E0-S0),np.linalg.norm(W0-E0)
            if hold is not None: E,Wp,Rhold,s.miss=s.reach(S,tgt,L1,L2,pole,psi,hold,p['G_'+d],p['grip'+d],d)
            else: E,Wp=s.ik(S,tgt,L1,L2,s.swing(S,tgt,pole,psi)); Rhold=None
            def seg(A0,B0,A,B,ref0,ref): return frame(B-A,ref)@frame(B0-A0,ref0).T
            ax0=np.cross(E0-S0,W0-E0); ax=np.cross(E-S,Wp-E)
            if np.linalg.norm(ax)<1e-3: ax=np.cross(E-S,-pole)
            ax=nrm(ax); lastax=ax
            Ru=seg(S0,E0,S,E,np.cross(ax0,E0-S0),np.cross(ax,E-S)); put('uarm'+d,Ru,S0,S)
            a_=nrm(E-S); c_=nrm(Rk@(E0-S0)); v_=np.cross(c_,a_); n_=np.linalg.norm(v_); Rs=(rot(v_,np.degrees(np.arctan2(n_,c_@a_))) if n_>1e-6 else np.eye(3))@Rk; D_=Ru@Rs.T; tw=np.arctan2(((D_[2,1]-D_[1,2])*a_[0]+(D_[0,2]-D_[2,0])*a_[1]+(D_[1,0]-D_[0,1])*a_[2])/2,(np.trace(D_)-1)/2); put('uar'+d,rot(a_,38*np.sin(tw))@Rs,S0,S)
            Rf=seg(E0,W0,E,Wp,np.cross(ax0,W0-E0),np.cross(ax,Wp-E)); put('farm'+d,Rf,E0,E)
            H0=j['finger3-1'+d]; fd0=nrm(H0-W0); pn0=nrm(np.cross(j['finger2-1'+d]-W0,j['finger5-1'+d]-W0))*sg
            hd=p.get('grip'+d)
            Rh=Rhold if Rhold is not None else Rf if hd is None else frame(hd[0],hd[1])@frame(fd0,pn0).T
            put('hand'+d,Rh,W0,Wp)
            a=nrm(Wp-E); r0=nrm(np.cross(a,Rf@pn0)); r1=np.cross(a,Rh@pn0); r1=nrm(r1)
            ang=np.degrees(np.arctan2(np.dot(np.cross(r0,r1),a),np.dot(r0,r1)))
            put('ftw'+d,rot(a,ang*.6)@Rf,j['lowerarm02'+d],at('farm'+d,j['lowerarm02'+d]))
            curl=p.get('curl'+d,p.get('curl',75)); G_=p.get('G_'+d)
            for i in range(1,6):
                pv='hand'+d; Rg=Rh
                for k in(1,2,3):
                    h=j['finger%d-%d%s'%(i,k,d)]
                    if i==1: axl=np.cross(j['finger1-2'+d]-j['finger1-1'+d],j['finger3-1'+d]-j['finger1-1'+d]); c=curl*.45*(k>1)+curl*.12
                    else: axl=np.cross(fd0,-pn0) if False else np.cross(j['finger%d-2%s'%(i,d)]-j['finger%d-1%s'%(i,d)],pn0); c=curl*(1.0 if k<3 else .7)
                    if G_ is not None: Rg=Rh@G_['thumb'][k-1] if i==1 else Rg@G_['curl'][(i,k)]
                    else: Rg=Rg@rot(axl,c)
                    put('f%d-%d%s'%(i,k,d),Rg,h,at(pv,h)); pv='f%d-%d%s'%(i,k,d)
            s.info['palm'+d]=at('hand'+d,W0+(H0-W0)*.95+pn0*.32) if hold is None else np.asarray(hold[0],float)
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
    def swing(S,T,pole,psi):
        """the elbow turns round the line from shoulder to hand"""
        return pole if not psi else rot(T-S,psi)@np.asarray(pole,float)
    def reach(s,S,W,a,b,pole,psi,hold,G,grip,d):
        """the hand stays closed round the handle (point c, direction x) and turns round it until the wrist follows the forearm"""
        c,x,lo,hi=hold[:4]; loose=hold[4] if len(hold)>4 else 0; X_=x; K0=nrm(s.j['finger2-1'+d]-s.j['finger5-1'+d]); W0=s.j['wrist'+d]; x0,pn0=G['x0'],G['pn']; f0=nrm(G['fd']-G['fd']@x0*x0); sg=np.sign(np.cross(x0,f0)@pn0); B=np.stack([x0,f0,pn0],1); W=np.asarray(W,float); fl=nrm(np.asarray(grip[0],float)); pl=nrm(np.asarray(grip[1],float))
        for _ in range(9):
            E,Wk=s.ik(S,W,a,b,s.swing(S,W,pole,psi)); f=nrm(Wk-E)
            if loose:
                # a band or a kettlebell handle gives way: tilt it until the hand is in line with the forearm
                t=np.degrees(np.arcsin(np.clip(X_@f,-1,1))); q=np.clip(t,-9,9); q=t-np.clip(t-q,-loose,loose); u=X_-X_@f*f
                if np.linalg.norm(u)>1e-3: x=nrm(u)*np.cos(np.radians(q))+f*np.sin(np.radians(q))
            f=nrm(f-f@x*x); g=nrm(np.cross(x,f))*sg; be=np.arctan2(pl@f,fl@f); be=np.clip(be,np.radians(lo),np.radians(hi)); fd=np.cos(be)*f-np.sin(be)*g; pn=sg*np.cross(x,fd); R=np.stack([x,fd,pn],1)@B.T; Wn=c-R@(G['c0']-W0); W=W*.35+Wn*.65 if _<7 else Wn
        E,Wk=s.ik(S,W,a,b,s.swing(S,W,pole,psi)); gap=W-Wk; g_=np.linalg.norm(gap)
        if g_>1e-6: z=np.clip((.55-g_)/.2,0,1); E=E+gap*.5*z; Wk=Wk+gap*z; g_=max(0.,g_-.22)   # the last centimetre: shoulder and arm give a little, the hand never leaves the handle
        return E,Wk,R,float(g_)
    @staticmethod
    def ik(S,T,a,b,pole):
        v=T-S; L=np.linalg.norm(v); u=v/L; L=min(L,(a+b)*.9995); L=max(L,abs(a-b)*1.02); T=S+u*L
        x=(a*a-b*b+L*L)/(2*L); h=np.sqrt(max(0,a*a-x*x)); pp=nrm(pole-np.dot(pole,u)*u); return S+u*x+pp*h,T
    def skin(s,T):
        Q=[];D=[]
        for n in s.bones:
            R,t=T[n]; q=q_of(R); Q.append(q); D.append(.5*qm(np.array([0,*t]),q))
        Q=np.array(Q);D=np.array(D); M=s.S; sg=1.; ix={n:i for i,n in enumerate(s.bones)}
        # every bone turns the short way from its parent, so neighbouring skin never chooses different ways
        up={'s4':'s5','s3':'s4','s2':'s3','s1':'s2','s5':'root','neck01':'s1','neck02':'neck01','neck03':'neck02','head':'neck03'}
        for d in('.L','.R'): up.update({'clav'+d:'s1','uar'+d:'clav'+d,'uarm'+d:'uar'+d,'farm'+d:'uarm'+d,'ftw'+d:'farm'+d,'hand'+d:'ftw'+d,'uleg'+d:'root','lleg'+d:'uleg'+d,'foot'+d:'lleg'+d,'toe'+d:'foot'+d}); up.update({'f%d-%d%s'%(i,k,d):('hand'+d if k==1 else 'f%d-%d%s'%(i,k-1,d)) for i in range(1,6) for k in(1,2,3)})
        for n,p_ in up.items():
            if Q[ix[n]]@Q[ix[p_]]<0: Q[ix[n]]*=-1; D[ix[n]]*=-1
        q=(M*sg)@Q; d=(M*sg)@D; n=np.linalg.norm(q,axis=1,keepdims=True); q/=n; d/=n
        v=s.V; w=q[:,:1]; r=q[:,1:]; out=v+2*np.cross(r,np.cross(r,v)+w*v)
        t=2*(w*d[:,1:]-d[:,:1]*r+np.cross(r,d[:,1:])); return out+t
