"""finer body: 24 muscle parts (the same as the 2D body in the app) and thin lines that follow the muscles.
Lines are written for the man in his resting pose; the woman gets them through her own joints."""
import numpy as np
from rig import nrm
PARTS=['chestMiddle','chestUpper','chestLower','shoulderFront','shoulderSide','shoulderBack','backSides','backMiddle','backLower','backTop','bicepsFront','bicepsSide','forearm','tricepsOuter','tricepsLong','thighFront','thighBack','glutes','calf','thighInner','hipSide','calfDeep','absFront','absSide']
def ramp(x,a,b): return np.clip((x-a)/(b-a),0,1)
def arm_frame(j,d,c):
    """h along the upper arm, front and outward share of the surface direction are computed by the caller"""
    S,B,C=j['upperarm01'+d],j['lowerarm01'+d],j['wrist'+d]; a=nrm(B-S); f=nrm((C-B)-np.dot(C-B,a)*a); g=1 if d=='.L' else -1; o=np.cross(a,f)*g
    if o[0]*g<0: o=-o
    return ((c-S)@a)/np.linalg.norm(B-S),a,f,o
def part(fig,A,name,only=None):
    m=part_(fig,A,name,only); g=getattr(fig,'leg',None)
    return m&(A[...,0]*(1 if g=='.L' else -1)>0) if g and name in('thighFront','thighBack','thighInner','glutes','hipSide','calf','calfDeep') else m
def part_(fig,A,name,only=None):
    c=A[...,:3]; n=nrm(A[...,3:6]); w={k:A[...,6+i] for i,k in enumerate(fig.cn)}; j=fig.r.j; male=fig.sex=='male'; k=1 if male else .84; x=c[...,0]; ax=np.abs(x); y=c[...,1]; z=c[...,2]; sy=j['upperarm01.L'][1]; hip=j['upperleg01.L'][1]; kn=j['lowerleg01.L'][1]; wy=fig.wy; out=np.zeros(y.shape,bool)
    trunk=w['trunk']>.5
    H=(sy-wy)/3.49   # heights of the trunk against the man's
    def line(q,swap=False): q=np.array(q,float); return (np.interp(ax/k,q[:,0],q[:,1])-5.61)*H+sy if not swap else np.interp((y-sy)/H+5.61,q[:,1],q[:,0])*k
    delt=line([(1.78,4.4),(1.76,4.9),(1.7,5.15),(1.45,5.62),(.98,6.02),(.8,6.2)],True)
    if name.startswith('chest'):
        if male: low=sy-1.28+.26*np.clip(ax-.7,0,9)**2+.1*np.exp(-(ax/.18)**2)
        else: low=sy-1.74+.55*np.clip(np.abs(ax-.62)-.18,0,9)**2+.3*np.exp(-(ax/.2)**2)
        base=(n[...,2]>(.02 if male else -.12))&(y<sy+.42*k-.1*ax)&(y>low)&(ax<delt)&(z>.3)&trunk; hi=sy-(.12 if male else .3)+.1*ax; lo=low+(.42 if male else .36)*(1-.75*np.clip(ax/1.35/k,0,1))
        t=getattr(fig,'aim',None); hi=hi-(.34 if t=='up' else 0); lo=lo+(.42*(1-.35*np.clip(ax/1.35/k,0,1)) if t=='low' else 0)
        return base&(y>hi) if name=='chestUpper' else base&(y<=lo) if name=='chestLower' else base&(y<=hi)&(y>lo)
    if name.startswith('shoulder') or name[:6] in('biceps','tricep') or name=='forearm':
        for d,g in(('.L',1),('.R',-1)):
            if only and d!=only: continue
            h,a,f,o=arm_frame(j,d,c); nf,no=n@f,n@o; ua=w['ua'+d[1]]>.5
            if name=='forearm': E_,W_=j['lowerarm01'+d],j['wrist'+d]; q=((c-E_)@nrm(W_-E_))/np.linalg.norm(W_-E_); out|=(w['fa'+d[1]]>.5)&(q>.03)&(q<.76-.2*np.abs(n[...,2]))
            elif name.startswith('shoulder'):
                fr=n[...,2]>.62; bk=n[...,2]<-.5; cap=((n[...,2]<.35)|(ax>=delt))&(w['sh'+d[1]]>.45)&(h>-.26)&(h<.6-.42*np.abs(np.where(fr|bk,np.abs(n[...,2])-.62*fr-.5*bk-.25,n[...,2]-.06))**1.2-.12*ramp(-(n@nrm(np.array([g,.5,0]))),-.5,.1))&(ax>1.12*k)&(n@nrm(np.array([g,.5,0]))>-.12)
                cap=cap&(n[...,1]>-.22)   # the underside of the arm is armpit, not shoulder
                out|=cap&(n[...,2]>.42 if name=='shoulderFront' else bk if name=='shoulderBack' else (n[...,2]<.76)&~bk)
            else:
                phi=np.degrees(np.arctan2(no,nf))   # 0 front, 90 outside, 180 back, -90 inside
                oval=lambda p0,p1,h0,h1:(np.abs((phi-(p0+p1)/2)/((p1-p0)/2))**2.4+np.abs((h-(h0+h1)/2)/((h1-h0)/2))**2.4)<1
                if name=='bicepsFront': out|=ua&oval(-84,58,.22,.97)
                elif name=='bicepsSide': out|=ua&oval(34,106,.32,1.02)&~oval(-84,58,.22,.97)
                elif name=='tricepsOuter': out|=ua&oval(74,178,.14,.92)
                else: q=np.where(phi<0,phi+360,phi); phi=q; out|=ua&oval(170,266,.12,.94)
        return out
    leg=w['leg']>.45
    trap=line([(0,3.86),(.4,4.55),(.72,5.12),(1.2,5.62),(1.6,5.8)]); latx=line([(.36,2.5),(.44,2.7),(.84,3.2),(1.26,3.9),(1.66,4.55),(1.75,5.0)],True); nx=n[...,0]*np.sign(x); nz=n[...,2]
    top=sy-(1.42 if male else 1.9)*(1 if male else .95)
    if name=='absFront' and getattr(fig,'core',False): return (nz>-.12)&(y<top+.1)&(y>wy-.15)&(w['arm']<.2)
    if name=='absFront': return (nz>.3)&(y<top+.1*np.cos(np.clip(ax/.8/k,0,1)*np.pi))&(y>wy-.15)&(ax<k*(.82-.16*ramp(y,wy+.9,wy)))&(w['arm']<.2)
    if name=='absSide': return (y<sy-1.72*k-.35*ramp(-nz,-.6,.5))&(y>wy-.05)&(ax>k*(.86-.16*ramp(y,wy+.9,wy)))&(nz>-.42)&(w['arm']<.2)
    low=(nz<-.3)&(y<sy-1.95*H)&(y>wy-.5)&(ax<k*(.7-.3*ramp(y,sy-2.6*H,sy-1.95*H)))&(ax>.06)&(w['arm']<.2)
    if name=='backLower': return low
    seam=sy+(.3-.12*ax/k)*H
    if name=='backMiddle': return (nz<-.2)&(y<seam)&(y>trap)&(ax>.05)&(w['arm']<.5)&(w['back']>.45)
    if name=='backTop': return (nz<.6)&(y>=seam)&(y>trap)&(y<sy+1.7*k-1.05*ramp(ax,.25,1.35))&(ax<1.42*k)&(z<j['spine01'][2]+.8)&(w['head']<.4)
    if name=='backSides': return (nz<.3)&(z<(9 if male else .42))&(y<=trap-.04)&(y>wy+.42*H)&(ax<latx+.06)&(ax>.06)&~low&(w['back']>.45)&(w['arm']<.62)
    side=ramp(nx,.35,.95); inner=np.clip((.55*k-ax)/(.5*k),0,1)
    gl=(y<hip+.82-.42*side)&(y>hip-.98+.3*side+.3*inner**2)&(nz<.2-.45*ramp(y,hip-.1,hip+.7))
    if name=='glutes': return gl&(w['hipw']>.6)&(ax>.07)
    if name=='hipSide': return (nx>.25)&(((y-(hip+.42))/.86)**2+((z-.08)/.98)**2<1)&(w['hipw']>.6)
    if name=='thighFront': return leg&(nz>.02)&(y<hip-.15-.55*ramp(-ax,-1.0,-.2))&(y>kn+.4+.12*nx)&(nx>-.62)
    if name=='thighInner': return leg&(nx<-.34)&(y<hip-.5)&(y>kn+1.2-.5*np.abs(nz))&(np.abs(nz)<.86)
    if name=='thighBack': return leg&(nz<-.12)&(y<hip-.72)&~gl&(y>kn+.42-.25*np.abs(nx))
    if name=='calf': return (nz<.14)&(y<kn-.38-.35*np.clip(np.abs(nx)-.3,0,1))&(y>kn-2.12-.32*np.cos(np.clip(nx,-1,1)*np.pi)*(nz<0)*-1)
    if name=='calfDeep': return (nz<.35)&(np.abs(nx)>.25)&(y<=kn-1.75)&(y>kn-3.2+.4*np.abs(nz))
    raise KeyError(name)
# ---------- thin lines, man at rest: front, back (x,y) and outer side (z,y) ----------
FRONT=[[(.14,6.28),(.3,6.65),(.46,7.05)],[(.98,6.02),(1.45,5.62),(1.72,5.12)],[(1.42,4.3),(1.2,4.2),(1.02,4.02)],[(1.36,3.92),(1.16,3.84),(1.0,3.66)],[(1.3,3.54),(1.12,3.48),(.98,3.32)],
 [(1.93,5.0),(2.32,4.78),(2.66,4.74)],[(2.42,4.62),(2.86,4.16),(3.18,3.9)],[(2.86,4.72),(3.2,4.32),(3.44,4.0)],[(3.62,3.62),(4.06,3.1),(4.46,2.74)],[(3.34,3.44),(3.72,3.0),(4.1,2.72)],
 [(1.02,-2.12),(.98,-2.55),(1.12,-2.86),(1.32,-2.9)],[(1.82,-2.0),(1.86,-2.4),(1.78,-2.74)],[(1.34,-3.9),(1.3,-4.7),(1.52,-5.5)],[(1.98,-3.7),(2.12,-4.4),(2.06,-5.1)]]
BACK=[[(.02,3.9),(.4,4.55),(.72,5.12),(1.2,5.62)],[(.34,2.62),(.78,3.2),(1.18,3.9),(1.52,4.55)],[(.36,2.5),(.42,3.1),(.38,3.7)],[(1.28,5.42),(1.72,5.2),(2.1,4.98),(2.5,4.86)],[(2.36,4.78),(2.72,4.4),(2.86,4.12),(3.06,4.02)],[(2.76,4.86),(3.02,4.5),(3.06,4.02)],[(3.62,3.6),(4.05,3.12),(4.5,2.7)],
 [(1.38,-1.95),(1.42,-2.5),(1.3,-2.95)],[(1.18,-3.1),(1.5,-3.2),(1.8,-3.08)],[(1.24,-4.7),(1.42,-5.12),(1.62,-4.98),(1.82,-5.2),(2.06,-4.72)],[(1.8,-5.7),(1.88,-6.3),(1.9,-6.9)]]
SIDE=[[(-.06,5.1),(.05,4.6)],[(-.3,-2.05),(-.2,-2.6),(-.32,-3.0)],[(.12,-3.7),(.2,-4.5),(.12,-5.4)]]
SHORTS_F=[[(0,2.0),(0,1.5),(.03,1.0)],[(1.28,2.0),(1.5,1.62),(1.62,1.2)],[(.42,-.95),(.5,-1.38)],[(1.55,-.9),(1.6,-1.4)]]
FACE=[[(.13,8.3),(.29,8.36),(.45,8.27)],[(.2,8.09),(.31,8.15),(.44,8.09)],[(.315,8.135),(.315,8.085)],[(.02,7.72),(.12,7.76)],[(-.2,7.44),(0,7.46),(.2,7.44)]]
EAR=[[(.64,7.98),(.52,8.08),(.41,7.97),(.44,7.74),(.54,7.6),(.62,7.66)]]
SHORTS_B=[[(0,2.0),(0,1.2),(0,.35)],[(.3,.12),(.75,-.08),(1.2,.05)],[(.62,1.5),(1.2,1.46)]]
def to_woman(p,jm,jw):
    """the same place on the woman's body"""
    x,y=p; S,E,W=[jm[k][:2] for k in('upperarm01.L','lowerarm01.L','wrist.L')]; S2,E2,W2=[jw[k][:2] for k in('upperarm01.L','lowerarm01.L','wrist.L')]; q=np.array([abs(x),y])
    if abs(x)>1.9 and y>1.5:
        a,b,c,d=(S,E,S2,E2) if (q-S)@(E-S)/((E-S)@(E-S))<1 else (E,W,E2,W2); u=b-a; t=(q-a)@u/(u@u); n=np.array([-u[1],u[0]])/np.linalg.norm(u); o=(q-a)@n; v=d-c; m=np.array([-v[1],v[0]])/np.linalg.norm(v); r=c+v*t+m*o*.8
    elif y<jm['upperleg01.L'][1]:
        K=['upperleg01.L','lowerleg01.L','foot.L']; i=0 if y>jm[K[1]][1] else 1; a,b,c,d=jm[K[i]],jm[K[i+1]],jw[K[i]],jw[K[i+1]]; t=(y-a[1])/(b[1]-a[1]); r=np.array([(c+(d-c)*t)[0]+(q[0]-(a+(b-a)*t)[0])*.86,(c+(d-c)*t)[1]])
    else: a,b=jm['upperleg01.L'][1],jm['upperarm01.L'][1]; c,d=jw['upperleg01.L'][1],jw['upperarm01.L'][1]; r=np.array([q[0]*.84,c+(d-c)*(y-a)/(b-a)])
    return (r[0]*(1 if x>=0 else -1),r[1])
# ---------- fibres: a number that changes across the muscle; lines run where it passes a whole number ----------
def limb(c,a,b,f):
    """angle round a limb in degrees, 0 = the side the vector f points to"""
    u=nrm(b-a); f=nrm(f-np.dot(f,u)*u); s=np.cross(u,f); d=c-a; return np.degrees(np.arctan2(d@s,d@f))
def fibre(fig,A,name):
    c=A[...,:3]; j=fig.r.j; k=1 if fig.sex=='male' else .84; x=np.abs(c[...,0]); y=c[...,1]; z=c[...,2]; sy=j['upperarm01.L'][1]; hip=j['upperleg01.L'][1]; kn=j['lowerleg01.L'][1]; wy=fig.wy; g=np.where(c[...,0]>=0,1,-1); m=np.stack([x,y,z],-1)
    ang=lambda px,py: np.degrees(np.arctan2(y-py,x-px)) %360
    S,E,W,H,K,T=[j[q+'.L'] for q in('upperarm01','lowerarm01','wrist','upperleg01','lowerleg01','foot')]
    if name.startswith('chest'): return ang(2.35*k,sy-.15)/11
    if name.startswith('shoulder'): return limb(m,S,E,np.array([0,0,1.]))/26+.5
    if name=='backSides': return ang(2.0*k,sy-.1)/9
    if name=='backMiddle': return ang(1.75*k,sy+.1)/10
    if name=='backTop': return ang(1.75*k,sy+.35)/12
    if name=='backLower': return x/(.24*k)
    if name.startswith('biceps') or name.startswith('triceps'): return limb(m,S,E,(W-E))/26+.5
    if name=='forearm': return limb(m,E,W,E-S)/34+.5
    if name in('thighFront','thighBack','thighInner'): return limb(m,H,K,np.array([0,0,1.]))/24+.5
    if name in('calf','calfDeep'): return limb(m,K,T,np.array([0,0,-1.]))/30+.5
    if name=='glutes': return (y-hip+.75*x)/(.36*k)
    if name=='hipSide': return np.degrees(np.arctan2(z+.1,y-(hip-.9)))/16
    if name=='absSide': return (y+.8*x*1.2-.5*z)/(.42*k)
    return np.zeros(y.shape)
