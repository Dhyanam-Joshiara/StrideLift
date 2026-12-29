"""after pack.py: catalogue entries get their own drawing, kLineArt gets the list, replaced old drawings are listed"""
import re,glob,os,sys
R=os.environ.get('GYM','/home/user/Gym')+'/'; F=R+'lib/catalog/exercise_catalog.dart'; s=open(F).read()
have=lambda n: all(os.path.exists(R+'assets/lines/%s.%s.bin'%(n,x)) for x in 'mf')
OWN={'swim','outdoor-cycling','kettlebell-high-pull','kettlebell-push-press','wide-row','cable-romanian-deadlift','yuris-shoulder-band-warmup'}
i=s.index('kSportIcons'); sport=set(re.findall(r"'([^']+)':\s*'",s[i:s.index('};',i)]))
out=[];n=0;used=set();bare=[];p=0
for m in re.finditer(r"id: '([^']+)',(.*?)art: '([^']*)',",s,re.S):
    d,mid,art=m.groups()
    if (art=='' or d in OWN) and have(d) and art!=d: art=d; n+=1
    out.append(s[p:m.start()]+"id: '%s',%sart: '%s',"%(d,mid,art)); p=m.end(); used.add(art)
    if art=='' and d not in sport: bare.append(d)
s2=''.join(out)+s[p:]; open(F,'w').write(s2)
L=sorted({f.split('/')[-1][:-6] for f in glob.glob(R+'assets/lines/*.bin') if have(f.split('/')[-1][:-6])}); G=R+'lib/widgets/line_art.dart'; g=open(G).read()
g=re.sub(r"const kLineArt = \{[^}]*\};","const kLineArt = {\n"+''.join("  '%s',\n"%x for x in L)+"};",g); open(G,'w').write(g)
old=[os.path.basename(x)[:-4] for x in glob.glob(R+'assets/art/*.txt')]
print('connected',n,'| new drawings',len(L),'| without any drawing',bare)
print('new but unused',[x for x in L if x not in used]); print('still old',len([x for x in old if x in used and x not in L]),[x for x in old if x in used and x not in L][:60])
gone=[x for x in old if x in L or x not in used]; open(os.path.dirname(os.path.abspath(__file__))+'/replaced.txt','w').write('\n'.join(sorted(gone))+'\n'); print('replaced old files',len(gone))
