import re,json,collections
G='/home/user/Gym/'; s=open(G+'lib/catalog/exercise_catalog.dart').read(); rows=[]
def S(b,k):
    m=re.search(r"\n\s+"+k+r": (?:'((?:[^'\\]|\\.)*)'|\"([^\"]*)\")",b); return None if not m else (m[1] if m[1] is not None else m[2]).replace("\\'","'")
done=set(re.findall(r"'([a-z0-9-]+)'",open(G+'lib/widgets/line_art.dart').read().split('const kLineArt = {')[1].split('}')[0]))
for b in re.split(r'\n  Exercise\(',s)[1:]:
    lists=re.findall(r"\n    (\w+): (?:const )?\[\n(.*?)\n    \]",b,re.S); st=[x for k,x in lists if k not in('secondary',)]; q=st[0] if st else ''
    steps=[(x or y).replace("\\'","'") for x,y in re.findall(r"'((?:[^'\\]|\\.)*)'|\"([^\"]*)\"",q)]; sec=re.search(r"secondary: \[(.*?)\]",b)
    rows.append(dict(id=S(b,'id'),name=S(b,'name'),muscle=S(b,'primary'),also=re.findall(r"'([^']+)'",sec[1]) if sec else [],equipment=S(b,'equipment'),art=S(b,'art') or '',steps=steps))
if __name__=='__main__':
    todo=[r for r in rows if not r['art'] or r['art'] not in done]; print(len(rows),len(done),len(todo),'no art',[r['name'] for r in todo if not r['art']]); print(collections.Counter(r['muscle'] for r in todo)); print(collections.Counter(r['equipment'] for r in todo)); print(todo[0]); print('no steps',sum(not r['steps'] for r in todo)); json.dump(todo,open('todo.json','w'))
