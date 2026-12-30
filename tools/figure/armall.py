import sys; from refine import *; import arms
load(); cams.apply(); k,n=int(sys.argv[1]),int(sys.argv[2]); O={}
for nm in (json.load(open('few.json')) if len(sys.argv)>3 else sorted(set(os.path.basename(p).rsplit('.',2)[0] for p in glob.glob('lf/*.pkl'))))[k::n]:
    try: O[nm]=arms.Arms(ALL[nm](fig('male')),nm,ask=True).report()
    except Exception as x: print('FAIL',nm,repr(x),flush=True)
json.dump(O,open(('few_%d.json' if len(sys.argv)>3 else 'all_%d.json')%k,'w')); print('done',k)
