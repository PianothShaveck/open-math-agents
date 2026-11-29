from pathlib import Path
import subprocess,json
left=[33,1398,1818]
for k,m in [(20,9450),(21,198450)]:
 rs=sorted(q for q in range(m) if q%(1890 if k==20 else 9450) in left)
 nxt=[]
 with open(f'table{k}','w',buffering=1) as out:
  for q in rs:
   st=list(map(int,subprocess.check_output(['./state'],input=f'{3240*q+2705} {k}\n'.encode()).split()))
   if not st[-1]:print(json.dumps([q,list(zip(st[::2],st[1::2]))]),file=out)
   else:nxt.append(q)
 left=nxt
