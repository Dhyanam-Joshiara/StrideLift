import math
import os
import random
import re
import subprocess
import tempfile

import skia
from fontTools.svgLib.path import parse_path
from fontTools.pens.basePen import BasePen
from fontTools.pens.recordingPen import RecordingPen
from PIL import Image

ART = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "assets", "art")


def load(slug):
    with open(os.path.join(ART, slug + ".txt")) as f:
        return [l.strip() for l in f if l.strip()]

class SP(BasePen):
    def __init__(s): super().__init__(None); s.p=skia.PathBuilder() if hasattr(skia,'PathBuilder') else skia.Path()
    def _moveTo(s,a): s.p.moveTo(*a)
    def _lineTo(s,a): s.p.lineTo(*a)
    def _curveToOne(s,a,b,c): s.p.cubicTo(*a,*b,*c)
    def _closePath(s): s.p.close()
    def _endPath(s): pass
def path(d):
    q=SP(); parse_path(d,q); p=q.p.detach() if hasattr(q.p,'detach') else q.p
    p.setFillType(skia.PathFillType.kEvenOdd); return p
S=8
def spline(pts,closed=False,step=0.5):
    P=[(p[0],p[1]) for p in pts]; K=[len(p)>2 and p[2]=='c' for p in pts]
    n=len(P); segs=n if closed else n-1; out=[]
    def g(i): return P[i%n] if closed else P[max(0,min(n-1,i))]
    def k(i): return K[i%n] if closed else (i<=0 or i>=n-1 or K[i])
    for i in range(segs):
        p1,p2=g(i),g(i+1); L=math.dist(p1,p2)
        def tan(j):
            a,b,c=g(j-1),g(j),g(j+1); d1=math.dist(a,b) or 1e-6; d2=math.dist(b,c) or 1e-6
            v=[((b[q]-a[q])/d1*d2+(c[q]-b[q])/d2*d1)/(d1+d2) for q in (0,1)]
            return v
        def endtan(o):
            t=tan(o[1]) if not k(o[1]) else None
            u=((p2[0]-p1[0])/(L or 1),(p2[1]-p1[1])/(L or 1))
            if t is None: return u
            d=2*(t[0]*u[0]+t[1]*u[1]); return (d*u[0]-t[0],d*u[1]-t[1])
        m1=tan(i) if not k(i) else endtan((i,i+1)); m2=tan(i+1) if not k(i+1) else endtan((i+1,i))
        N=max(2,int(L/step))
        for s in range(N):
            t=s/N;h1=2*t**3-3*t*t+1;h2=t**3-2*t*t+t;h3=-2*t**3+3*t*t;h4=t**3-t*t
            out.append(tuple(h1*p1[q]+h2*L*m1[q]+h3*p2[q]+h4*L*m2[q] for q in (0,1)))
    out.append(P[0] if closed else P[-1]); return out
def poly(pts):
    b=skia.PathBuilder(); b.moveTo(*pts[0])
    for p in pts[1:]: b.lineTo(*p)
    b.close(); return b.detach()
def mv(p,dx,dy): return [(q[0]+dx,q[1]+dy)+tuple(q[2:]) for q in p]
class Fig:
    def __init__(s,seed=7,w=2.9):
        s.sf=skia.Surface(512*S,512*S); s.c=s.sf.getCanvas(); s.c.clear(skia.ColorWHITE); s.c.scale(S,S); s.w=w; s.r=random.Random(seed)
        s.W=skia.Paint(Color=skia.ColorWHITE,AntiAlias=True); s.B=skia.Paint(Color=skia.ColorBLACK,AntiAlias=True)
    def fill(s,pts,closed=True): s.c.drawPath(poly(spline(pts,closed)),s.W); return s
    def ink(s,pts,w=None,t=(5,5),closed=False,e=0.35,swell=0.0,z=1.0):
        w=w or s.w; q=spline(pts,closed,0.3); L=[0]
        for a,b in zip(q,q[1:]): L.append(L[-1]+math.dist(a,b))
        T=L[-1] or 1; ph=s.r.random()*6.28; f=s.r.uniform(26,40)
        if closed: f=T/max(1,round(T/f))
        for (x,y),l in zip(q,L):
            k=1.04+z*0.13*math.sin(l/f*6.28319+ph)+z*0.05*math.sin(l/f*2*6.28319+ph*2)+swell*math.sin(math.pi*l/T)
            if not closed:
                for d,tt in ((l,t[0]),(T-l,t[1])):
                    if tt>0 and d<tt: k*=e+(1-e)*math.sin(math.pi/2*d/tt)
            s.c.drawCircle(x,y,w*k/2,s.B)
        return s
    def shape(s,pts,**k): s.fill(pts); s.ink(pts,closed=True,**k); return s
    def tick(s,pts,w=None):
        q=spline(pts,False,0.5); T=sum(math.dist(a,b) for a,b in zip(q,q[1:])); return s.ink(pts,(w or s.w)*1.18,t=(T*.5,T*.5),e=0.25)
    def orig(s,d,clip,m=(1,0,0),white=False):
        k,dx,dy=m; s.c.save(); s.c.translate(dx,dy); s.c.scale(k,k)
        s.c.clipPath(poly(clip) if isinstance(clip,list) else clip,True)
        if white: s.c.drawPaint(s.W)
        s.c.drawPath(path(d),s.B); s.c.restore(); return s
    def image(s): return Image.fromarray(s.sf.makeImageSnapshot().toarray(colorType=skia.kRGBA_8888_ColorType)).convert('L')
    def trace(s):
        im=s.image().point(lambda v:255 if v>127 else 0).convert('1')
        with tempfile.TemporaryDirectory() as d:
            f=os.path.join(d,'t'); im.save(f+'.pbm')
            subprocess.run(['potrace','-b','svg','-t','60','-O','0.9','-a','1.0','-s',f+'.pbm','-o',f+'.svg'],check=True)
            with open(f+'.svg') as g: sv=g.read()
        k=512/float(re.search(r'width="([\d.]+)pt"',sv)[1])*float(re.search(r'scale\(([-\d.]+),',sv)[1])
        return ''.join(rel(d,k,512) for d in re.findall(r'<path d="([^"]+)"',sv))
def fmt(v):
    r=f'{v/10:.1f}'; r=r[:-2] if r.endswith('.0') else r
    r=re.sub(r'^(-?)0\.',r'\1.',r); return '0' if r in('-0','','-') else r
def rel(d,k,H):
    p=RecordingPen(); parse_path(d,p); o='';cur=(0,0);last=''
    q=lambda a:(round(a[0]*k*10),round((H-a[1]*k)*10))
    def nums(v):
        r=''
        for i,x in enumerate(v):
            f=fmt(x); r+=(' ' if i and not f.startswith('-') else '')+f
        return r
    for op,a in p.value:
        a=[q(z) for z in a]
        if op=='moveTo': o+='M'+nums(a[0]); cur=a[0]; last='m'
        elif op=='lineTo':
            v=(a[0][0]-cur[0],a[0][1]-cur[1]); 
            if v==(0,0): continue
            n=nums(v); o+=('l' if last!='l' else ('' if n[0]=='-' else ' '))+n; cur=a[0]; last='l'
        elif op=='curveTo':
            v=[c for z in a for c in (z[0]-cur[0],z[1]-cur[1])]; n=nums(v); o+=('c' if last!='c' else ('' if n[0]=='-' else ' '))+n; cur=a[-1]; last='c'
        elif op=='closePath': o+='z'; last='z'
    return o
