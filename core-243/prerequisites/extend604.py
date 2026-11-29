import pathlib,json,re,ast,subprocess,os,time,fcntl,datetime,resource,hashlib
B=pathlib.Path('/home/miste/lefttosolve/open-math-agents');D=B/'.oma/compress604';FC=B/'.oma/formal-conjectures';I=D/'extension';I.mkdir(exist_ok=True)
roots=json.loads((D/'probe-seed-7.json').read_text())['roots']
s=(D/'Root604GenerateFuel.lean').read_text().split('def main : IO Unit')[0]
s=s.replace('700000','100000')
s+='''
def main : IO Unit := do
'''
for i,r in sorted(enumerate(roots),key=lambda x:(5-x[1][4],-x[1][3])):
 if i==0:continue
 S,Pi,O,seen,spent=r;b=5-spent;O=O[::-1];F=[3**j for j in range(b+1)]
 for y in O[::-1]:F=[z for w in F for z in [w,y*w] if z<=2**60]
 s+=f'''  try
    let out ← IO.FS.Handle.mk "{I}/r{i}-raw.lean" IO.FS.Mode.write
    let cnt ← IO.mkRef 0
    let ids ← IO.mkRef 0
    let result ← Root604Fr.certify out ids cnt ⟨{O},{F},{S},{Pi},{seen+1},{2*seen+1},{b},0,Root604Fr.liveC {seen+1} {F}⟩ 2000
    IO.println s!"DONE {i} nodes {{← cnt.get}} chunks {{← ids.get}} root {{result.cuts}}"
  catch e => IO.println s!"STOP {i} {{e}}"
'''
(I/'Generate.lean').write_text(s)
print('prepared',flush=True)
