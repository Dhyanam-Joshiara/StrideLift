"""ready equipment. Every function returns a list for props(). c = place of the hand (f.r.info['palm.L'] etc), fl = s.floor"""
from m_legs import *
def kettlebell(c,down=(0,-1,0),k=1.):
    """hand holds the handle at c, the ball hangs in direction down"""
    c=np.asarray(c,float); d=nrm(down); x=nrm(np.cross(d,[.13,.2,1.])); a=c+x*.55*k; b=c-x*.55*k; o=c+d*1.35*k
    return [tube([o+x*.62*k-d*.45*k,a+d*.25*k,c+x*.28*k-d*.06,c-x*.28*k-d*.06,b+d*.25*k,o-x*.62*k-d*.45*k],.13*k),ball(o,.88*k)]
def ezbar(c,L=5.2,r=1.5):
    c=np.asarray(c,float); return [tube([c-X*L,c-X*2.2,c-X*1.5+Y*.22,c-X*.8,c+X*.8,c+X*1.5+Y*.22,c+X*2.2,c+X*L],.13)]+[q for s_ in(1,-1) for q in plate(c+X*s_*(L-1.0),X,r,.36)]
def shortbar(c,L=3.0): c=np.asarray(c,float); return [cyl(c-X*L,c+X*L,.14)]
def disc(c,ax=(0,0,1),r=1.5): return plate(c,nrm(ax),r,.42)
def band(*pts): return [('wire',[np.asarray(p,float) for p in pts])]
def loopband(a,b,out=.55):
    """mini band around both legs at the points a and b"""
    a,b=np.asarray(a,float),np.asarray(b,float); x=nrm(b-a); return [('wire',[a-x*out+Z*.1,a+Z*out,b+Z*out,b+x*out+Z*.1]),('wire',[a-x*out,a-Z*out,b-Z*out,b+x*out])]
def handle(c,ax,to):
    """cable handle in the hand at c (grip axis ax) and the cable to the point to"""
    c,to=np.asarray(c,float),np.asarray(to,float); ax=nrm(ax); u=nrm(to-c); ring=c+u*.95; return [cyl(c-ax*.62,c+ax*.62,.16),('wire',[c-ax*.6,ring]),('wire',[c+ax*.6,ring]),('wire',[ring,to])]
def pulley(p,x=1.): p=np.asarray(p,float); return [cyl(p-X*.16,p+X*.16,.55,26)]
def post(x,z,fl,h=20.5): return tower(x,z,fl,h)
def ring(c,rope=9.): c=np.asarray(c,float); t=np.linspace(0,2*np.pi,15); P=[c+np.array([0,.78*np.sin(a)+.78,.78*np.cos(a)]) for a in t]; return [tube(P,.13,10),('wire',[c+Y*1.56,c+Y*(1.56+rope)])]
def bench(fl,y=-4.0,z0=-7.,z1=3.6,x=0,w=1.7): return [box([x,y,(z0+z1)/2],[w,.5,z1-z0])]+[q for z in(z0+.9,z1-.9) for q in(box([x,(y+fl)/2,z],[.5,y-fl-.3,.5]),box([x,fl+.2,z],[3.0,.4,.6]))]
def crate(fl,z,h=3.,w=5.,d=3.4,x=0): return [box([x,fl+h/2,z],[w,h,d])]
def exball(c,r=3.3): return [ball(c,r,18)]
def wall(z,fl,h=17.,x=6.): return [box([0,fl+h/2,z],[2*x,h,.3])]
def smith(bar,fl,x=5.4,h=20.): b=np.asarray(bar,float); return [cyl(b-X*6.2,b+X*6.2,.14)]+[q for s_ in(1,-1) for q in plate(b+X*s_*6.6,X,1.9,.45)]+[box([s_*x,fl+h/2,b[2]],[.3,h,.3]) for s_ in(1,-1)]+[box([s_*x,fl+.2,b[2]],[.8,.4,5.]) for s_ in(1,-1)]
def trapbar(c,r=2.2): c=np.asarray(c,float); P=[[2.0,0,1.5],[3.2,0,0],[2.0,0,-1.5],[-2.0,0,-1.5],[-3.2,0,0],[-2.0,0,1.5],[2.0,0,1.5]]; return [cyl(c+np.array(P[i]),c+np.array(P[i+1]),.14) for i in range(6)]+[q for s_ in(1,-1) for q in [cyl(c+X*s_*3.2,c+X*s_*7.4,.14)]+plate(c+X*s_*5.6,X,r,.42)]
def landmine(end,fl,z=-9.,x=0): e=np.asarray(end,float); b=np.array([x,fl+.4,z]); u=nrm(e-b); return [cyl(b,e,.15),cyl(b-Y*.4,b+Y*.4,.6)]+plate(e-u*1.6,u,1.9,.45)
def bars(fl,y,x=1.95,z0=-3.4,z1=2.6): return [cyl([q*x,y,z0],[q*x,y,z1],.17) for q in(1,-1)]+[cyl([q*x,y,z],[q*x,fl,z],.17) for q in(1,-1) for z in(z0,z1)]+[box([q*x,fl+.15,(z0+z1)/2],[1.2,.3,z1-z0+1.4]) for q in(1,-1)]
def highbar(by,fl,x=5.6): return [cyl([-x,by,0],[x,by,0],.17)]+[box([q*(x+.2),(by+.6+fl)/2,0],[.6,by+.6-fl,.6]) for q in(1,-1)]+[box([q*(x+.2),fl+.2,0],[.9,.4,5]) for q in(1,-1)]
def key(t,*frames):
    """key(t,(0,a),(.4,b),(1,c)): smooth value between key moments, numbers or points"""
    T=[f[0] for f in frames]; V=[np.asarray(f[1],float) for f in frames]
    if t<=T[0]: return V[0] if V[0].ndim else float(V[0])
    for i in range(len(T)-1):
        if t<=T[i+1]: u=(t-T[i])/(T[i+1]-T[i]); u=u*u*(3-2*u); v=V[i]*(1-u)+V[i+1]*u; return v if v.ndim else float(v)
    return V[-1] if V[-1].ndim else float(V[-1])
