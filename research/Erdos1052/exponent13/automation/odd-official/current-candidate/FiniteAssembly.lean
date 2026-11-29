import BoundFromNumbers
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

def offsets : Array Nat :=  #[0,8,9,10,11,40,95,96,97,98,99,103,104,105,106,107,108,118,119,120,121,122,123,124,125,126,365,366,367,368,369,370,371,372,373,374,375,376,377,378,379,380,381,382,383,384,385,386,387,388,389,390,391,392,393,394,395,396,397,398,399,400,401,402,403,404,405,406,407,408,409,410,417,418,419,420,421,422,423,424,435,436,437,438,439,452,453,454,455,456,457,458,470,471,475,488,489,500,501,502,503,504,509,510,511,512,513,521,522,523,529,530,531,532,533,534,544,558,559,560,561,566,567,568,569,586,642,643,657,658,659,678,679,680,681,682,683,684,685,686,687,688,689,690,691,692,693,694,695,696,701,702,703,704,713,714,718,719,721,722,723,724,725,726,727,728,729,730,731,732,736,737,738,739,740,741,742,743,744,754,755,756,758,759,760,761,762,763,764,765,773,774,775,776,795,796,797,798,799,800,801,802,803,804,805,806,807,808,809,810,811,812,813,816,817,818,819,820,821,822,823,824,825,826,827,828,829,830,831,832,833,834,835,836,837,838,839,843,844,845,846,847,849,850,851,852,853,854,855,856,857,858,859,860,861,862,863,864,865,866,867,868,869,870,871,872,873,874,875,876,877,878,879,880,881,882,883,884,885,886,887,888,889,890,891,896,897,898,899,900,901,902,903,908,909,910,916,917,918,919,920,927,932,933,934,935,936,937,938,939,940,941,942,943,944,945,946,947,948,949,950,951,952,953,954,955,956,957,958,959,960,961,962,963,964,965,966,967,968,969,970,971,972,973,974,975,976,977]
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
