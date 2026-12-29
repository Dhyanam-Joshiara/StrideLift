"""add.py module [skip,names]: puts all drawings of a group in the queue"""
import sys,json,importlib; m=sys.argv[1]; skip=set(sys.argv[2].split(',')) if len(sys.argv)>2 else set(); importlib.import_module(m); from moves import ALL
N=[]
for r in json.load(open('group_%s.json'%m[2:])):
    a=r['art'] or r['id']
    if a in ALL and a not in N and a not in skip: N.append(a)
open('queue.txt','a').write(''.join('%s:%s:%s\n'%(n,s,m) for n in N for s in('male','female'))); print(m,len(N))
