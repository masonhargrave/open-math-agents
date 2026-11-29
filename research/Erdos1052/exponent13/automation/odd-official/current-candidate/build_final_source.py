from pathlib import Path
import json,re
w=Path(__file__).resolve().parent
sizes=json.loads((w/'artifacts/depth-stage-sizes.json').read_text())
offsets=[];total=0
for n in sizes:offsets.append(total);total+=n
assert len(offsets)==348 and total==978
text='''import BoundFromNumbers
import PrimeNumbers
import IndexChecks
namespace OMA.CompactOdd
theorem interval_halves {f : Nat → Bool} {n lo : Nat}
    (l : interval f (n/2) lo=true) (r : interval f (n-n/2) (lo+n/2)=true) :
    interval f n lo=true :=
  (show n/2+(n-n/2)=n from Nat.add_sub_of_le (Nat.div_le_self n 2)) ▸ interval_join l r

theorem listSub_self (xs : List Nat) : listSub xs xs=true := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simpa only [listSub,if_true] using ih

namespace Slim.Content.Shallow
open OMA.CompactOdd.AllRoots

theorem initial_self (i : Nat) : start i=true := by
  change quickTransfer (data.row i) (data.row i)=true
  simp only [quickTransfer,listSub_self,Bool.and_true]
  exact List.all_eq_true.mpr (fun _ h => List.contains_iff_mem.mpr h)

def offsets : Array Nat := OFFSETS
def findOffset (k : Nat) : Nat → Nat → Nat → Nat
  | 0,lo,_ => lo
  | fuel+1,lo,len =>
    if len≤1 then lo else
      let half := len/2
      let mid := lo+half
      if offsets[mid]?.getD 0≤k then findOffset k fuel mid (len-half)
      else findOffset k fuel lo half

def pairAt (j : Nat) : Nat × Nat :=
  let i := findOffset j 11 0 offsets.size
  (i,j-(offsets[i]?.getD 0))

def form (i : Nat) : Bool :=
  let base := offsets[i]?.getD 0
  decide (0<(tab i).blocks.size) &&
    interval (fun k => decide (base+k<978 ∧ pairAt (base+k)=(i,k))) (tab i).blocks.size 0
def classifiedAt (j : Nat) := let ik := pairAt j; run ik.1 ik.2

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 100000 in
theorem from_finite_intervals
    (primeRows : interval primePoolCheck 513 0=true)
    (arithmetic : interval relationCheck 701 0=true)
    (cache : interval checkCache 701 0=true)
    (rules : interval allowed 769 0=true)
    (cover : interval data.covered 348 0=true)
    (shape : interval form 348 0=true)
    (trees : interval classifiedAt 978 0=true) : Finished := by
  have prime := checkedPrimeRows (fun i hi => interval_get primeRows (Nat.zero_le _) (show i < 0+513 from hi))
  refine ⟨checkedEdges prime (fun i hi => interval_get arithmetic (Nat.zero_le _) (show i < 0+701 from hi)),?_,?_,?_,?_⟩
  · exact fun i hi => interval_get cache (Nat.zero_le _) (show i < 0+701 from hi)
  · exact fun i hi => interval_get rules (Nat.zero_le _) (show i < 0+769 from hi)
  · exact fun i hi => interval_get cover (Nat.zero_le _) (show i < 0+348 from hi)
  · intro i hi
    have forms := interval_get shape (Nat.zero_le i) (show i < 0+348 from hi)
    obtain ⟨nonempty,lookup⟩ := Bool.and_eq_true_iff.mp forms
    refine ⟨initial_self _,of_decide_eq_true nonempty,?_⟩
    intro k hk
    obtain ⟨bound,found⟩ := of_decide_eq_true (interval_get lookup (Nat.zero_le k) hk)
    have line := interval_get trees (Nat.zero_le _) (show _ < 0+978 from bound)
    simpa only [classifiedAt,found] using line
#print axioms from_finite_intervals
end Slim.Content.Shallow
end OMA.CompactOdd
'''.replace('OFFSETS',' #['+','.join(map(str,offsets))+']')
(w/'src/FiniteAssembly.lean').write_text(text)
target='OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H1_R2.H2'
def body(m):
 s=(w/'src'/(m+'.lean')).read_text();s='\n'.join(l for l in s.splitlines() if not l.startswith(('import ','#print','set_option maxHeartbeats 0\n'))) 
 s=re.sub(r'(?m)^set_option (?:maxRecDepth|maxHeartbeats) \d+$','',s)
 if m=='PrimeNumbers':
  for decl in ['def primeRows','theorem checkedPrimeRows','theorem checkedEdges']:
   s=s.replace('\n'+decl,'\nset_option maxRecDepth 100000 in\nset_option maxHeartbeats 4000000 in\n'+decl)
 return s+'\n'
out=(w/'artifacts/RegisteredNumericReduction.lean').read_text()
out+=body('PrimeForest')+body('IndexChecks')+body('PrimeNumbers')+body('FiniteAssembly')
# The registered file stores the support table only once.
out=out.replace('cacheData.kids[i]?.getD ""','cacheData.kids[i]?.getD 0')
assert '"' not in out
out+='\nnamespace OMA.CompactOdd.Slim.Content.Shallow\nopen OMA.CompactOdd.AllRoots\n'
for name,f,n,d,width in [('primesCert','primePoolCheck',513,5,513),('edgesCert','relationCheck',701,5,701),('nodesCert','checkCache',701,5,96),('hintsCert','allowed',769,5,96),('coverageCert','data.covered',348,4,24),('shapeCert','form',348,5,348),('treeCert','classifiedAt',978,5,32)]:
 parts=[]
 for lo in range(0,n,width):
  k=min(width,n-lo);label=name if width==n else name+str(lo);parts.append(label)
  depth=min(d,(k-1).bit_length())
  out+=f"set_option maxRecDepth 100000 in\nset_option maxHeartbeats 0 in\ntheorem {label} : interval {f} {k} {lo}=true := by\n"
  if depth:out+=f"  iterate {depth} all_goals apply interval_halves\n"
  out+="  all_goals decide +kernel\n"
 if len(parts)>1:
  while len(parts)>1:parts=[f'(interval_join {parts[i]} {parts[i+1]})' if i+1<len(parts) else parts[i] for i in range(0,len(parts),2)]
  out+=f'set_option maxRecDepth 100000 in\ntheorem {name} : interval {f} {n} 0=true := '+parts[0]+'\n'
out+='''theorem completedRows : Finished :=
  from_finite_intervals primesCert edgesCert nodesCert hintsCert coverageCert shapeCert treeCert
end OMA.CompactOdd.Slim.Content.Shallow
'''
out+='theorem OMA.solution : '+target+' :=\n  OMA.CompactOdd.finite_implies_registered OMA.CompactOdd.Slim.Content.Shallow.completedRows\n'
(w/'artifacts/OddRegisteredCandidate.lean').write_text(out)
print('candidate bytes',len(out.encode()),'margin',524288-len(out.encode()))
