from core import *
import sys,json,math,textwrap
mini='mini' in sys.argv
def wraps(items,indent='   ',wid=96):
 return (',\n'+indent).join(', '.join(items[i:i+wid]) for i in range(0,len(items),wid))
allqs={}
for k in [20,21]:
 m,l,t=(9450,15309000,60) if k==20 else (198450,321489000,66);fac=math.factorial(k);z=(fac&-fac).bit_length()-1;d=fac>>z
 states=dict(json.loads(line) for line in read(f'table{k}').splitlines())
 qs=sorted(states)
 if mini:qs=[qs[0] if k==20 else qs[-1]]
 allqs[k]=qs
 B=2**t;c=[1]
 for h in range(k):c=[(c[i-1] if i else 0)-h*(c[i] if i<len(c) else 0) for i in range(len(c)+1)]
 ds=[]
 for i,v in enumerate(c):
  if v<0:c[i+1]-=1
  ds.append(('true' if v<0 else 'false',v%B))
 content+=f'private def digits{k} : List (Bool × ℕ) :=\n  ['+wraps([f'({b}, {v})' for b,v in ds],wid=2)+']\n\n'
 expr='0'
 for i,(b,v) in enumerate(reversed(ds)):
  gap='\n        ' if i%3==2 else ' '
  expr=f'({"high" if b=="true" else "low"}{gap}{expr} {v})'
 tmp=ref[ref.index('set_option maxRecDepth',ref.index('private def residues20')):ref.index('set_option maxRecDepth',ref.index('private theorem falling20'))]
 content+=tmp[:tmp.index('    _ = (')].replace('falling20',f'falling{k}').replace('digits20.',f'digits{k}.').replace('descFactorial 20',f'descFactorial {k}').replace('1152921504606846976',str(B))+'    _ = '+expr+' := rfl\n'+tmp[tmp.index('    _ = _ := by'):]
 # Isolate the small modular-order calculation from the larger certificates.
 content+=f'private theorem order{k} : 2^{l} % {d} = 1 % {d} := by\n  exact Nat.ModEq.pow_mul'+'' if False else ''
 for q in qs:
  a=3240*q+2705; pairs=states[q]; assert pairs[-1]==[0,0]
  cs=list(reversed([[0,0]]+pairs[:-1]))
  content+=f'set_option maxRecDepth 20000 in\nprivate theorem cert{k}_{q} :\n    (Nat.digits 2 (digits{k}.foldr (divisionStep {a-t} {t} {d}) (0,0)).2).count 1 % 2 = 0 := by\n  refine (readTrace (w:={a-t}) (t:={t}) (d:={d}) (ss:=digits{k}) (r:=0) (p:=0)\n    (cs:=[\n      '+wraps([f'({r}, {p})' for r,p in cs],indent='      ',wid=4)+']) (by decide) ?_).2\n  repeat\' apply And.intro\n  all_goals decide +kernel\n\n'
 content+=f'private def residues{k} : List ℕ :=\n  ['+wraps(list(map(str,qs)),wid=14)+']\n\n'
 content+=f'set_option maxRecDepth 20000 in\nprivate theorem hit{k} (q : ℕ) (hr : q % {m} ∈ residues{k}) :\n    OeisA249609.isEvil ((2^(3240*q+2705)).choose {k}) = true := by\n  refine certifyColumn (t:={t}) (d:={d}) (l:={l}) (z:={z}) (ds:=digits{k})\n    (by decide) (by decide) (by decide +kernel) (by decide) ?_ (by decide) (by decide)\n    (by decide) hr ?_\n  · intro w\n    rw [pow_add]\n    exact falling{k} (2^w) (2^{t}) (by positivity) (by decide)\n  · intro r hrs\n    simp only [residues{k}, List.mem_cons, List.not_mem_nil, or_false] at hrs\n    rcases hrs with '+(' |\n      '.join(' | '.join(['rfl']*min(12,len(qs)-i)) for i in range(0,len(qs),12)))+'\n'+''.join(f'    · exact cert{k}_{q}\n' for q in qs)+'\n'
if mini:
 import re
 content=re.sub(r'(?m)^((?:set_option .* in\n)*private (?:theorem|def) (\w+))',lambda m:f'run_cmd Lean.Elab.Command.liftIO <| IO.FS.appendFile "/home/miste/.cache/w23ones/progress" "{m[2]}\\n"\n\n'+m[1],content)
 Path('Mini.lean').write_text(content+'end '+ns(sub)+'\n');exit()
for i,r in enumerate([33,1398,1818],1):
 qs=[q for q in range(r,198450,1890) if q%9450 not in allqs[20] and q not in allqs[21]]
 content+=f'private def remaining{i} : List ℕ :=\n  ['+wraps(list(map(str,qs)),wid=12)+']\n\n'
 content+=f'def H{i} : Prop :=\n  ∀ q : ℕ, q % 198450 ∈ (['+wraps(list(map(str,qs)),indent='    ',wid=12)+'] : List ℕ) →\n    ∃ k ∈ List.range\' 1 (2 ^ (3240*q+2705)),\n      OeisA249609.isEvil ((2 ^ (3240*q+2705)).choose k) = true\n\n'
content+="""
private theorem coverage (q : ℕ) (hq : q%1890 ∈ ([33, 1398, 1818] : List ℕ)) :
    q%9450 ∈ residues20 ∨ q%198450 ∈ residues21 ∨
    q%198450 ∈ remaining1 ∨ q%198450 ∈ remaining2 ∨ q%198450 ∈ remaining3 := by
  have finite : ∀ (j : Fin 105), ∀ r ∈ ([33, 1398, 1818] : List ℕ),
      (r+1890*j.val)%9450 ∈ residues20 ∨ r+1890*j.val ∈ residues21 ∨
      r+1890*j.val ∈ remaining1 ∨ r+1890*j.val ∈ remaining2 ∨
      r+1890*j.val ∈ remaining3 := by decide +kernel
  have he : q%1890 + 1890*((q/1890)%105) = q%198450 := by omega
  have h := finite ⟨(q/1890)%105, Nat.mod_lt _ (by decide)⟩ _ hq
  dsimp only at h
  rwa [he, Nat.mod_mod_of_dvd q (by decide : 9450 ∣ 198450)] at h
"""
content+='\ntheorem main : H1 → H2 → H3 → '+ns(p)+'.H1 := by\n  intro h1 h2 h3 q hq\n  have hbig : 32 ≤ 2^(3240*q+2705) :=\n    Nat.pow_le_pow_right (by decide : 0 < 2) (show 5 ≤ 3240*q+2705 by omega)\n  rcases coverage q hq with h | h | h | h | h\n  · exact witness _ 20 (by decide) (by omega) (hit20 q h)\n  · exact witness _ 21 (by decide) (by omega) (hit21 q h)\n  · exact h1 q h\n  · exact h2 q h\n  · exact h3 q h\n\nend '+ns(sub)+'\n'
Path('Full.lean').write_text(content)
