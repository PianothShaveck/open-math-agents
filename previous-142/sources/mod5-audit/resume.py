from pathlib import Path
import itertools,re,subprocess,sys
r,k,total=map(int,sys.argv[1:4])
name=sys.argv[4]
old=[Path(path) for path in sys.argv[5:]]
log=Path(name)
rows=set()
for p in [*old,log]:
 if p.exists():
  for m in re.finditer(r'^profile((?: [0-9]+){5}) \| triples [0-9]+ \| survive ends [0-9]+ \| admitting completion [0-9]+ \| seconds [0-9.e+-]+$',p.read_text(),re.M):
   rows.add(tuple(map(int,m[1].split())))
caps=(16,17,17,16,16)
loss=sum(caps)-caps[r]+k-total
opts=[[k] if i==r else range(cap-loss,cap+1) for i,cap in enumerate(caps)]
todo=[v for v in itertools.product(*opts) if sum(v)==total and v not in rows]
print(len(todo),'profiles to complete',flush=True)
with log.open('a') as out:
 for v in todo:
  subprocess.run(['./fast_fiber',str(total),str(r),str(k),*(str(z) for z in v)],check=True,stdout=out)
