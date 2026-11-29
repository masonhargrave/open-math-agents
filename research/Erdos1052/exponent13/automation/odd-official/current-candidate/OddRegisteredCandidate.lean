import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H1_R2
import Mathlib.Algebra.BigOperators.Associated
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Data.List.Basic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Factors
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Rat.Defs
import Mathlib.Logic.Relation
import Mathlib.NumberTheory.Divisors
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.LucasPrimality
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace OMA.CompactOdd
def entropySymbols : Array Nat := #[20795392,34825173,619787,50914722,84465200,67598013,100927284,117700468,134465459,218331119,352548902,167970909,184748173,151189693,469940460,201492759,251799871,335673697,235006336,302107038,604088762,419539412,687970798,285317639,553749024,453085752,318863952,654396007,369183355,436284047,268507809,704715442,570493635,503384787,402717411,1006697202,738261761,486603536,1157688095,385936173,520145723,755022663,805354322,587250525,906017640,637582195,620800894,536914824,771795858,671128476,788568997,1325439918,1191218103,838896575,872451015,2197851087,822119383,889228255,939559911,1073777647,4295003127,1040219135,922778630,1358986253,4144004116,1241545755,989887522,1090550825,1124105264,1375763511,3456138302,1107328069,1275096140,3808455762,855665752,1342205022,721448036,1023437930,2231397488,1207987318,1224760444,1291869313,1308646534,8606735499,7449107600,1174428821,973102234,4664089759,2768264356,2315279529,1543527598,1526750387,1845517496,1056984253,1778404545,4211100869,1140870345,1728072909,2868923601,3221245141,1258310873,6543133917,11727293665,5788159205,1811959017,1828736237,1946176753,2080394485,2902478073,2415938813,956321025,1509969157,1610632457,2516602125,7432326417,1694518549,1442856217,4848631068,1744846111,1409301794,2365603109,1929395496,1426079019,1392524590,1711291697,1761623348,1979727159,2801810746,2617261373,3590339904,4362091843,2113944902,7113555273,3120577868,4194319695,1459633490,1577074005,1895841112,1912618331,2650815838,1996504417,1879063908,8036302183,3892329834,6610238829,4093656432,5066734963,1795177846,1593847161,2399153531,2969578877,1627401599,2382376321,2717920643,4278201733,1677733255,2063609225,4244647307,7969189261,2785029519,3154128273,2483039635,1560292757,2214604183,4227870105,2634034587,2885692829,3909103007,2130718113,2566925731,4496305573,2298490279,2164272553,2181049771,2248158637,2667589039,4680854961,5033176499,3540004277,2046832055,4043320761,1862282683,2919247293,4429196735,7298100673,1493183939,3657444805,3758108103,5653933513,6593457611,2701143501,3238014415,3338677713,8640277971,2281713109,2684366295,6408908249,1476406747,3405786589,1660956127,3422563809,2030050787,2986352100,2583698917,4831845862,5855256039,2936020456,5301607913,2432703978,2466258411,2533367276,2835357165,3003129326,3087015407,3389005296,5049949681,1644174834,3271564787,3573554676,3674217973,3690995190,5821701623,6174023160,2332040697,2818579962,3170901499,3439336956,3707772413,4865400318,2097159679,2264931840,6660562433,2147491330,2499812867,2550144516,2751471109,3472891398,3640663559,4026539528,7247765001,7700749834,2852134411,3019906572,3875544589,3976207886,4110425615,4261420560,6375349777,8774491666,2348817939,3204455956,3858767381,6509567510,7147101719,5771370008,4328529433,4563410458,3523223067,4177534492,4311752221,4630519326,7985962527,9110036000,9714015777,3741326882,3791658531,4529856036,10754203173,3254787622,3355450919,8506056232,2449481257,3103792682,3506445867,3724549676,4412415533,4815068718,4898954799,5519711792,5620375089,10267663922,2600476211,2734693940,3053461045,4731182646,4882177591,5486157368,3036683833,3070238266,4076871227,5133835836,5419048509,5469380158,6224354879,6257909312,6627008065,7918853698,11593064003,2013273668,3288342085,3305119302,5251276359,5284830792,5368716873,5637152330,8187289163,8824823372,3137347149,3321896526,3942653519,5217721936,6039805521,7381982802,9378471507,5117058644,5167390293,6056582742,6291463767,6325018200,6442458713,6744448602,8942263899,2952797788,3607109213,3623886430,3841990239,3925876320,4445970017,4513078882,4580187747,4798291556,4966063717,5150613094,5268053607,5586820712,5804924521,5989473898,6241132139,6341795436,6358572653,8136957550,8237620847,10485767792,10552876657,5083504242,5234499187,5318385268,5687484021,6677339766,6845111927,7398760056,7650418297,7734304378,8338284155,8522833532,9495912061,10351550078,11307851391,3774881408,3959430785,4009762434,4479524483,4697628292,5570043525,5670706822,5955919495,5972696712,6190800521,6274686602,6996106891,7096770188,7180656269,7314873998,8287952527,9445580432,9512689297,10536099474,10569653907,11358183060,11475623573,3992985238,4345306775,4613742232,4915732121,5435825818,6308241051,8808046236,9395248797,10603208350,10703871647,10854866592,11324628641,4395638434,5502934691,5553266340,5838479013,5939142310,6912220839,7063215784,7079993001,7197433514,7264542379,7532977836,8019517101,8254398126,10619985583,11576286896,4060094129,4127202994,4160757427,4764737204,4932509365,4949286582,5200944823,6123691704,6425681593,6643785402,6828334779,6962552508,7566532285,7784636094,9143590591,9697238720,10368327361,1962942146,3372228291,4647296708,4714405573,4982841030,5184167623,5704261320,5737815753,5872033482,6006251211,6073360076,6090137293,6710894286,6727671503,6761225936,7214210769,7499423442,8355061459,8740937428,9059704533,9613352662,9948896983,10234109656,10317995737,10468990682,11106524891,4747960028,4999618269,5016395486,5100281567,5603598048,5754592993,6106914530,6476013283,6576676580,7012884197,7516200678,7885299431,7902076648,8103403241,8170512106,8321507051,8422170348,8455724781,9026150126,9126813423,9646907120,9831456497,9965674226,10720648947,11022638836,11458846453,4378861302,4596965111,5905587960,6157246201,6979329786,7230988027,7465869052,7616863997,7767858942,7868522239,8120180480,8204066561,8271175426,8304729859,8405393156,8472502021,8673828614,8841600775,8858377992,9076481801,9261031178,9412026123,9428803340,9747570445,9999228686,10905198351,11039416080,11123302161,11240742674,3825213203,4462747412,4781514517,5452603158,5536489239,5721038616,5888810777,5922365210,6140469019,6207577884,6778003229,6895443742,6928998175,7331651360,7600086817,8086626082,8388615971,8438947620,8875155237,9042927398,9093259047,9160367912,9210699561,9227476778,9730793259,9848233772,10418659117,10670317358,10687094575,10921975600,11072970545,11274297138,12012494643,3489668916,5385494325,5402271542,6811557687,7130324792,7281319737,7415537466,7851745083,8069848892,8220843837,8371838782,8489279295,8556388160,9579798337,9630129986,9881788227,9898565444,10284441413,10653540166,10787757895,10938752840,11056193353,11156856650,11509178187,11626618700,11744059213,11878276942,3187679055,5351939920,6392127313,6526345042,6559899475,6794780500,7163879253,7348428630,7549755223,7633641304,7683972953,7717527386,7834967899,7935631196,7952408413,8623497054,8690605919,8707383136,8757714785,8791269218,8891932515,8959041380,8975818597,9193922406,9277808487,9344917352,9563021161,9596575594,9781124971,9982451564,10016005997,10032783214,10049560431,10099892080,10116669297,10200555378,10301218675,10401881972,10435436405,10586431350,10804535159,10888421240,10972307321,11291074426,11492401019,11693727612,3556777853,4546633598,6945775487,7029661568,7482646401,7667195778,7801413507,8053071748,8153735045,8589942662,8657051527,8908709768,9244254089,9294585738,9311362955,9361694604,9462357901,9546243982,9663684495,9797902224,9865011089,10133446546,10250887059,10334773140,10385104789,10502545302,10636763031,11005861784,11089747865,11173633946,11223965595,11257520028,11425292189,11542732702,11660173215,11827945376,12264152993,6023028642,6459236259,6694117284,6878666661,7046438822,7365205927,7583309736,7751081897,7818190762,8002740139,8539611052,8573165485,8992595886,9177145263,9328140208,9529466801,9680461746,9764347827,10066337716,10150223797,10167001014,10183778231,10217332664,10452213689,10519322554,10770980795,10821312444,10838089661,10871644094,10955530175,10989084608,11408515009,11442069442,11525955523,11559509956,11710504901,11895054278,12247375815,5335162824,6492790729,6861889482,8724160459,8925487052,9009373133,9479135182,9814679503,9915342800,9932120017,10083114962,10737426387,11140079572,11190411221,11207188438,11341406167,11374960600,11391737817,11609841626,11643396059,11676950492,11777613789,11811168222,11945385951,12146712544,12163489761,12280930274,12348039139,12566142948,14143201253,11760836582,11794391015,11844722664,11861499881,11911831530,11928608747,11962163180,11978940397,11995717614,12029272047,12046049264,12062826481,12079603698,12096380915,12113158132,12129935349,12180266998,12197044215,12213821432,12230598649,12297707514,12314484731,12331261948,12431925245,13321117694,14310973439]
def entropyPick (r : Nat) : Nat → Nat → Nat → Nat
  | 0,lo,_ => entropySymbols[lo]?.getD 0
  | fuel+1,lo,len =>
    if len≤1 then entropySymbols[lo]?.getD 0 else
      let half := len/2
      let mid := lo+half
      if (entropySymbols[mid]?.getD 0)%4096≤r then entropyPick r fuel mid (len-half)
      else entropyPick r fuel lo half
def entropyRead : Nat → Nat → List Nat
  | 0,_ => []
  | fuel+1,x =>
    if x=0 then [] else
      let k := (x-1)%4096
      let tag := entropyPick k 11 0 entropySymbols.size
      let old := ((x-1)/4096)*((tag/4096)%4096)+k-(tag%4096)
      (tag/16777216)::entropyRead fuel old
def entropyValues (x : Nat) := entropyRead 161 x
end OMA.CompactOdd

section
namespace OMA.ChainCertificate
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def factor (p : ℕ) : ℚ := ((p : ℚ)+1)/p
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem factor_nonneg (p : ℕ) : 0 ≤ factor p := by
  unfold factor
  positivity
end OMA.ChainCertificate
end

section
namespace OMA.Exponent13Sieve
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The distinct odd factors of the successor. On uncharged vertices
the successor has no factor 3. -/
def oddChildren (p : ℕ) : Finset ℕ := (p+1).primeFactors.erase 2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem child_facts {p q : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hres : p % 3 = 1)
    (hq : q ∈ oddChildren p) : q.Prime ∧ 3 < q ∧ q ∣ p+1 ∧ q < p := by
  obtain ⟨neq,mem⟩ := mem_erase.mp hq
  have qp := Nat.prime_of_mem_primeFactors mem
  have dv := Nat.dvd_of_mem_primeFactors mem
  have three : q ≠ 3 := by
    rintro rfl
    omega
  have even : 2 ∣ p+1 := by
    have := hp.eq_two_or_odd.resolve_left hp2
    omega
  have jointly : 2*q ∣ p+1 := Nat.Coprime.mul_dvd_of_dvd_of_dvd
    ((Nat.coprime_primes Nat.prime_two qp).mpr neq.symm) even dv
  have := Nat.le_of_dvd (by omega : 0 < p+1) jointly
  have := qp.two_le
  exact ⟨qp,by omega,dv,by omega⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem uncharged_successor_product {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hres : p%3=1) (sq : ∀ q, q.Prime → 3 < q → ¬q*q ∣ p+1) :
    0 < (p+1).factorization 2 ∧
    p+1 = 2^((p+1).factorization 2) * ∏ q ∈ oddChildren p, q := by
  have nz : p+1 ≠ 0 := by omega
  have even : 2 ∣ p+1 := by
    have := hp.eq_two_or_odd.resolve_left hp2
    omega
  have mem : 2 ∈ (p+1).primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_two,even,nz⟩
  refine ⟨Nat.prime_two.factorization_pos_of_dvd nz even, ?_⟩
  have factorization := Nat.prod_primeFactors_pow_factorization nz
  rw [← mul_prod_erase _ (fun q => q^((p+1).factorization q)) mem] at factorization
  refine factorization.trans (congrArg _ (prod_congr rfl ?_))
  intro q hq
  have info := child_facts hp hp2 hres hq
  have pos := info.1.factorization_pos_of_dvd nz info.2.2.1
  have upper : ¬2 ≤ (p+1).factorization q := fun h =>
    sq q info.1 info.2.1 (by simpa [pow_two] using (info.1.pow_dvd_iff_le_factorization nz).mpr h)
  rw [show (p+1).factorization q = 1 by omega, pow_one]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A fixed-point table which inserts every admissible positive two-power times a
squarefree product of available children covers every true residual prime below T.
The predicate ok separates any further compatibility checks from the arithmetic
of generating the squarefree products. -/
theorem support_enumeration_complete
    {P F U C : Finset ℕ} {T : ℕ} {ok : ℕ → Finset ℕ → Prop}
    (fixed : F ⊆ C)
    (prime : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (res : ∀ p ∈ P, p ∉ F → p%3=1)
    (successor : ∀ p ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q∈P)
    (squarefree : ∀ p ∈ P, ∀ q, q.Prime → 3<q → ¬q*q ∣ p+1)
    (available : ∀ p ∈ P, p ∉ F → ∀ q ∈ oddChildren p, q ∉ U)
    (compatible : ∀ p ∈ P, p ∉ F → ok p (oddChildren p))
    (insertRule : ∀ p i K, p ≤ T → p.Prime → p%3=1 → 0 < i → K ⊆ C \ U →
      p+1 = 2^i * ∏ q ∈ K,q → ok p K → p ∈ C) :
    ∀ p ∈ P, p ≤ T → p ∈ C := by
  intro p
  induction p using Nat.strong_induction_on with
  | h p ih =>
    intro hp small
    by_cases f : p∈F
    · exact fixed f
    have pr := prime p hp
    have res' := res p hp f
    have shape := uncharged_successor_product pr.1 pr.2 res' (squarefree p hp)
    refine insertRule _ _ _ small pr.1 res' shape.1 ?_ shape.2 (compatible p hp f)
    intro q hq
    have d := child_facts pr.1 pr.2 res' hq
    exact mem_sdiff.mpr ⟨ih q d.2.2.2 (successor p hp q d.1 d.2.1 d.2.2.1)
      ((Nat.le_of_lt d.2.2.2).trans small),available p hp f q hq⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A child already supplied by a fixed vertex cannot be generated a second time
by a nonfixed vertex in any actual support. -/
theorem child_available_of_fixed_supplier {P F U : Finset ℕ}
    (fixed : F ⊆ P)
    (used : ∀ q ∈ U, ∃ s ∈ F, q ∣ s+1)
    (unique : ∀ p ∈ P, ∀ s ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q ∣ s+1 → p=s)
    {p q : ℕ} (hp : p∈P) (nonfixed : p∉F)
    (prime : p.Prime) (odd : p≠2) (res : p%3=1) (child : q∈oddChildren p) : q∉U := by
  intro reserve
  obtain ⟨s,fs,divs⟩ := used q reserve
  have h := child_facts prime odd res child
  exact nonfixed ((unique p hp s (fixed fs) q h.1 h.2.1 h.2.2.1 divs) ▸ fs)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A streaming, sorted implementation of bounded-subset checking. No powerset
is allocated. Once the least remaining factor exceeds the budget, the only
possible extension by positive factors is empty. -/
def checkSortedSubsets (test : Finset ℕ → Bool) : List ℕ → ℕ → Finset ℕ → Bool
  | [], _, selected => test selected
  | q::xs,b,selected =>
    if q > b then test selected
    else checkSortedSubsets test xs b selected &&
      checkSortedSubsets test xs (b/q) (insert q selected)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkSortedSubsets_complete (test : Finset ℕ → Bool) (xs : List ℕ)
    (sorted : xs.Pairwise (·≤·)) (b : ℕ) (A K : Finset ℕ) (sub : K⊆xs.toFinset)
    (pos : ∀ q∈K,0<q) (bound : (∏ q ∈ K,q) ≤ b)
    (passed : checkSortedSubsets test xs b A = true) : test (A∪K) = true := by
  induction xs generalizing b A K with
  | nil =>
    have z : K=∅ := by simpa using sub
    simpa [checkSortedSubsets,z] using passed
  | cons q xs ih =>
    have sort := List.pairwise_cons.mp sorted
    simp only [List.toFinset_cons] at sub
    simp only [checkSortedSubsets] at passed
    split at passed
    · rename_i high
      have z : K=∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        intro v hv
        have vq : q≤v := by
          rcases mem_insert.mp (sub hv) with e|rest
          · exact le_of_eq e.symm
          · exact sort.1 v (List.mem_toFinset.mp rest)
        have positive : 0 < ∏ z ∈ K.erase v,z :=
          prod_pos (fun z hz => pos z (mem_of_mem_erase hz))
        have splitv := mul_prod_erase K (fun z : ℕ => z) hv
        have lower := Nat.le_mul_of_pos_right v positive
        change v * (∏ z ∈ K.erase v,z) = ∏ z ∈ K,z at splitv
        omega
      simpa [checkSortedSubsets,z] using passed
    · obtain ⟨skipped,taken⟩ := Bool.and_eq_true_iff.mp passed
      by_cases qK : q∈K
      · let L := K.erase q
        have subL : L⊆xs.toFinset := by
          intro z hz
          exact (mem_insert.mp (sub (mem_of_mem_erase hz))).resolve_left (ne_of_mem_erase hz)
        have posL (z : ℕ) (hz : z∈L) := pos z (mem_of_mem_erase hz)
        have splitq : q*(∏ z ∈ L,z) = ∏ z ∈ K,z := mul_prod_erase _ (fun z : ℕ => z) qK
        have small : (∏ z ∈ L,z) ≤ b/q := by
          apply (Nat.le_div_iff_mul_le (pos q qK)).mpr
          rw [Nat.mul_comm,splitq]
          exact bound
        have hit := ih sort.2 (b/q) (insert q A) L subL posL small taken
        have sets : insert q A ∪ L = A∪K := by
          ext z
          by_cases eq : z=q
          · simp [eq,qK]
          · simp [L,eq]
        rwa [sets] at hit
      · have small : K⊆xs.toFinset := by
          intro z hz
          exact (mem_insert.mp (sub hz)).resolve_left (fun eq => qK (eq ▸ hz))
        exact ih sort.2 b A K small pos bound skipped
end OMA.Exponent13Sieve
end

section
namespace OMA.Exponent13Sieve
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A table is closed under every eligible child product and binary exponent. -/
def dyadicTest (C bad divisors : List ℕ) (T : ℕ) (selected : Finset ℕ) : Bool :=
  (List.range ((T+1).log2+1)).all fun i =>
    let p := 2^i * (∏ q ∈ selected, q) - 1
    decide (i = 0 ∨ T < p ∨ p%3 ≠ 1 ∨ p<2 ∨ p∈C ∨ p∈bad) ||
      divisors.any (fun d => decide (2≤d ∧ d<p ∧ p%d=0))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table_covers {P F U : Finset ℕ} {xs C bad divisors : List ℕ} {T : ℕ}
    (listC : C.toFinset \ U ⊆ xs.toFinset) (fixed : F ⊆ C.toFinset)
    (sorted : xs.Pairwise (·≤·))
    (prime : ∀ p∈P, p.Prime ∧ p ≠ 2)
    (res : ∀ p∈P, p∉F → p%3=1)
    (closure : ∀ p∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (squarefree : ∀ p∈P, ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (available : ∀ p∈P, p∉F → ∀ q∈oddChildren p, q∉U)
    (excluded : ∀ p∈P, p∉bad)
    (pass : checkSortedSubsets (dyadicTest C bad divisors T) xs ((T+1)/2) ∅ = true) :
    ∀ p∈P, p≤T → p∈C := by
  have goal := @support_enumeration_complete P F U C.toFinset T (fun p _ => p∉bad)
       fixed prime res closure squarefree available (fun p hp _ => excluded p hp)
  simp only [List.mem_toFinset] at goal
  apply goal
  intro p i K bound pp hres hi Ksub heq good
  have ppos : 0 < ∏ q∈K,q := by
    by_contra! hh
    rw [Nat.eq_zero_of_le_zero hh,mul_zero] at heq
    omega
  have pos : ∀ q∈K, 0<q := by
    intro q hq
    by_contra! hh
    rw [prod_eq_zero hq (Nat.eq_zero_of_le_zero hh)] at ppos
    omega
  have two : 2 ≤ 2^i := by
    simpa using Nat.pow_le_pow_right (by decide : 0<2) (show 1 ≤ i by omega)
  have hle := Nat.mul_le_mul_right (∏ q∈K,q) two
  have small : (∏ q∈K,q) ≤ (T+1)/2 := by omega
  have expBound : 2^i ≤ T+1 := by
    have hp := Nat.le_mul_of_pos_right (2^i) ppos
    omega
  have ilog := (Nat.le_log2 (show T+1≠0 by omega)).mpr expBound
  have tests := checkSortedSubsets_complete _ xs sorted _ ∅ K (Subset.trans Ksub listC)
    pos small pass
  simp only [empty_union,dyadicTest,List.all_eq_true] at tests
  have h := tests i (List.mem_range.mpr (by omega))
  simp only [←heq,Nat.add_sub_cancel,Bool.or_eq_true,decide_eq_true_eq,List.any_eq_true] at h
  rcases h with h | ⟨d,_,hd⟩
  · rcases h with h|h|h|h|h|h
    · omega
    · omega
    · omega
    · have := pp.two_le
      omega
    · exact h
    · exact (good h).elim
  · exact (Nat.not_prime_of_dvd_of_lt ((Nat.dvd_iff_mod_eq_zero).mpr hd.2.2) hd.1 hd.2.1 pp).elim
end OMA.Exponent13Sieve
end

section
namespace OMA.Exponent13Sieve.Outer
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def C : List ℕ := [11, 43, 47, 53, 71, 127, 211, 283, 421, 751, 3391, 5503, 6007, 6673, 6781, 8191, 12211, 13567, 16381, 19927, 24337, 24421, 27127, 30103, 36067]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def xs : List ℕ := [43, 47, 53, 71, 127, 211, 283, 421, 751, 3391, 5503, 6007, 6673, 6781, 8191, 12211, 13567, 16381, 19927, 24337, 24421, 27127, 30103, 36067]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def divs : List ℕ := [5, 7, 11, 13, 17, 19, 23, 29, 31, 41, 43, 53, 59, 67, 71, 113, 181]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def bad : List ℕ := [7, 31]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def divs2 : List ℕ := [5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 59, 61, 67, 71, 73, 97, 107, 127, 131, 137, 191, 193, 197, 227, 229, 271, 421]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def bad2 : List ℕ := [5, 11, 23, 47, 120557, 133877, 211781]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def rows : List ℕ := [191, 257, 281, 317, 383, 563, 761, 1031, 1523, 1697, 2063, 2531, 2543, 3407, 4127, 5051, 5087, 6143, 6791, 9011, 10103, 18047, 20021, 24251, 33023, 40037, 48767, 54101, 54437, 66047, 73013, 80831, 81023, 81371, 81401, 97007, 108203, 109391, 131063, 132071, 144167, 144383, 146021, 146543, 160781, 161543, 180617, 180623, 193757, 195071, 196583, 216401, 218111, 218783]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def mandatory : List ℕ := [11, 43, 47, 53, 71]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def forbidden : List ℕ := [2, 3, 5, 7, 13, 17, 19, 23, 31, 103, 617, 398581]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def F := mandatory.toFinset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def U : Finset ℕ := {11}
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem inner_cert : checkSortedSubsets (dyadicTest C bad divs 36700) xs 18350 ∅ = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def outerTest (K : Finset ℕ) : Bool :=
  (List.range 19).all fun i =>
    let p := 2^i * 3 * (∏ q ∈ K,q) - 1
    decide (i = 0 ∨ 220199 < p ∨ p∈rows ∨ p∈bad2) ||
      divs2.any (fun d => decide (2≤d ∧ d<p ∧ p%d=0))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem outer_cert : checkSortedSubsets outerTest xs 36700 ∅ = true := by decide +kernel
end OMA.Exponent13Sieve.Outer
end

section
namespace OMA.Exponent13Sieve.Outer
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A bound on r cuts the search for its non-dyadic, non-triadic children down by
a factor of six. The prime itself cannot occur in a child's successor closure. -/
theorem charged_shape {r : ℕ} (pr : r.Prime) (h2 : r≠2) (res : r%3=2)
    (notNine : ¬9∣r+1) (squarefree : ∀ q, q.Prime → 3<q → ¬q*q∣r+1) :
    ∃ i : ℕ, ∃ K : Finset ℕ, 1 ≤ i ∧ r+1=2^i*3*∏ q∈K,q ∧
      ∀ q∈K, q.Prime ∧ 3<q ∧ 6*q∣r+1 := by
  have nz : r+1≠0 := by omega
  have d2 : 2∣r+1 := by have := pr.eq_two_or_odd.resolve_left h2; omega
  have d3 : 3∣r+1 := by omega
  have two := Nat.mem_primeFactors.mpr ⟨Nat.prime_two,d2,nz⟩
  have three := Nat.mem_primeFactors.mpr ⟨Nat.prime_three,d3,nz⟩
  have th : 3 ∈ (r+1).primeFactors.erase 2 := mem_erase.mpr ⟨by decide,three⟩
  have v3low := Nat.prime_three.factorization_pos_of_dvd nz d3
  have v3high : ¬2≤(r+1).factorization 3 := fun h =>
    notNine ((Nat.prime_three.pow_dvd_iff_le_factorization nz).mpr h)
  let K := ((r+1).primeFactors.erase 2).erase 3
  have facts (q : ℕ) (hq : q∈K) : q.Prime ∧ 3<q ∧ q∣r+1 := by
    obtain ⟨q3, hq'⟩ := mem_erase.mp hq
    obtain ⟨q2, hq''⟩ := mem_erase.mp hq'
    obtain ⟨qp,qd,_⟩ := Nat.mem_primeFactors.mp hq''
    exact ⟨qp, by have := qp.two_le; omega, qd⟩
  refine ⟨(r+1).factorization 2,K,Nat.prime_two.factorization_pos_of_dvd nz d2,?_,?_⟩
  · have fac := Nat.prod_primeFactors_pow_factorization nz
    rw [← mul_prod_erase _ (fun q => q^((r+1).factorization q)) two,
        ← mul_prod_erase _ (fun q => q^((r+1).factorization q)) th,
        show (r+1).factorization 3=1 by omega, pow_one,← mul_assoc] at fac
    refine fac.trans (congrArg _ (prod_congr rfl ?_))
    intro q hq
    obtain ⟨qp,q3,qd⟩ := facts q hq
    have low := qp.factorization_pos_of_dvd nz qd
    have high : ¬2≤(r+1).factorization q := fun h =>
      squarefree q qp q3 (by simpa [pow_two] using (qp.pow_dvd_iff_le_factorization nz).mpr h)
    rw [show (r+1).factorization q=1 by omega,pow_one]
  · intro q hq
    obtain ⟨qp,q3,qd⟩ := facts q hq
    have d6 : 6∣r+1 := by omega
    have co : Nat.Coprime 6 q := by
      have c2 := (Nat.coprime_primes Nat.prime_two qp).mpr (by omega)
      have c3 := (Nat.coprime_primes Nat.prime_three qp).mpr (by omega)
      exact c2.mul_left c3
    exact ⟨qp,q3,co.mul_dvd_of_dvd_of_dvd d6 qd⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem rules {P : Finset ℕ} {r : ℕ}
    (fixedReal : F⊆P) (prime : ∀ p∈P, p.Prime ∧ p≠2)
    (res : ∀ p∈P, p∉F → p≠r → p%3=1)
    (closure : ∀ p∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (squarefree : ∀ p∈P, ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (unique : ∀ p∈P, ∀ s∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣s+1 → p=s)
    (avoid : ∀ p∈P, p∉forbidden) :
    ∀ p∈P, p<r → p≤36700 → p∈C := by
  let small := P.filter (·<r)
  have subset : small⊆P := filter_subset _ _
  have lower {p : ℕ} (hp : p∈small) : p<r := (mem_filter.mp hp).2
  have residue (p : ℕ) (hp : p∈small) (notfixed : p∉F) :=
    res p (subset hp) notfixed (lower hp).ne
  have cov := @table_covers small F U xs C bad divs 36700 (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (fun p hp => prime p (subset hp)) residue
  have h : ∀ p∈small, p≤36700 → p∈C := by
    apply cov
    · intro p hp q qp q3 dq
      have hqp : q < p := by
        have co := (Nat.coprime_primes Nat.prime_two qp).mpr (by omega)
        have even : 2∣p+1 := by
          have z := prime p (subset hp)
          have := z.1.eq_two_or_odd.resolve_left z.2
          omega
        have := Nat.le_of_dvd (by omega : 0<p+1) (co.mul_dvd_of_dvd_of_dvd even dq)
        omega
      exact mem_filter.mpr ⟨closure p (subset hp) q qp q3 dq, hqp.trans (lower hp)⟩
    · intro p hp; exact squarefree p (subset hp)
    · intro p hp nf q hq hu
      have eq : q=11 := mem_singleton.mp hu
      subst q
      have h43 : 43∈P := fixedReal (by decide)
      have cp := child_facts (prime p (subset hp)).1 (prime p (subset hp)).2 (residue p hp nf) hq
      have eq := unique p (subset hp) 43 h43 11 (by decide) (by decide) cp.2.2.1 (by decide)
      exact nf (eq ▸ (by decide : 43∈F))
    · intro p hp hb
      have ff : ∀ q∈bad, q∈forbidden := by decide
      exact avoid p (subset hp) (ff p hb)
    · exact inner_cert
  exact fun p hp lt le => h p (mem_filter.mpr ⟨hp,lt⟩) le
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem not_bad {P : Finset ℕ} {r : ℕ} (hin : r∈P) (nf : r∉F)
    (closure : ∀ p∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (unique : ∀ p∈P, ∀ s∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣s+1 → p=s)
    (avoid : ∀ p∈P, p∉forbidden) : r∉bad2 := by
  intro mem
  simp only [bad2, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact avoid _ hin (by decide)
  · exact nf (by decide)
  · exact avoid _ hin (by decide)
  · exact nf (by decide)
  · have h := closure _ hin 283 (by norm_num1) (by decide) (by decide)
    have := unique _ hin _ h 71 (by norm_num1) (by decide) (by decide) (by decide)
    omega
  · have h := closure _ hin 421 (by norm_num1) (by decide) (by decide)
    have h' := closure _ h 211 (by norm_num1) (by decide) (by decide)
    have := unique _ hin _ h' 53 (by norm_num1) (by decide) (by decide) (by decide)
    omega
  · have h := closure _ hin 751 (by norm_num1) (by decide) (by decide)
    have := unique _ hin _ h 47 (by norm_num1) (by decide) (by decide) (by decide)
    omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- All genuine extra charged residual primes belong to the explicit 54-element list.
The result covers every hypothetical support, not just independently selected candidates. -/
theorem outer_complete {P : Finset ℕ} {r : ℕ} (hin : r∈P) (nf : r∉F)
    (hi : r≤220199) (resr : r%3=2) (notNine : ¬9∣r+1)
    (fixedReal : F⊆P) (prime : ∀ p∈P, p.Prime ∧ p≠2)
    (res : ∀ p∈P, p∉F → p≠r → p%3=1)
    (closure : ∀ p∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (squarefree : ∀ p∈P, ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (unique : ∀ p∈P, ∀ s∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣s+1 → p=s)
    (avoid : ∀ p∈P, p∉forbidden) : r∈rows := by
  obtain ⟨rp,r2⟩ := prime r hin
  obtain ⟨i,K,ipos,eq,children⟩ := charged_shape rp r2 resr notNine (squarefree r hin)
  have pos : ∀ q∈K, 0<q := fun q hq => (children q hq).1.pos
  have bound : (∏ q∈K,q)≤36700 := by
    have d := Nat.pow_le_pow_right (by decide : 0<2) ipos
    have d' : 6 ≤ 2^i*3 := by omega
    have := Nat.mul_le_mul_right (∏ q∈K,q) d'
    omega
  have isub : i<19 := by
    have pp : 0 < ∏ q∈K,q := prod_pos pos
    have := Nat.le_mul_of_pos_right (2^i*3) pp
    have hb : 2^i ≤ 220200 := by omega
    have hl := (Nat.le_log2 (n:=220200) (by decide)).mpr hb
    change i≤17 at hl
    omega
  have sub : K⊆xs.toFinset := by
    intro q hq
    obtain ⟨qp,q3,qd6⟩ := children q hq
    have bound6 := Nat.le_of_dvd (by omega : 0<r+1) qd6
    have qd := (dvd_mul_left q 6).trans qd6
    have hqP := closure r hin q qp q3 qd
    have qC := rules fixedReal prime res closure squarefree unique avoid q hqP (by omega) (by omega)
    have ex : q≠11 := by
      rintro rfl
      have := unique r hin 43 (fixedReal (by decide)) 11 (by decide) (by decide) qd (by decide)
      exact nf (this ▸ (by decide : 43∈F))
    exact (show C.toFinset \ U ⊆ xs.toFinset by decide +kernel)
      (mem_sdiff.mpr ⟨List.mem_toFinset.mpr qC,fun z => ex (mem_singleton.mp z)⟩)
  have ht := checkSortedSubsets_complete outerTest xs (by decide +kernel) 36700 ∅ K sub pos bound outer_cert
  simp only [empty_union,outerTest,List.all_eq_true] at ht
  have h := ht i (List.mem_range.mpr isub)
  simp only [←eq,Nat.add_sub_cancel,Bool.or_eq_true,decide_eq_true_eq,List.any_eq_true] at h
  rcases h with (z|z|done_|ebad)|⟨d,_,dlo,dhi,dv⟩
  · omega
  · omega
  · exact done_
  · exact (not_bad hin nf closure unique avoid ebad).elim
  · exact (Nat.not_prime_of_dvd_of_lt ((Nat.dvd_iff_mod_eq_zero).mpr dv) dlo dhi rp).elim
end OMA.Exponent13Sieve.Outer
end

section
namespace OMA.CompactOdd
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Every unbounded prime support induces a path in this finite tree. -/
inductive Tree where
  | leaf (tag : Nat)
  | split (p : Nat) (yes no : Tree)
  deriving Inhabited
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Row where
  found : List Nat
  possible : List Nat
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A row is valid when all found primes occur and all small actual primes are possible. -/
def Row.Holds (z : Row) (P : Finset Nat) (T : Nat) : Prop :=
  (∀ x∈z.found, x∈P) ∧ (∀ x∈P, x≤T → x∈z.possible)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Relations where
  forces : Nat → List Nat
  conflicts : Nat → Nat → Bool
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Relations.Sound (d : Relations) (P : Finset Nat) : Prop where
  forces : ∀ p∈P, ∀ q∈d.forces p, q∈P
  conflicts : ∀ p∈P, ∀ q∈P, d.conflicts p q = false
end OMA.CompactOdd
end



section
namespace OMA.CompactOdd
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Cluster where
  nodes : List Nat
  supply : List (Nat × Nat)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Cluster.Valid (d : Cluster) (P : Finset Nat) : Prop where
  nodes : ∀ q∈d.nodes, q∈P
  supply : ∀ z∈d.supply, z.1∈P ∧ z.2>3 ∧ Nat.Prime z.2 ∧ z.2∣z.1+1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def GoodEdge (p q : Nat) : Prop := q>3 ∧ Nat.Prime q ∧ q∣p+1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def collide (l r : Cluster) : Bool := l.supply.any fun e => r.supply.any fun f =>
  decide (e.2=f.2 ∧ e.1≠f.1)
end OMA.CompactOdd
end

section
namespace OMA.BranchTools
open Finset OMA.ChainCertificate
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rejects_lower {a : ℕ} {P : Finset ℕ}
    (prime : ∀ p ∈ P, Nat.Prime p)
    (E : (2^a+1)*2^15*(∏ p ∈ P,(p+1)) = 2^(a+1)*3^9*(∏ p ∈ P,p))
    {l : List ℕ} (small : (2:ℚ) ≤ (2^15/3^9)*∏ p∈l.toFinset,factor p) : ¬ l.toFinset⊆P := by
  intro sub
  have mono := prod_le_prod_of_subset_of_one_le (f:=factor) sub
    (fun p _ => factor_nonneg p) (fun p hp _ => by
      have pos : (0:ℚ)<p := by exact_mod_cast (prime p hp).pos
      exact (le_div_iff₀ pos).mpr (by linarith))
  have large : (2:ℚ) ≤ (2^15/3^9)*(∏ p ∈ P,factor p) :=
    small.trans (mul_le_mul_of_nonneg_left mono (by norm_num))
  have positive : 0 < ∏ p ∈ P,(p:ℚ) := prod_pos fun p hp => by exact_mod_cast (prime p hp).pos
  have castE := congrArg (Nat.cast : ℕ → ℚ) E
  push_cast at castE
  change ((2:ℚ)^a+1)*2^15*(∏ p ∈ P,((p:ℚ)+1)) = 2^(a+1)*3^9*(∏ p ∈ P,(p:ℚ)) at castE
  rw [pow_succ (2:ℚ) a] at castE
  have eq : (1+1/(2:ℚ)^a)*((2^15/3^9)*(∏ p ∈ P,factor p)) = 2 := by
    simp only [factor,prod_div_distrib]
    field_simp
    linarith only [castE]
  have pos : (0:ℚ) < 1/(2:ℚ)^a := by positivity
  have := mul_pos pos (lt_of_lt_of_le (by norm_num : (0:ℚ)<2) large)
  linarith only [this,eq,large]
end OMA.BranchTools
end

section
namespace Erdos1052.Research
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- An injection sends each vertex either to a continuation inside the support or
to a terminal slot. Multiply the local chain estimates and cancel all continuation
weights. Unused terminal slots are allowed provided their weights are at least one. -/
theorem terminal_product_bound {α β : Type*} [DecidableEq α] [DecidableEq β]
    (P : Finset α) (terminals : Finset β) (slot : α → α ⊕ β)
    (atom continuation : α → ℚ) (terminal : β → ℚ)
    (assigned : ∀ p ∈ P, slot p ∈ P.disjSum terminals)
    (unique : Set.InjOn slot (P : Set α))
    (localBound : ∀ p ∈ P, atom p * continuation p ≤
      Sum.elim continuation terminal (slot p))
    (positive : ∀ p ∈ P, 0 ≤ atom p)
    (cont : ∀ p ∈ P, 1 ≤ continuation p)
    (term : ∀ q ∈ terminals, 1 ≤ terminal q) :
    (∏ p ∈ P, atom p) ≤ ∏ q ∈ terminals, terminal q := by
  classical
  let W := Sum.elim continuation terminal
  have w1 : ∀ s ∈ P.disjSum terminals, 1 ≤ W s := by
    rintro (p|q) hs
    · exact cont p (by simpa using hs)
    · exact term q (by simpa using hs)
  have sub : P.image slot ⊆ P.disjSum terminals := by
    intro x hx
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hx
    exact assigned p hp
  have first : (∏ p ∈ P, atom p * continuation p) ≤ ∏ s ∈ P.image slot, W s := by
    rw [Finset.prod_image unique]
    exact Finset.prod_le_prod (fun p hp => mul_nonneg (positive p hp) (by linarith [cont p hp])) localBound
  have second : (∏ s ∈ P.image slot, W s) ≤ ∏ s ∈ P.disjSum terminals, W s :=
    Finset.prod_le_prod_of_subset_of_one_le sub
      (fun s hs => le_trans (by decide : (0:ℚ)≤1) (w1 s (sub hs)))
      (fun s hs _ => w1 s hs)
  have all := first.trans second
  rw [Finset.prod_mul_distrib, Finset.prod_disjSum] at all
  change (∏ p ∈ P, atom p) * (∏ p ∈ P, continuation p) ≤
    (∏ p ∈ P, continuation p) * (∏ q ∈ terminals, terminal q) at all
  rw [mul_comm (∏ p ∈ P, continuation p)] at all
  have hpos : 0 < ∏ p ∈ P, continuation p :=
    Finset.prod_pos (fun p hp => lt_of_lt_of_le (by decide : (0:ℚ)<1) (cont p hp))
  exact (le_of_mul_le_mul_right all hpos)
end Erdos1052.Research
end

section
namespace OMA.ExponentThirteenParent
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- First multiplier at or above j for which k*c = 1 modulo three.
When c is coprime to three, one of the three tested residues works. -/
def adjust (j c : ℕ) : ℕ :=
  if (j*c)%3=1 then j else if ((j+1)*c)%3=1 then j+1 else j+2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- First allowed parent integer above the cutoff. Primality is not required
when using this integer to upper-bound the contribution of a prime parent. -/
def firstParent (T c : ℕ) : ℕ :=
  adjust ((T+1)/(2*c)+1) c * (2*c) - 1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem adjust_spec {j c : ℕ} (hc : c%3≠0) :
    j ≤ adjust j c ∧ adjust j c ≤ j+2 ∧ (adjust j c*c)%3=1 := by
  have cj : c%3=1 ∨ c%3=2 := by have := Nat.mod_lt c (by decide : 0<3); omega
  have jj : j%3=0 ∨ j%3=1 ∨ j%3=2 := by have := Nat.mod_lt j (by decide : 0<3); omega
  have residue : (j*c)%3=1 ∨ ((j+1)*c)%3=1 ∨ ((j+2)*c)%3=1 := by
    rw [Nat.mul_mod j c, Nat.mul_mod (j+1) c, Nat.mul_mod (j+2) c,
      Nat.add_mod j 1, Nat.add_mod j 2]
    rcases cj with c1|c2 <;> rcases jj with j0|j1|j2 <;>
      simp only [*] <;> decide
  unfold adjust
  split
  · exact ⟨le_rfl,by omega,by assumption⟩
  · split
    · exact ⟨by omega,by omega,by assumption⟩
    · rename_i h1
      exact ⟨by omega,le_rfl,(residue.resolve_left (by assumption)).resolve_left h1⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem adjust_minimal {j c k : ℕ} (hj : j ≤ k) (hk : (k*c)%3=1) : adjust j c ≤ k := by
  unfold adjust
  split
  · exact hj
  · rename_i h0
    split
    · by_contra! bad
      have : k=j := by omega
      exact h0 (this ▸ hk)
    · rename_i h1
      by_contra! bad
      have : k=j ∨ k=j+1 := by omega
      rcases this with h|h
      · exact h0 (h ▸ hk)
      · exact h1 (h ▸ hk)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The exact parameterization used to skip impossible large parents in the
support enumeration. -/
theorem uncharged_parent_parameter {p c : ℕ} (pc : c.Prime) (hc : 3<c)
    (pp : p.Prime) (hp : p%3=1) (edge : c∣p+1) :
    ∃ k : ℕ, p+1=k*(2*c) ∧ p=2*k*c-1 ∧ (k*c)%3=1 := by
  have co := (Nat.Prime.mod_two_eq_one_iff_ne_two pc).mpr (show c≠2 by omega)
  have po := (Nat.Prime.mod_two_eq_one_iff_ne_two pp).mpr (show p≠2 by rintro rfl; contradiction)
  obtain ⟨v,ev⟩ := edge
  have e : (p+1)%2=0 := by omega
  rw [ev,Nat.mul_mod,co,one_mul,Nat.mod_mod] at e
  let k := v/2
  have vk : v=2*k := by dsimp [k]; omega
  have repr : p+1=k*(2*c) := by rw [ev,vk]; ring
  have repr' : p+1=2*(k*c) := by rw [repr]; ring
  have m : (2*(k*c))%3=2 := by rw [←repr',Nat.add_mod,hp]
  rw [Nat.mul_mod] at m
  have hrs : (k*c)%3=1 := by have := Nat.mod_lt (k*c) (by decide : 0<3); omega
  refine ⟨k,repr,?_,hrs⟩
  rw [mul_assoc,←repr']
  omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem firstParent_le {T p c : ℕ} (pc : c.Prime) (hc : 3<c) (pp : p.Prime)
    (pT : T<p) (hp : p%3=1) (edge : c∣p+1) : firstParent T c ≤ p := by
  obtain ⟨k,repr,_,rk⟩ := uncharged_parent_parameter pc hc pp hp edge
  have hpos : 0<2*c := by omega
  have hsmall : T+1 < k*(2*c) := by omega
  have base := (Nat.div_lt_iff_lt_mul hpos).mpr hsmall
  have strong := Nat.mul_le_mul_right (2*c) (adjust_minimal (j:=(T+1)/(2*c)+1) (by omega) rk)
  unfold firstParent
  omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Standalone rational form of the monotone tail bound used by the
earlier OMA.ChainCertificate.tail_anti chain lemma. -/
theorem uncharged_parent_weight_le {T p c : ℕ} (pc : c.Prime) (hc : 3<c) (pp : p.Prime)
    (pT : T<p) (hp : p%3=1) (edge : c∣p+1) :
    ((p:ℚ)+1)/((p:ℚ)-1) ≤ ((firstParent T c:ℚ)+1)/((firstParent T c:ℚ)-1) := by
  have c3 : c%3≠0 := by
    intro z
    have e := (Nat.prime_dvd_prime_iff_eq Nat.prime_three pc).mp (Nat.dvd_of_mod_eq_zero z)
    omega
  have positive : 2 ≤ firstParent T c := by
    have first := (adjust_spec (j:=(T+1)/(2*c)+1) c3).1
    have atLeast : 1 ≤ adjust ((T+1)/(2*c)+1) c := (Nat.le_add_left 1 _).trans first
    have h := Nat.mul_le_mul_right (2*c) atLeast
    rw [Nat.one_mul] at h
    unfold firstParent
    omega
  have hmn := firstParent_le pc hc pp pT hp edge
  have a : (1:ℚ)<firstParent T c := by exact_mod_cast positive
  have b : (firstParent T c:ℚ) ≤ p := by exact_mod_cast hmn
  apply (div_le_div_iff₀ (by linarith) (by linarith)).mpr
  nlinarith
end OMA.ExponentThirteenParent
end

section
namespace Erdos1052.Research
open Finset
open OMA.ExponentThirteenParent (firstParent uncharged_parent_weight_le)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def supportFactor (p : ℕ) : ℚ := ((p:ℚ)+1)/p
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def supportContinuation (T : ℕ) (B : ℕ → ℚ) (p : ℕ) : ℚ :=
  if p≤T then B p else (p:ℚ)/(p-1 : ℚ)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem large_factor {p : ℕ} (h : 3 < p) :
    supportFactor p * ((p:ℚ)/(p-1 : ℚ)) = ((p:ℚ)+1)/(p-1 : ℚ) := by
  have hp : (0:ℚ) < p := by exact_mod_cast (by omega : 0<p)
  unfold supportFactor
  field_simp
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The local inequality for the two-cutoff parent recurrence. A parent above
the cutoff can be accounted for without storing it in a candidate inventory. -/
theorem parent_envelope_edge {T c p : ℕ} {B : ℕ → ℚ}
    (cp : c.Prime) (c3 : 3<c) (pp : p.Prime) (p3 : 3<p) (pm : p%3=1)
    (edge : c ∣ p+1)
    (small : p≤T → ((p:ℚ)+1)/p * B p ≤ B c)
    (cross : c≤T → T<p →
      ((firstParent T c:ℚ)+1)/((firstParent T c:ℚ)-1) ≤ B c) :
    supportFactor p * supportContinuation T B p ≤ supportContinuation T B c := by
  obtain ⟨k,hk,_,_⟩ := OMA.ExponentThirteenParent.uncharged_parent_parameter cp c3 pp pm edge
  have pk : 0<k := by
    by_contra! hn
    have hz : k=0 := by omega
    rw [hz, zero_mul] at hk
    omega
  have growth : 2*c ≤ p+1 := by
    rw [hk]
    simpa using Nat.mul_le_mul_right (2*c) pk
  by_cases hp : p≤T
  · have hc : c≤T := by omega
    simpa [supportContinuation,hp,hc,supportFactor] using small hp
  · have ht : T<p := by omega
    rw [supportContinuation,if_neg hp,large_factor p3]
    by_cases hc : c≤T
    · rw [supportContinuation,if_pos hc]
      exact (uncharged_parent_weight_le cp c3 pp ht pm edge).trans (cross hc ht)
    · rw [supportContinuation,if_neg hc]
      have h1 : (1:ℚ)<p := by exact_mod_cast (by omega : 1<p)
      have h2 : (1:ℚ)<c := by exact_mod_cast (by omega : 1<c)
      have grow : 2*(c:ℚ) ≤ p+1 := by exact_mod_cast growth
      apply (div_le_div_iff₀ (by linarith) (by linarith)).mpr
      nlinarith
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Choose a child on each remaining nonterminal. Distinct parents cannot
supply the same child. An available included child contributes at most its
continuation, and a terminal contributes its factor times its continuation. -/
theorem support_envelope {P I free leaves : Finset ℕ} {A B : ℕ → ℚ}
    (childOrLeaf : ∀ p ∈ P \ I, (∃ c∈P, 3<c ∧ c∣p+1) ∨ p∈leaves)
    (unique : ∀ p∈P \ I, ∀ q∈P \ I, ∀ c∈P, 3<c → c∣p+1 → c∣q+1 → p=q)
    (available : ∀ p∈P \ I, ∀ c∈I, 3<c → c∣p+1 → c∈free)
    (edgeBound : ∀ p∈P \ I, ∀ c∈P, 3<c → c∣p+1 → A p*B p ≤ B c)
    (pa : ∀ p∈P \ I, 0≤A p) (cb : ∀ p∈P \ I, 1≤B p)
    (pf : ∀ c∈free, 1≤B c) (pl : ∀ p∈leaves, 1≤A p*B p) :
    ∏ p∈P \ I, A p ≤ (∏ c∈free,B c) * ∏ p∈leaves,A p*B p := by
  classical
  let D := P \ I
  let has := fun p : ℕ => ∃ c∈P, 3<c ∧ c∣p+1
  let next := fun p : ℕ => if h : has p then Classical.choose h else 0
  have spec {p : ℕ} (h : has p) : next p ∈ P ∧ 3 < next p ∧ next p ∣ p+1 := by
    simpa [next,h] using Classical.choose_spec h
  let slot := fun p : ℕ => if has p then
    if next p∈I then Sum.inr (Sum.inl (next p)) else Sum.inl (next p)
    else Sum.inr (Sum.inr p)
  let W : ℕ ⊕ ℕ → ℚ := Sum.elim B (fun p => A p*B p)
  have assigned : ∀ p∈D, slot p ∈ D.disjSum (free.disjSum leaves) := by
    intro p hp
    by_cases h : has p
    · obtain ⟨pm,p3,pe⟩ := spec h
      by_cases hi : next p∈I
      · simpa [slot,h,hi] using available p hp _ hi p3 pe
      · simpa [slot,h,hi,D] using (mem_sdiff.mpr ⟨pm,hi⟩ : next p∈P \ I)
    · simpa [slot,h] using (childOrLeaf p hp).resolve_left h
  have inj : Set.InjOn slot (D : Set ℕ) := by
    intro p hp q hq he
    by_cases ph : has p <;> by_cases qh : has q
    · have same : next p=next q := by
        by_cases pi : next p∈I <;> by_cases qi : next q∈I <;> simpa [slot,ph,qh,pi,qi] using he
      have ep := (spec ph).2
      exact unique p hp q hq _ (spec ph).1 ep.1 ep.2 (same ▸ (spec qh).2.2)
    · by_cases pi : next p∈I <;> simp [slot,ph,qh,pi] at he
    · by_cases qi : next q∈I <;> simp [slot,ph,qh,qi] at he
    · simpa [slot,ph,qh] using he
  have localBound : ∀ p∈D, A p*B p ≤ Sum.elim B W (slot p) := by
    intro p hp
    by_cases h : has p
    · obtain ⟨hm,h3,he⟩ := spec h
      by_cases hi : next p∈I <;> simpa [W,slot,h,hi] using edgeBound p hp _ hm h3 he
    · simp [W,slot,h]
  have wt : ∀ s∈free.disjSum leaves, 1≤W s := by
    rintro (c|p) h
    · exact pf c (by simpa using h)
    · exact pl p (by simpa using h)
  simpa [W,Finset.prod_disjSum] using
    terminal_product_bound D (free.disjSum leaves) slot A B W assigned inj localBound pa cb wt
end Erdos1052.Research
end

section
namespace Erdos1052.Research
open Finset
open OMA.ExponentThirteenParent (firstParent)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem continuation_one {T p : ℕ} {B : ℕ → ℚ} (hp : 3<p)
    (b : p≤T → 1≤B p) : 1≤supportContinuation T B p := by
  by_cases h : p≤T
  · exact (if_pos h ▸ b h : 1 ≤ if p≤T then B p else (p:ℚ)/(p-1:ℚ))
  · have pos : (1:ℚ)<p := by exact_mod_cast (by omega : 1<p)
    rw [supportContinuation,if_neg h]
    apply (le_div_iff₀ (by linarith)).mpr
    linarith
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A finite search node can bound the whole support using only locally
checked weights below T. Its remaining unbounded terminal primes occur in G.
Both the incoming-source constraints and the above-cutoff parent estimates
apply to genuine primes, including primes absent from the candidate table. -/
theorem state_envelope {P I U C L G : Finset ℕ} {T : ℕ} {B : ℕ → ℚ}
    (prime : ∀ p∈P, p.Prime ∧ 3<p)
    (residue : ∀ p∈P \ I, p%3=1)
    (cover : ∀ p∈P, p≤T → p∈C)
    (b1 : ∀ p∈C, 1≤B p)
    (inU : ∀ p∈U, p∈C ∧ p≤T)
    (inL : ∀ p∈L, p∈C ∧ p≤T ∧ 3<p)
    (inG : ∀ p∈G, T<p ∧ 3<p)
    (leaf : ∀ p∈P \ I, (∀ c∈P, 3<c → ¬c∣p+1) → p∈L ∪ G)
    (single : ∀ p∈P \ I, ∀ q∈P \ I, ∀ c∈P, 3<c → c∣p+1 → c∣q+1 → p=q)
    (slots : ∀ p∈P \ I, ∀ c∈I, 3<c → c∣p+1 → c∈U)
    (smallEdge : ∀ p∈C, p∉I → ∀ c∈C, p%3=1 → 3<c → c∣p+1 → supportFactor p * B p ≤ B c)
    (cross : ∀ c∈C, ((firstParent T c:ℚ)+1)/((firstParent T c:ℚ)-1) ≤ B c) :
    ∏ p∈P \ I, supportFactor p ≤ (∏ c∈U,B c) * (∏ p∈L,supportFactor p * B p) *
      ∏ p∈G, ((p:ℚ)+1)/((p:ℚ)-1) := by
  classical
  have sf1 (p : ℕ) (hp : 3<p) : 1≤supportFactor p := by
    have h : 0<(p:ℚ) := by exact_mod_cast (by omega : 0<p)
    unfold supportFactor
    apply (le_div_iff₀ h).mpr
    linarith
  have liftp (p : ℕ) (hp : p∈P) : 1≤supportContinuation T B p :=
    continuation_one (prime p hp).2 (fun h => b1 p (cover p hp h))
  have orLeaf (p : ℕ) (hp : p∈P \ I) :
      (∃ c∈P, 3<c ∧ c∣p+1) ∨ p∈L∪G := by
    by_cases h : ∃ c∈P, 3<c ∧ c∣p+1
    · exact Or.inl h
    · exact Or.inr (leaf p hp (fun c cp c3 d => h ⟨c,cp,c3,d⟩))
  have e (p : ℕ) (hp : p∈P \ I) (c : ℕ) (hc : c∈P) (c3 : 3<c) (d : c∣p+1) :
      supportFactor p * supportContinuation T B p ≤ supportContinuation T B c := by
    have pm := mem_sdiff.mp hp
    apply parent_envelope_edge (prime c hc).1 c3 (prime p pm.1).1 (prime p pm.1).2 (residue p hp) d
    · intro pt
      have cq : c≤p := by
        obtain ⟨k,eq,_,_⟩ := OMA.ExponentThirteenParent.uncharged_parent_parameter
          (prime c hc).1 c3 (prime p pm.1).1 (residue p hp) d
        have kp : 0<k := by
          by_contra! no
          have hz : k=0 := by omega
          rw [hz,zero_mul] at eq
          omega
        have grow := Nat.mul_le_mul_right (2*c) kp
        simp only [Nat.one_mul] at grow
        omega
      exact smallEdge p (cover p pm.1 pt) pm.2 c (cover c hc (le_trans cq pt)) (residue p hp) c3 d
    · exact fun ct _ => cross c (cover c hc ct)
  have tl (p : ℕ) (hp : p∈L∪G) : 1≤supportFactor p * supportContinuation T B p := by
    rcases mem_union.mp hp with sm|big
    · have h := inL p sm
      exact one_le_mul_of_one_le_of_one_le (sf1 p h.2.2) (continuation_one h.2.2 (fun _ => b1 p h.1))
    · have h := inG p big
      exact one_le_mul_of_one_le_of_one_le (sf1 p h.2) (continuation_one h.2 (fun t => False.elim (Nat.not_le_of_gt h.1 t)))
  have result := support_envelope orLeaf single slots e
    (fun p hp => le_trans (by decide : (0:ℚ)≤1) (sf1 p (prime p (mem_sdiff.mp hp).1).2))
    (fun p hp => liftp p (mem_sdiff.mp hp).1)
    (fun p hp => by simpa [supportContinuation,(inU p hp).2] using b1 p (inU p hp).1) tl
  have dis : Disjoint L G := Finset.disjoint_left.mpr (fun p pl pg => (Nat.not_le_of_gt (inG p pg).1) (inL p pl).2.1)
  rw [Finset.prod_union dis] at result
  have a : (∏ p∈U,supportContinuation T B p) = ∏ p∈U,B p := by
    exact prod_congr rfl (fun p hp => if_pos (inU p hp).2)
  have b : (∏ p∈L,supportFactor p * supportContinuation T B p) = ∏ p∈L,supportFactor p * B p := by
    exact prod_congr rfl (fun p hp => by rw [supportContinuation,if_pos (inL p hp).2.1])
  have g : (∏ p∈G,supportFactor p * supportContinuation T B p) = ∏ p∈G, ((p:ℚ)+1)/((p:ℚ)-1) := by
    apply prod_congr rfl
    intro p hp
    have h := inG p hp
    rw [supportContinuation,if_neg (Nat.not_le_of_gt h.1)]
    have pos : (0:ℚ)<p := by exact_mod_cast (by omega : 0<p)
    unfold supportFactor
    field_simp
  rwa [a,b,g,←mul_assoc] at result
end Erdos1052.Research
end

section
namespace Erdos1052.Research
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem product_lower_bound (s : Finset ℕ) (f : ℕ → ℚ)
    (nonnegative : ∀ j, 0 ≤ f j) (atMostOne : ∀ j, f j ≤ 1) :
    1 - ∑ j ∈ s, f j ≤ ∏ j ∈ s, (1 - f j) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [sum_insert hj, prod_insert hj]
    have sum0 : 0 ≤ ∑ k ∈ s, f k := Finset.sum_nonneg (fun i _ => nonnegative i)
    have mul := mul_le_mul_of_nonneg_left ih (sub_nonneg.mpr (atMostOne j))
    nlinarith [mul_nonneg (nonnegative j) sum0]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Bound all omitted Mersenne leaves with exponents K+2j at once. For such a leaf
the chain upper bound is (1 - x*(1/4)^j)⁻¹, with x = 2/2^K. -/
theorem mersenne_leaf_tail (s : Finset ℕ) {x : ℚ} (hx : 0 ≤ x) (hx' : x < 3/4) :
    ∏ j ∈ s, (1 - x*(1/4 : ℚ)^j)⁻¹ ≤ (1 - (4/3)*x)⁻¹ := by
  obtain ⟨n, sub⟩ := Finset.exists_nat_subset_range s
  have geo := geom_sum_mul_of_le_one (by norm_num : (1/4 : ℚ) ≤ 1) n
  have small := Finset.sum_le_sum_of_subset_of_nonneg sub
    (f := fun j : ℕ => (1/4 : ℚ)^j) (fun j _ _ => by positivity)
  have rem : 0 ≤ (1/4 : ℚ)^n := by positivity
  have sum_bound : ∑ j ∈ s, (1/4 : ℚ)^j ≤ 4/3 := by linarith
  have sum_mul := mul_le_mul_of_nonneg_left sum_bound hx
  rw [Finset.mul_sum] at sum_mul
  have prod_bound := product_lower_bound s (fun j => x*(1/4 : ℚ)^j)
    (fun j => by positivity) (fun j => by
      have h := pow_le_one₀ (by norm_num : (0:ℚ)≤1/4) (by norm_num : (1/4:ℚ)≤1) (n:=j)
      nlinarith [mul_le_mul_of_nonneg_left h hx])
  have lower : 1-(4/3)*x ≤ ∏ j ∈ s, (1 - x*(1/4 : ℚ)^j) := by linarith
  have pos : 0 < 1-(4/3)*x := by linarith
  rw [Finset.prod_inv_distrib]
  exact inv_anti₀ pos lower
end Erdos1052.Research
end

section
namespace OMA.SharpLeaf
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The absence of every possible odd child forces the successor to be a
power of two; its exponent is determined by the prime factor list. -/
theorem successor_of_no_odd_child {p : ℕ}
    (leaf : ∀ c : ℕ, c.Prime → c ≠ 2 → ¬ c ∣ p+1) :
    p+1 = 2 ^ (p+1).primeFactorsList.length := by
  apply Nat.eq_prime_pow_of_unique_prime_dvd (by omega)
  intro c hc hd
  by_contra ne
  exact leaf c hc ne hd
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem weight_as_geometric {p K j : ℕ} (shape : p+1=2^(K+2*j)) :
    ((p:ℚ)+1)/(p-1) = (1-(2/(2:ℚ)^K)*(1/4:ℚ)^j)⁻¹ := by
  rw [pow_add, pow_mul] at shape
  norm_num at shape
  have eq : (p:ℚ)+1 = 2^K * 4^j := by exact_mod_cast shape
  rw [div_pow,one_pow,div_mul_div_comm,mul_one,←eq,one_sub_div (by positivity),inv_div]
  congr 1
  ring
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Bound the product of all large prime leaf chain weights. Distinct leaves
map injectively to their offsets in the odd exponent progression. -/
theorem tail_of_exponent_floor (M : Finset ℕ) {K : ℕ}
    (oddK : K%2=1) (small : (2:ℚ)/2^K < 3/4)
    (floor : ∀ p∈M, ∃ k : ℕ, p+1=2^k ∧ K≤k ∧ k%2=1) :
    (∏ p∈M, ((p:ℚ)+1)/(p-1)) ≤ (1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹ := by
  classical
  have exists_offset : ∀ p∈M, ∃ j : ℕ, p+1=2^(K+2*j) := by
    intro p hp
    obtain ⟨k,eq,le,odd⟩ := floor p hp
    exact ⟨(k-K)/2, by rwa [show K+2*((k-K)/2)=k by omega]⟩
  let idx (p : ℕ) := if h : ∃ j : ℕ, p+1=2^(K+2*j) then h.choose else 0
  have eq_idx {p : ℕ} (hp : p∈M) : p+1=2^(K+2*idx p) := by
    simpa [idx, exists_offset p hp] using (exists_offset p hp).choose_spec
  have inj : Set.InjOn idx ↑M := by
    intro p hp q hq hij
    have a := eq_idx hp
    have b := eq_idx hq
    rw [hij] at a
    omega
  have tail := Erdos1052.Research.mersenne_leaf_tail (M.image idx)
    (x:=2/(2:ℚ)^K) (by positivity) small
  rw [Finset.prod_image inj] at tail
  refine le_trans (le_of_eq ?_) tail
  apply Finset.prod_congr rfl
  intro p hp
  exact weight_as_geometric (eq_idx hp)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Uniform specialization from uncharged vertices with no odd child. -/
theorem prime_leaf_tail {M : Finset ℕ} {T K : ℕ}
    (oddK : K%2=1) (small : (2:ℚ)/2^K<3/4)
    (floor : ∀ {p k : ℕ}, p.Prime → p+1=2^k → T<p → K≤k ∧ k%2=1)
    (prime : ∀ p∈M, p.Prime) (large : ∀ p∈M, T<p)
    (leaf : ∀ p∈M, ∀ c : ℕ, c.Prime → c≠2 → ¬c∣p+1) :
    (∏ p∈M, ((p:ℚ)+1)/(p-1)) ≤ (1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹ := by
  apply tail_of_exponent_floor M oddK small
  intro p hp
  have eq := successor_of_no_odd_child (leaf p hp)
  exact ⟨_,eq, floor (prime p hp) eq (large p hp)⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Under the project's child-selection rule, a terminal vertex can have
only 3 as an odd successor factor. The uncharged residue rules it out. -/
theorem no_odd_child_of_terminal {p : ℕ} (uncharged : p%3=1)
    (terminal : ∀ c : ℕ, c.Prime → c≠2 → c∣p+1 → c∈({3}:Finset ℕ)) :
    ∀ c : ℕ, c.Prime → c≠2 → ¬c∣p+1 := by
  intro c pc c2 cd
  have eq := Finset.mem_singleton.mp (terminal c pc c2 cd)
  subst c
  omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- For a closed residual support P, absence of a child inside the support
suffices. The only odd prime excluded from closure is 3. -/
theorem no_odd_child_of_closed_support {P : Finset ℕ} {p : ℕ} (hp : p∈P)
    (uncharged : p%3=1)
    (closed : ∀ c : ℕ, c.Prime → c≠2 → c∉({3}:Finset ℕ) →
      ∀ r∈P, c∣r+1 → c∈P)
    (terminal : ∀ c∈P, ¬c∣p+1) :
    ∀ c : ℕ, c.Prime → c≠2 → ¬c∣p+1 := by
  apply no_odd_child_of_terminal uncharged
  intro c pc c2 cd
  by_contra outside
  exact terminal c (closed c pc c2 outside p hp cd) cd
end OMA.SharpLeaf
end

section
namespace OMA.SharpNode
open Finset OMA.ChainCertificate Erdos1052.Research
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts prime_dvd_prime_pow)
open OMA.ExponentThirteenParent (firstParent)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Residual (P : Finset ℕ) (a : ℕ) : Prop where
  primes : ∀ p∈P,p.Prime ∧ 3<p
  equation : (2^a+1)*2^15*(∏ p∈P,(p+1))=2^(a+1)*3^9*(∏ p∈P,p)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_exponent_floor {T K : ℕ} {divisors : List ℕ}
    (table : ∀ i∈List.range K, 2^i-1≤T ∨ ∃ d∈divisors, 2≤d ∧ d<2^i-1 ∧ d∣2^i-1)
    {p k : ℕ} (prime : p.Prime) (shape : p+1=2^k) (above : T<p) : K≤k := by
  by_contra! bad
  have eq : p=2^k-1 := by omega
  obtain small|⟨d,_,d2,lt,dv⟩ := table k (List.mem_range.mpr bad)
  · omega
  · rw [←eq] at lt dv
    exact (Nat.not_prime_of_dvd_of_lt dv (by omega) lt) prime
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem odd_exponent {p k : ℕ} (res : p%3=1) (shape : p+1=2^k) : k%2=1 := by
  by_contra h
  have eq : k=2*(k/2) := by omega
  have m : (2^(2*(k/2)))%3=1 := by rw [pow_mul,Nat.pow_mod]; norm_num
  rw [←eq,←shape] at m
  omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Check a table of rational continuation weights at a branch node. -/
theorem rejects {P I U C L : Finset ℕ} {a T b K : ℕ} {B : ℕ → ℚ} {ds : List ℕ}
    (r : Residual P a) (fixed : I ⊆ P) (res : ∀ p∈P,p∉I → p%3=1)
    (cover : ∀ p∈P, p≤T → p∈C) (hb : b≤a)
    (budget : ∀ c∈I, c∉U → ∃ s∈I,c∣s+1)
    (b1 : ∀ p∈C, 1≤B p)
    (inU : ∀ p∈U, p∈C ∧ p≤T)
    (inL : ∀ p∈L, p∈C ∧ p≤T ∧ 3<p)
    (pure : ∀ p∈C, p∉I → p+1=2^((p+1).log2) → p∈L)
    (edge : ∀ p∈C, ∀ c∈C, p%3=1 → 3<c → c∣p+1 → supportFactor p*B p≤B c)
    (cross : ∀ c∈C, ((firstParent T c:ℚ)+1)/((firstParent T c:ℚ)-1)≤B c)
    (oddK : K%2=1) (bigK : (2:ℚ)/2^K<3/4)
    (floor : ∀ i∈List.range K, 2^i-1≤T ∨ ∃ d∈ds, 2≤d ∧ d<2^i-1 ∧ d∣2^i-1)
    (numeric : (1+1/(2:ℚ)^b)*(2^15/3^9)*(∏ p∈I,supportFactor p)*
      (∏ c∈U,B c)*(∏ p∈L,(supportFactor p * B p))*(1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹<2) : False := by
  classical
  have pr (p : ℕ) (h : p∈P) : p.Prime ∧ p≠2 := ⟨(r.primes p h).1,by have := (r.primes p h).2; omega⟩
  obtain ⟨cl,_,un,_,_,_,_,_⟩ := facts pr (prime_dvd_prime_pow (e:=9) Nat.prime_three) r.equation
  let isLeaf := fun p : ℕ => ∀ c∈P, ¬c∣p+1
  let G := (P \ I).filter (fun p => T<p ∧ isLeaf p)
  have noChild {p : ℕ} (pP : p∈P) (pres : p%3=1) (h : isLeaf p) :=
    OMA.SharpLeaf.no_odd_child_of_closed_support pP pres cl h
  have gsmall (p : ℕ) (hp : p∈G) : T<p ∧ 3<p :=
    ⟨(mem_filter.mp hp).2.1,(r.primes p (sdiff_subset (mem_filter.mp hp).1)).2⟩
  have ng {c : ℕ} (h : 3<c) : c∉({3}:Finset ℕ) := by simp; omega
  have env := @state_envelope P I U C L G T B r.primes
    (fun p hp => res p (mem_sdiff.mp hp).1 (mem_sdiff.mp hp).2) cover b1 inU inL gsmall
    (fun p hp h => by
      obtain ⟨pm,notI⟩ := mem_sdiff.mp hp
      have term : isLeaf p := fun c cm => h c cm (r.primes c cm).2
      by_cases st : p≤T
      · have sh := OMA.SharpLeaf.successor_of_no_odd_child (noChild pm (res p pm notI) term)
        obtain ⟨k,hk⟩ : ∃ k : ℕ, p+1=2^k := ⟨_,sh⟩
        have idx : (p+1).log2=k := by rw [hk,Nat.log2_two_pow]
        exact mem_union_left _ (pure p (cover p pm st) notI (idx ▸ hk))
      · exact mem_union_right _ (mem_filter.mpr ⟨hp,by omega,term⟩))
    (fun p hp q hq c cp c3 d e =>
      un c (r.primes c cp).1 (by omega) (ng c3) p (sdiff_subset hp) q (sdiff_subset hq) d e)
    (fun p hp c ci c3 dv => by
      by_contra nc
      obtain ⟨s,si,sdiv⟩ := budget c ci nc
      have eq := un c (r.primes c (fixed ci)).1 (by omega) (ng c3) p (sdiff_subset hp) s (fixed si) dv sdiv
      exact (mem_sdiff.mp hp).2 (eq ▸ si))
    (fun p hp _ => edge p hp) cross
  have tail := OMA.SharpLeaf.tail_of_exponent_floor G oddK bigK (fun p hp => by
    obtain ⟨hD,st,term⟩ := mem_filter.mp hp
    obtain ⟨pm,hn⟩ := mem_sdiff.mp hD
    have re := res p pm hn
    have sh := OMA.SharpLeaf.successor_of_no_odd_child (noChild pm re term)
    exact ⟨_,sh,finite_exponent_floor floor (pr p pm).1 sh st,odd_exponent re sh⟩)
  have upper := env.trans (mul_le_mul_of_nonneg_left tail (mul_nonneg
    (Finset.prod_nonneg (fun c hc => le_trans (by norm_num) (b1 _ (inU _ hc).1)))
    (Finset.prod_nonneg (fun p hp => mul_nonneg (factor_nonneg _) (le_trans (by norm_num) (b1 _ (inL _ hp).1))))))
  have pos : 0 < ∏ p∈P,(p:ℚ) := prod_pos (fun p hp => by exact_mod_cast (pr p hp).1.pos)
  have castE := congrArg (Nat.cast : ℕ → ℚ) r.equation
  push_cast at castE
  change ((2:ℚ)^a+1)*2^15*(∏ p∈P,((p:ℚ)+1)) = 2^(a+1)*3^9*(∏ p∈P,(p:ℚ)) at castE
  rw [pow_succ (2:ℚ) a] at castE
  have balance : (1+1/(2:ℚ)^a)*(2^15/3^9)*(∏ p∈P,supportFactor p) = 2 := by
    simp only [supportFactor,prod_div_distrib]
    field_simp
    linarith only [castE]
  rw [←prod_sdiff (f:=supportFactor) fixed,mul_comm (∏ p∈P \ I,supportFactor p)] at balance
  have dyad : 1+1/(2:ℚ)^a≤1+1/(2:ℚ)^b :=
    add_le_add_right (one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hb)) 1
  have dv := mul_le_mul_of_nonneg_right dyad (by norm_num : (0:ℚ)≤2^15/3^9)
  have mass : 0≤∏ p∈I,supportFactor p := prod_nonneg fun p _ => factor_nonneg p
  have both := mul_le_mul (mul_le_mul_of_nonneg_right dv mass) upper
    (prod_nonneg fun p _ => factor_nonneg p) (mul_nonneg (by positivity) mass)
  rw [mul_assoc] at both
  linarith only [numeric,balance,both]
end OMA.SharpNode
end

section
namespace OMA.Exponent13Sieve
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- At a completed search node the actual small-prime support I is known.
Any parent above T that supplies c either has a second child above T, or
has a shift entirely built from the available small primes. -/
theorem parent_cutoff_split {P I used : Finset ℕ} {T p c : ℕ}
    (hp : p∈P) (above : T<p) (pp : p.Prime) (p2 : p≠2) (pres : p%3=1)
    (cp : c.Prime) (c3 : 3<c) (edge : c∣p+1)
    (small : ∀ q∈P, q≤T → q∈I)
    (fixed : I⊆P) (bounded : ∀ q∈I, q≤T)
    (reserved : ∀ q∈used, ∃ s∈I, q∣s+1)
    (closure : ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (sq : ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (uniq : ∀ s∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣s+1 → p=s) :
    2*c*(T+1) ≤ p+1 ∨
      ∃ i : ℕ, ∃ K : Finset ℕ, 0 < i ∧ K ⊆ (I \ used).erase c ∧
        p+1 = 2^i*c*∏ q∈K,q := by
  have hc : c∈oddChildren p := mem_erase.mpr ⟨by omega,Nat.mem_primeFactors.mpr ⟨cp,edge,by omega⟩⟩
  let K := (oddChildren p).erase c
  have shape := uncharged_successor_product pp p2 pres sq
  let i := (p+1).factorization 2
  have hs : p+1 = 2^i*c*∏ q∈K,q := by
    rw [shape.2, ← mul_prod_erase _ (fun q : ℕ => q) hc, ←mul_assoc]
  by_cases big : ∃ q∈K, T<q
  · obtain ⟨q,hq,large⟩ := big
    have hd : q∣∏ z∈K,z := dvd_prod_of_mem (fun z : ℕ => z) hq
    have positive : 0<∏ z∈K,z := prod_pos (fun z hz =>
      (child_facts pp p2 pres (mem_erase.mp hz).2).1.pos)
    have qle := Nat.le_of_dvd positive hd
    have i1 : 2≤2^i := by
      have h := Nat.pow_le_pow_right (by decide : 0<2) shape.1
      simpa [i] using h
    exact Or.inl (hs ▸ Nat.mul_le_mul (Nat.mul_le_mul_right c i1) (by omega))
  · refine Or.inr ⟨i,K,shape.1,?_,hs⟩
    intro q hq
    obtain ⟨hne,old⟩ := mem_erase.mp hq
    obtain ⟨pr,q3,d,_⟩ := child_facts pp p2 pres old
    have qt : q≤T := by by_contra! g; exact big ⟨q,hq,g⟩
    refine mem_erase.mpr ⟨hne,mem_sdiff.mpr ⟨small q (closure q pr q3 d) qt,?_⟩⟩
    intro present
    obtain ⟨s,sm,ds⟩ := reserved q present
    have eq := uniq s (fixed sm) q pr q3 d ds
    exact (Nat.not_le_of_gt above) (eq ▸ bounded s sm)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A verified finite subset and dyadic test gives a numerical lower bound
for every possible large parent in this completed search state. -/
theorem complete_state_floor {I used : Finset ℕ} {T L c p : ℕ}
    (large : T<p) (prime : p.Prime) (residue : p%3=1)
    (cap : L+1 ≤ 2*c*(T+1))
    (split : 2*c*(T+1) ≤ p+1 ∨
      ∃ i : ℕ, ∃ K : Finset ℕ, 0 < i ∧ K ⊆ (I \ used).erase c ∧ p+1=2^i*c*∏ q∈K,q)
    (test : ∀ i K, 0 < i → K ⊆ (I \ used).erase c →
      ∀ z : ℕ, T<z → z<L → z+1=2^i*c*∏ q∈K,q → z%3=1 → ¬z.Prime) : L≤p := by
  by_contra! lt
  rcases split with h|⟨i,K,pos,sub,repr⟩
  · omega
  · exact test i K pos sub p large lt repr residue prime
end OMA.Exponent13Sieve
end

section
namespace OMA.SharpLeaf
open Finset OMA.Exponent13Sieve
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- For each dyadic shift in range, either the candidate is outside the
open interval or residue class, or a listed proper divisor proves it composite. -/
def dyadicComposite (divisors : List ℕ) (T L c : ℕ) (K : Finset ℕ) : Bool :=
  (List.range (L.log2+1)).all fun i =>
    let z := 2^i*c*(∏ d∈K,d)-1
    decide (i=0 ∨ z≤T ∨ L≤z ∨ z%3≠1) ||
      divisors.any (fun d => decide (2≤d ∧ d<z ∧ z%d=0))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def parentPass (divisors xs : List ℕ) (T L c : ℕ) : Bool :=
  checkSortedSubsets (dyadicComposite divisors T L c) xs (L/(2*c)) ∅
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A true Boolean pass is an exhaustive primality exclusion for the interval. -/
theorem certified_floor {I U : Finset ℕ} {xs divisors : List ℕ} {T L c p : ℕ}
    (sorted : xs.Pairwise (·≤·)) (cover : (I \ U).erase c ⊆ xs.toFinset)
    (cp : 0<c) (above : T<p) (pp : p.Prime) (pres : p%3=1)
    (cap : L+1≤2*c*(T+1))
    (split : 2*c*(T+1)≤p+1 ∨ ∃ i : ℕ, ∃ K : Finset ℕ, 0 < i ∧
      K⊆(I \ U).erase c ∧ p+1=2^i*c*(∏ d∈K,d))
    (passed : parentPass divisors xs T L c=true) : L≤p := by
  apply complete_state_floor above pp pres cap split
  intro i K hi hK z hz zL shape res prime
  have posP : 0<∏ d∈K,d := by
    by_contra! neq
    rw [Nat.eq_zero_of_le_zero neq,mul_zero] at shape
    omega
  have positive q (hq : q∈K) : 0<q := by
    by_contra! no
    exact posP.ne' (prod_eq_zero hq (Nat.eq_zero_of_le_zero no))
  have two : 2≤(2:ℕ)^i := by simpa using Nat.pow_le_pow_right (by decide : 0<2) hi
  have product_bound : (∏ d∈K,d) ≤ L/(2*c) := by
    apply (Nat.le_div_iff_mul_le (Nat.mul_pos (by decide) cp)).mpr
    rw [mul_comm]
    have h := Nat.mul_le_mul_right (∏ d∈K,d) (Nat.mul_le_mul_right c two)
    omega
  have power_bound : 2^i≤L := by
    have h1 := Nat.le_mul_of_pos_right (2^i) cp
    have h2 := Nat.le_mul_of_pos_right (2^i*c) posP
    omega
  have exp_bound := (Nat.le_log2 (by omega : L≠0)).mpr power_bound
  have tests := checkSortedSubsets_complete _ xs sorted _ ∅ K (Subset.trans hK cover)
    positive product_bound passed
  simp only [empty_union,dyadicComposite,List.all_eq_true] at tests
  have hit := tests i (List.mem_range.mpr (by omega))
  simp only [←shape,Nat.add_sub_cancel,Bool.or_eq_true,decide_eq_true_eq,List.any_eq_true] at hit
  rcases hit with (dead|dead|dead|dead)|⟨d,_,hd⟩
  · omega
  · omega
  · omega
  · omega
  · exact Nat.not_prime_of_dvd_of_lt ((Nat.dvd_iff_mod_eq_zero).mpr hd.2.2) hd.1 hd.2.1 prime
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Extract the small vertices already supplied within the listed support. -/
def occupied (I : Finset ℕ) : Finset ℕ := I.filter fun c => ∃ r∈I, c∣r+1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Row where
  support : List ℕ
  floors : List (ℕ × ℕ)
  divisors : List ℕ
  deriving DecidableEq, Repr
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Row.slots (r : Row) (c : ℕ) := (r.floors.map Prod.fst).erase c
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Row.test (r : Row) (T : ℕ) : Bool := r.floors.all fun pair =>
  let (c,L) := pair
  let I := r.support.toFinset
  let xs := r.slots c
  decide (xs.Pairwise (·≤·) ∧ (I \ occupied I).erase c ⊆ xs.toFinset ∧ 0<c ∧
    L+1≤2*c*(T+1)) && parentPass r.divisors xs T L c
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Numeric parent floors hold for every large uncharged parent, whenever
this completed row is the actual small support in the retained forest. -/
theorem Row.lower {r : Row} {P : Finset ℕ} {T p c L : ℕ} (checked : r.test T=true)
    (listed : (c,L)∈r.floors) (hp : p∈P) (above : T<p)
    (pp : p.Prime) (p2 : p≠2) (pres : p%3=1)
    (cp : c.Prime) (c3 : 3<c) (edge : c∣p+1)
    (small : ∀ q∈P, q≤T → q∈r.support.toFinset) (fixed : r.support.toFinset⊆P)
    (bounded : ∀ q∈r.support.toFinset, q≤T)
    (closure : ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (sq : ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (uniq : ∀ s∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣s+1 → p=s) : L≤p := by
  have row := List.all_eq_true.mp checked (c,L) listed
  change (decide (_ ∧ _ ∧ _ ∧ _) && parentPass _ _ _ _ _) = true at row
  obtain ⟨good,passed⟩ := Bool.and_eq_true_iff.mp row
  obtain ⟨sorted,cover,pos,cap⟩ := of_decide_eq_true good
  have names : ∀ q∈occupied r.support.toFinset, ∃ s∈r.support.toFinset, q∣s+1 :=
    fun _ h => (mem_filter.mp h).2
  have split := parent_cutoff_split hp above pp p2 pres cp c3 edge small fixed bounded names closure sq uniq
  exact certified_floor sorted cover pos above pp pres cap split passed
end OMA.SharpLeaf
end

section
namespace OMA.SharpLeaf
open Finset Erdos1052.Research
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def quotientWeight (p : ℕ) : ℚ := ((p:ℚ)+1)/(p-1)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Row.free (r : Row) := r.support.toFinset \ occupied r.support.toFinset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Row.floor (r : Row) (c : ℕ) := (r.floors.lookup c).getD 2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Row.Consistent (r : Row) : Prop :=
  (∀ c ∈ r.free, (c,r.floor c)∈r.floors ∧ 2≤r.floor c) ∧
  (∏ c∈r.free,quotientWeight (r.floor c)) = ∏ x∈r.floors.toFinset,quotientWeight x.2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem quotient_ge_one {x : ℕ} (hx : 2≤x) : 1≤quotientWeight x := by
  have gt : (1:ℚ)<x := by exact_mod_cast hx
  unfold quotientWeight
  apply (le_div_iff₀ (by linarith)).mpr
  linarith
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem quotient_anti {p l : ℕ} (hl : 2≤l) (h : l≤p) : quotientWeight p ≤ quotientWeight l := by
  have gt : (1:ℚ)<l := by exact_mod_cast hl
  have le : (l:ℚ)≤p := by exact_mod_cast h
  unfold quotientWeight
  apply (div_le_div_iff₀ (by linarith) (by linarith)).mpr
  nlinarith
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem carry_one {p : ℕ} (h : 3<p) : (1:ℚ) ≤ p/(p-1) := by
  have gt : (3:ℚ)<p := by exact_mod_cast h
  apply (le_div_iff₀ (by linarith)).mpr
  linarith
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem weight_carry {p : ℕ} (h : 3<p) : supportFactor p * ((p:ℚ)/(p-1))=quotientWeight p := by
  have pos : (0:ℚ)<p := by exact_mod_cast (by omega : 0<p)
  unfold supportFactor quotientWeight
  field_simp
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The complete-state upper bound for an arbitrary cutoff and large-Mersenne
bound W. The finite checks are the sole hypotheses specific to the row. -/
theorem Row.product_bound {r : Row} {P : Finset ℕ} {T : ℕ} {W : ℚ}
    (checked : r.test T=true) (lookup : r.Consistent)
    (tail : ∀ M : Finset ℕ, (∀ p∈M, p.Prime) → (∀ p∈M, T<p) →
      (∀ p∈M, ∀ c : ℕ, c.Prime → c≠2 → ¬c∣p+1) → (∏ p∈M,quotientWeight p) ≤ W)
    (prime : ∀ p∈P, p.Prime ∧ 3<p) (fixed : r.support.toFinset⊆P)
    (exactSmall : ∀ p∈P, p≤T ↔ p∈r.support.toFinset)
    (uncharged : ∀ p∈P, p∉r.support.toFinset → p%3=1)
    (closure : ∀ p∈P, ∀ c, c.Prime → 3<c → c∣p+1 → c∈P)
    (sq : ∀ p∈P, ∀ c, c.Prime → 3<c → ¬c*c∣p+1)
    (unique : ∀ p∈P, ∀ s∈P, ∀ c, c.Prime → 3<c → c∣p+1 → c∣s+1 → p=s)
    : (∏ p∈P,supportFactor p) ≤ (∏p∈r.support.toFinset,supportFactor p) *
       ((∏ x∈r.floors.toFinset,quotientWeight x.2) * W) := by
  classical
  let I := r.support.toFinset
  let D := P \ I
  let G := D.filter fun p => ∀ c∈P, 3<c → ¬c∣p+1
  let B (p : ℕ) := if p∈I then quotientWeight (r.floor p) else (p:ℚ)/(p-1)
  have incl (p) (h : p∈D) : p∈P := (mem_sdiff.mp h).1
  have notI (p) (h : p∈D) : p∉I := (mem_sdiff.mp h).2
  have big (p) (h : p∈D) : T<p := lt_of_not_ge fun z => notI p h ((exactSmall p (incl p h)).mp z)
  have slot (p) (hp : p∈D) (c) (hc : c∈I) (c3 : 3<c) (cd : c∣p+1) : c∈r.free := by
    refine mem_sdiff.mpr ⟨hc,?_⟩
    intro occ
    obtain ⟨s,si,sd⟩ := (mem_filter.mp occ).2
    have eq := unique p (incl p hp) s (fixed si) c (prime c (fixed hc)).1 c3 cd sd
    exact notI p hp (eq ▸ si)
  have chain (p) (hp : p∈D) : supportFactor p * B p = quotientWeight p := by
    simpa [B,notI p hp] using weight_carry (prime p (incl p hp)).2
  have edge (p) (hp : p∈D) (c) (hc : c∈P) (c3 : 3<c) (cd : c∣p+1) :
      supportFactor p * B p ≤ B c := by
    rw [chain p hp]
    obtain ⟨pp,p3⟩ := prime p (incl p hp)
    by_cases ci : c∈I
    · have free := slot p hp c ci c3 cd
      have record := lookup.1 c free
      have bound := r.lower checked record.1 (incl p hp) (big p hp) pp (by omega)
        (uncharged p (incl p hp) (notI p hp)) (prime c hc).1 c3 cd
        (fun s sm => (exactSmall s sm).mp) fixed (fun s si => (exactSmall s (fixed si)).mpr si)
        (closure p (incl p hp)) (sq p (incl p hp)) (unique p (incl p hp))
      simpa [B,ci] using quotient_anti record.2 bound
    · have even : 2∣p+1 := by have := pp.eq_two_or_odd.resolve_left (by omega); omega
      have ed := ((Nat.coprime_primes Nat.prime_two (prime c hc).1).mpr (by omega)).mul_dvd_of_dvd_of_dvd even cd
      have g0 := Nat.le_of_dvd (Nat.succ_pos p) ed
      have grow : 2*(c:ℚ) ≤ p+1 := by exact_mod_cast g0
      have cq : (3:ℚ)<c := by exact_mod_cast c3
      have pq : (3:ℚ)<p := by exact_mod_cast p3
      rw [show B c=(c:ℚ)/(c-1) by simp [B,ci]]
      unfold quotientWeight
      apply (div_le_div_iff₀ (by linarith) (by linarith)).mpr
      nlinarith
  have gsub {p} (h : p∈G) := (mem_filter.mp h).1
  have actual := support_envelope (P:=P) (I:=I) (free:=r.free) (leaves:=G)
    (fun p hp => by
      by_cases yes : ∃ c∈P, 3<c ∧ c∣p+1
      · exact Or.inl yes
      · exact Or.inr (mem_filter.mpr ⟨hp,fun c hc c3 cd => yes ⟨c,hc,c3,cd⟩⟩))
    (fun p hp s hs c hc c3 cd sd => unique p (incl p hp) s (incl s hs) c (prime c hc).1 c3 cd sd)
    slot edge (fun p _ => by unfold supportFactor; positivity)
    (fun p hp => by simpa [B,notI p hp] using carry_one (prime p (incl p hp)).2)
    (fun c hc => by
      have ci : c∈I := (mem_sdiff.mp hc).1
      simpa [B,ci] using quotient_ge_one (lookup.1 c hc).2)
    (fun p hp => by rw [chain p (gsub hp)]; exact quotient_ge_one (by have := (prime p (incl p (gsub hp))).2; omega))
  have sameA : (∏ c∈r.free,B c) = ∏ x∈r.floors.toFinset,quotientWeight x.2 := by
    rw [←lookup.2]
    apply prod_congr rfl
    intro c hc
    exact if_pos (mem_sdiff.mp hc).1
  have sameG : (∏ p∈G,supportFactor p*B p)=∏ p∈G,quotientWeight p :=
    prod_congr rfl (fun p hp => chain p (gsub hp))
  rw [sameA,sameG] at actual
  have leaves := tail G (fun p hp => (prime p (incl p (gsub hp))).1)
    (fun p hp => big p (gsub hp)) (fun p hp => by
      apply no_odd_child_of_closed_support (incl p (gsub hp)) (uncharged p (incl p (gsub hp)) (notI p (gsub hp)))
      · intro c pc n2 n3 s sm cd
        have c_ne : c≠3 := fun eq => n3 (mem_singleton.mpr eq)
        exact closure s sm c pc (by have := pc.two_le; omega) cd
      · intro c cm
        exact (mem_filter.mp hp).2 c cm (prime c cm).2)
  have floorPos : 0≤∏ x∈r.floors.toFinset,quotientWeight x.2 := by
    rw [←lookup.2]
    exact prod_nonneg (fun c hc => (zero_le_one.trans (quotient_ge_one (lookup.1 c hc).2)))
  have bound := actual.trans (mul_le_mul_of_nonneg_left leaves floorPos)
  have factorPos : 0≤∏p∈I,supportFactor p := prod_nonneg (fun p _ => by unfold supportFactor; positivity)
  calc
    (∏ p∈P,supportFactor p) = (∏p∈I,supportFactor p)*(∏p∈P \ I,supportFactor p) := by
      rw [←prod_sdiff (f:=supportFactor) fixed]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left bound factorPos
end OMA.SharpLeaf
end

section
namespace OMA.SharpNode
open Finset Erdos1052.Research OMA.SharpLeaf
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rejects_local {P : Finset ℕ} {a b T K : ℕ} {d : Row} {ds : List ℕ}
    (r : Residual P a) (hb : b≤a) (hT : 3≤T)
    (fixed : d.support.toFinset⊆P)
    (cov : ∀ p∈P, p≤T → p∈d.support.toFinset)
    (bounded : ∀ p∈d.support.toFinset, p≤T)
    (res : ∀ p∈P,p∉d.support.toFinset → p%3=1)
    (test : d.test T=true) (good : d.Consistent)
    (oddK : K%2=1) (bigK : (2:ℚ)/2^K<3/4)
    (floor : ∀ i∈List.range K, 2^i-1≤T ∨ ∃ v∈ds,2≤v ∧ v<2^i-1 ∧ v∣2^i-1)
    (num : (1+1/(2:ℚ)^b)*(2^15/3^9)*(∏ p∈d.support.toFinset,supportFactor p)*
      (∏ x∈d.floors.toFinset,quotientWeight x.2)*(1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹<2) : False := by
  classical
  have pr (p : ℕ) (hp : p∈P) : p.Prime ∧ p≠2 := ⟨(r.primes _ hp).1,by have := (r.primes _ hp).2; omega⟩
  have nn {q : ℕ} (q3 : 3<q) : q∉({3}:Finset ℕ) := by simp; omega
  obtain ⟨cl,_,un,_,_,sq,_,_⟩ := OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1.facts pr
    (OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1.prime_dvd_prime_pow (e:=9) Nat.prime_three) r.equation
  have mass := OMA.SharpLeaf.Row.product_bound (r:=d) test good (W:=(1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹)
    (fun M prime above leaf =>
      OMA.SharpLeaf.prime_leaf_tail oddK bigK (fun {p k} pp shape large => by
        have nd : ¬3∣p+1 := by rw [shape]; exact fun h => (by decide : ¬3∣2) (Nat.prime_three.dvd_of_dvd_pow h)
        have p0 : p%3≠0 := by
          intro h
          have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three pp).mp (Nat.dvd_of_mod_eq_zero h)
          omega
        exact ⟨finite_exponent_floor floor pp shape large,odd_exponent (by omega) shape⟩)
        prime above leaf) r.primes fixed (fun p hp => ⟨cov p hp, bounded p⟩) res
    (fun p hp q qp q3 => cl q qp (by omega) (nn q3) p hp)
    (fun p hp q qp q3 => sq q qp (by omega) (nn q3) p hp)
    (fun p hp s hs q qp q3 => un q qp (by omega) (nn q3) p hp s hs)
  have positive : 0<∏ p∈P,(p:ℚ) := prod_pos fun p hp => by exact_mod_cast (pr p hp).1.pos
  have castE := congrArg (Nat.cast : ℕ → ℚ) r.equation
  push_cast at castE
  change ((2:ℚ)^a+1)*2^15*(∏ p∈P,((p:ℚ)+1))=2^(a+1)*3^9*(∏ p∈P,(p:ℚ)) at castE
  rw [pow_succ (2:ℚ) a] at castE
  have balance : (1+1/(2:ℚ)^a)*(2^15/3^9)*(∏ p∈P,supportFactor p) = 2 := by
    simp only [supportFactor,prod_div_distrib]
    field_simp
    linarith only [castE]
  have dyad : 1+1/(2:ℚ)^a≤1+1/(2:ℚ)^b :=
    add_le_add_right (one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hb)) 1
  have h := mul_le_mul (mul_le_mul_of_nonneg_right dyad (by norm_num : (0:ℚ)≤2^15/3^9)) mass
    (prod_nonneg fun p _ => OMA.ChainCertificate.factor_nonneg p) (by positivity)
  linarith only [balance,h,num]
end OMA.SharpNode
end

section
namespace OMA.CompactOdd
open Finset OMA.SharpNode OMA.ChainCertificate Erdos1052.Research OMA.Exponent13Sieve
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Compute continuation weights with no explicit rational table for each branch. -/
def buildWeights (T : Nat) (descending : List Nat) : List (Nat × ℚ) :=
  descending.foldl (fun tab c =>
    let first := OMA.ExponentThirteenParent.firstParent T c
    let head : ℚ := ((first:ℚ)+1)/((first:ℚ)-1)
    let bound := tab.foldl (fun b item =>
      if item.1%3=1 ∧ c∣item.1+1 then max b (supportFactor item.1*item.2) else b) head
    (c,bound)::tab) []
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def readWeight (w : List (Nat × ℚ)) (p : Nat) : ℚ :=
  ((w.lookup p).getD 1)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def unused (I : List Nat) : List Nat := I.filter (fun c => !(I.any (fun s => s% c=c-1)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def pureLeaves (I C : List Nat) : List Nat := C.filter (fun p =>
  !I.contains p && decide (p+1=2^((p+1).log2)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Every finite arithmetic condition used by the existing envelope proof is checked. -/
def weightsOK (I U C L : Finset Nat) (B : Nat → ℚ) (T b K : Nat) (ds : List Nat) : Prop :=
    (∀ c∈I, c∉U → ∃ s∈I,c∣s+1) ∧
    (∀ p∈C, 1≤B p) ∧ (∀ p∈U, p∈C ∧ p≤T) ∧
    (∀ p∈L, p∈C ∧ p≤T ∧ 3<p) ∧
    (∀ p∈C, p∉I → p+1=2^((p+1).log2) → p∈L) ∧
    (∀ p∈C, ∀ c∈C, p%3=1 → 3<c → c∣p+1 → supportFactor p*B p≤B c) ∧
    (∀ c∈C, ((OMA.ExponentThirteenParent.firstParent T c:ℚ)+1)/((OMA.ExponentThirteenParent.firstParent T c:ℚ)-1)≤B c) ∧
    K%2=1 ∧ (2:ℚ)/2^K<3/4 ∧
    (∀ i∈List.range K, 2^i-1≤T ∨ ∃ d∈ds, 2≤d ∧ d<2^i-1 ∧ d∣2^i-1) ∧
    (1+1/(2:ℚ)^b)*(2^15/3^9)*(∏ p∈I,supportFactor p)*
      (∏ c∈U,B c)*(∏ p∈L,(supportFactor p*B p))*(1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹<2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
instance (I U C L : Finset Nat) (B : Nat → ℚ) (T b K : Nat) (ds : List Nat) : Decidable (weightsOK I U C L B T b K ds) := by unfold weightsOK; infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def checkUpper (T b K : Nat) (ds : List Nat) (z : Row) : Bool :=
  let I := z.found.toFinset
  let C := z.possible.toFinset
  let weights := buildWeights T z.possible.reverse
  decide (weightsOK I (unused z.found).toFinset C (pureLeaves z.found z.possible).toFinset (readWeight weights) T b K ds)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem upper_sound {P : Finset Nat} {a T b K : Nat} {ds : List Nat} {z : Row}
    (r : Residual P a) (hz : z.Holds P T) (hb : b≤a)
    (res : ∀ p∈P,p∉z.found.toFinset → p%3=1) (pass : checkUpper T b K ds z=true) : False := by
  unfold checkUpper at pass
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11⟩ := of_decide_eq_true pass
  exact rejects r (fun p h => hz.1 p (List.mem_toFinset.mp h)) res
    (fun p hp ht => List.mem_toFinset.mpr (hz.2 p hp ht)) hb h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd
open Finset OMA.SharpNode OMA.ChainCertificate Erdos1052.Research
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Exact local-parent floors; the support list is the canonical surviving candidate order. -/
def localRecord (z : Row) (floors divisors : List Nat) : OMA.SharpLeaf.Row :=
  ⟨z.possible,(unused z.possible).zip floors,divisors⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def localOK (z : Row) (d : OMA.SharpLeaf.Row) (T b K : Nat) (ds : List Nat) : Prop :=
  d.support.toFinset=z.found.toFinset ∧ d.support=z.possible ∧ 3≤T ∧
  (∀ p∈d.support.toFinset,p≤T) ∧ d.test T = true ∧ d.Consistent ∧
  K%2=1 ∧ (2:ℚ)/2^K<3/4 ∧
  (∀ i∈List.range K, 2^i-1≤T ∨ ∃ v∈ds,2≤v ∧ v<2^i-1 ∧ v∣2^i-1) ∧
  (1+1/(2:ℚ)^b)*(2^15/3^9)*(∏ p∈d.support.toFinset,supportFactor p)*
    (∏ x∈d.floors.toFinset,OMA.SharpLeaf.quotientWeight x.2)*(1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹<2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
instance (z : Row) (d : OMA.SharpLeaf.Row) (T b K : Nat) (ds : List Nat) :
    Decidable (localOK z d T b K ds) := by unfold localOK OMA.SharpLeaf.Row.Consistent; infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def checkLocal (T b K : Nat) (ds floors divisors : List Nat) (z : Row) : Bool :=
  decide (localOK z (localRecord z floors divisors) T b K ds)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_sound {P : Finset Nat} {a T b K : Nat} {ds floors divisors : List Nat} {z : Row}
    (r : Residual P a) (hz : z.Holds P T) (hb : b≤a)
    (res : ∀ p∈P,p∉z.found.toFinset → p%3=1) (pass : checkLocal T b K ds floors divisors z=true) : False := by
  obtain ⟨eq,cv,ht,bounded,test,good,odd,big,floor,num⟩ := of_decide_eq_true pass
  exact rejects_local r hb ht (fun p hp => hz.1 p (List.mem_toFinset.mp (eq ▸ hp)))
    (fun p hp st => List.mem_toFinset.mpr (cv ▸ hz.2 p hp st)) bounded
    (fun p hp hn => res p hp (fun hf => hn (eq.symm ▸ hf))) test good odd big floor num
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def checkLower (z : Row) : Bool := decide ((2:ℚ)≤(2^15/3^9)*∏ p∈z.found.toFinset, factor p)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower_sound {P : Finset Nat} {a T : Nat} {z : Row} (r : Residual P a)
    (hz : z.Holds P T) (pass : checkLower z=true) : False :=
  OMA.BranchTools.rejects_lower (fun p hp => (r.primes p hp).1) r.equation (of_decide_eq_true pass)
    (fun p hp => hz.1 p (List.mem_toFinset.mp hp))
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd
open Finset OMA.SharpNode
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Labels where
  localData : Nat → List Nat × List Nat
  next : Nat → List Nat
  validNext : Nat → Bool
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A frontier label certifies exactly the next state's support below the cutoff. -/
def FoundNext (P : Finset Nat) (T : Nat) (d : Labels) (F : List Nat) : Prop :=
  ∃ i, d.validNext i=true ∧ F.toFinset⊆(d.next i).toFinset ∧ (d.next i).toFinset⊆P ∧
    ∀ p∈P,p≤T → p∈d.next i
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def leafTest (d : Labels) (T b K : Nat) (ds F : List Nat) (tag : Nat) (z : Row) : Bool :=
  if tag=0 then checkLower z else
  if tag=1 then decide (F.toFinset⊆z.found.toFinset) && checkUpper T b K ds z else
  if tag%2=0 then
    let next := (d.next ((tag-2)/2)).toFinset
    d.validNext ((tag-2)/2) && decide (F.toFinset⊆next ∧ next⊆z.found.toFinset ∧ z.possible.toFinset⊆next)
  else
    let h := d.localData ((tag-3)/2)
    decide (F.toFinset⊆z.found.toFinset) && checkLocal T b K ds h.1 h.2 z
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem leafTest_sound {P : Finset Nat} {a T b K : Nat} {ds F : List Nat} {tag : Nat} {z : Row} {d : Labels}
    (r : Residual P a) (hz : z.Holds P T) (hb : b≤a) (res : ∀ p∈P,p∉F.toFinset → p%3=1)
    (pass : leafTest d T b K ds F tag z=true) : FoundNext P T d F := by
  have transport (sub : F.toFinset⊆z.found.toFinset) : ∀ p∈P,p∉z.found.toFinset → p%3=1 :=
    fun p hp hn => res p hp (fun h => hn (sub h))
  unfold leafTest at pass
  split at pass
  · exact False.elim (lower_sound r hz pass)
  split at pass
  · obtain ⟨sub,go⟩ := Bool.and_eq_true_iff.mp pass
    exact False.elim (upper_sound r hz hb (transport (of_decide_eq_true sub)) go)
  split at pass
  · obtain ⟨valid,rest⟩ := Bool.and_eq_true_iff.mp pass
    obtain ⟨sub,real,cap⟩ := of_decide_eq_true rest
    exact ⟨_,valid,sub,fun x hx => hz.1 _ (List.mem_toFinset.mp (real hx)),
      fun p hp ht => List.mem_toFinset.mp (cap (List.mem_toFinset.mpr (hz.2 p hp ht)))⟩
  · obtain ⟨sub,go⟩ := Bool.and_eq_true_iff.mp pass
    exact False.elim (local_sound r hz hb (transport (of_decide_eq_true sub)) go)
end OMA.CompactOdd
end

section
namespace OMA.Exponent13Sieve
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Binary lookup returns a member even when the tree was supplied by
an untrusted generator. Balance improves evaluation only. -/
inductive LookupTree where
  | empty
  | node (key : ℕ) (left right : LookupTree)
deriving Inhabited
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def LookupTree.keys : LookupTree → List ℕ
  | .empty => []
  | .node k l r => l.keys ++ k :: r.keys
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def LookupTree.has : LookupTree → ℕ → Bool
  | .empty, _ => false
  | .node k l r, p => if p<k then l.has p else if k<p then r.has p else true
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem LookupTree.has_mem (tree : LookupTree) (p : ℕ) (h : tree.has p=true) : p ∈ tree.keys := by
  induction tree with
  | empty => contradiction
  | node k l r il ir =>
    simp only [has] at h
    simp only [keys,List.mem_append,List.mem_cons]
    split at h
    · exact Or.inl (il h)
    · split at h
      · exact Or.inr (Or.inr (ir h))
      · exact Or.inr (Or.inl (by omega))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Product-only bounded subset traversal, carrying the current product directly. -/
def checkProducts (test : ℕ → Bool) : List ℕ → ℕ → ℕ → Bool
  | [], _, a => test a
  | q::xs,b,a => if q>b then test a else
    checkProducts test xs b a && checkProducts test xs (b/q) (a*q)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkProducts_complete (test : ℕ → Bool) (xs : List ℕ)
    (sorted : xs.Pairwise (·≤·)) (b a : ℕ) (K : Finset ℕ) (sub : K⊆xs.toFinset)
    (pos : ∀ q∈K,0<q) (bound : (∏ q∈K,q)≤b)
    (passed : checkProducts test xs b a=true) : test (a*∏ q∈K,q)=true := by
  induction xs generalizing b a K with
  | nil =>
    have z : K=∅ := by simpa using sub
    simpa [checkProducts,z] using passed
  | cons q xs ih =>
    have sort := List.pairwise_cons.mp sorted
    simp only [List.toFinset_cons] at sub
    simp only [checkProducts] at passed
    split at passed
    · rename_i high
      have z : K=∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        intro v hv
        have vq : q≤v := by
          rcases mem_insert.mp (sub hv) with e|rest
          · exact le_of_eq e.symm
          · exact sort.1 v (List.mem_toFinset.mp rest)
        have hpos : 0 < ∏ z∈K.erase v,z := prod_pos (fun z hz => pos z (mem_of_mem_erase hz))
        have splitv := mul_prod_erase K (fun z : ℕ => z) hv
        have lower := Nat.le_mul_of_pos_right v hpos
        change v * (∏ z∈K.erase v,z) = ∏ z∈K,z at splitv
        omega
      simpa [z] using passed
    · obtain ⟨skipped,taken⟩ := Bool.and_eq_true_iff.mp passed
      by_cases hit : q∈K
      · let L := K.erase q
        have subL : L⊆xs.toFinset := by
          intro z hz
          exact (mem_insert.mp (sub (mem_of_mem_erase hz))).resolve_left (ne_of_mem_erase hz)
        have posL (z : ℕ) (hz : z∈L) := pos z (mem_of_mem_erase hz)
        have splitq : q*(∏ z∈L,z) = ∏ z∈K,z := mul_prod_erase _ (fun z : ℕ => z) hit
        have small : (∏ z∈L,z) ≤ b/q := by
          apply (Nat.le_div_iff_mul_le (pos q hit)).mpr
          rw [Nat.mul_comm,splitq]
          exact bound
        have out := ih sort.2 (b/q) (a*q) L subL posL small taken
        rwa [Nat.mul_assoc,splitq] at out
      · have small : K⊆xs.toFinset := by
          intro z hz
          exact (mem_insert.mp (sub hz)).resolve_left (fun eq => hit (eq ▸ hz))
        exact ih sort.2 b a K small pos bound skipped
end OMA.Exponent13Sieve
end

section
namespace OMA.Exponent13Sieve
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def stageTest (C bad : LookupTree) (divisors : List ℕ) (floor T m : ℕ) : Bool :=
  (List.range (((T+1)/m).log2+1)).all fun i =>
    let p := 2^i * m - 1
    decide (i=0 ∨ p%3≠1 ∨ p<2 ∨ p≤floor) ||
      divisors.any (fun d => decide (2≤d ∧ d<p ∧ p%d=0)) ||
      C.has p || bad.has p
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem stage_table_covers {P F U : Finset ℕ} {xs C bad divisors : List ℕ} {cTree badTree : LookupTree} {T floor : ℕ}
    (cTreeKeys : cTree.keys = C) (badTreeKeys : badTree.keys = bad)
    (listC : C.toFinset \ U ⊆ xs.toFinset) (fixed : F ⊆ C.toFinset)
    (sorted : xs.Pairwise (·≤·))
    (prime : ∀ p∈P, p.Prime ∧ p ≠ 2)
    (res : ∀ p∈P, p∉F → p%3=1)
    (closure : ∀ p∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (squarefree : ∀ p∈P, ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (floorExact : ∀ p∈P, p≤floor → p∈F)
    (available : ∀ p∈P, p∉F → ∀ q∈oddChildren p, q∉U)
    (excluded : ∀ p∈P, p∉bad)
    (pass : checkProducts (stageTest cTree badTree divisors floor T) xs ((T+1)/2) 1 = true) :
    ∀ p∈P, p≤T → p∈C := by
  have goal := @support_enumeration_complete P F U C.toFinset T (fun p _ => p∉bad ∧ floor<p)
       fixed prime res closure squarefree available (fun p hp nf => ⟨excluded p hp,lt_of_not_ge (fun low => nf (floorExact p hp low))⟩)
  simp only [List.mem_toFinset] at goal
  apply goal
  intro p i K bound pp hres hi Ksub heq good
  have ppos : 0 < ∏ q∈K,q := by
    by_contra! hh
    rw [Nat.eq_zero_of_le_zero hh,mul_zero] at heq
    omega
  have pos : ∀ q∈K, 0<q := by
    intro q hq
    by_contra! hh
    rw [prod_eq_zero hq (Nat.eq_zero_of_le_zero hh)] at ppos
    omega
  have two : 2 ≤ 2^i := by
    simpa using Nat.pow_le_pow_right (by decide : 0<2) (show 1 ≤ i by omega)
  have hle := Nat.mul_le_mul_right (∏ q∈K,q) two
  have small : (∏ q∈K,q) ≤ (T+1)/2 := by omega
  have expBound : 2^i ≤ (T+1) / (∏ q∈K,q) := by
    apply (Nat.le_div_iff_mul_le ppos).mpr
    omega
  have ilog := (Nat.le_log2 (show (T+1)/(∏ q∈K,q) ≠ 0 by omega)).mpr expBound
  have tests := checkProducts_complete _ xs sorted _ 1 K (Subset.trans Ksub listC)
    pos small pass
  simp only [one_mul,stageTest,List.all_eq_true] at tests
  have h := tests i (List.mem_range.mpr (by omega))
  simp only [←heq,Nat.add_sub_cancel,Bool.or_eq_true,decide_eq_true_eq,List.any_eq_true] at h
  rcases h with (((h|hd)|hc)|hb)
  · rcases h with h|h|h|h
    · omega
    · omega
    · have := pp.two_le
      omega
    · exact (not_lt_of_ge h good.2).elim
  · obtain ⟨d,_,h⟩ := hd
    exact (Nat.not_prime_of_dvd_of_lt (Nat.dvd_iff_mod_eq_zero.mpr h.2.2) h.1 h.2.1 pp).elim
  · exact cTreeKeys ▸ cTree.has_mem p hc
  · exact (good.1 (badTreeKeys ▸ badTree.has_mem p hb)).elim
end OMA.Exponent13Sieve
end

section
namespace OMA.Exponent13Sieve
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure StagePacket where
  floor : ℕ
  cutoff : ℕ
  fixed : List ℕ
  used : List ℕ
  candidates : LookupTree
  divisors : List ℕ
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def StagePacket.eligible (s : StagePacket) : List ℕ :=
  s.candidates.keys.filter (fun q => q∉s.used)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def StagePacket.ok (s : StagePacket) (bad : LookupTree) : Bool :=
  decide (s.candidates.keys.toFinset \ s.used.toFinset ⊆ s.eligible.toFinset) &&
  decide (s.fixed.toFinset ⊆ s.candidates.keys.toFinset) &&
  decide (s.eligible.Pairwise (·≤·)) &&
  s.used.all (fun q => s.fixed.any (fun p => decide (q∣p+1))) &&
  checkProducts (stageTest s.candidates bad s.divisors s.floor s.cutoff) s.eligible ((s.cutoff+1)/2) 1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem StagePacket.covers {s : StagePacket} {P : Finset ℕ} {bad : LookupTree}
    (checked : s.ok bad = true) (fixedReal : s.fixed.toFinset⊆P)
    (prime : ∀ p∈P, p.Prime ∧ p≠2) (res : ∀ p∈P, p∉s.fixed.toFinset → p%3=1)
    (closed : ∀ p∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (sq : ∀ p∈P, ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (unique : ∀ p∈P, ∀ z∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣z+1 → p=z)
    (floorExact : ∀ p∈P, p≤s.floor → p∈s.fixed.toFinset)
    (excluded : ∀ p∈P, p∉bad.keys) :
    ∀ p∈P, p≤s.cutoff → p∈s.candidates.keys := by
  simp only [StagePacket.ok,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,
    List.any_eq_true] at checked
  obtain ⟨⟨⟨⟨sub,inc⟩,sorted⟩,suppliers⟩,pass⟩ := checked
  apply stage_table_covers (F:=s.fixed.toFinset) (U:=s.used.toFinset) (xs:=s.eligible)
    (cTree:=s.candidates) (badTree:=bad) rfl rfl sub inc sorted prime res closed sq floorExact
  · intro p hp nonfixed q hq
    apply child_available_of_fixed_supplier fixedReal _ unique hp nonfixed (prime p hp).1 (prime p hp).2 (res p hp nonfixed) hq
    intro k used
    obtain ⟨v,hv,d⟩ := suppliers k (List.mem_toFinset.mp used)
    exact ⟨v,List.mem_toFinset.mpr hv,d⟩
  · exact excluded
  · exact pass
end OMA.Exponent13Sieve
end

section
namespace OMA.CompactOdd
open Finset OMA.Exponent13Sieve OMA.SharpNode
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def nats (s : Nat) : List Nat := entropyValues s
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def prefixSumsFrom : Nat → List Nat → List Nat
  | _,[] => []
  | n,x::xs => (n+x)::prefixSumsFrom (n+x) xs
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def indices (s : Nat) : List Nat := prefixSumsFrom 0 (nats s)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def getNums (pool : Array Nat) (s : Nat) : List Nat := (indices s).map fun i => pool[i]?.getD 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def treeFrom (xs : Array Nat) : Nat → Nat → Nat → LookupTree
  | 0,_,_ => .empty
  | k+1,i,n => if n=0 then .empty else
    let m := n/2
    .node (xs[i+m]?.getD 0) (treeFrom xs k i m) (treeFrom xs k (i+m+1) (n-m-1))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def lookupOf (xs : List Nat) : LookupTree := treeFrom xs.toArray (xs.length.log2+1) 0 xs.length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Entry where
  floor : Nat
  cutoff : Nat
  found : Nat
  possible : Nat
  used : Nat
  composites : Nat
  decisions : Nat
  deriving Inhabited
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Data where
  primes : Array Nat
  kids : Array Nat
  divisors : Array Nat
  entries : Array Entry
  locals : Array (Nat × Nat)
  excluded : List Nat
  tailCert : Nat → Nat × List Nat
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Data.entry (D : Data) (i : Nat) : Entry := D.entries[i]?.getD default
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Data.row (D : Data) (i : Nat) : Row :=
  let e := D.entry i
  ⟨getNums D.primes e.found,getNums D.primes e.possible⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Data.labels (D : Data) (i : Nat) : Labels :=
  ⟨fun k => let h := D.locals[k]?.getD (0,0); (nats h.1,getNums D.divisors h.2),
   fun k => (D.row k).found,
   fun k => decide (i<k ∧ k<D.entries.size ∧ (D.entry k).floor=(D.entry i).cutoff)⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Data.packet (D : Data) (i : Nat) : StagePacket :=
  let e := D.entry i
  ⟨e.floor,e.cutoff,(D.row i).found,getNums D.primes e.used,lookupOf (D.row i).possible,getNums D.divisors e.composites⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Data.covered (D : Data) (i : Nat) : Bool :=
  (D.packet i).ok (lookupOf D.excluded) &&
  decide ((D.packet i).candidates.keys.toFinset ⊆ (D.row i).possible.toFinset ∧
    (lookupOf D.excluded).keys.toFinset⊆D.excluded.toFinset)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Inputs (P : Finset Nat) (a : Nat) : Prop where
  residual : Residual P a
  large : 262≤a
  closed : ∀ p∈P, ∀ q, GoodEdge p q → q∈P
  square : ∀ p∈P, ∀ q, q.Prime → 3<q → ¬q*q∣p+1
  unique : ∀ p∈P, ∀ z∈P, ∀ q, GoodEdge p q → q∣z+1 → p=z
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Admissible (D : Data) (i : Nat) (P : Finset Nat) : Prop :=
  (D.row i).found.toFinset⊆P ∧ (∀ p∈P,p∉(D.row i).found.toFinset → p%3=1) ∧
    (∀ p∈P,p≤(D.entry i).floor → p∈(D.row i).found.toFinset)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem holdsOfCovered {D : Data} {i a : Nat} {P : Finset Nat} (I : Inputs P a)
    (H : Admissible D i P) (bad : ∀ p∈P,p∉D.excluded) (cert : D.covered i=true) :
    (D.row i).Holds P (D.entry i).cutoff := by
  obtain ⟨fixed,res,floor⟩ := H
  obtain ⟨ok,subs⟩ := Bool.and_eq_true_iff.mp cert
  obtain ⟨ct,bt⟩ := of_decide_eq_true subs
  have pr (p : Nat) (hp : p∈P) : p.Prime ∧ p≠2 := ⟨(I.residual.primes p hp).1,by have := (I.residual.primes p hp).2; omega⟩
  have c := StagePacket.covers ok fixed pr res (fun p hp q hq h3 hd => I.closed p hp q ⟨h3,hq,hd⟩)
    I.square (fun p hp z hz q hq h3 hd hd' => I.unique p hp z hz q ⟨h3,hq,hd⟩ hd') floor
    (fun p hp mem => bad p hp (List.mem_toFinset.mp (bt (List.mem_toFinset.mpr mem))))
  exact ⟨fun p hp => fixed (List.mem_toFinset.mpr hp),fun p hp ht =>
    List.mem_toFinset.mp (ct (List.mem_toFinset.mpr (c p hp ht)))⟩
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd
open Finset OMA.Exponent13Sieve.Outer
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts prime_dvd_prime_pow)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def RootProperty (n r : Nat) : Prop :=
  r.Prime ∧ r∣n ∧ r%3=2 ∧ r∉({2,3,5,7,13,17,19,103,617,398581}:Finset Nat) ∧
    r∉({11,43,47,53,71}:Finset Nat)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure AtSeed (P : Finset Nat) (a r : Nat) : Prop where
  inputs : Inputs P a
  occurs : r∈P
  listed : r∈rows
  mandatory : F⊆P
  residue : ∀p∈P,p∉F → p≠r → p%3=1
  avoids : ∀p∈P,p∉forbidden
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem actual_to_seeds {n : Nat} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀p : Nat,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) (he : n.factorization 3=13)
    (lo : 262≤padicValNat 2 n) (no23 : ¬23∣n) (no31 : ¬31∣n)
    (forced : 11∣n ∧ 43∣n ∧ 47∣n ∧ 53∣n ∧ 71∣n)
    (opt : ∃r : Nat,RootProperty n r ∧ r≤220199 ∧ (r+1).factorization 3=1 ∧
      ∀q : Nat,RootProperty n q → q=r) :
    ∃(P : Finset Nat) (r : Nat), AtSeed P (padicValNat 2 n) r := by
  classical
  obtain ⟨r,⟨rp,rd,rm,rf,rx⟩,hi,charge,only⟩ := opt
  obtain ⟨P,full,sub,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  let excluded : Finset Nat := {3,5,7,13,17,19,103,617,398581}
  change r∉insert 2 excluded at rf
  have rP : r∈P := full r (Nat.mem_primeFactors.mpr ⟨rp,rd,hn.2.ne'⟩)
    (fun eq => rf (mem_insert.mpr (Or.inl eq))) (fun bad => rf (mem_insert.mpr (Or.inr bad)))
  have eqF : F=({11,43,47,53,71}:Finset Nat) := by decide
  have fix : F⊆P := by
    rw [eqF]
    intro p hp
    obtain ⟨d11,d43,d47,d53,d71⟩ := forced
    simp only [mem_insert,mem_singleton] at hp
    rcases hp with rfl|rfl|rfl|rfl|rfl <;>
      apply full _ (Nat.mem_primeFactors.mpr ⟨by norm_num,by assumption,hn.2.ne'⟩) (by decide) (by decide)
  have pr3 (p : Nat) (hp : p∈P) : 3<p := by
    have p2 := (pr p hp).1.two_le
    have n2 := (pr p hp).2.1
    have n3 : p≠3 := fun eq => (pr p hp).2.2 (mem_insert.mpr (Or.inl eq))
    omega
  have none (p : Nat) (hp : p∈P) : p∉forbidden := by
    have avoid : forbidden.toFinset ⊆ insert 23 (insert 31 (insert 2 excluded)) := by decide +kernel
    intro bad
    rcases mem_insert.mp (avoid (List.mem_toFinset.mpr bad)) with e|other
    · exact no23 (e ▸ Nat.dvd_of_mem_primeFactors (sub hp))
    rcases mem_insert.mp other with e|other
    · exact no31 (e ▸ Nat.dvd_of_mem_primeFactors (sub hp))
    rcases mem_insert.mp other with e|e
    · exact (pr p hp).2.1 e
    · exact (pr p hp).2.2 e
  have no9 : ¬9∣r+1 := by
    intro h
    have d : 2≤(r+1).factorization 3 :=
      (Nat.prime_three.pow_dvd_iff_le_factorization (Nat.succ_ne_zero r)).mp h
    omega
  have res (p : Nat) (hp : p∈P) (nf : p∉F) (nr : p≠r) : p%3=1 := by
    have nd : ¬3∣p := fun div => (by have := pr3 p hp; omega : p≠3)
      ((Nat.prime_dvd_prime_iff_eq Nat.prime_three (pr p hp).1).mp div).symm
    have prem : p%3≠2 := by
      intro h
      apply nr (only p ⟨(pr p hp).1,Nat.dvd_of_mem_primeFactors (sub hp),h,?_,eqF ▸ nf⟩)
      intro bad
      rcases mem_insert.mp bad with e|e
      · exact (pr p hp).2.1 e
      · exact (pr p hp).2.2 e
    omega
  obtain ⟨cl,_,un,_,_,sq,_,_⟩ := facts (fun p hp => ⟨(pr p hp).1,(pr p hp).2.1⟩)
    (prime_dvd_prime_pow (e:=9) Nat.prime_three) E
  have ex {q : Nat} (h : 3<q) : q∉({3}:Finset Nat) := by simpa using ne_of_gt h
  have I : Inputs P (padicValNat 2 n) :=
    ⟨⟨fun p hp => ⟨(pr p hp).1,pr3 p hp⟩,E⟩,lo,
     fun p hp q h => cl q h.2.1 (by have := h.1;omega) (ex h.1) p hp h.2.2,
     fun p hp q qp q3 => sq q qp (by omega) (ex q3) p hp,
     fun p hp z hz q h => un q h.2.1 (by have := h.1;omega) (ex h.1) p hp z hz h.2.2⟩
  refine ⟨P,r,I,rP,?_,fix,res,none⟩
  apply outer_complete rP (eqF.symm ▸ rx) hi rm no9 fix (fun p hp => ⟨(pr p hp).1,(pr p hp).2.1⟩) res
    (fun p hp q qp q3 div => I.closed p hp q ⟨q3,qp,div⟩) I.square
    (fun p hp z hz q qp q3 d => I.unique p hp z hz q ⟨q3,qp,d⟩) none
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Hints where
  prime : Nat
  yesDrop : List Nat
  noDrop : List Nat
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Hints.Sound (h : Hints) (P : Finset Nat) : Prop :=
  (∀p∈h.yesDrop, h.prime∈P → p∉P) ∧ (∀p∈h.noDrop, p∈P → h.prime∈P)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem Hints.sound_of_rules (h : Hints) (r : Relations) {P : Finset Nat} (ok : r.Sound P)
    (yes : h.yesDrop.all (fun p => r.conflicts h.prime p)=true)
    (no : h.noDrop.all (fun p => (r.forces p).contains h.prime)=true) : h.Sound P := by
  constructor
  · intro p hmem hroot hp
    have k := List.all_eq_true.mp yes p hmem
    rw [ok.conflicts _ hroot _ hp] at k
    contradiction
  · intro p hmem hp
    exact ok.forces p hp _ (List.contains_iff_mem.mp (List.all_eq_true.mp no p hmem))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def removeKeys (possible drop : List Nat) := possible.filter (fun q => !drop.contains q)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Row.onYes (z : Row) (h : Hints) : Row := ⟨h.prime::z.found,removeKeys z.possible h.yesDrop⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def Row.onNo (z : Row) (h : Hints) : Row := ⟨z.found,removeKeys z.possible h.noDrop⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem realYes {z : Row} {h : Hints} {P : Finset Nat} {T : Nat}
    (real : z.Holds P T) (valid : h.Sound P) (hr : h.prime∈P) : (z.onYes h).Holds P T := by
  exact ⟨fun p hp => (List.mem_cons.mp hp).elim (fun eq => eq ▸ hr) (real.1 p),fun q hq ht =>
    List.mem_filter.mpr ⟨real.2 q hq ht, by simpa using fun hz => valid.1 q hz hr hq⟩⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem realNo {z : Row} {h : Hints} {P : Finset Nat} {T : Nat}
    (real : z.Holds P T) (valid : h.Sound P) (hr : h.prime∉P) : (z.onNo h).Holds P T := by
  exact ⟨real.1,fun q hq ht => List.mem_filter.mpr ⟨real.2 q hq ht,by
    simpa using fun hz => hr (valid.2 q hz hq)⟩⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def hinted (hints : Nat → Hints) (test : Nat → Row → Bool) : Tree → Row → Bool
  | .leaf t,z => test t z
  | .split k y n,z => hinted hints test y (z.onYes (hints k)) && hinted hints test n (z.onNo (hints k))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hinted_sound {P : Finset Nat} {T : Nat} {hints : Nat → Hints} {f : Nat → Row → Bool} {g : Prop}
    (sound : ∀k,(hints k).Sound P) (leaf : ∀t z,z.Holds P T → f t z=true → g)
    (tr : Tree) (z : Row) (rz : z.Holds P T) (checked : hinted hints f tr z=true) : g := by
  induction tr generalizing z with
  | leaf t => exact leaf t z rz checked
  | split k y n yi ni =>
    obtain ⟨yes,no⟩ := Bool.and_eq_true_iff.mp checked
    by_cases e : (hints k).prime∈P
    · exact yi _ (realYes rz (sound _) e) yes
    · exact ni _ (realNo rz (sound _) e) no
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def listSub : List Nat → List Nat → Bool
  | [],_ => true
  | _::_,[] => false
  | p::ps,q::qs => if p=q then listSub ps qs else listSub (p::ps) qs
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem listSub_sound {left right : List Nat} (ok : listSub left right=true) :
    ∀ k∈left,k∈right := by
  induction right generalizing left with
  | nil =>
    cases left with
    | nil => simp
    | cons p ps => contradiction
  | cons q qs ih =>
    cases left with
    | nil => simp
    | cons p ps =>
      by_cases eq : p=q
      · subst p
        have rest := ih (show listSub ps qs=true by simpa [listSub] using ok)
        intro k hk
        exact (List.mem_cons.mp hk).elim (fun e => List.mem_cons.mpr (Or.inl e))
          (fun mem => List.mem_cons_of_mem q (rest _ mem))
      · have rest := ih (show listSub (p::ps) qs=true by simpa [listSub,eq] using ok)
        exact fun k hk => List.mem_cons_of_mem q (rest _ hk)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def quickTransfer (z next : Row) : Bool :=
  next.found.all (fun p => z.found.contains p) && listSub z.possible next.possible
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quickTransfer_sound {z next : Row} {P : Finset Nat} {T : Nat} (h : z.Holds P T)
    (pass : quickTransfer z next=true) : next.Holds P T := by
  obtain ⟨mem,sub⟩ := Bool.and_eq_true_iff.mp pass
  exact ⟨fun p hp => h.1 p (List.contains_iff_mem.mp (List.all_eq_true.mp mem p hp)),
         fun p hp ht => listSub_sound sub _ (h.2 p hp ht)⟩
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Six-bit radix-32 variable integers, stored as a natural with a high sentinel bit.
A malformed word is consistently interpreted as an empty list. -/
def wordRec : Nat → Nat → Nat → Nat → List Nat → List Nat
  | 0,_,acc,scale,done => if scale=1 ∧ acc=0 then done.reverse else []
  | k+1,w,acc,scale,done =>
    let d := w%64
    let v := acc+scale*(d%32)
    if d<32 then wordRec k (w/64) 0 1 (v::done)
    else wordRec k (w/64) v (32*scale) done
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def word (n : Nat) : List Nat := wordRec (n.log2/6) n 0 1 []
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def wordKeys (n : Nat) := prefixSumsFrom 0 (word n)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def wordTree (n : Nat) : Option Tree := do
  let stack ← (word n).foldlM (fun (bs : List Tree) t =>
    if t%2=0 then pure (.leaf (t/2)::bs)
    else match bs with | no::yes::rest => pure (.split (t/2) yes no::rest) | _ => none) []
  match stack with | [t] => some t | _ => none
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure WordBlock where
  fixed : Nat
  possible : Nat
  code : Nat
  deriving Inhabited
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd.Slim
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure WordTable where
  blocks : Array WordBlock
  values : Nat → List Nat
  origin : Row
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def WordTable.get (t : WordTable) (k : Nat) := t.blocks[k]?.getD default
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def WordTable.row (t : WordTable) (k : Nat) : Row :=
  let b := t.get k
  if k=0 then t.origin else ⟨t.values b.fixed,t.values b.possible⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def wordTest (tab : WordTable) (ix : Nat) (f : Nat → Row → Bool) (tag : Nat) (z : Row) : Bool :=
  if tag%2=0 then f (tag/2) z else
    let j := tag/2
    decide (ix<j ∧ j<tab.blocks.size) && quickTransfer z (tab.row j)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def wordCheck (hint : Nat → Hints) (t : WordTable) (i : Nat) (f : Nat → Row → Bool) : Bool :=
  match wordTree (t.get i).code with
  | none => false
  | some tr => hinted hint (wordTest t i f) tr (t.row i)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem wordBlocks_sound {P : Finset Nat} {T : Nat} {hints : Nat → Hints} {xs : WordTable}
    {f : Nat → Row → Bool} {g : Prop} (hs : ∀k,(hints k).Sound P)
    (leaf : ∀k z,z.Holds P T → f k z=true → g)
    (cert : ∀k<xs.blocks.size,wordCheck hints xs k f=true)
    (i : Nat) (hi : i<xs.blocks.size) (h : (xs.row i).Holds P T) : g := by
  have aux (m : Nat) : ∀ j<xs.blocks.size, xs.blocks.size-j≤m → (xs.row j).Holds P T → g := by
    induction m with
    | zero => intro j hj hm _; omega
    | succ m ih =>
      intro j hj jm hz
      have ok := cert j hj
      cases eq : wordTree (xs.get j).code with
      | none => simp [wordCheck,eq] at ok
      | some tr =>
        simp only [wordCheck,eq] at ok
        apply hinted_sound hs _ tr _ hz ok
        intro k z zh pass
        unfold wordTest at pass
        split at pass
        · exact leaf _ _ zh pass
        · obtain ⟨order,trans⟩ := Bool.and_eq_true_iff.mp pass
          obtain ⟨later,lt⟩ := of_decide_eq_true order
          exact ih _ lt (by omega) (quickTransfer_sound zh trans)
  exact aux xs.blocks.size i hi (Nat.sub_le _ _) h
end OMA.CompactOdd.Slim
end

section
namespace OMA.CompactOdd.Slim.Content
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def primeValues : Array Nat := #[11, 43, 47, 53, 71, 127, 191, 211, 257, 281, 283, 317, 383, 421, 563, 751, 761, 1031, 1123, 1523, 1531, 1697, 2063, 2251, 2531, 2543, 3061, 3391, 3407, 4111, 4127, 5051, 5087, 5503, 6007, 6091, 6121, 6143, 6673, 6781, 6791, 8191, 8221, 9007, 9011, 10103, 12211, 12241, 13567, 13627, 16381, 16447, 18013, 18047, 19927, 20021, 20287, 20347, 24251, 24337, 24421, 24481, 24571, 27127, 27241, 27253, 30103, 32887, 33023, 36067, 36493, 39667, 39901, 40037, 40597, 40693, 45013, 48673, 48767, 48847, 48991, 53593, 53887, 54101, 54437, 65983, 66047, 71881, 72031, 73013, 79147, 79333, 79801, 80831, 81023, 81371, 81401, 97003, 97007, 97687, 97927, 98047, 106783, 107773, 108203, 109391, 119563, 131063, 131071, 132071, 143743, 144167, 144271, 144383, 146021, 146543, 158293, 160781, 161543, 162391, 180617, 180623, 190753, 193757, 194911, 195071, 195967, 196583, 216401, 216991, 218111, 218783, 237163, 262111, 263503, 286981, 323251, 324781, 390751, 391711, 430783, 433981, 434803, 524221, 524287, 570991, 576031, 577531, 579583, 632713, 634687, 648931, 649567, 699007, 722467, 770047, 781567, 783421, 783487, 854263, 856903, 862207, 956503, 963043, 1026667, 1048447, 1048573, 1140967, 1145107, 1149943, 1150531, 1161343, 1163263, 1269343, 1273483, 1294471, 1297651, 1397761, 1554733, 1566847, 1568767, 1694941, 1708543, 1722373, 1724413, 1728511, 1736191, 2053333, 2069503, 2096893, 2290213, 2304541, 2332663, 2529367, 2534953, 2538751, 2576731, 2579827, 2598247, 2795521, 3079627, 3109213, 3126007, 3135487, 3390391, 3399961, 3411361, 3448831, 3471847, 3472771, 3480703, 3823207, 3853183, 4194271, 4216063, 4598161, 4600447, 4605247, 4609081, 4634281, 4636663, 5058733, 5065471, 5101567, 5141251, 5153041, 5159443, 5190607, 5191447, 5196511, 5591041, 5659363, 6152191, 6230527, 6252031, 6267367, 6799921, 6822721, 6943711, 6945541, 7610347, 7677223, 8421463, 9150523, 9193741, 9199543, 9218161, 9233407, 10154743, 10282417, 11184127, 12407047, 12458791, 12474367, 12504031, 13620223, 15184627, 16404757, 16777183, 18466303, 20261323, 20411647, 20562481, 20564833, 22368223, 22368253, 24412447, 24812497, 24814093, 24948607, 25008127, 25010143, 25083391, 30119827, 33292033, 33548287, 33554167, 36792991, 36803071, 37224163, 40504363, 40523023, 40823011, 44728351, 45083263, 49209343, 49211527, 49217527, 49451767, 49628191, 54172633, 55181311, 55220107, 55312351, 60239401, 60516223, 60738511, 61215631, 65608453, 66572383, 67108351, 67400743, 67412647, 73286911, 73357483, 73570591, 74148511, 80926303, 80939743, 89456671, 90166183, 97649791, 98435053, 98903533, 99551743, 100335583, 109758463, 134825983, 147214303, 147730423, 148296991, 148897663, 165001687, 196870111, 197755807, 198514207, 199102471, 199340671, 219000577, 220725247, 222618511, 292044373, 294428671, 295460863, 296545663, 297758947, 297793303, 329037343, 357826687, 397025527, 398204941, 400162471, 433381063, 484120807, 485338207, 489734143, 524955007, 529000447, 532610821, 536866807, 584171551, 584175103, 588564727, 588775423, 590938111, 593080321, 593188087, 593198071, 593421001, 593492863, 642352537, 652939003, 658079413, 721329463, 794051053, 794056831, 794067583, 796413697, 802668511, 866641903, 875987071, 882789847, 887343103, 971807047, 971816191, 979450111, 1049719261, 1059584671, 1073733343, 1078411903, 1177714687, 1181876221, 1186160641, 1186985983, 1191032383, 1191172963, 1191178927, 1284705073, 1284918181, 1305877723, 1315910377, 1431308287, 1431557461, 1436680171, 1562466013, 1574767393, 1574961151, 1577046271, 1588102111, 1588113661, 1600649887, 1752003607, 1760821471, 1767043423, 1943632381, 2099820031, 2130434143, 2139973621, 2147205121, 2147477503, 2147483647, 2157204703, 2157215743, 2336417221, 2372752351, 2372792287, 2382060223, 2382346423, 2393112223, 2631820753, 2632298623, 2640031903, 2851343293, 2863132543, 2872883791, 2873360341, 2885156863, 3153719551, 3154092541, 3154110403, 3164489143, 3176203903, 3176204221, 3176204287, 3176288287, 3200899531, 3201302527, 3210331393, 3210739711, 3467126527, 3521642941, 3561913231, 3887084857, 4232003497, 4232707321, 4260888607, 4261412863, 4710858751, 4727500831, 4747365751, 5223467581, 5264495503, 5725227007, 5745767581, 5769609343, 6249586687, 6298784017, 6299826583, 6352408063, 6352408441, 6378901471, 6380048287, 6402473983, 6420658807, 6934289407, 6988884103, 7063207903, 7095181201, 7098744823, 7123826461, 7774313983, 7835600887, 8397754087, 8476677367, 8522758417, 8522760703, 8588877823, 8627295223, 9345229213, 9345668887, 9346735687, 9346744831, 9421645621, 9421717471, 9431355391, 9489285151, 9528286303, 10360287103, 10450754791, 11450451967, 11450458111, 11539174663, 12597568033, 12598133143, 12599687167, 12704816881, 12801320731, 12838666591, 12842598721, 12842857801, 15491758081, 15548912767, 15671201773, 16928014303, 16930829287, 16930832383, 17043546271, 17186288683, 18635385751, 18907114873, 18982365823, 19056481783, 20720198143, 20720574463, 20901509581, 20901527551, 23082543103, 25232740327, 25312567327, 25405694563, 25409633761, 25610398207, 25677455623, 25682160001, 25685392351, 28098166783, 31342403551, 37270771501, 37386979327, 37681332223, 37681553017, 37725421567, 37820006647, 37957140607, 37963685887, 38117533711, 41803019161, 45801807871, 50229931207, 50465480671, 50677989463, 50819268607, 50969452543, 51364320001, 51371835391, 56497394053, 56504090623, 62685446143, 68718952447, 74541543001, 75321200893, 75630032161, 75637981183, 75639554047, 75914281207, 82882296823, 84218264191, 91592433661, 92313397303, 92324315263, 92341796863, 100784824831, 100785192961, 100797496831, 101638537213, 102741573631, 102743670781, 111822145663, 112997369983, 113011195903, 113011324927, 135446632927, 136980403711, 137422045183, 137437872127, 151275673831, 166352415703, 166372883617, 183218122783, 183240753151, 201561088543, 201569265151, 201595027327, 201861922687, 203877801793, 205487273983, 223153316863, 272729643007, 274842779647, 274842779713, 302514703591, 302551347661, 303712237567, 303715624063, 366368795581, 366481506301, 369297162001, 369300078463, 369366460927, 403723845367, 403723845373, 403726131583, 406554099583, 407761860607, 409766371327, 445418376373, 451976898577, 451979152423, 451980014623, 452045176831, 542409490243, 547921614847, 549686607871, 552244404223, 596332344007, 602804052511, 607418974207, 732961931263, 732962914303, 732963012601, 738594522103, 738598704391, 806379978751, 815511240703, 821674661887, 903958304863, 1002946746391, 1083573074431, 1099376361463, 1099500093463, 1099503239167, 1207204279867, 1210205318521, 1210240212991, 1214870355967, 1214871759487, 1341096388921, 1471361860447, 1477189044223, 1612488708223, 1612554121207, 1612760219647, 1614895380991, 1626216562687, 1626216594943, 1798277529247, 1807957919743, 1809365326393, 2198746432261, 2199006445567, 2411216210047, 2411602759711, 2420410637041, 2420480425981, 2431334754271, 2652233498623, 2930950364647, 2931829638487, 3225114394591, 3252023758327, 3287316480127, 3616288456831, 3616351371271, 3980444143231, 4333571661823, 4340049938437, 4417875026497, 4822432420087, 4822432420093, 4822432612351, 4823205519421, 4832006575111, 4840235257471, 4840816946047, 4861880680471, 4862669410561, 5863659276973, 5863695450103, 5908789635127, 6451039797247, 6459581421823, 6486782651263, 6504866244607, 6575441899903, 7126694021983, 7176019509247, 7231833030913, 7232702742541, 8668569646591, 8668584593407, 8727304620031, 8795010891703, 8796067856383, 9647822077951, 9681661591423, 9723761360941, 19292858875903, 64189707310207, 70395192693247, 70687283740543, 4957147636957183]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def divisorValues : Array Nat := #[5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557, 563, 569, 571, 577, 587, 593, 599, 601, 607, 613, 617, 619, 631, 641, 643, 647, 653, 659, 661, 673, 677, 683, 691, 701, 709, 719, 727, 733, 739, 743, 751, 757, 761, 769, 773, 787, 797, 809, 811, 821, 823, 827, 829, 839, 853, 857, 859, 877, 881, 883, 887, 907, 919, 929, 937, 941, 947, 967, 971, 977, 983, 997, 1009, 1013, 1019, 1021, 1031, 1033, 1039, 1049, 1051, 1061, 1063, 1069, 1087, 1091, 1093, 1097, 1103, 1109, 1117, 1123, 1129, 1151, 1171, 1181, 1193, 1213, 1217, 1223, 1229, 1231, 1249, 1259, 1277, 1279, 1283, 1289, 1291, 1297, 1301, 1303, 1307, 1319, 1321, 1327, 1367, 1373, 1381, 1423, 1427, 1429, 1433, 1439, 1447, 1451, 1459, 1481, 1483, 1489, 1493, 1499, 1511, 1531, 1543, 1553, 1559, 1567, 1571, 1583, 1597, 1601, 1607, 1613, 1627, 1637, 1657, 1669, 1693, 1697, 1699, 1721, 1723, 1759, 1777, 1783, 1787, 1801, 1823, 1831, 1847, 1861, 1867, 1871, 1873, 1877, 1879, 1933, 1979, 1987, 1993, 1997, 1999, 2003, 2017, 2027, 2029, 2039, 2053, 2063, 2069, 2081, 2083, 2087, 2099, 2111, 2113, 2129, 2137, 2143, 2153, 2207, 2213, 2221, 2243, 2251, 2267, 2273, 2287, 2293, 2297, 2309, 2311, 2333, 2339, 2341, 2347, 2351, 2357, 2381, 2389, 2393, 2399, 2411, 2417, 2423, 2441, 2447, 2459, 2473, 2477, 2539, 2549, 2557, 2579, 2591, 2633, 2657, 2683, 2687, 2713, 2731, 2741, 2749, 2767, 2789, 2803, 2819, 2837, 2861, 2879, 2887, 2909, 2917, 2927, 2939, 2953, 2957, 2971, 3001, 3023, 3067, 3079, 3083, 3109, 3119, 3163, 3187, 3203, 3209, 3229, 3251, 3259, 3299, 3313, 3319, 3347, 3373, 3389, 3407, 3463, 3467, 3517, 3529, 3571, 3583, 3613, 3617, 3631, 3643, 3659, 3671, 3691, 3697, 3701, 3709, 3719, 3727, 3761, 3767, 3793, 3803, 3821, 3833, 3851, 3853, 3911, 3931, 3943, 3947, 3967, 4001, 4003, 4027, 4051, 4093, 4133, 4177, 4211, 4243, 4261, 4283, 4289, 4339, 4373, 4421, 4463, 4493, 4519, 4523, 4561, 4591, 4603, 4651, 4679, 4691, 4729, 4733, 4783, 4817, 4831, 4871, 4909, 4933, 4957, 4973, 4999, 5009, 5081, 5099, 5119, 5147, 5153, 5197, 5261, 5281, 5297, 5333, 5351, 5387, 5477, 5507, 5527, 5591, 5647, 5651, 5657, 5659, 5683, 5689, 5737, 5743, 5807, 5813, 5849, 5927, 5987, 6043, 6047, 6067, 6073, 6089, 6091, 6173, 6203, 6277, 6299, 6301, 6361, 6367, 6427, 6491, 6577, 6581, 6661, 6691, 6947, 6983, 7019, 7043, 7109, 7207, 7213, 7253, 7321, 7549, 7573, 7591, 7607, 7687, 7759, 7817, 7841, 7853, 7867, 7901, 7907, 7951, 8089, 8093, 8111, 8167, 8171, 8243, 8269, 8287, 8293, 8317, 8377, 8419, 8447, 8501, 8513, 8521, 8527, 8629, 8663, 8783, 8837, 8849, 8861, 8893, 8923, 8941, 8951, 9007, 9091, 9181, 9239, 9241, 9257, 9323, 9463, 9613, 9619, 9661, 9689, 9791, 9811, 10079, 10093, 10111, 10303, 10333, 10429, 10433, 10601, 10663, 10667, 10711, 10739, 10771, 11071, 11149, 11177, 11299, 11351, 11393, 11689, 11701, 11903, 11909, 11927, 12007, 12011, 12251, 12263, 12479, 12589, 12637, 12821, 12823, 12889, 12911, 13001, 13033, 13063, 13099, 13103, 13367, 13411, 13553, 13567, 13591, 13691, 13807, 13877, 13879, 13967, 13997, 14083, 14159, 14249, 14327, 14347, 14411, 14557, 14851, 14879, 14923, 15161, 15199, 15241, 15427, 15473, 15493, 15583, 15641, 15679, 15737, 15991, 16001, 16057, 16061, 16073, 16267, 16487, 16553, 16573, 16703, 16787, 16831, 17183, 17189, 17209, 17359, 17389, 17449, 17573, 17939, 17959, 18089, 18127, 18583, 18587, 18661, 18913, 18919, 19543, 19801, 19891, 20327, 20333, 20509, 20897, 20899, 21143, 21169, 21407, 21419, 21503, 21737, 21871, 22133, 22189, 22441, 22447, 22511, 22531, 22543, 22721, 22901, 23189, 23627, 23743, 23929, 24023, 24061, 24151, 24169, 24223, 24509, 24517, 24533, 24767, 24971, 25373, 25447, 25471, 25561, 25643, 26041, 26627, 26683, 26881, 27539, 27737, 27793, 28549, 28627, 28817, 29033, 29221, 29429, 29741, 30139, 30773, 31013, 31079, 31147, 31259, 31649, 31729, 31907, 32063, 32359, 32789, 32801, 33601, 33773, 33937, 33961, 35521, 36013, 36131, 36251, 36277, 36847, 36943, 37361, 37441, 38287, 38609, 38861, 38921, 39181, 39397, 39503, 39839, 40123, 40853, 41077, 42139, 42323, 42643, 43427, 43499, 43627, 44617, 44843, 45307, 45481, 45817, 45863, 45893, 45959, 46309, 47119, 47743, 48073, 48187, 48677, 50053, 50147, 50497, 50527, 50857, 51473, 51949, 52081, 52201, 53197, 53693, 54101, 54721, 55103, 55381, 55721, 56393, 56611, 56891, 57077, 57143, 57251, 57713, 57829, 57991, 58601, 58789, 58907, 59393, 59863, 60029, 60427, 61511, 61927, 62129, 62773, 62903, 64283, 64483, 64763, 65537, 66587, 66713, 67537, 67699, 68669, 68903, 70079, 70793, 72091, 72421, 73523, 74887, 75611, 75983, 77521, 77813, 78437, 78577, 78797, 79451, 79559, 80239, 80527, 80599, 80803, 81331, 81901, 82559, 83813, 83987, 86627, 86693, 87103, 87427, 87557, 88729, 89051, 91249, 91381, 91463, 92809, 94327, 94999, 95279, 96587, 97103, 97231, 97961, 99089, 99119, 99793, 101561, 102667, 104879, 104891, 105173, 106013, 106213, 107903, 108637, 111217, 112253, 114371, 115571, 115631, 117023, 117841, 118799, 123593, 124693, 126031, 128813, 133187, 136739, 137573, 141461, 144061, 145381, 147977, 148573, 150407, 156887, 162413, 163517, 164239, 164599, 165089, 167023, 167873, 168481, 168943, 170207, 170353, 174467, 174659, 175909, 176347, 180751, 182177, 182803, 184081, 186743, 187067, 188701, 190759, 191599, 193367, 193789, 194717, 195341, 197891, 201629, 204487, 204601, 208759, 211283, 211969, 213391, 217337, 221623, 222149, 223543, 225809, 231823, 232007, 233239, 237749, 248461, 252691, 252827, 258673, 264211, 266477, 275897, 276721, 276833, 278413, 278909, 280037, 285079, 289319, 291491, 293957, 300973, 306919, 308813, 309011, 325537, 327023, 331613, 338369, 342553, 346169, 348053, 349519, 359783, 365147, 374093, 374701, 377297, 381371, 383777, 393077, 394039, 397867, 399769, 408803, 429953, 431663, 433549, 434387, 436607, 442271, 449437, 464747, 470207, 470933, 476863, 476869, 477811, 486583, 488627, 490057, 494341, 495787, 503351, 509549, 509741, 514639, 534029, 537599, 553873, 558139, 566677, 568541, 574003, 596537, 618053, 636821, 681523, 687461, 688087, 694319, 719683, 724453, 724517, 764011, 780683, 794993, 802799, 807809, 880541, 925087, 957133, 958289, 974879, 988591, 1011763, 1012789, 1047041, 1075897, 1079797, 1081097, 1095313, 1106821, 1112689, 1128397, 1129861, 1132787, 1254971, 1255997, 1308343, 1312459, 1326551, 1328161, 1345537, 1346641, 1351913, 1398979, 1413031, 1426171, 1465993, 1503787, 1592821, 1598827, 1648589, 1654841, 1665271, 1684883, 1811683, 1822123, 1822241, 2001809, 2011843, 2082097, 2126429, 2164291, 2178263, 2227409, 2238487, 2255551, 2304373, 2364449, 2425889, 2501563, 2695607, 2705627, 2722231, 2778401, 2801003, 2893019, 2923279, 2923433, 2958859, 3008911, 3020873, 3102353, 3140791, 3177947, 3308713, 3503933, 3546451, 3567919, 3584341, 3618761, 3684679, 3727463, 4006153, 4014877, 4090967, 4097257, 4258777, 4330037, 4495237, 4495553, 4713899, 4793879, 4915249, 5254757, 5285941, 5294579, 5315551, 5698817, 5702941, 5794559, 6234763, 6901957, 7374989, 7502399, 7592317, 7655519, 7854313, 8140771, 8334019, 8417237, 8548987, 8880533, 9163313, 9493741, 10347853, 10772387, 10824581, 11602637, 11633351, 11697289, 12848777, 12868291, 12999179, 13474037, 13564433, 14221297, 14721961, 15113573, 15324329, 15953033, 16083461, 17581339, 20106173, 20134769, 20413331, 20659697, 20671127, 22185703, 24195559, 24474269, 24632467, 26371577, 26500571, 27451573, 28698029, 28812247, 30799547, 31270861, 31777231, 32045749, 32910089, 33320407, 34226963, 34330553, 35299037, 39091831, 39904331, 40380217, 41472797, 41909827, 48596729, 59562533, 74204479, 78286939, 79270091, 81560393, 82587481, 83375623, 83421113, 86479853, 104096807, 118549219, 137838859, 150125383, 150419617, 157283897, 159335213, 164146289, 170995819, 176563769, 180419513, 200084273, 202419743, 207099367, 248396263, 264100363, 333875873, 430248619, 447780539, 493739843, 513558131, 528627763, 533384821, 535084939, 610583873, 773139053, 812325391, 845211041, 917677853, 1043256853, 1068481273, 1187409581, 1264847539, 1350241153, 2022662011, 2111147063, 3194571619, 7184372203, 8308317427, 8713094987, 15759163699, 25237643201, 274791302417]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def children : Array Nat := #[
0,
1292,
0,
0,
0,
0,
0,
1443,
1,
982,
1726,
1443,
0,
1909,
982,
982,
1585,
1,
2238,
1585,
2328,
2142,
1,
2433,
1909,
1443,
2402,
1443,
1726,
1972,
1,
2032,
1443,
1,
2368,
2641,
2704,
0,
13322,
2617,
2142,
0,
2833,
2433,
2368,
2032,
4559,
2491,
1443,
2285,
2543,
1972,
3173,
982,
983,
13322,
2190,
2953,
2,
8469,
2963,
2982,
2943,
2617,
46522,
3032,
1444,
2833,
1,
1727,
59130,
21497,
55012,
2932,
62991,
3330,
67267,
3107,
1585,
4559,
2402,
26297,
2032,
1727,
4961,
2568,
1,
46675,
2862,
8469,
29674,
3000,
3191,
2032,
1909,
2664,
2899,
3227,
2,
2963,
2982,
2328,
13322,
3128,
1727,
4098,
75550,
4842,
0,
2593,
2463,
2756,
1727,
982,
3107,
4559,
3334,
26297,
26149,
62991,
3142,
1444,
63052,
8664,
2910,
1585,
2402,
2543,
2848,
2664,
1726,
4098,
63386,
2543,
8421,
16559,
104319,
3426,
2963,
2982,
26149,
3498,
91942,
3185,
0,
50771,
25840,
3417,
2142,
54298,
21497,
83385,
62991,
4842,
3653,
982,
4559,
3578,
2491,
3378,
3,
2032,
3266,
100036,
17020,
2543,
3326,
58987,
33863,
3257,
149787,
4961,
1726,
3000,
83399,
4099,
75208,
67150,
83561,
2982,
2328,
75368,
13322,
79486,
3534,
1909,
2617,
3590,
2,
3237,
3579,
143550,
9163,
71711,
169879,
21497,
176372,
106598,
3496,
3454,
37955,
79469,
3242,
2402,
13323,
239714,
12568,
2032,
3366,
87459,
67330,
1445,
3142,
3306,
8421,
279151,
46675,
29947,
3605,
12432,
3476,
3536,
29674,
983,
262352,
173959,
87525,
75208,
3565,
3426,
3538,
38112,
2368,
8469,
2963,
3484,
3581,
3135,
3498,
3628,
141042,
219254,
9034,
42132,
252237,
3566,
3526,
1727,
3322,
12727,
4842,
12620,
243836,
2910,
3242,
25670,
280365,
12902,
3326,
2848,
42192,
83699,
223228,
3613,
3492,
3408,
83518,
99919,
3270,
3318,
2963,
3390,
3167,
386677,
95828,
3008,
3573,
190805,
3411,
116442,
284402,
42009,
112371,
3454,
12319,
2756,
325970,
3435,
91786,
12620,
350559,
2032,
296669,
3627,
99995,
116765,
280365,
108335,
398186,
83573,
3306,
268659,
12930,
33863,
328542,
279151,
12432,
153636,
3536,
3538,
12826,
83518,
3631,
3559,
67233,
3550,
3086,
8872,
3679,
3736,
3574,
3486,
231449,
3435,
346543,
87740,
104016,
243836,
99895,
2032,
120571,
3987111,
46675,
2848,
178197,
120593,
3506,
3613,
3538,
3357,
3647,
12628,
3583,
448931,
256118,
75550,
312195,
8824,
104028,
3508,
95931,
3387,
3669,
2463,
1727,
518697,
3645,
12989,
309378,
3575,
4105778,
979510,
256026,
3768,
3702,
87740,
12862,
104123,
3611,
313042,
91797,
272391,
182396,
99989,
280365,
108335,
6129318,
12904,
3615,
268659,
46675,
3751,
3720,
3476,
120557,
124664,
120519,
3666,
108094,
120569,
547366,
67150,
467494,
124628,
6727229,
403786,
2368,
42108,
3357,
3769,
12628,
104027,
1832522,
3632,
3723,
312195,
91837,
7087793,
510468,
3472,
0,
3444,
8872,
6247986,
3645,
12989,
124614,
3659,
412009,
3294,
3630,
407909,
2664109,
3520,
6280948,
3532,
2593,
38080,
3586,
38120,
498226,
3494,
3703,
12620,
104025,
414453,
4559,
551429,
2402,
116466,
3675,
120597,
596770,
13111,
13031,
104004,
1585,
46675,
99892,
305261,
104070,
430921,
3538,
3402,
338469,
83518,
834253,
428381,
3270,
3594,
3641,
12920,
2991,
457083,
288489,
420176,
3633,
1462561,
3692,
3705,
227335,
3672,
3740,
3673,
116292,
95828,
3237,
3694,
7677583,
6247986,
104053,
95931,
3020451,
3718,
42049,
518697,
3634,
3670,
522657,
3606,
3454,
592425,
3706,
424272,
3435,
3595,
18564906,
711326,
1559652,
469348,
1338427,
99989,
3817,
3576,
13031,
8664,
3750,
14325450,
12703,
895780,
12481,
3835,
375131,
3536,
3660,
83699,
12826,
3726,
547371,
124705,
3844,
12628,
821908,
2075747,
3577,
3086,
3672,
3709,
95931,
3566,
526760,
42049,
3815,
518697,
12724,
124647,
3935,
3606,
596535,
3586,
789140,
12620,
95840,
3603,
2402,
1862713,
3278,
3266,
3306,
3848,
8394407,
2850151,
2848,
3429,
3695,
3819,
547366,
588276,
3696,
563747,
1,
407890,
592372,
3646,
3850,
3167,
3824,
420176,
272415,
3534,
3640,
13011,
467506,
3237,
3573,
965408,
2243768,
2698420,
563699,
4842,
3706,
432465,
3771,
3586,
108205,
3657,
46154,
103994,
3452,
1498225,
977702,
3825,
3658,
1479110,
9586274,
3618,
621109,
3608,
12960,
3879,
3948,
3755,
3836,
3647,
12628,
284670,
3435728,
3776,
1850428,
3591,
42244,
467506,
3185,
3444,
3882,
436554,
12724,
3520,
3682,
3949,
3668,
633394,
3435,
95840,
711326,
1862713,
2919630,
13031,
3799,
3304685,
3306,
24773789,
1047338,
99892,
12890,
13094,
85169832,
2731188,
563747,
3759,
3854,
2368,
3726,
3357,
3756,
1973267,
272415,
1039144,
3238,
3508,
436554,
2260154,
3743,
3760,
9367794,
3670,
3827,
536846,
3852,
13078814,
3603,
1797182,
2632958,
949037,
3576,
5500304,
6373650,
3802,
3856,
375124,
3889,
649774,
977702,
1010476,
5045653,
2477155,
3829,
3711,
3886,
3646,
46204,
3798,
3594,
2292831,
284670,
104031,
2243753,
3804,
1991478,
3217,
116292,
3731,
3472,
99957,
3851,
3712,
3257,
2522369,
2473146,
3910,
3093
]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def entries : Array Entry := #[
⟨0,100000,7902481,0xc919a5fdc5bc6fba5ecc4c247d673a580,25944,0x116ceb42bae5a0fcf562,0⟩,
⟨100000,100000000,31610660099446,0x44b25c90ee198964f40f76d84a62d844524,1600066932,0x8a2859c5f1d3ed182533,0⟩,
⟨100000,100000000,34488888620325,0xca48b390f34a6fceeaa6cb580,575223171,769300424332641,0⟩,
⟨100000,100000000,73207891237,0x1782c5f4dd7e1805614a733a6865549,9344336,0xa60102e6c7d871b67861597,0⟩,
⟨100000,100000000,0x1bf90aa57e85516,0x1f40e38bcd7abb82a22778ca8652b8e9a5dc5ba77df5fc75352f,1466410286,0x15e66a4c4ea86fc4c322c157a609054c461171c540,0⟩,
⟨100000,100000000,0x51f081d2fb574,0x763c602e2e533cddf294c80bb84b8b617b3963aff60271e0b5a00652e,67687794,0x1e09287264bc14080330d5aa95accf25e30066b153a,0⟩,
⟨100000,100000000,0x15acced6db04904560,0x87d3dcc56c7e318725aaccb21179f115f1580,0xebadb0f5522,0x435fbb405581b52dabf11115534,0⟩,
⟨100000,100000000,0x358099921e84756f,0x3fe87119677b3c7e8581b92c162f622b941c0956540,2042811282744,0x28e7be2063a530f7411777f28b572,0⟩,
⟨100000,100000000,0x6433d268b7340875a0,0x16249373674641efe97bd017cfe79c7df1cd551,0xebadb0f5522,0x41d0a36eb37bd26ef932a956b,0⟩,
⟨100000,100000000,0x46fd82133a06d565,0x2349c3e5e2d2f4c5e5cc5742faf5faa9771d4e0520,249622205749,0x1f596ccd1eb8f79c91065349545,0⟩,
⟨100000000,100000000000,0x4a968ec1f13b8492ee005a1,0x6738cc096d188144f8d6780dd3041e74308c0d13db6a77a659a,0x380d794af2857b,0x767cca50c845746910364703c753b7f59ac98aeb864453c,0⟩,
⟨100000000,100000000000,0x1a17bf5050243aa896e4539,0x15d77ad645ef4122179666fa29c89ed4b9b6c8b00345611af573c8abfa53a,749023076631858,0x2a15a35d2c0f42c164577a895bb0ad61412062151d9f420ae295188c2049454d,0⟩,
⟨100000000,100000000000,0x22c4c51771eeb4a3ba117e576,0x24fafeb54ec1e608a78eda0f14d644599,0x1d549415055f0519,0x12f726f76911ff51e4c9f2754b,0⟩,
⟨100000000,100000000000,0xb675469e87bf9117b593,0x62777b107a60275d0cef9f3407381d08b2f9ef12f075edfca254e,9040336192856,0x5882496613ca46e5fe8273f8fed02ea6cc54dea87a5a1,0⟩,
⟨100000000,100000000000,0x6479f2312ab9641524e479fc512,0x23c4fb784fe96818cda6569dffd4519f71c00c2b88dd271955b,0x99264d5b1f2e4477566,0x1d6d6a543d69a283ea7f74a50606a5a74183a915ec1850f,0⟩,
⟨100000000,100000000000,0x2b465d11578c71356e9114562,0x76ba5eb893118c2e6016ffbdf5fd0dcdd1adc8c56c774fc529,0xe07100c533117e51b,0x43822426ad8fb8faefb9f7bb7fb92326be2ce5aab8e55e,0⟩,
⟨100000000,100000000000,0x307ba16c7ec677cefed0e550,0x107f962af44c6666680a5f11e05ad6470bb974ed99c77dc7580,0x172fbc9c975bb53b,0x12a69fa50c8f116bc15c69a88dff8ee1ae4bedf31090b3d51f,0⟩,
⟨100000000,100000000000,0x1684aef372020842e9e9ce111550,0x2d2548dd786feaf55bbeecb3f8cba2a31f64c9e13b645f1577,0x1e1c05b491068f0d50d,0x220469935e870c67ed2ed2a11b207d8d2aa92f6ce1e1952f,0⟩,
⟨100000000,100000000000,0x30a1f15abbc12f7275f23dea2a755d,0x358ef705deed0052c82b21322d24d7b2cf6253b,0xcf8215e9e05b74cd2548,0x4d8addf28381da4e1555,0⟩,
⟨100000000,100000000000,0x19c9e109ddca1d9f89253d514ff51d,0xf5f035bbf75ac59229c46f60c81b00eec65234d50e,0x37cb72830745bda86352c,0xbfaf2f9bdea8a2c753b,0⟩,
⟨100000000,100000000000,0x3b194e605b99ff53c703d20af0f575,0x6d02bcccc17fd08348a30d7c542504cbce85305658a,0x83718b45a3fc5e7072599,0x1c425729ab90acf1b5788538,0⟩,
⟨100000000,100000000000,0xd40921521728e21757af5bb554,0xdc0c0405c2bb39ec010170c10bf4f96597ac16578,0x238d4c8ed498b510,0x127f53c40bbc57fe3fe448cb29cc68552,0⟩,
⟨100000000,100000000000,0x18401e4ada92967350360d586,0x2fc465b68a442a3b0a6011a2279fcabff9ef6aaed0a571,0x31940c366199530,0x2011ed1d3a1054ee9b1223b99ada75ce69b21585,0⟩,
⟨100000000,100000000000,0x308f1970b9f9ba00d4d92b902f9e6a567,0x91338f040421d9ccf9b66575c0ebb71ac512a99a2d57e,0xe17fd8755ef35cad1844514,0x8cd167292f9de99a3f150d,0⟩,
⟨100000000000,100000000000000,0x20a7f6c8801e54d2039a1d5f6750547,0x11b5018650ce1600a6302dec01c92ea574d4257e,0x421bcd2068cc0da516,0xb74cf3aed729ab5325627ad558b87c521,0⟩,
⟨0,10000000,15345053,0x5cb966cbf5642ffd22ee912e32168d52ad5b367943eb657c8b80e5afff43e4eb6f1478ea87baae10da94f65c0bd0981026ee2a2a2f51b,1292,0x2322c5f82325ca3e7f48df3b072a2281e240cf43e3aa58b31e5e4e6453b1fa076b362046f66dbd6408859f,0⟩,
⟨10000000,10000000000,0x4b95134eca70a678f12542,0x3c595b8fe2c3cd01cac17f15b2a70de558,0x5bea3cf723a58e,0x3d9426d33d49c0bcac2a23291d55e,0⟩,
⟨10000000,10000000000,0x478307e13d7521a421f519,0x11df6d439d299fe64450a9559b592ddc175a2,31983456740768,0x41f1757752659dd6164ec94971126cac7593f250d,0⟩,
⟨10000000,10000000000,0x44ba059a128ce50bab7599,0x22347ed405ceb899414ec6e6bdbffe4dca644587,32021589472564,0x27f054b478f566198ccd456836e1b467961e320d5e54f,0⟩,
⟨10000000,10000000000,0x753e7bffaf8f4038820f557a,0x6a553d3d23fef1b5583a9cfcd75e5d851d,0x4a5bcb2455055d,0x93109018b5abbb0932b424535,0⟩,
⟨10000000,10000000000,0x15691b5a2ae4cbddae02569,0x12f0b86b358fcff76622b587759766f8c6c8541,24466411099463,0xb2917b2cc0099c8ca8bfd56e,0⟩,
⟨10000000,10000000000,0x5a4c517bf4ad59dad511,0xc9e1589435a22ff1bd4b33cdd9fef917fb122ddddc667ac4b515,976343541094,0x1494543244bb6818e8b14da01239eca814b2dda95643423fbe80eeaf316457e,0⟩,
⟨10000000,10000000000,0xb800d25ad0e2013b23c557,0xb2c70f211cdc34c703cc17ba0f63b8e0895894730165b9a9536,948001784476983,0xb3392908f66d9b745727f74bc5d019b3625b27553cee08d4cc6a58a,0⟩,
⟨10000000,10000000000,0xc49050a109cad5f7e5058e,0xafb19c97cd44baad976e005cf33a89659f0c4b525,37253617821088,0x5d2d8a31eedd32a6e77d3932e51e,0⟩,
⟨10000000,10000000000,0x54794c8cb04f1aa1752a,0xe4ac170d81c95d9ae1edd98d73207c3cfd4744d3ab17c98b4552,1484829410583,0x1004bc25c29ae82537df1e5fecca9b5064be4d1713ed481089f4279aec552,0⟩,
⟨10000000,10000000000,0x530ab5f8fa4719d754e52b,0x960bdd8fdd85ad4060514d4b432afbc589b53f,0xcb4cfb739530,0x3b2f99d559a824fbd40a505bbf04f3c84414be454d,0⟩,
⟨10000000,10000000000,0x1e830b8b601a3ca0ba1ed6517,0x2e7c5b6aaf091862bf9af992037ec2813551,0x15fb42b064de758e,0x1f42bff65ef96303dae524,0⟩,
⟨10000000,10000000000,0x1affd53c667ba739910f53f,0x34565b1772c62d3483dda3802195e7caf4d948546baea523,0xe0425f8793c57d,0x4bfecc5bdf79535f3cd41686ef1b4fd84f11a327b71010c19c2c1596,0⟩,
⟨10000000,10000000000,0x2ad7bd09bca827a869139a54a,0x54408772154993d5ae4d491e33d17fff1036540,0x9a6feae35fcc54d,0x79ce6a815e096cef9dbad54d,0⟩,
⟨10000000,10000000000,0x1b6f9858f0c1ef6901d054c,0x91785670bf0f3ba4a05a757c7a92bbcfaf970edf8961b257a,0x62798e8e87a58c,0x20c354ab5466f6e665e9c4479de4f69a03a331f1f7e5138204591,0⟩,
⟨10000000,10000000000,0x169b1b3bc1d4957a7340f4553,0x245541e90e89b421ad0f02deb8cabc3e528d548,0x92f54b4d2511555d,0x3ce92654175d9bfc78ac0e1562857b,0⟩,
⟨10000000,10000000000,0x9d4f3139dcace7c6cf53e5b955e,0x131df93eac43f5a063c9f8236890033cc4ea2d551,0x392a8f8588d07e6a55a,0xbb7b76b873cfeb98159c4572,0⟩,
⟨10000000,10000000000,0xbf624f9610beee7312f5be52d,0x18b5594bea4b65ae5682a6c87845b5bcdde2ba4a564,0x5418c21a7ad056d,0x24e9c0e72c854f6a00e2342d9618d42537,0⟩,
⟨10000000,10000000000,0xba6450c3e46af7356b6def2c532,0x8c9357e3c798cb54dfedecb825b65f1a78364c459f,0xc9f2f13d417ca151c,0x6576142a2a191f3bc38fa028f554,0⟩,
⟨10000000,10000000000,0xffda0f797c5162227576c312575,0x737d88f62bfccc4f544a9694fe3a30385f56f,0x11f04ed3baa0d9450e,0x4471a3f26c2c03edef30491591,0⟩,
⟨10000000,10000000000,0x30baf163ba7024d46e6e4c59a753d,0x8c738cd201d44d3c989c4650f3ff6a75f153d,0x5d1e3132d4840e45c57c,0xcf521c42503381ab8fbb2c47c7866e9562,0⟩,
⟨10000000,10000000000,0x38991dd973fef67da98250a4514,0x1625a29a6f8302f6c4b94cbdf82ea61333a09c559e,0x8739b0857c1bab758b,0x13d9f3bfd3b7b571e7bffb5e237b2ac73b9532,0⟩,
⟨10000000,10000000000,0x12cbc43c49cd0744dfae5be4f53f,0x42a639b008a9bac1e76f517315a8c6a0dc1a99540,0x10b7ad277dd86ac59a,0x41ae7047fc284fc12763e51592,0⟩,
⟨10000000,10000000000,0x4d5ab823c070e7f3b5751d,0x2d2e4a66e93a6234fd5c0158036f006d72a34b8ea53c,0x8bef4636458c,0x257a7c6a1f04021f0f6da98742e7a6a8c0175155c,0⟩,
⟨10000000,10000000000,0x125f48a4aca41f22c3f58ea574,0x11d40f2d1711dd78fb06223aa0e140e991e25348fc9599,0x898a11a9f7c596,0x3806319c16e68a581b23c2a6f3ac7a4c5568,0⟩,
⟨10000000,10000000000,0x4d7e9977c0758db1bac536,0x3ece7ee0f7eb649fedc15d6b1ac75bd0881b736fbceda81562,97577142674824,0xfe754ed8006514b079adfc82e1d47de4846863783d556b415a9a6f2c93e525,0⟩,
⟨10000000,10000000000,0x9bf4738dd379c9489d8a7e597,0x367d317f3678015c0585f02a87818592806d8a30c4253756c,0x2c2ff88aa9954b,0x1d565edf31a5ce4fe32b4f30eb33415f0b7a9b592,0⟩,
⟨10000000,10000000000,0x9c13600f3bd08947e782085a0,0x6e7ccf099f8e829615023ff437a470b1cdf83192e1f482cbb561,0x300eef60259543,0x8bb8b586a650f01cab1b64a66d7f00bb427eb770560,0⟩,
⟨10000000,10000000000,0x27c4f7ed0484f2cfdfe6b58e,0x2d937bcd91d32d2311bbcc38f2b77e74fde908b6d8d7089554,19478299579760,0x1e8e454cd95dd0cb73740b8ee48f1c47ecc780d90564,0⟩,
⟨10000000,10000000000,0x30286a9ba0d3bb05e3e86516,0x6cd62699feed108776f4b6f6ecdd6d9dad26162204b48489a39e519,0x660cdd175a258b,0xb3d9bcf6a936e8ab626905d9d3af97c128c4595ed6949fed2534182c8facf1526,0⟩,
⟨10000000,10000000000,0x6b6b76f68d2dd8a67c68b00258a,0x39f6c0df85558ab1928cac365cc5a098bcb907523,0x2fe0f415fbb58573,0xa5a27c2cf64aada33941999c992970597,0⟩,
⟨10000000,10000000000,0xb10ed037e777c7a9f448a00ebb597,0x2069106b7649e2be87fec491432537bc4705bb52d,0x10b7ad277dd86ac59a,0x5b262e3cdc77feb9f2fd51f,0⟩,
⟨10000000,10000000000,0x13eccd4a15624211c2d3fa490529,0x1eb6b030f515a480d1f05de494e28cfc784e2f9ae052b0a38653f058c,0xaa8e10e6ca58855a,0x1058a746ebca55cb9a39d80893d5b3b306765da7b5f61937f1c45b17d563,0⟩,
⟨10000000,10000000000,0x12a2af56617943d659c62fa556,0x1df0ae3772790a41f99db319287072cf1d97e2384246d3c7bc922458a,0x6d353a0cdcb52f,0x44db383fe753ca4bc13a1c4324fe5c5e83dba3831100d3413f3b926e6255a8052d,0⟩,
⟨10000000,10000000000,0xf35f0ea6d087de9e934425f3530,0x16ae6ef3d0879dfc538f7d9d6529d0903848548,0x1630b9db1257dc58e,0x117ce4022f1f2728a5c67ece9d0bb09a859f,0⟩,
⟨10000000,10000000000,0x135bc08a4f0905b858adf99f959d,0x3b15f26b8d90481b00f1fdecdc388540584530,0x2dac17bb8de8cd58c,0x3f1c2025da1ad21b117a31588,0⟩,
⟨10000000,10000000000,0x9bb2a65fce3e96b603026f3b06520,0x6208755b7710aec65022ee99fa9da4af4db4fd594,0x3fa25c3620e9b31557b,0x394e3e77289b61408538,0⟩,
⟨10000000,10000000000,0x8ec4793b3e782a430841e18567,0x28632967a5e7962bef2ffc2ed47a79c584af6769f5f59e0d83fe4e514,0x9fd71dc55ae5055a,0x1d89dac1ad91fc7eea29fe76387bc35d748f3ec19550f814ae8597356f,0⟩,
⟨10000000,10000000000,0x90a421e871abf1b5e81a25658a,0x2d4e567d071ecf44305e97b67af85baf9bf4ac9af09593530400e3595ad453a,0x3b764f66ff99c5554,0x4bdccf90a5511e379d656cc0dbcb08315935754fc118ef00e9cb95fb444051a,0⟩,
⟨10000000,10000000000,0x80f9ba7c09f8e5c6b6f0e579,0x2125d666767aed03a0006fe4a8e2be62e224895afd3bbc1120e9803aab3d55e,0x895cde2eb62853a,0x48793d92b0a06467fe71474c4ce2fc92e03816c76a451aa0e3c9ad31970b5a518b4560,0⟩,
⟨10000000,10000000000,0x4e79013e2e1a7b72c041ab12a586,0x6ed8d4a415b42f334ca491be7b7f3447cb07949cebdaf583,0xa9df5092733a45b531,0x1e8ea259236ef8b1f32d19af4f6354d,0⟩,
⟨10000000,10000000000,0x5ca900a1013ca5d1e34a7227053b,0x1211c456efc636dacf47a57e0562929b464d6c6ff58a,0x18f3cdfacca248eb53d,0xd867b53bc3b5422e0c4b448bb1fed9ef45565,0⟩,
⟨10000000,10000000000,0x4d2f0b821f316109be805d44155a,0x2fb000dbe55aa15e664b43e2638e5c3b648b156b,0x419d005c4cc0cee55f,0x37d2160e9865e2767b682f9157da59f,0⟩,
⟨10000000,10000000000,0x16d563e7b435e8b209a1a8a4a770555,0x9cfd692398308de87d35b871381522db16b5dd451a2e567,0x41f67a8e07aa87f6e554f,0x5aefc8fb78fb52cb4953552,0⟩,
⟨10000000,10000000000,0x1ebb0dce96c0e5ecdc68dd4a153356a,0x4a1f4e5f717591110ff98df8eea7226b8528750578,0x8d050ddbc2f29c9bfd584,0x551fa24d8c46428dce2e54521,0⟩,
⟨10000000,10000000000,0xfc4e429675b347f9749d00e2ef258e,0x3c41a4414c967eb63c445163c5344acb47c4204582,0x1f54a72aae1aa0c95759b,0x42f166d2910d003e2eea6458f,0⟩,
⟨10000000,10000000000,0x3d29e7b89cacdc83fea980393d517,0x19ee711b999118dbad06825f1166bd96b0c170addb5f3549,0x68a7118675090656f,0x76119876036453caddb7f10b0b6b2c4595,0⟩,
⟨10000000,10000000000,0x4920a069f60e2ea7eefb42cab3593,0x375f79a32f7cad15fb5d694e4a308d099183dac1ca3bde6520,0x90e89c21d58cd7539,0x571f6b7c6bb75a24cb1aa651b758330565,0⟩,
⟨10000000,10000000000,0x3c98d58356a2c9c845edfeed44575,0xd9db2a095e17bb750d9cd8b21f7a35268d66ad72d4bc6966051f,0x266216ae3ef8ec058f,0x3928aad9417b57eb90e9837ccfc4cdcca9b569,0⟩,
⟨10000000,10000000000,0x2e1423bed643ec82de889928ec592,0x7512217f0949e57cfd87cb7771aa4cf3d18c58a3b9524,0x2bbf2b24d09b8e558,0x2a382f331938249aecaa36712a587,0⟩,
⟨10000000,10000000000,0x1b0e0cf515de18c671e49a60671a58d,0x9fac613141ba367a47289a7a3428c1eddb3160b1993b577,0x1939d8c8b896bff4458c,0x4ff1a033f908cb21e2525d7a752c,0⟩,
⟨10000000,10000000000,0x2469779f720361082759ba2fc6b3543,0x1c977fff0f55bd1ad4d9471fe5fd252e0f3293c53a,0xf5d6c6ceb9a4839e59d,0x9ff52f32de8edac51c2e009de551,0⟩,
⟨10000000,10000000000,0x10631e4f7c095c9578316dc9998b534,0x3aabf05033034157d1552fd599e5a776467fb0a58c,0x1ca541547e281dbc657c,0x13b26c4786710611bd1e65ec9de53f,0⟩,
⟨10000000,10000000000,0x12af35141e6f78642d0116e4ddff52e,0x1dabd1d1503c589768f005b41eb731d32fafd12fa51c,0x3fa25c3620e9b31557b,0xe865b37f364df9654a245b23546,0⟩,
⟨10000000,10000000000,0x2752e614861de6b0c058d,0x3e778b3aebbabde18de83c683ec6ac9672e0d0e1bc4aee52e,0x978bb41ee51d,0x1bc37ab09a4cd80bd35d3d0f0e6cd4605ed8a6f8a4be6c8f85ad25336e6564,0⟩,
⟨10000000,10000000000,0x22f972ccfaa04cf9fa9c3573,0x21e172812a4ee5ebd06e7b030a3779f3788e5051e,0xda8bfc1ef60a590,0x56d766dedbb9c653744e312587b2e21e1a52a,0⟩,
⟨10000000,10000000000,0x2302d1a1c1eef7f31af94531,0x116c1c9b72a2c0934eb5d2f0943e5129578918e4f564,0x11fd0f3787440512,0x23d74272be124c6fa306f62d7baeffa0f0b970550,0⟩,
⟨10000000,10000000000,0x7ddd4ff838ff96641a40853d,0x3e5586d1b0b15ed9aeaee1f56080eb61bb90e58b07540,98982603646367136,0x20126a4dedf2b37197c59deb0803e579eaef4510,0⟩,
⟨10000000,10000000000,0x294a48c1622392b310fcd520,0x2955838964865f38848f60be4f8f54df75cb8b0f657e,0x760678669259e,0x56a9bb2056aa90ab0e425c4b60912ed8d25a35a2,0⟩,
⟨10000000,10000000000,0x294f038c3839db220513054e,0x2b30c297c1232814fb1467a0c656645a9dd634075bd567,0x8289c0d700529,0x1e4e9666c8f906704512a7f09009460b3f09aa556,0⟩,
⟨10000000,10000000000,0x69821650ae0fc77a6914959c,0xd6b4d0607d0d9c0a6737da4e5b12ce9419ae8e22220565,0xbde9871cf521,0x4c61eb9a614d7df6538d52eaa8423b47eeab8b4239b558,0⟩,
⟨10000000,10000000000,0x6671493fa366056c,0xdf06e64570c7b4a05060870866046111c8423a557,380091737436,0x1a53c653181526586352216204cbd8dcd8960334b540,0⟩,
⟨10000000,10000000000,0xfe04b6856bd09528,0xdd2fe3487e3668d956b732692797e305be0e92c44f184955561,91698734349,0x2f4fa9b055d9c2194062ed5ff0eaf8e817a588de897e6b73528,0⟩,
⟨10000000,10000000000,5679730640938284,0x297e8bf19589b58fc08a7db720e5b3f7d4e0d4ebc86887f582,3730773365,0x5c445150a887d6ec53b768ec2a106ad770fffd73b18cd93270561,0⟩,
⟨10000000,10000000000,0x22e0da4808806cd57a,0x80b9e78f1d4d5c23d2f31150cf96c6a78796f50ed573a539,455050351927,0xd92c5a472d7289f19b89e40f13e9335f7619599f13b8eb57cdd192054536,0⟩,
⟨10000000,10000000000,0x152df1efb9442f754589,0xa1e6aaa5e6955e1af67a81703513,69869823673645,0x3a95f25e068f1b53158c,0⟩,
⟨10000000,10000000000,0x11f1ac956207e76e758f,0x79dfcca5c7fcd1812a1939fdc52bc22504835982eb2cff22a76d52f,320872273219,0x1994316c80cbd32c285d59a630c8bfb874595a1,0⟩,
⟨10000000,10000000000,0x10833d15915df0c5365569,0x6273b4d304d38c4d619aeded3ed4b958fcf542,870293005580,0x1a2fb2fe7020fb81184bb63869e3892a62594,0⟩,
⟨10000000,10000000000,0x13a985f59eb8e1ca0512,0x8a82e5557f80f5d3d9542c2e8a378baf3f01b815e5843ba2e200390c28e8571,130047563033,0x2394fb3097a1456ed675fbd95fc13d497c289dd2faff7e5002eb2f5af9c8a2908384d21f2756f,0⟩,
⟨10000000,10000000000,0xfa84e9595393f3d8ec564,0x58113ec90f5a6f92f64668047d1e002987a00969bcb71405c7fe843f2dcba50e,7912752072040,0x1ecf77e95cdb71c5c0f8f9aa442efd0c0ddc9d981b0edac97f1843748b8ecf783746a4a573,0⟩,
⟨10000000,10000000000,0x1e18c760a41192779ea7d59f,0x26ed6c9066f2645ef2ef8ceaaf22dfd679384f2ebe518,0x981f1c50a3258c,0x268315b22407b1dac847c3e7e299d7759e,0⟩,
⟨10000000,10000000000,0x125b0484169c67ba0f551a,0x100a885c3c388050fe2086ce43b840bad694378614886c0baa3a78f48d9dce86cb58afb1512,6398281106261387,0x827edcdd62d08726d1918a4031cfcf8cfa643e597bb7aaec717948c625ff64a6726abc006ebe252c,0⟩,
⟨10000000,10000000000,0x1299e7ed6edb1ffa6ad53e,0x19323bc270b6c45172f21f369cededfc6dfcf58f,52953499895162,0x21d80705317c40d40a83aff5a974520,0⟩,
⟨10000000,10000000000,0x13d3ec6b9bd9e43354c54e,0xcbb8d161e0932565fb8e2d83851e7e0ae3f451b6550,36530917336447,0x4c317889be87cb74e5f9b76c2177c15583,0⟩,
⟨10000000,10000000000,0x148542e86c5472c9c550,0x126ba75c9362698209e593ddff7a25e963d9f75ef5fbcf4f58f11f03f6a7bace2bb6bbe8f48531,4139130881295,0xea8ec2fc0a8aab5a0081c6c2bed1cf875f949769eb8df679310615d1403625649de21a07589e0c54b7356c,0⟩,
⟨10000000,10000000000,0x84969915e7c538ea9c567,0x716c59ae5d588069b853b8074245bbd9ab60a3aa3402f6cd7720db544,455050351927,0xf321e0119379a9341ce8740e1f398f4d2d27dc5967d1e7da12b2d721ba79de585,0⟩,
⟨10000000,10000000000,0x74e11a4e1eb1d8e17c5a1,0xa4317f41729bd01b86a6a20f473af871f273bff5ba27d7dc3220ec9d8d67a2584,0xe48e500756f,0x16fc61cdbba879ddf6777425cb20df38de65aef40a26d95e295bb388c1e6a088b5531,0⟩,
⟨10000000,10000000000,0x1183fe425fa4a7a15573,0x3cceb3401fc43264e49006cb6f96813523119b236c47f341dd4cd5f9e549fa53d,243191772503,0x412f39bec6e43399c71cd2db918b7c9255c80ee067ec14eec5b8bbe31edf3daab4a038050f,0⟩,
⟨10000000,10000000000,0x6cbca6ca9aca5199c1570,0x96b9ea51f454cfae5bc401b7f74366aa693b535,52954890388845,0x152e4032ddb2c56402f7f9cba2600f97e9fdcb56a,0⟩,
⟨10000000,10000000000,0x460c77e3f164633750540,0x3910ce7a6aaea99c5f702f3a6a9acdb7eec542acadab531,36531864196412,0x3519e4441cd35cdbef671f7560b003584,0⟩,
⟨10000000,10000000000,0x7584146f4930498238b453f,0x6a0632646e830aee29f955918bafa26f1e19a445e09a030148a42de57c,0xb9b378b619d58c,0x1b8a430c5b04b1dd44296dff2e003b980c17bdb83d6cdddf601bfc204529,0⟩,
⟨10000000,10000000000,0x68b8cd7b8004e15f39e541,0xabf2e2196f663dfb99a652afd965f097ed50c0521a3920dc9560,0xd31e784495557,0x35cef32ec63b4f9cec6278c486e44f2fb054a,0⟩,
⟨10000000,10000000000,0x6381610f8e25b0fe6b152d,0x10548cd425c20db7e455e4c7837a5026b818c67b973178db1544,0xf4d2107fec527,0x1421d1c49d73fcf85cd6f9f914f7651b0ae5ed7590,0⟩,
⟨10000000,10000000000,0x71f93fd68f1be7e8957e,0x5cc7ff6c533011b0c05f438b17cf1e2c54bc28cfc2da2f62559,32570868184478,0x3c3574e62fc06061c469056196599dac104c69582,0⟩,
⟨10000000,10000000000,0x3dc04f81db47fc28c07dc598,0x9dc94a2d8ce0c9ae915964f6e427ed516f82fda3d5ec2f5f056719579,0xd31e784495557,0x2d862d76c380895e700f51c8b93e6ac4d1b2a71e59b,0⟩,
⟨10000000,10000000000,0xabe53ea519b33f7c848522,0x12cf6de4b15305bfc6e5ae48b28166348f5a32d7a4a47a6e9c0525,629268266698079,0x12bedc2594b3144cd8b2ec24f6d63af777f4c2c59d57f,0⟩,
⟨10000000,10000000000,0xea74e0819fc116a2409583,0x879207982e1ea73fdfe89060f766940d7ba6defb5050e010f9a2c59d,32570868184478,0x219bde80781f36cb7ba7a8624f62a0e082f13d6c607f3593,0⟩,
⟨10000000,10000000000,0x7eae5fcfa39bb67f850e,0xb0c815d4e0c0c08ec32aa9d7c809859959aeb81818d9b6ad0564,5708900537684,0x338456bcfb0e9142350116f198e185970632d14d10dad536,0⟩,
⟨10000000,10000000000,0x11f413546ca23ae3a28f549,0x11b09527725d35e5b963dd0bbe72c5d172852d4ac4534e7eae385d38e7899535,0x6e63356d45577,0x1a2e7722b06b0867fcfa2ac43bbe0b878d60631683f36c7c1579,0⟩,
⟨10000000,10000000000,0x80cb293769ef31163562,0x2d9033765eb2637348a3573997e1b9f86a9006c9d2c0d3b4bb5d229c259c,0x8fef9a6d0530,0x1cfd82b1397db993bff5b98f1b785c6ffb5227f9f0b0040517585,0⟩,
⟨10000000,10000000000,0x9c650f714c37d55567f6597,0x4e5e00cf7490c95b50b46e4b2666abff96b03fb20ec6a96e08c579,673776402367804,0x14efc07d64e584255c4e1168a7c12eca4d8479166738152a,0⟩,
⟨10000000,10000000000,0xd7fcad1f71635fe1340d43591,0xaef1896a7675e97734ff22a534c52abfef9be57b343c9daf4ae17ed42559,0xd31e784495557,0xc477df06f67556caf6085abafe6e6d6218785efe853f,0⟩,
⟨10000000,10000000000,0xa308ba8196b2595a87bd555,0x35a74006cf72e5ceb016b4eabb34899c1e1d5eeb417ea0ebbd2f2a546,629268266698079,0x77ebd06b0089f8cb190a2605aa7de2fd140be536542,0⟩,
⟨10000000,10000000000,0xb05a74dfcf5237434aeb573,0x2cd40d77d2109ea6247c338531bfdaffe91c8a54cd853874513fb47650d,32570868184478,0x1277f736e3f81fcf9a5a5b61b3e1c5d1f4110ea8c25a95d6573,0⟩,
⟨10000000,10000000000,0x2d6009002aafd27359f53a,0xe09a0b1adcc358c6c120468d8a85931c50ebe88c4f10c88e0bc4551,5708900537684,0x181fbecbef2162f42490c7b3480c3c366fb98fd360198e596,0⟩,
⟨10000000,10000000000,0xde6cecfb7a66905dcedd2851f,0x75990bcc60a29905ea02ca6b257ab3baa0479a21e35e101f9d34a8eb58e,81893128629695864,0x1058f4fe63ea7c11d566ee04ef330af6b0861a70a6856c,0⟩,
⟨10000000,10000000000,0x8ebfef04bc53cf1b9b3b56a,0x58b993faeb5d659ff2bb043d05e82f92e1acea30341bd8f81de85591,0x31486bdf55352c,0x3ae807b0e755e85941b609b0093d500a1c411bd7c5e4e515,0⟩,
⟨10000000,10000000000,0x957862bda9416585732f595,0x6d605b5428cdb315823dc03cb3a02c9992e49036550258d465a5dab59e,52953499571585,0x83b62cc1540f86ba27e3e2555d87904f593ee128fc0bdcef058b,0⟩,
⟨10000000,10000000000,0x5439e6fb29f63bc9c028ad051c,0x46505063163729bf01253afab865b25110e5320a9b4e4adeff633b6b433154b,99970477635757335,0x3d21467ece74c012fc3b3744a25b030c666911116d4e782d8fea589,0⟩,
⟨10000000,10000000000,0x9df6c808a8f5f339466fe548,0x1df6ff49b1d6d5872c93dbe9e1123c4a44364857b403283e1241837539b589,0x888017e8167de53d,0xb075b7bef8888f4faed2c2e569aad4409fb81f09e0a4af587,0⟩,
⟨10000000,10000000000,0xb36049d520723c1724313587,0x2d8f942936f9fcd29a975858774bde0f3cc47b371fe83e6fbc3fd2799012b546,0x1288dbb356a3355e,0x888481f0eefd3ca5e539ac8b75c22c58c2df15f068e94942cb58e7543,0⟩,
⟨10000000,10000000000,0x6bdda8223cfdf08045b56e,0x8629a1665fbde50c3a28b95f86a2dae3de1faa8bfecda23d761d9a0f652c,0x1828ff5b0aa0570,0x376a027374ef7e66ba33869bff605ff5a09803b6767eaf6751dc8352d,0⟩,
⟨10000000,10000000000,0x4fa30b6ec926adb42d3d653e,0xd084c4a73f177f349bde22f0bcd25424e9502313779ff971f8b352d,0x182b4649c0cd9532,0x9b83b0c8b501fa4197271c461108aa4ef7db59b,0⟩,
⟨10000000,10000000000,0x4ba91502cae2c8afbc49057f,0x9c9833bba55014e137ad614178ce8bae6e5c03a71ce6005bea056c,0x338cb00bf9386544,0x1abbf4964ef6cd6771bd1cd66732774f2a7fa8df442510,0⟩,
⟨10000000,10000000000,0x689d43a4e0d6f3cf258585,0xac147ad705053a37343f813ed52957261e6d25866a4b38506ca58d,0xde50871ef951c,0x5ff1bf6afd47cee04e736f92b9c058dcd146805dfe55c,0⟩,
⟨10000000,10000000000,0x150026556cb185493929660593,0xedae3ddfed08b1be02d37f67d05b7d52f5d05bbd130e85629c5744275511,0x182b4649c0cd9532,0x1c18e7039decbd3abe63aff0f91ecdefe0f8617b2452e,0⟩,
⟨10000000,10000000000,0x3a38e24d45775424316b1560,0x1e447c0630fc82e201598c2b25ab1801da2effa9d95631d6f6b36cc567,0x4180b65ad704595,0x2ce77636a3673312b45eb7e9b2a24888b40d089751517,0⟩,
⟨10000000,10000000000,0x4fa2652819235e7ac39c356a,0x5f671540e890315c318448d3e17cb1811750dd693ab13d1da79948cf58c,0xde50871ef951c,0x18418c9f5f52aebd287e04d2393523f87259a821cd1c939fb50c,0⟩,
⟨10000000,10000000000,0x67f5ee904098977001b54d,0x93703a570c49e84a0dccdfc0853366a5430f6b14001343bca6d08573,662657425122670,0x1fcacfe1b86a4a9f06813202566c5ff5f3d6f62173b3517b58d,0⟩,
⟨10000000,10000000000,0xe874637f21c802215940b58d,0x5d299c80effd15d4525e106973c80ec88b8d1a37d3acda3e026b107f5ecbb566,0xca30e5cb5f64536,0x91a9306849178b778e2aca901bb275c571d6e15f30e82a6538,0⟩,
⟨10000000,10000000000,0x92514808ba992b5be1a569,0x1d5270635791ba10dcc86ce66165cb49d62c3f2b78b13a7d44bd7e2db78514,74185298485474706,0x178a28e297c15b4a0d3797d3fcf449169ef0d761916b09c0559,0⟩,
⟨10000000,10000000000,0x1ba8ffb8bca20824fe6bf205528,0x376d7dbadb754ded352fe54ae8aae323d751add39d1fc1564ae562,0x58caedd90941a9f57f,0xd3356bd81349e8ddabac1c5f509a0bc63a63580,0⟩,
⟨10000000,10000000000,0x42175d31871002386298e7538,0x461b2eb5b36ce820dd976b1d4932275bc238e1aacef9d1d932f565,0x205254763214d511,0x661cd22d85cced27a7ab8aa076de008c9d0a54d,0⟩,
⟨10000000,10000000000,0x4ca6cce3f09897dd7dffec1853a,0x1ffeaf75bebc00a2779d11fd096f1766c0e17cf2b8c97d95face840c1538,0x205254763214d511,0x5a5c59bdd0d5c6b878aa211233a0c9f7f32073f39e582,0⟩,
⟨10000000,10000000000,0x618b78027fad0735ac3d455f,0x1150589fd65d18b1690fe9f3cf1585296ec2a90c4a9cce00583,0x23343c0fe0c9fd57a,0x82c0926a50755d91767f8acf60b51231776c52f,0⟩,
⟨10000000,10000000000,0x7f49572ff0c4049627c1a530,0xb6ae0f198a9b4ea8806a70fda1ffc2a627ac22115c621dad36cd567,0x15dc4ec71f2116512,0x2ba3c6a166ab23aeb66e4ae8f2c1ee29c1041140139c5a0,0⟩,
⟨10000000,10000000000,0xb680a04cb1e00aad91e52e,0x3be7f7a6df32e5bbe88764a03ee3d4ac3628536f4b59924bfe7ed3e4fe581,629268266698079,0x162b6d59930448428b34d7662a2e4f0237754d513,0⟩,
⟨10000000,10000000000,0xb905579807c5969b56c53b,0x3b23d3638b37a1ffa4f48e2a3054a59d4357b91529,683395094836555,0x32b4f5d807dc7bdd3c6342c7530,0⟩,
⟨10000000,10000000000,0xc5a3803a2ffc54cd03a566,0x90a41b3d829ad468f39b84067e889a68395e6a940f189ee4f51cf4c7d757f,32570868184478,0x904835a8d30f153de762398679d614989dd0c66d8ab01f593,0⟩,
⟨10000000,10000000000,0xd3144a7261f11919c58c,0xb81ab005587bc057be5b9fbd73adf9ac18ddc0b36a8a2e26a55c9a7572,5708900537684,0x2a90a9ecc1330fe255b0f04247241a3bc272b981d7f2a56e,0⟩,
⟨10000000,10000000000,0x409f085a855379a08243d583,0x5c54042fa3bb9fc41f7821115a13b8f5303b56eba901523b61a79e3557c,0x423d503d0cbf50f,0x4b10aba2d3bacb4bf48a9f98bb3423612d24cb9558,0⟩,
⟨10000000,10000000000,0x5248d2d88b9bb3ce5427450c,0xa570034afb60a1353e9db982ae1e350b1dff051576,0x1ec335dd20db578,0x46387d743d58ee7c804eaa2000a74ac550,0⟩,
⟨10000000,10000000000,0x5575530863b4ed0df7a9a59d,0x98fbede52d65f1bd1637061f288b96a27c60ec198d58ef4dc0d1cc71e589,0xde5081e495556,0x1ad069b78e294de51cd54f34522ce8afbfa4828ae08b9059a,0⟩,
⟨10000000,10000000000,0x4f8640fe4a6f3042646554,0x3a645f998ed2ed79c9d493c9f68275f6d71f479fa79d87a8460198589,662657425122639,0x53e9cb46aca82be8b36c548b8ed6c706085941d93b0fb4529,0⟩,
⟨10000000,10000000000,0x2d990bf5e6f5ab372697a31566,0xcd1bdc120964a10dc51950f104191905f188fc5d2a514,0xd7be8f5f4e583545,0x7b00c90776ceee993d461b6e9a7527,0⟩,
⟨10000000,10000000000,0xa77ad8399fe568870808e51e,0x26cf49f0a9bfb4ff026a829314499c83fb400bcc6b595,0x6d5c965c62dc592,0x16fa8e23b12f18f662f33bf2a2ed0d555,0⟩,
⟨10000000,10000000000,0xef7dd713c3ae398ada0f7530,0x81dbd590a3212ee2dd7c76ff94bbbdd477519de4a55755a340b3d229fcca7f59f,0x2922075b297459c,0x191c31b2dfaeb8874ac951bde86581cf00f3d43e6a52d,0⟩,
⟨10000000,10000000000,0x5bbedd2d86068e187a7528,0x5ae654dcb92158f6b83455f83c88035aaa45d94f087c253737bd7ac14c1856c,5868819626378582,0xf6b9ed62d34ab5d0fc1663d39a378c7b244b3a2ae45d538,0⟩,
⟨10000000,10000000000,0x8aee5db2d2fa9183a8626556,0x8c360ea3b4f4414266b2d4485d1be10eb7c1af151073c295ebedf8a34e59e,629268266698079,0x232232d30111217012699acce8b268f84832b7f57702551,0⟩,
⟨10000000,10000000000,0xb0129e0b956fc86a5d146558,0x29a16322a33d8ee5fc2a0096095e94f44bb850f5534,683395094836555,0x865182dc437d74d2e79074935b738585,0⟩,
⟨10000000,10000000000,0xb751444c9740fe9061005552,0x8fe422ac4a57720c19855ebeb52c48af0bed29c7050b7c72a70e01ed9a656c,32570868184478,0x2f9101ebb5050f23a724d170a26f8b48d588c47fa26f6a4b55d,0⟩,
⟨10000000,10000000000,0x57b35795c6ac044a1ce564,0x58acdac84c042d9eb6295116d6c6e4a230ff66f3d0bc95e3258be1e8555,5708900537684,0x1979d94749bc4097837a6892ce2f6d4eba98b23b4ccce533585,0⟩,
⟨10000000,10000000000,0x1048d7963d0db38c09a77dd510,0x3e37060fb2d446a461fb7df5c1627b9e1afd0856b520,73796089363842333,0x74c34a78e212d2d3a38af47a13769259f,0⟩,
⟨10000000,10000000000,0x3ba5ecc03a876f053f84853b,0x3fddaef6ad8bfe1aa078e42214f9d7b7a9aaea65598,0x84e491adc7559,0x6a9653b53a4721f44bb97acb7ffc9fa520,0⟩,
⟨10000000,10000000000,0x5576b2162aa726542cdc856f,0x11d437de7deaf9f82ae86604d63f1a9e7a66243cb1139a259b83c8494f743e55c,392896052413761,0x1c3604d34810a952b029fc8d78a193a9d9b3f8a27cace409530,0⟩,
⟨10000000,10000000000,0x50e5513d155c4d28b8d543,0x1ed8b941d34a2553b1fe12fbddf21ed6625de25a25752eb4447398456d42565,0xb4622117540,0x3f83d416a517dc0c3d3bce4d2deca01b156c8ccd1baafa11b3517,0⟩,
⟨10000000,10000000000,0xe66fe8ee06845cd090eba56e,0x135737b47cacabdc93e74d1b84408010c7ff423a52f,422821913126268,0x3a650ab561ccda4c3945d6c2409aa44e89954c,0⟩,
⟨10000000,10000000000,0x63ee279a5f2f6311846546,0x57d959fb95114b417703efcf8c395207787a9b656368e484aa02096f7a47583,1401171227924,0x7652595b87ac0cb3825efbe3c7807def9104ac04af7e18460a33155f,0⟩,
⟨10000000,10000000000,0x8ee5c8094e97372bde6cb57d,0x1ff8be119d056db516296bd29e0318ce9200f455f,0x38de92c0c5719759c,0xa6359b0373d38aac7dd545,0⟩,
⟨10000000,10000000000,0x939991d63886a51fc41b5518,0x59e3ef8faf1d32b9dd0aeef1920fef3339f6b807432fa4fe1c7ef6cb52d,0x1dcf6d2d3a880593,0x1b577a47a9d5e2c0cbc600d1c6b4f39c05cd5b71598,0⟩,
⟨10000000,10000000000,0x7cd75e50c711cbd767659f,0x1d6deb089ede7fd78ba88006e11ff768edeb22d77cfa3cc4bc39e518,0x50caa1a6d33456e,0x291a141107e37e423956264d51966986e12a659c,0⟩,
⟨10000000,10000000000,0x20c24e05d41fe77d67209524,0x13a8175984820f939512ffbb9f9cb9aaba82fbca4c553,0xdcc16efb5bf536,0xab157769f2d48d3d6785197fd727fdab2d29536,0⟩,
⟨10000000,10000000000,0x2b4d4a875364946fdc62950f,0x1b7ece7dbeff6b46f7c6acebeb73f576ecc56a86a4938554a,0x77e8da2696521,0x611280f6343840f5dd60efd61bbad9d05bb57c,0⟩,
⟨10000000,10000000000,0xca51fa5a700ebfec8518523,0x13a68dc7aca5dd24ecc83dec4ab23bb6a0f63283f44cef1b05654b,0x7a502f29ce9f551,0x8a1b0ca0e9c8f90ad12d833e72df7355fb645b2f85a76d554,0⟩,
⟨10000000,10000000000,0x13ea9b5a8d407e926bbaa4951a,0xfa2b284e7987aeef43988926e849560d61958d73e96a00155c,0xb45af531e8ef0595,0x2b130292f5889515eea4d7f8a0176738570,0⟩,
⟨10000000,10000000000,0x1a515dd3a507491e3d803bb575,0x2af62d6227fcfb9b561327c26e231804d09367c3ab713587d50d,0x5bf4b9b9dab454b,0x79d555cdfbb77c5d213fa9272f56776ba955e,0⟩,
⟨10000000,10000000000,0x544caefda6c07cddb36f94537,0xb1263f2ffbb82e05142cdec3fe93eb2a4efec0a458b,0x7612553ee5dc527,0x1360c91892c65074946e179e4c253c205b6b8f54d,0⟩,
⟨10000000,10000000000,0x87bdc1a2666d6c74680f578,0x3b9acbe9591c3637582c8a59c9f2c80e7b24b8018d2b0bf2bbff543,79458090300224871,0x4354545b01379d5242949a27192bdd380553b8ed228dc823b16be71922e4b0c8256d,0⟩,
⟨10000000,10000000000,0x3cde9cbc34f0035c8558a,0x836b5375b3a4d433c3fd3e0a25a94afc7dbe3a157e8c5fdb7ebf50d,0x2fd10ba0aba587,0x85dd0be1db95db89945649acb11f35c42062000e10ed95f9a77fb491946c6a589a4490577,0⟩,
⟨10000000,10000000000,0x445d262538e6c88c19567,0x24fc949b633bcbb1f74ad1bbc3b97aef4d42049c3fbc15c93db12f0f532,456920347469205,0x417e10a13cb52f436f84464994fbf4ff931b8512efab8a42cefa385558b2cf26ee6c1a56a,0⟩,
⟨10000000,10000000000,0xf42baf3095b7048b1ec536,0xd1ee430441ab7abedb743f418ec4a412031771617a6e9539,517950470677832,0x508cdf5a30d6d16c1aa868ba9adfbb6f0e2517b584,0⟩,
⟨10000000,10000000000,0xd69509e09ed01a432aa51c,0x2179332070cdcef619f8f00b28ae6a212251399c11d40560,4885129981236540,0x6f91e71f18a2778c3ac5dea0de3a155a6a3ef7123e973553,0⟩,
⟨10000000,10000000000,0xb998ad19d848b246414e552c,0xace5725af73c4abafea724e6a7f0b4375b70684005551,5681573126456607,0x38bbdd22c3b5917a2a9bb275ddf31286ca50c,0⟩,
⟨10000000,10000000000,0xcc0e0915e104ec8274115525,0x201d716a50b6864b83ba6bdf99eb4ff747421e6690758a,63759454156093,0xcb4b3ff32b06de0fa2ba72bd49802b5d3e58b,0⟩,
⟨10000000,10000000000,0x116a37d6d130d1c51c1851e,0xdd8801dff6c4aa54749743e16d7fb3b89582c456a567,0x9f244c86591,0x5918ef10f69647d698501db4176bd01fe7cf052c,0⟩,
⟨10000000,10000000000,0x79542b30e2b3de808cf63536,0xa1ea2dc33f3ca31cadc564d831f757efd7419ce0d95595,0xdcc16efb5bf536,0x2b8f348cba785e995bc7435f1ddf4a62544,0⟩,
⟨10000000,10000000000,0x832a17c1c41dd771548d151c,0x1ce52c48d8f88e4af7a31366224132a49b9a180ef965f53b,0x77e8da2696521,0x7cf5169b05d5e0370269790f95dbe58536557,0⟩,
⟨10000000,10000000000,0x111da4f4cf30583a27f257d,0xfae784fe1d57b02f7dada9bb155d5380947f89b9ef752a,357317502723459,0x55f0de76210aefae3e3ddc537b0b35f720356d,0⟩,
⟨10000000,10000000000,0x7b3c00847ccdf14445e1d558,0x4fb4c9767c6b6c973141958fbfac70e3b106a7013f7bf56f,0x8a62db2acb92569,0x35c5ce77f5b6e6215c60c777997eee8f08eedad0589,0⟩,
⟨10000000,10000000000,0x81299ceedcc3f303bf697595,0x436f73b30ed8d277f7314c0482d7e47d521c43cec1b751d,0x46af155f02053d,0x683e817e706ee87bff89cc85b5965d709c26f59b,0⟩,
⟨10000000,10000000000,0x107f80269ab41bc45c17526,0x86b79dad47e09c6f731348fd19c106657858fec0a0bc952e,0xbf9156bed8527,0x13e15d920cc6c470cceab551018ed4641a565a395a058a,0⟩,
⟨10000000,10000000000,0x564782a7e6f8f4d091987b56a,0x2467d5d9a635513afdfcca1c32c562440c35515,0x23343c0fe0c9fd57a,0x5200f1df79bd0ee185073282a0984f638c14bf4ca515,0⟩,
⟨10000000,10000000000,0x32f8bdab9a8040792678524,0x1e051cd912e436bee3775660348a2e99992a71ef15280c7a307ce996f4656f,0x542aed18485da57e,0x1adf762992c4b85a397b9bc91ce824bae7e065122314b734ff5fcb5d5c6741518d2afea4857f,0⟩,
⟨10000000,10000000000,0x4443565a31902108401c98b5522,0x9d27dce08850c82eb7464657fb16347f33c285336854d,0x6076a1d18373bc53d,0x2dcbb33251b21752f0fc015c459a5e4ddcc4113551,0⟩,
⟨10000000,10000000000,0x6dd87c428933f10464900058b,0xf5fd8d8e982a2da9a0fb9b160d6f7c55ec4c3b8528577483836ed45a59e,0xe6a13ace829595a0,0x30fad6e37585f605cde7f9091d0d1dfa910d184fec6bf26ecfaf3603cf5f12df519,0⟩,
⟨10000000,10000000000,0x45244f000aa0c4d3f32f54f,0x2c7666d09002ee79fb5e759cff07a067f2cee663d26c28f1b3d7e7dcb853b,0x2710d2712178d537,0x9601cb6d778f4233b54dc20d2f14635c06c06db861c74f926fd46de108809bb41565,0⟩,
⟨10000000,10000000000,0x4610866ae0d27c6e365f58e,0x200f91dd7b4f9f098c46cd4bc8b9b8e81918c9d42e8fe647fe27ec8d75455a,89702896716232073,0x10a526678c700e12bb5cca68e45efb1ba830ba7789856e9cd6a52d28bbe160aed72627542,0⟩,
⟨10000000,10000000000,0x28a30c0f7d897080016401f57e,0x2324c103b4a97f48ffb76390a191876073863c50e5881b423250a4595,0xb705959b0b7dd592,0x4e076eb4607277180cef8838e6333ef2fcc42f1c70fdf9c9c0c888c9a01cb11351f,0⟩,
⟨10000000,10000000000,0x2e1a0accf0982e90cae6ab955a,0xdbbf7373247873f7781769a25218b23d81be7c64102dfb3caf667a573,0x4d14d30721b859f,0x100c707c3912fa7fe21fd92d4c3094a08ceed4b1e4f20a22b9183164d9911cbb85f5a0,0⟩,
⟨10000000,10000000000,0x3a05b851716abe951d1e9546,0xd42704cec10f935f4eec91b36a471c81884ed4115de6d82b6b500560,0xd0e7bbd7e3a57c,0x139d891dc07f46c89144595aaf7e8569f211d280819224d185da3895da37d7642a424563,0⟩,
⟨10000000,10000000000,0x2673ffecd614a7e9c89e3d055d,0x15911bd8c0a1f59cf6ff47df4eaa901cb81359eead546f601969557c,0x3dbc07ec031a559,0xfb5f9226ca9a25da613eb6a388f89e2d62ef92560f6e49edfb4aeba30a3318583,0⟩,
⟨10000000,10000000000,0x3a05b052ddce48c727cf0555,0x56787f9207e01a88c12f8ea574ddcddfa6e47c9c2abac43d1162554a,0xa74ff8c2008515,0x5815c771f63bf6726894a8c7ea14172f61d612c578bf4cd33fee5f3d960c025855a,0⟩,
⟨10000000,10000000000,0x3fc209be03b27348f8ef1514,0x2cece13dc0a45dd09cf226fde0f729ab42bc2f382e08199a351952a,0x5ae1622c36581,0x15f03aacf6fd1ce5f4c3734d9ae92e6d4958d3723a462d78894bdcc4b3a1815801e555,0⟩,
⟨10000000,10000000000,0x68153dc9bd343edc53190a259d,0x15a851f98327a46492d3b8d6d4f466ad8cc2db4f97f4bf56afcd514,0x26b325d1d220b55a,0x321b97e61b79a802b407139f33ced8c1fee8b82209a2f28000d9760d9da829565,0⟩,
⟨10000000,10000000000,0x9b8d8810d43a12889fde5518,0xf4797303cd46ea2f6a5cda7be0bddea860d92cda6589f03db88d330543,0x68e24a54dc8857e,0x294dedb85c8d80f4368c094c29cf2f049612bb4216a6e69cf635a83beb8a8d4a0148574,0⟩,
⟨10000000,10000000000,0xab55fa78a5cb6e0f8d40756c,0x491ce6efb0434f4d9b779980b228eb01fb9ca9288b64dd7b1c899528,0x359267a0b7858d,0x1c7e0c95680b39874497a23fa7365b25e51580aabbdc6cf63d301a0d9d139d4e59f52b,0⟩,
⟨10000000,10000000000,0x3cdf8b4db187546a73b8521,0x86d89ee83be74e66b7ceffe3647944fd5c548,0x89a4e3917aa054a,0x1cc8689f464560fa1f0d351d610b2c53ae28c544,0⟩,
⟨10000000,10000000000,0x38cc7bc6e9473b84bea1586,0x1510895b23480d631c91bf6ee1c5dd93afaaa83bb51e,0x65067b111e70529,0x1d7213ee982eea9e45414e3e16c612437d8cc1ba2f45e75db33f62a9e557,0⟩,
⟨10000000,10000000000,0x309d17fd96f1396fe95353a,0x75909d1f1b5efaea6233a658bc99da81f8a9e55c,0xadd0b30276570,0x84e5c0dce151a6801ef9ae8050136e99c06f53678564,0⟩,
⟨10000000,10000000000,0x1d46946f609c6038e78b559,0x1a5e93afd224066c94a4d161f201b3a06c7617b0a58d,662657425122670,0x2df327b9c0893d5fb8bfd6f6f8c32705e53764bc8f2d95545,0⟩,
⟨10000000000,10000000000000,0xc8d86117c9e5c2ef1084eaf6e657e,0x4f7545b31fc3759cbe5c16cb77c3975cf0b568e9e3b5d24527,0x123728ee4db59542,0x132e6dc03135fc7bc524b9897101cc66f82f70219233f7f851c,0⟩,
⟨10000000000,10000000000000,0x790cf2494d87e5f73cc6d18cf58e17597,0x53671318da663c55a5f5c5d90bb1488bfa21975a1a17a3e8651a,0x3dc0af6ceb036f582c57a,0x4e13780f3e2ce1b65d947ad268f5393dcf0b95079602fc75b2a48674874036e89a15554,0⟩,
⟨10000000000,10000000000000,0x850d3f638b9510acc0e4e689bed535520,0xc2c01294f4822c0dfa029aa41a17d330a1a03268d724680f2c7459571,0x497f34c70560c385531,0x2f8042d2eb9057543fa27460464ab7ce6b486aa2d9191ba187a7b3770f1f9e1c0d29329bc7572,0⟩,
⟨10000000000,10000000000000,0x88b2a69ce87f229786b77aff3e2735520,0xa05d4c6c68ecaa23173065947857f9620d87cf90d1ba73257532,0x8c916b729c65d75550d,0x2752d40f0967e958936b0d1664438cef270d721716b580b9093e4703558,0⟩,
⟨10000000000,10000000000000,0x13223730c06a931d9234519e0df11b4586,0x167a674bc1b62152e71ddd0df6919a0f12180e85524,0x28466145d3b120fb8e551,0x619f418d65825b8b1e659afb5a308c546,0⟩,
⟨10000000000,10000000000000,0x1133ddf166bfafe16304b0a7e9fcd3e5a2,0x1f314c10a7d43473484f568df1ad7ca2a1f5cd11159b,0x4fac945900c6c753ba59a,0x56795bf7d43b9a07697ca866e9f0df5d1731b457f,0⟩,
⟨10000000000,10000000000000,0x1f74bf5bee6849e145aa890d7a1153e,0x7706785bdb896db1c18f393b4313a31408f6e2d844d39287da83540,0x3f475d29538554aa58f,0xf371d42fc54f5f642c0ac7256065eb521410f79e17a157c,0⟩,
⟨10000000000,10000000000000,0x93eb083088af0ed11e09b54342ac17563,0x14100e27f4a3aa8f83f23e6f4de3001951a2c6633206a7166ae566,0x7c5a3b09587358ea515,0xceb5815b15f51a62eefb827c29032da5a495646438def53e0463314520,0⟩,
⟨10000000000,10000000000000,0x8b9bc2d435661c69024875dc1bed24564,0xcca5b379e994c977d5b389d637ada8a1277ca22f51074c4580,0x654d1b37c45ca938513,0x675120c773615fbd1d1d3f20afe9c96d08e106f38cec39c553c,0⟩,
⟨10000000000,10000000000000,0x8f84d83bfabbb7c9994c56ce00ad08588,0x99c3b53d618faec526e48d3a924beaeaabe56511f2cb93faeaf4ae51d,0x9c5b0a41c2b3fc3353d,0x2a37ec22e6ddce31eeb716191c388aee813bddfb24577efe5591,0⟩,
⟨10000000000,10000000000000,0xa872a862d232dfc85485ecb66bb1d057f,0x2d35c68d5017f3d3fcbfd914cafdc65a35867a6e0ada2629513,0x4839a4ae16bb697590,0x8c244aad2ae886b5449e4c20daef9590ffe5ac36953f,0⟩,
⟨10000000000,10000000000000,0x22c405dfec5dc86a8018c65242aa53c,0x119b73004c225a09efec0855caee7826eceb775885a0e94f4a59082a655f,0x1d2525e7c9ffd79582,0x3230348a6716b6ad87087ac3333b7a5e4528137fc8240b1a0bbab4df417072366d0ee0d953d,0⟩,
⟨10000000000,10000000000000,0x212ff40c82c6576312cfd93309895a1,0x5a771f8ac0b64739d8e63f8126bfd16d717c258513,0x1b037eb9c0edd5e551573,0x3967c64416f2d11c5a6bd89a0a0862df303b58e,0⟩,
⟨10000000000,10000000000000,0x2f0e16f2a2d64de13754c447d967f552a,0x2d4f0b7b5f16d66f4d2796af9561d58a7ebbe16affd39de56b,0x29b1e099b1702d9e18540,0xbfb761a409b1ae133953b822a656fe6097b605882c54b,0⟩,
⟨10000000000,10000000000000,0x22d10b8a7116d1ff768f1bfabfe9577,0xdd0954883c3e8b3b67e88b043a7f0eba6434bb6f960da0d7e8cc51b,0x9c5b0a41c2b3fc3353d,0x2a37ec22e6ddce31eeb716191c388aee813bddfb24577efe5591,0⟩,
⟨10000000000,10000000000000,0x4c4b02fed09e1f147274afaccd56005a653454d,0xc441438cb904c64621954be0c2bc30e9c8e9a3efb725f5e534,0x1e8a740a5478e6d50045fe45a1,0x96d06abd15332c0ce71c18f271319a93bcc79b23d597,0⟩,
⟨10000000000,10000000000000,0x51abbc96490ffd5640c87930cbf8a19b2151e,0x14bd0bbbeb2690f7a4b0a8e58bcd0be1d6bab63c9d5d3569559d,0x72873326bcc55b3cda003515,0x20cb4a38b9f53c1e52046cba1686ad1a95bec6d1d9d64efee51c4919e0578,0⟩,
⟨10000000000,10000000000000,0x467dd7c54e9e39d255973793ba510,0x156377709225c2fbf0870d0ca0af780b30e9067c582,0x50fb734e30d77523,0x13271f116abcbfcd6d2fb4c9d550,0⟩,
⟨10000000000,10000000000000,0x61d87286ac95008587c8d92523,0x137b948f3afb3508af37d9c9e76164f4abf9556,9417515437172033,0xefe271917f108985dbd5362a582,0⟩,
⟨10000000000,10000000000000,0x10c15477d7c13f6871665ae65c59e,0x17d84c90fee4f372ad0589ef291a833e00998a54a,0x145937a015d8bac571,0x8d275b74e09bd7923dbd46e1334109ce7d8cb585,0⟩,
⟨10000000000,10000000000000,0x11f8d46edb4d8a154547121039b554,0x3dfd647fa936dd17ff1a614ca2e9d6818a1a732ad4525,0x320e58950682254f4956e,0x3dc6507549748668a4cefcd53df95ff4dd6d230b12fb58b,0⟩,
⟨10000000000,10000000000000,0x3046cd7294cc17510a6196ed97ef3586,0x372a80a9617872d852bada399d0f5ad712f59c,0x777605f59cac8a56795955a,0x10989b5cb9b5dc538e71e4b3c555,0⟩,
⟨10000000000,10000000000000,0x69d9cffabf8577193dbc1ec0825a527,0xd803e9db6930b0edb0066254bddf9fe845f7e579,0x2a374c5bab6ff2f2df5a1,0x376ac30b4217bc4392750519,0⟩,
⟨10000000000,10000000000000,0x6dc6799ef4a10f6b91d7082a058a2ccd3566,0xc8e410a4d2f1f3d08224d5244d961599661841587b75535,0x323c91ae9f1746a50da1ae89516,0x57c4e7af009695e39b5681af16eaee5a2,0⟩,
⟨10000000000,10000000000000,0x140b74dd5a5c8eb948687b81fce592,0x1bd8979119855a6827ae61078ee994fcd0600976f75ac7c18bef6576,0x88c6dd3d5bde008522,0x1aa7749d0396e1fbab99ae9555b47daf25fc4677d2b30487a142e41e65e544,0⟩,
⟨10000000000,10000000000000,0x10b7e9d8c95cc59942685cc145b589,0x4302bb19c5a37d1c6d7b0f0491e4bdae936132bf2b55d,0x1c0310aa88c2c61ce540,0x628922c4653ffc1ee76390467407e522720a931a0f8577,0⟩,
⟨10000000000,10000000000000,0x49ff4fa1df0cc4d0115cb9ba21dd95555,0x4c006633bb917a11a2146c73dd85531b94a071556,0x61d5c8c7e2106a90b3d059a,0x345268d85eaf6b4c730b46f76e87570,0⟩,
⟨10000000000,10000000000000,0x73343fb3aa0d56f314f4c47211d58ea2566,0x58702cdcaeae4f67c0c0bc2c652c857c9ae48e6d540,0x55ecec6fd7e4a4a68cd6514,0x43951cc224f7ea98149995f682e575,0⟩,
⟨10000000000,10000000000000,0x57b491d14f5bebbd6c266822735a1,0xcfed4030cabbfca28cd7d071158fe5ddb6cc7e35c9f595,0x148a5dcaddfd52ea3582,0x1a1911e566ee0c9f0ffc3f47267ec9b06a1805c315574,0⟩,
⟨10000000000,10000000000000,0x29aabcaf28c676e3cf2eab3a66152a,0x303a8c78091c926c4d796d987b3bdfda47ffd90ffc48cbb577,0x1c880151c6eedc578,0x945324e05590724d975506bee4dd6d6a256349bfdf07f8535,0⟩,
⟨10000000000,10000000000000,0xfdd20ae873ed23f0ad90ff2a6d5d57b,0x34da7d9320504817851e5dfc7e12573f4c284d779a6c66bcef58c,0x1c56f492ba0bcda535,0x1f6b1917ca39ee981bf91a6bf7bf5f523464464e62cb0be860330b459d8d6f972542,0⟩,
⟨10000000000,10000000000000,0x957abbc7a516c6eecf59856bccce054e51d,0x71ab777fe597e8649d9770926dd24eb4312198ffc92212c5f316e8a517,0x3da06155a66533dadce593,0x464ab4337703a91ae6ecdd521247ee21f6dfab879e0ba51f80ec940c560,0⟩,
⟨10000000000,10000000000000,0x1bdb7ec36eebd3f3395602c478708b165563,0x9e4bb8aad64e22f76181e0177c4d0a3373d8d0a6db9ab6559,0x222a71ea18e0c43fcf0d571,0xcfeaba3eee739a2b2019e61d03b004cd54106661d3527,0⟩,
⟨10000000000,10000000000000,0x73c652d19d687b2b706583ea778a9f93c560,0x1947186c2d17485510ca98ff8989f23059c7f71cd52a,0x219c3359497b6e783477554,0x25651deffcd7bc78f391926bd59f513,0⟩,
⟨10000000000,10000000000000,0x7b2cfe2c112c33a19ce2d73dd9dc165519,0x40600d501fd0fa43e1945ee41fd0eb95a6b85fac031ec53c,0xb413930266a00f0c653e,0x1e665b0618ef7992795889c129645d3308ddb4dad16784a50e,0⟩,
⟨10000000000,10000000000000,0x15f9c2a6b04f8d4696746a0c20f6633352d,0x7be7bd512c4232ae972bc28cb8c8e9189c3e4ea404d1767747ead1c126fe594,0x2592d3bcd768ebb8ed525,0x1ce606bf5cd01d1558b6d8082c632c46f586a07a87626525,0⟩,
⟨10000000000,10000000000000,0x2d12bececde5fa40e71b36e2ab761a67bd58e,0x1bdc4c9e9a60c5459074d63d7197c3dd03c85dfb6811a40e4faf53e,0x8b4b6d099cc5c87bcad9753e,0x17d6fb65fc090ffe857c18f2b9c412b9a2373aa7613770539,0⟩,
⟨10000000000,10000000000000,0x16f0a844e9462cd76981ce34ec35599,0x3d5451cca92227c380f65712b12d37c86d3ba575,0xe75d10379310e0a6588,0x3cb133654d402f5ef2aaa645ad961d308b5578,0⟩,
⟨10000000000,10000000000000,0x17beaea0a197270333e9efd313b9527,0xde463cf21ca3f637b35c7463e031449ad6036955d,0xe75d10379310e0a6587,0x77188c2fafe2cf07349dc5193cdea90cad257592,0⟩,
⟨10000000000,10000000000000,0x2afba4cf9fa00f29d9649eefb0624639a6558d,0x46f0aa63d15e3b1e892e98528f712e06c86015395b7e52225a1,0x6ae7141d42995a90af29ba47547,0xb05996ad8faaac3718f4a21d0001763ca5729057a,0⟩,
⟨10000000000,10000000000000,0x3e8ad5f9384263771eb73c7d6ca1f4a31455b,0x17efdb3db0fb40bec2456abf0ec63f020776013c98d71e51a,0x88f5f049e6082b0eb58425580,0xc9891caed365376c23d36919a4b42803525f4a760c55a,0⟩,
⟨10000000000,10000000000000,0x3ca132a3c3c08848d39a00e18c0fb98e535,0x5fbf6cf6c3a2c8329cc20562fb45d85626b301bc7b21579,0x597f2988544e5967ef28559,0x3d9ffae1e67b0f96c59b3c45391886351dab3c16553b,0⟩,
⟨10000000000,10000000000000,0x547b59c50efc0dfbe6646c9fbba0e3ed5a1,0xb3e0ec1f2aab720b85285034e629394f44bb9e864553b,0x505e38755cc9b9fa456a568,0x1c7e2bcac218441a76b13f9978145512390369f5cd554e,0⟩,
⟨10000000000,10000000000000,0x9ea1599de64ef4fe3c62d093af98efcdd7952d,0x127c683e7475546980412aa2d487b70da763e9af9566fc32550,0x973694a0d0792ea125d90697571,0x1585667a4500227ec82e52597712bbd47dedfc11ff8b5593,0⟩,
⟨10000000000,10000000000000,0x1455ebee260cfcdc7e80db36ec0f03d7f558f,0x6d2ec7b0dfc424097017473a22f51f995f87e6c90715f0592,0x12a4a5f1eabf516c2beed9554b,0x113d723965474f9a51604e9f4613022d816b1de1de551c,0⟩,
⟨10000000000,10000000000000,0x66f534f36da6f38f20f6ae382213dc671f2a51f,0x1cdf87f821617c380b8eaf54bdb84fbd7fe79472ce51567,0x37cb53d4ddd79a4a00edd8b8c579,0x1fd76dbcbfaef352b78ff070ceb25f92926e558e,0⟩,
⟨10000000000,10000000000000,0x853ebfa9b86efb590c66252eeef64679f7b511,0x303cb6ae30025b382a9dd1dfa2ddfe65837968d6ec2fa0fbd27511,0x121ba13c0718b3cc84e46e88532,0x19f6256c6bd6f634bfae75852a041aec07db42cbbde98ec59e,0⟩,
⟨10000000000,10000000000000,0x111404bb9de80aa3ed64b783a48abd8739563,0x11ce696f4cb8dea705a7eea032f459e71e9d9a13383fdbdd0c53d,0x23b877d30915e3ce3ce03754c,0xa66086519d7fcc782b721170c682977863470872d73557d,0⟩,
⟨10000000000,10000000000000,0x23cd0b414c68cc615ff662ff706fca54f,0xcbd275759a392d46fc542c5c0a93f32f704cd454f,0x555e2ed1355d67d23573,0x7dc6d93b22dd76d5a8060a45a1,0⟩,
⟨10000000000,10000000000000,0x1768902e819e0204d2a105aa384ad8adad57b,0x3f2f64cfb45f0bba0407df0692d6b408baa20d9652d,0x14288b024c65e1a4ea442557,0xa4be59b108a86a9d28caf3f17751ddd7752a,0⟩,
⟨10000000000,10000000000000,0x19b7f93a2b82e953ba5ae37f8b1403d1cf582,0x4c690ef263f5afa66b947148349eec6ddacfc1ec513,0x1c4159e01581197a45c4f536,0x265c10af8b7cd60c73d6ea4c2ff896d0d85f3578,0⟩,
⟨10000000000,10000000000000,0x37df33ba8edc971a4484ef0347ffa1d27156b,0x3385187dddb96a3f99a2cdd2d22dc73f98bf12021508a549,0x4d4123704b1324df77f3524,0xb31a73eb6b35d2c14a80d346af2e3d553f,0⟩,
⟨10000000000,10000000000000,0x3ac285323cf1aad9723a5aef7a75b9d957590,0x2ad55a50d7a11a752d2da1302b41a893828bb1fef203a56b,0xd8960c2c479a796faa81510,0x1bcd59aa7b511d5be4ab500ba03cd0417a6531,0⟩,
⟨10000000000,10000000000000,0x10849ff9f1081593de50659c953d7dc755f,0x134a2532e48aaad4fbe0ba2509c108e8aa9757c3b1dfcd6ca532,0xae1b36c0156fa068a8b7543,0x7fe5dddf89637f95c61d59cc51ad2a46060d34d300e779fdd6f164d6537c6ae5a2,0⟩,
⟨10000000000,10000000000000,0x11d1572e09d05df9bfc55469db178bf9565,0x7379b44dbaa18681a193737ac89987861bce79d0acb41eae844589,0x1bccd6662272d39fd46054d,0x1f0219a1048bd5c00b76def82728be0fbfd33b9aab61e8e3796bb84e4e9b06e57b,0⟩,
⟨10000000000,10000000000000,0x61e6b859e880e51700df3534e5c9b2c3557,0x582da89ecbf87f619402aa9f3799fd4380e12dd582100c4e52b,0xdfccb52f5b4ff405c7f13563,0x3c886e885447f0e9bb1e8f2e92c4ac34e2d1b68dcc84537,0⟩,
⟨10000000000,10000000000000,0x40cc9b0961d09a02f47d3c01562717cca43e524,0x31446a302fb65acecb5c5929706f9d648eb5ca93b553,0x204fa9a3fb71b3b62b92c87a558,0x1b9feb4a1ef84021d01ddbb545625547,0⟩,
⟨10000000000,10000000000000,0x1d80e6866d24ffa1cff970f24dc1e4a907d3f491559,0x1632d58c965f0fe3b74dd2796acf430eae56f9f4d06c80e575,0x58c1274124cbe3831ec14ca233b7564,0x1b1d6121d2e2c14c61795393bdb886ae3cba559,0⟩,
⟨10000000000,10000000000000,0x1f15c3d90b8730d45a9b394cd1e85719e01875f355a,0x5db153793cd5117abcb788915572fd393263742e5761dab556,0x28c0716f6aec529e4798f16859c353a,0x2490260ac5e4cc52e73667b8fad0a2d530,0⟩,
⟨10000000000,10000000000000,0x18c70caef60b26469b083450c07a3c74a88a8147594,0x10582ffddb380fb780de72cd091882d528f045f154698f2fce526,0x1541c2b6ca93ff8f1ef24b34f73a55e,0x2dc193e913dea630832764138b050a7ca052f,0⟩,
⟨10000000000,10000000000000,0x1a1af7dbf02df277c385965980e97805bc8ccc4f565,0x2b83aa1f90ed478d7c180e349a2eb2f8241696bed23d0e500510,0x9c2972aff688c43d10104930c17599,0x8bdbe64b4b66ac63820a1c07a7f456e,0⟩,
⟨10000000000,10000000000000,0x594141b019fb1bf7e74fc8a669ac389e68e44ab6521,0x1e9e0b90458d99551271507225d9622e5ae047f727a8103d0f47957a,0x1c51753c5da78df72bf8a6073d37c159e,0x14fbad11917d0a8c747378a577c20a384551,0⟩,
⟨10000000000,10000000000000,0xa5f10e6472b54b0e0671e189559ed25751c,0x102025eb7cdf98b08072df7c4d334d538e8531d1cfea50d,0x4abbce624aa3d7f4bc057592,0xf6984e8ff1d1e0781a4b1d3550c76b09a2eb551b755548,0⟩,
⟨10000000000,10000000000000,0xd3d1e07c50fc34963eb70c5dd0a380523,0x78e13c509df7e53f3939185e6de2f69954747e5cc4080f556,0x31407d0a97ed29158f81556d,0x28ab9b7bcfb8564513bb2de9834f4662bd9c7855158d,0⟩,
⟨10000000000,10000000000000,0xf5e3d977b61dea26e3f9eec0f0d7920955b,0x33de1beb89c98a7e30ca0e131dc4748ebbede1bad9703c537,0x9fed580aa62208aed8d2524,0xac67e45138189a55d4e324aa5081b6f2b03b26af57c,0⟩,
⟨10000000000,10000000000000,0xe40c25a73d515c1deebed8a9567dc756a,0x22f1693247faf253136161b5ab74a804107755cb4d0ad7c0563,0xb89a821844d2486122654c,0x79725d805457d9a6ff84db02e05da602a29858559e,0⟩,
⟨10000000000,10000000000000,0x23a875ebe9cfb7930a2866fb3b8b8e603836759a,0xa6e9b12e8072235ea6311092da68108e082a5ffcb3b3e1b2584,0x9c2940495992cfc7134bbab2e87566,0x7ad0df25bab8fd6c4bfa266152e,0⟩,
⟨10000000000,10000000000000,0x418f6d9d4f29469fa2c8e770a57bb31cc4f59f,0x243657479b572c15e206ee06ee18e2123cfcda6d6a6b75b3518563,0xb45522dcc353c6ca0ffd195b25529,0x20bd00414e794af52a49d785b9596,0⟩,
⟨10000000000,10000000000000,0xef08e73c8b1e7945a2ddffad4dde01e74c9c5585,0x1c1f151aa118f1e42a235db663e859a10b51241566ef6155f,0x4b19d3f0cabb529ed5f7120e58456b,0xe3e8e9dc2e532fbc3866a42d31555f,0⟩,
⟨10000000000,10000000000000,0x4c4431dceac2066905b940e06befac1c7a354c,0x49d7656187eecd0e6f4442f88d674722236540109067b483f1549,0x3176b6d33625b97af3ab7fbe00156c,0xacbc108e405277748fbef3cc22256b,0⟩,
⟨10000000000,10000000000000,0x659072c074dc749eec70dd450ea1554,0x9d055d98082120ae45252da3c634cd26026e94784b9f0d231c50cbf2d5b9529,0xd64fdd7ece39d71648551,0x20cf0eb18f6ab5931ac5a551171c3942c87e84bdc684bdaf459529,0⟩,
⟨10000000000,10000000000000,0x6e9428707428a3678b1753ef6c50532,0x12f5fb94cec5f3a8b99388adc36ec8f3ea7f00f550c2c3891fe241148548,0x1674620b37c034875525a0,0x466e3acdbd775b6e83a690f341103fc8f515ba342c61491cbc7570,0⟩,
⟨10000000000,10000000000000,0x30d349ad6c48197c2315053c28976e4591,0x15a786825466b0c1802a0d575172488ccec819355151751516,0x16ad300d2f8695c99b40587,0x2e7aafd7f4139396c3635a556313c37e8751f,0⟩,
⟨10000000000,10000000000000,0xefa1c96f373f486b0cab9e0a0e2e8459a,0x17988f5756b041f0ad47f7ce3268276e0c2bb0de3b58b4547,0x498132e15955a08d0ab655d,0x46ecab75e49e7ff7dcf2a7b6a2cdcc476d26599,0⟩,
⟨10000000000,10000000000000,0xfef1ed7fd3b8478a6a799a63e28a1357d,0xc283697ba3132d3456587a233f18965e72f0a39e73e4fbaa5a0,0x3b08598d2eff57c6e950c,0x84373c911197ec0991ec9f14455cb387cf250c,0⟩,
⟨10000000000,10000000000000,0x11e64b33b4476168041fe71b2a1096738587,0xa53837947fad64d9aa4eea3f45c8638ed4574204838beb7cf27554c,0x2284f17af0b76a75db3abad526,0x28d3b510127835ba558e64283f50b3a7f2fbe79395a2,0⟩,
⟨10000000000,10000000000000,0x1352308a5aa8d7a31db85b827fcc55a8057a,0x175c2159f4ecf83008d158c2df3a8f1c7a9f2a0b41903510,0x3d56c5ea7e80a0baa93a9c514,0x99fbc3c88779cc6ec58363292cf2a0093d2513,0⟩,
⟨10000000000,10000000000000,0x1557254df9415c461a2269636217bdfc56c,0x4f3b2d80ace04e98961eb1e05574df945eaa3a2b474539,0x3afbf8349b72cc4972524,0x97edf65d28b8879181f10260787697c92812e54a,0⟩,
⟨10000000000,10000000000000,0x2906241f057d77aa1abf164945f8b353d,0xe6b036f091579ef019d8c03ec90e457ec83b831edd07a3589,0x5c6dbf3c19d33a718d93520,0x679a10d540f0cdf8122d36cdd9c432bc0be516,0⟩,
⟨10000000000,10000000000000,0x2a858eba0fea61d5c622ed0f186921551,0x5e962388366a3419597b96068a6fc21319aad2cd2d0984dfd57c,0x1948dc16d4e02d2c3b557b,0xde159a667c4bc1d9394e97e9b88d4bb50058d,0⟩,
⟨10000000000,10000000000000,0x374663fbd9c90595dc5d51902e427559,0x8bcc101922f72947a9f7b6b8d68f4bf0cb2f282ea0c4e4553,0x2147fcb9b9a73e7e62fb55f,0x47f18413a339b83f2ab75da41aaf31bfd515,0⟩,
⟨10000000000,10000000000000,0x7b43fb6759fcd6d06977eb0cbc28e55e,0x3a73eddf2e5c8f59e1924079b1136bd74faa84ea2d1476ad5a1,0x68d842eb35522bac58d,0x1c29918925276544f8a43ba8a60d19f747c23809848921f592,0⟩,
⟨10000000000,10000000000000,0x87cecd009a0bfd082e2b1e51b885732e536,0x34c77803aae326a4ad6fb15a7e732e1975da194348f585,0xa5907bdcf0086f0c7087591,0x223a6372ebc3c51de833b836bb563ac81254b,0⟩,
⟨10000000000,10000000000000,0x1dcd936463eb5b333369831819a75155b,0xf1d6134bc91dae812a7b7b058a0f6d2280f1736684de18cb01e1853a,0x1adeec0e8b0f1b9904552,0x596ed18d4922c77e6a21cf3ceea27304f97a39bb58910c87a1d49259c,0⟩,
⟨10000000000,10000000000000,0x16baf930146423057432299a3986cc50e,0x35510269565e05907de7c3d02404a89ac88e6ba9b453fb450e,0x745aac0662d73a50d,0x1000371bb6007e1c48fb652b57a9ae2d65cf1e325b26c0eb912a1e797724a0c005565,0⟩,
⟨10000000000,10000000000000,0x17320dd0245feb4b42294ffec039a7e587,0x1af50034b2b75a2b090e47cac25279267a5a4b19c3531,0xfe8115adaccbec10bf528,0x12b5aa780282a1b4994fd6d825ab97795adbf8df3ff9cfe323cd390b60a575,0⟩,
⟨10000000000,10000000000000,0x91b7ed194b36f423455a1b24768a6650e,0x87362c173f13b3ff3aa4bbe4fd2c7ee01d99fc5676c19e589befb56f8419856b,0x29312f632c0aa0ac22656a,0x861320d9a6a6b66b0b3b842716933c4d7c63027df8d9e1f2fbd626e8e3ce52f03095030aed77524,0⟩,
⟨10000000000,10000000000000,0xb940ea34450003220887720a20a745bc563,0x7eb5b88ee8435478dfefe03457bcea55e818a95182a0c312eabdc1b2b4811a15511,0x324bd0712930b3b2a8a3d8546,0x2c7a9bb98d5ccd124925d1fa819b2f367faff2c1cba1f62a3d166d6c6c9364b2de41a250f34f547,0⟩,
⟨10000000000,10000000000000,0xceb49cd1bb9638ba51d3df1d69c70385a0,0x5b3ac2e4ef2bc3040b94270098d0b4cb7e1964d9395042a424562,0x56674e4e9ed98c867b512,0xc56150270163585b71d8b892ccac22ec9b3b13f689334d2956a,0⟩,
⟨10000000000000,10000000000000000,0x7aa998ed407ea42b9779921ee2f60c536,0x45da667fbd9aecb8ed94a945f170bbe450f,0xeb2b8377b10eea7ef2a5a1,0x19ae7cb5472bdf1b31d1bff8490569,0⟩,
⟨0,100000,7460243,0x86990d1d11a7ffa99fea7c7ff770f87e542,1292,0x1f0810adb60ebfc2dd54b,0⟩,
⟨0,100000,7902622,0xfe732ef89d3819021e532c3e80f7561,1293,0x2a1bf78986ada71f556,0⟩,
⟨0,100000,9684295,0x1a184a91d62c9a368545e45b57a,38240,0x222283d59b48b153d,0⟩,
⟨0,100000,15353113,0x34474d32d209a7e2d7c2db667f4cbde52c,25944,0xe49d3e3215ed31a63555,0⟩,
⟨0,100000,64021892,0x128a6763aba605104503206c4acce6a569,42327,0x1784de6f9bd11508b0587,0⟩,
⟨0,100000,15349058,0x2ab9a8acecec65bc822f409f8b41515,1293,0x6dedfc998f28c0d29586,0⟩,
⟨0,100000,65889585,0x1abd848718bb8580072e74085593a4c8542,42327,0x1784de6f9bd11508b0587,0⟩,
⟨100000,100000000,0x26d6db8f35b9edb510,0x15d79a285e339bb021a8afb6a062d81661f2265caa731cb9585,3746418898282,0x36721551a25e155554b29c7907fc79c05bc543d57e,0⟩,
⟨0,100000,1156535614,0xcb9d5ba58a215345b131874f586,1713528,0x6d7646ca67d7db0754a,0⟩,
⟨0,100000,15783234,0x5fd14ba1a327e376bdba9b6c40b527,1293,0x378f528ca4f6c1ec5a1,0⟩,
⟨0,100000,614221074,0x2aa8223d95540fe0a43e339a55e,1373484,0x222283d59b48b153d,0⟩,
⟨0,100000,15349113,0x27e69e4e60b4c93e2f05c30527,38240,0x222283d59b48b153d,0⟩,
⟨0,100000,17229099,0xc20ee43ea75f300397704fd541,46413,0x6d7646ca67d7db0754a,0⟩,
⟨0,100000,17225070,0x4f551158356a339ae2852a557f7526,1293,0x2a1bf78986ada71f556,0⟩,
⟨0,100000,37453759784,0xea9604ff49e585ccc559ba7e572,49481091,0x2d081b3750c08a595,0⟩,
⟨0,100000,15779111,0x23c14544276dedef5a07f78b595,38240,0x231fe22f7af4ca57a,0⟩,
⟨0,100000,15787309,0x2aaafe286f8c712834ada83894c5924e5554,1292,0xa716f1282ef55eecd454b,0⟩,
⟨0,100000,1464173934,0x6b7621b54fb286aec9ff01d561,1713528,0x6d7646ca67d7db0754a,0⟩,
⟨0,100000,2006488396,0x2849c82ccd95695bc2eac7e20b93d552,697672,0x116ceb42bae5a0fcf562,0⟩,
⟨0,100000,45224727930,0x35540c4dcff75669ad1576e7517,49481091,0x222283d59b48b153d,0⟩,
⟨0,100000,23233878,0x6906c8f892e321284d6f10d8484a51e,25944,0x16fdd5581589c3dcc56a,0⟩,
⟨0,100000,23237952,0xc12c5b7291c2aa53159b,361774,0x2a677c4a08e5fe552a,0⟩,
⟨0,100000,17233177,0x219bc5e0838f91b566ea6cb52c,1294,0x2b71270833ff7e513,0⟩,
⟨0,100000,23233902,0x9ef8e8125caf0e55c456aa7051546,1293,0x2a1bf78986ada71f556,0⟩,
⟨0,100000,6130582847,0x3ab429a18f8734302055c,12141954,0x33b68b298cebc6546,0⟩,
⟨0,100000,97002889,0x707d0d70b79f456481d86c29b2134d553,42327,0x1784de6f9bd11508b0587,0⟩,
⟨0,100000,97002899,0x3d727a0b58eb7ff431a87e50c,46414,0x2b6094de9d33be6d522,0⟩,
⟨0,100000,751551784,0x26a0d743e9f85a36759e,2446626,0x83c76422a9575,0⟩,
⟨0,100000,23237919,0x134cdf950f19ce3d1809bd5651652e,1293,0x2a1bf78986ada71f556,0⟩,
⟨0,100000,1561511249,0xc25cda045fb5a20dae1b7657c,5686554,0x88d5de775a7b703584,0⟩,
⟨0,100000,48161285408,0x22098cccb365f19e851fc4c6751f,49481091,0x222283d59b48b153d,0⟩,
⟨0,100000,817423746,0x252164e704147de573aad98b51c,1373484,0x222283d59b48b153d,0⟩,
⟨0,100000,756490909089,0x10f5d42d58a39f7a8bfcd6c9d59d,498914591,0x222283d59b48b153d,0⟩,
⟨0,100000,6535136591,0x113837ae3a59ba5f34c2371d58d,2262343,0x222283d59b48b153d,0⟩,
⟨0,100000,25019695,0x143263664a9e47cce17c9e57f,1294,0x2b71270833ff7e513,0⟩,
⟨0,1000000,104449374,0x57b7844ac4c360203a1b7cb510937cf741e1c53d,46414,0x1207d2ae26911864406e97654c592,0⟩,
⟨0,1000000,23581981,0x13010c4aabf3757824ec6665eef2a6563,111905,0x164746b299d47bd559,0⟩,
⟨0,1000000,98784560,0x1dd069d06c4e395c666e64239b12c58ff537f88a15521,132374,0x20cfc3bb6b411e044cba04d79530,0⟩,
⟨0,1000000,7076005212,0x423ba8cede829221b7c0992faea8d81d6dcf2c15fc13be33529,333136,0xdf0e681b040b6126f88ff304027159e,0⟩,
⟨0,1000000,402395649384,0x201b5146c88176deed5caef70e92d09af3f7193eaf873656d,71140715,0x29f594ac781ee7e2035172d6b3f0517,0⟩,
⟨0,1000000,23577996,0xa7eb1cd8cb17ad51e4d23d7fa213983d1fd12e0237d90537,25944,0x29f594ac781ee7e2035172d6b3f0517,0⟩,
⟨0,1000000,831486616895,0xf82c569cdc4d64f191b37075da2bc61486f4375d5536,634766724,0x42d182911e94987ccdf53f4850d,0⟩,
⟨0,1000000,25019797,0x88bb89e56ec072fd23a3c82324219f7a5ad989953f,124201,0x42d182911e94987ccdf53f4850d,0⟩,
⟨0,1000000,1423734031,0x13bf0af788be27568f2a6f42bf81b42d29150d,10376464,0x1aea0868b9ba3e3ab3592,0⟩,
⟨0,1000000,104445294,0xbca29419835c4d0ab05eda119ec9aa08c573,709926,0x1aea0868b9ba3e3ab3592,0⟩,
⟨0,1000000,14104765727,0x9f2f0a2fab9663ba4c2e1511,9704856,0x1d091f22006ca4b541,0⟩,
⟨0,1000000,25113910,0x154331c41b3e04b5db313591,38241,0x1d091f22006ca4b541,0⟩,
⟨0,1000000,2312607086,0x3285b43d479f1461e5b6f1af4a86e95c4f67c52a,898431,0x2a711ab5ee35a08e8757a381595,0⟩,
⟨0,1000000,104789370,0x1d144ea223854e94ec2a8ff7edacfcec4ebaf79aac5962340c58d,42327,0xfb2a44834455abfb5e60bfb9275573,0⟩,
⟨0,1000000,11331417403,0x6744fcb486515d1ece5f38ed18a6d55b00fa052d62fb60f1d57d8599,66955,0x518e5c06af0c8432aa0e00dfc6608e852a,0⟩,
⟨0,1000000,54801188229,0x4ece8461c62168fcde481b353bdfa669eaad5f598,11601268,0x4fe068d3011328fd6c258255588,0⟩,
⟨0,1000000,23667990,0x161b4bf431533d8d2ffc81664c10d83e3f4782165590,46413,0x1dcebcbb877aafb85a602b2fae598,0⟩,
⟨0,1000000,25019771,0x13b9b31222da8bf3bee5760581acf2576,111905,0x164746b299d47bd559,0⟩
]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def locals : Array (Nat × Nat) := #[
(303462121,314247202817351),
(220563252,7709999060268),
(14189791007,1147693352299),
(137452075361,5066669577629),
(18999998792,479311516994),
(86646982986,0x15fca629a502ab8d557),
(13070731609,116147348785),
(2588649823,7910778),
(65916942648,5714580100487),
(0x8e75e716e88e7c85,0xbc00b954daba518),
(0xa0bf3b4df2f4dc84,0x4d8c18b6653e66793b578),
(0x54bffc63f9acad,0xc6b1d973596),
(0x4684a66cd2b45dd65,0x91794043658651e),
(0x82c1d2d6a7d3b20cec,0x2b546fb44ebb1f319c510),
(0x3703936d6f66dac,0x7275fb1bd15f02e775afdca568),
(0xe4f41ed6f66dac,0x2900cbd3fc4a0fae443e50d),
(0x466f45be617cb7,0x124b048024109901f650153c),
(9995904772623542,0x3561f7f0481d0552),
(0x92cd769f73bde0,0x32eda4dd9793be4c055572),
(0x8b1a868373bde0,0x6772fbc98281ce552),
(0x92ba7f6b6d6de1,0x49da7b308898a6650c),
(0x69fa136b6d6de0,371316175652133),
(0xc9c61ea207ee7d67,0xf53f8d72ce0daca11a110edabfcc0627111515),
(0xb2180d8dc3992d67,0x2e4308deeb1f8a44e2da153e5b17f4549),
(0xc9b0f5b63eee6d67,0x35952f56d974b7790a98c546),
(0xb1e78f50e9991d66,0xf14767c1c02f8367c53e),
(0x189b6dd19e0745ced,0x859de012a584),
(0x3c4132f644f4dc83,0x3feeeec5dc50a7f527),
(0xdc0f58fa3e24e24,0xe1e133f89407634a5e0e9babc7583),
(0x3d6d06f1be24e24,0x1dd79eed508d664d1a28cb8511),
(0x7561fff7651de0,0x24e6fb748a8e4a3b990d8c2b3d2538),
(0x54c80e4fe50de0,0x3473458e6318692595d458b),
(0x866eff3eb6ee7d65,0x7e2b07ecfec73674aa9e682c32a15166051e),
(0x7693690eb6ee6d67,0x318228794510e507b8fa7bed5d356c551),
(0x495d2ae40e0ee40e0e,0x60d4372634359d362bb2265e525),
(0x34a790d06e0ee40e0e,0x31bc98d8cab1186db9a658c),
(0x1b81c8bf8e0ee40e0e,0x1349769493f68bf0d6560956db939578),
(0x722fed06e0ee40e0e,0x3b2f387aad6ade4b00daa4b9158e),
(0x495d2ae0ede8de8e0e,0x104ff8e9664ecb724536e5f89ef0da5a0),
(0x34ad07e0ede8de8e0e,0x24dd491550773b82675c87c517c585),
(0x1b8bf8e0ede8de8e0e,0xd412201092320b63a5f49f3624a31feb519),
(0x29bc73ca6e0ee40e0e,0x77648d46fe818e73bb4ac581),
(0x780f3ef4f8a6dcdb8,0xc3a54fc611ee83eff8f463fe8fdd72e19518),
(0xd0bafbd3b036e6dcd7a,0xf1ebdcf150c),
(0xd7de9d81b3b6e6dcd7a,290494254163328),
(0x3c079bb9efd66dcdb9,0x1fcf0af058efc3e8a50f711d9c7889d8a18a5b8ea58a),
(0x685db1af5eb36e6dcd7b,0x43f62c7d4249d47d87547356423561),
(0x6d8d7ae8db3b6e6dcd7b,0x1d8071bc039e384f91a2ca17139d574),
(0x1e03bd5cf36dedcdb9,0x34ed0bd66dca3349eea23d8d6972511),
(0x6856f5d7bb6f6e6dcd7a,0x185902aa9e1981ec3453b),
(0x37aebddb7b3b6e6dcd7a,0x4ff13150bc62d20d829596),
(0xa73ed952f7df6ad6d,0x2e251800ef02396767b7be36943f45e531),
(0x4c1fed14485f6ad6d,0x98e83e4495e85f42c3ea0bd5cdd7550e),
(0x1a59b94d3f4d9f8d6b,0x6f0c4efb52e590c0c1cc2c92b58578),
(0x231a69f309f84a2d6d,0xa48b5fd696bf6d9bba53d1a7905593),
(0x9e3fe4d3f4d9f8d6b,0xef62749307e97ad11c3b16fa7bc6517),
(0x1fed149db4a2f4dd6c,0x162b4b13e7da1389422b60deea38150e),
(0x2cf8df20a154a2d6d,0xee0560127c7208d813b6551),
(0x10dd53f1f81d6de83,0x68e4d8e57a296b513f10531),
(0x21bdc3ff4c8d6ce83,0xc5eaa7c232590f34581644a30a16bd85a4f91b78852e),
(0x7054ccc6f3cd6de83,0x2cb4d3761e6423732de759d),
(0xffee4a99e7d6de83,0x306f210d596930332031861587),
(0x704c6f3d4c8d6ce83,0x1e801f8efaed46649c0aeb53e),
(0x187463a69f6ed6de76,0x64b6575bcacee92b27c0c2fff9e3980e294ae518),
(0x118d452869acd6de76,0x24bb52c274d3d37dd28cb894b5b0c093be055f),
(0x28ae95f3edb6ee8,0x192e64e2cb61e23107e256524),
(0x34a79f6c8db6f5c,0x5c744842376f459e55b),
(0xf45fcf3edb6ee8,0x5598936076c7ee04c6fcaa9c515),
(0x2fe39f6c8db6f5c,0x20abc3b5371bf16803b578),
(0x43754f3dd5fee8,0x8797e31191801d931776f591),
(0x187463a82d5fee8,0xd5a2dea9cb17e678c5987d549),
(79046864528604904,0x11073593cacec978ab6806f532),
(0x92b503ffd60ee8,0x418e930986aa23ad4d3e5bed652e),
(0x42cb45b9f9cc6ecac,0x54b69189752a1696e652d),
(0x45add167fd0f86cac,0x384530a9eb867ec14393c523),
(0x9efea23184b1dfc3a,4980182537332015),
(0x5697a487169428c3a,0x33c81e6a791ca8e3656b),
(0x74187e1f96e7d0f86cac,0x126e8fb6c87525ea8229a0c08b539),
(0x1535b11a4e89cab04c38,0x2c0fad1d35a7dbf43ba0841f25756e),
(0x37a9641cf72c7693bcab,0x801df75473ed529c4dbc2f6ad570),
(0x3a0fd7b930816a920caa,0x87c66eff6750afde98dc60149f63573),
(0x13e115f317190e1dfc3b,0xce5f2708ab3cdfb161fe6571),
(0x14e05bc4f93475671c3c,0x49fd0f9be34fa60fc0d3348d4502051c),
(0xcc54090bfa9c6ecac,0x2ad624358ee8b309fe857b),
(0x198a80ca2acc6993bcab,0x14da8a35cba4cbc59f),
(0x2a1fb2c892b6032d4cae,0x10a8b2b65cbbd6aaf5e6886647239c253b),
(0x264fb2c892b6032d4cae,0x13a10ffc9fc02666d62c03f3eabb6862524),
(0x70543906a83c46603caa,0x58e2ae35152ec0c3550),
(0xedbb906a83c46603caa,0xd0c9e5760c841f0bc84594),
(0x7054aec7f79c732cfcae,0x24aa6313b4145de1c539),
(0x662a041d5dffa6603caa,0x1187294153f0b066ea1151f),
(0x150fcab0b17292b936cab,0xbb27476a58cfcfa5b63a4510d3eb2daf583),
(0x2c89493317292b936cab,0xb348e654ae3046fab3cc2f976227117315566),
(0x150fd7e3fc5e95bf9ccad,0x831e8625fa1f7c64c673b3c0d0f42a501f78853e),
(0x2e2ccb0c92b628c69cac,0x5f32b7e168d359221c0e22edc4c081a208caab8531),
(0xa87e558615f2c52cfcae,0x647a62208e47f090c9c12cc4a580),
(0x2a1fc18af2af9cc67cac,0x13fe07784e3300d9e51539),
(0x264fc18af2af9cc67cac,0xd60772bbe4a627b559aba51c),
(0x3d91122ec325dc69cac,0x3fb7be636869f725eff393da35a3550),
(0xe0c4a94c57bf7c69cac,0x59a6c7082bf95f995a80563),
(0xcc5e4619248c4936cab,0x425772ae65a94499f8de7537),
(0xd7e8715e5614650da0,0x13b3394329ca1580),
(0xeae250d608975c1ca1,0x96c25b6daa23cdccce3ed540),
(0xde98ae246efdc27ca3,0x82fa05417c5178646534),
(0x1d575a3718947651da0,0x5b4881f0f6de1b72ead8fc2aa513),
(0x812ce3718947651da0,0x36b038899d3d978a350a651e),
(0x63d22a6ff5369425d64,0x22a8de2f1c8f36ac720a4d55a),
(0x9ff96a6ff5369425d3a,0x29f3bc70b3d11354566e4c951f),
(0x17593bd3a0ba8597bd64,0x8e43aff200e604ede0cbf51a),
(0xf99f9215e5b69426d62,0x3f477fa8f733dc820a52d),
(0x1756c7a6facd30426d3a,0xe3335a4f7dc39011dc487d58e),
(0x2ceb5fe381f2bca0e85,0x33f9cacbb614ec34d517),
(0x1afbb97d1b8c4ca3e85,0x124996433f4446adde558e),
(0x1677597d1905a92deca3,0x103d6b8b5028431ee02bb0c1abc6578),
(0x32da532ff6c0f945ca0,0xe487da0076e842789f72ab1cc498e584),
(0xb3bae13e1e7a1c57ca3,0x3d494f87e55dd8f6a5d7a2f52e08ebb52d),
(0x1997d442a6fa1f8aca4,0x1607ded892c8098179b7bb0a5ee9690f855a),
(0x53fd4cfeaf43fa5,0x253677bd73b045180a2bf1325df112642576e9e876a51f4d1d5692556),
(0x521d4afb1f62fa5,0x6877905d7031d7ebd3d26b96b89e50532),
(0x5454a2aa4d4bdf8f62,0x2072d21115d9a04631051e0889d839cef9957e),
(0x4a2a89d4afa4df8f57,0x3fead4576016f71f6d95bf96557),
(0x50fa97541d4cdf8,0x2ad040aaa64a4f069e3a6bc8fa4c523),
(0x17f7fdf8d31eca1,0x3f105e214aefc06e22d66cd3541),
(0xf9fe93f25e53de8de8f3c,0x24f8e6992a1b3bbc4787506df85e33f56c050813a37721d259417f96f880201ff5360b578),
(0xf4ceebe93e92e53e53f3c,0x3aecdbb626d0817f54fb50405cd5d7abca8f1829274faaed8ea561),
(0xe49eebe93e92e53e53,0x135e2a61f88eced7cdbf823f59e),
(0xeebe93e92e5be8dea4ee1,0xf28ff76add76d2091a92c89d6dcd3f5b5fa3df616c958b),
(0xf4cef0f34f34e92e6f,0x930c0c0aa33afb0038326c525300e6380b04b089c55a9443e1d159d),
(0xef0f2af34e92e8dea4,0x588dfa1ab4217bf9703839e63507f99ec4893a510),
(0xf4cf10f34f25de8de8f60,0x855d5177f0b27d9ddda7a2587f923b460f5881baef5a47aff118ce354d911ff140a69fce512),
(0xe49f34f34f25de8de8,0x153ca5399625b4b9b6cc1f350e78784f8563ce929ee47364857b31ea53b),
(0xf2af34f25de8de8ea4ee1,0x5361b2aaaf17b737532f922a9caa3a6803f2ed9ef31e86987a07e1aed555),
(0xf8aef0e93ea9e53e53f1f,0x1a0777de67d16216ea4a542e41a87614222c0e5245d54d),
(0xef0fb9ea9e5be8dea4f1f,0x1b8731fd62ebd9543cd344b070b4a4537c1533),
(0xf4ced1e93e92e53e53f3c,0x1b7f99bb67725e90c14214624d74dc7cb0b9452babd7865ba29e052a),
(0xe49ed1e93e92e53e53,0x24273e0c3677de0622a4cdef2954b),
(0xed1e93e92e5be8dea4ee1,0x1c4c8788336ffee7764cdbabf805086e872228b1c3b54e514),
(0xf8ae93ea9e53de8ec8f3cec8,0x9b4c2879f47949c0add715057d8477667d2ede6fbca649b293c61f0c84df5f451a),
(0xe49e93ea9e53de8ec8ec8,0x2ef83f0076c56b405adb50e00abee1c3d457d),
(0xfb9ea9e5bde8ec8ea4ee1ec8,0xc1b9e041f85956aeb94866b0397c67d0a31e61bed46b0b545),
(0xed9de7f25e5bde8de8ea4,0xde6b655e4c233050a0bee5dd1523eb4e478589),
(506100708330787,117458441487),
(911745661410596,224647611696),
(315516344520468,0x8043202809479536),
(0x55161ac42399e4,0x1e11d4e4d105776c56e),
(74347245054855662,0x145f3f050086b1ac82b50f),
(0x195b7eb1f93f9f7d77,0x2b1cc877fd4eac9c2b94303235452fb512),
(0xee42e875fbbbde5,0x335e767619751a),
(0x3b2d65d7b193e4d56,0x2cbe868d3bffc6755e),
(0xb9ce10c5ce03e4d56,0x66f74ca8b28ee0dba8537),
(0x3b1981901063e4d57,0x625478068cfc4d221e594),
(0x6a4e71c29e9e8dd58,0xe24a59169e0152b990d9354b),
(0x12b9592947bb8df7,0x1600df99ed56cb3c529),
(0x3ab9fd1544bbedf7,0x1600df99ed56cb3c529),
(0x1e160bd6e65dcde3,0x66fc711811e70c0539),
(0x4b4045fea31c85a74,0x1953da870fb79260d521),
(0x3c193da75ebbfde5,0x74ee8aa38598b655b),
(0x2b0b2ff98507b9a6c,0x9ab3db9bda5e19e262b567),
(0xe1c09f1e16e23ded,0x57c0776b5e4a048aef389febaaed57e),
(0x40384fd70bdacded,0x9dc0a5b1d446e2964a97871a25914a598),
(0x1a74eca604934cab,0x329d71690885a5f153298198577),
(0x29950fac782dafd2e,0x16fd54bbcae852db485fc0b83f16a31f95530),
(0xd3a5cc968c55cad,0x123751ba1a11fc476a90b41559),
(0x3923e1e7d38ffac2,0x48f508f6d637b175eb5eceeae8758b),
(0x1014d4e9f2e08ded,0x6feab042a9e48872f70fcf546),
(0x351930534c68caa,0x68f93164de818cb9c251b),
(0x132703177a2da4d2e,0x47ec4a685457b574c4da4ad44568),
(0x47e5dfc9ff3dcf9,0x20bc710cd067a564),
(0xdf4c8dda073dcf8,0x111dc46fb85d6513),
(0x67a7d4e9f5e16,0x156f1d66969044e907512),
(0x64956e7a01e16,0x7149c2345e9700547),
(947410119360022,0xe2418618b703758d),
(0x605c1259f3e16,0x7149c2345e9700547),
(0x59c1f3fa03e5f3ecf6,0x4b8aab7876db3d36c0fe01beded66159a),
(0xa173df89f4e5f3ecf6,0x4b8aab7876db3d36c0fe01beded66159a),
(0x633e6de9c9f33dcf8,0x175aa2952be9911056f),
(0x14f47727999fbe08,0x2831f07a0a0e8d151a),
(0xb3839b4669f6e08,0x2831f07a0a0e8d151a),
(0x14132f783d9f7e08,0x2831f07a0a0e8d151a),
(0x1e00791a01e5f3ecf6,0xab4f587d7b23b82221e331c68d7c2534),
(0x100dfd550a9f2ded,0x4751ba5a233ee22146598),
(0x103088e19f3e16ded,0x1deb624ae1a6bdd0689cc7a30560),
(0x5c06ce27aa02ded,0x19995085b6996c2a7d60c58f),
(0x5c250a2c64f49f1,0xe35cdb2a776644572),
(0x290685bd08279f7,8810682307036562),
(0x4513504993149f0,0x850a2dfcca8ea9476d567),
(0x2b15471beac6ecae,0x45537dd226d1795a3155c),
(0x83c0c8ef9f68c6b,0x1409a682cfcf2911f8434a565),
(0x42ebed83d533c3bcab,0x154181539fcc0b09a5f82956d),
(0x9398bfdf5fcdc55cad,0x22d6edfe5c11b0bf67e776c579),
(0x2ca915c61252cac,0xb2d4d80c3580),
(0x1405096660beacac,3978892571),
(0x9eb12b9d1f1ecac,3817559375),
(0x38610ffa5842f0cae,0x9b1c3d05018c0586645cecf0522),
(0x267ce8603584cab,78092194911540),
(0xea7de17ff1dcad,0xd51a8c813521),
(0x8576d6afd212c6f,290926777222496),
(0x843690536212c6b,0x2c1c064bb7250e),
(0x78465f46cbeb624caa,0x1b1b3969eb2922059dbc1951b),
(0x2dd2a9bbd583fbdcad,0x23c3c35fef5fdd98a6cacf536),
(0x539cbf76edbdf67c6e,0xda677821a5c0ad0669a4c18a2c589),
(0x2fd373e1994c212c6e,0xda677821a5c0ad0669a4c18a2c589),
(0x2ac3acde2d3251cae,0xa5aaf9b2554c),
(0x1048c6bcd57250cae,0xa5aaf9b2554c),
(0x1da8af1a7e0a12c6d,0x11f297ab68536578),
(0x1d7d626e2fd4bcc70,0x11f297ab68536578),
(0x1651c17b7f585cab,0x1f76270538e8951a),
(0x21752d083d5f763cce,0xcce4e67672bb5e9990d7a7f59e),
(0x6e41795519192b5cae,0x16f390521f11d961cba9579),
(0x24beba54f48e2b5cae,0x5c85c58d9bc7548),
(0xcd9b1725d3a9655bb2,0x41fcd5cf57d09914778bba7e555),
(0x24c2387585e65e9caa,0x2f81aa95642df38058e),
(0x1dca9084c05735aabb,0x4c6c2747b1b625a69836953e),
(0x217ce5a6bcec6dadded,0x1b651479ba822ef6ff67b3fbd5a82de510),
(0x497d76fe7b91f6ecac,0x2106037d0768dca056c),
(0x33735efa75b44bacbb0,0x93a1dca8b4cd342f48b9387982c516),
(0x6e4a5655948e2bccaa,0x4c78ef01c2348557ef252b),
(0x14a627a8840c753bab6,0x45596728a35127eab325fb693577),
(0x7fd173f86f2ed28ded,0x1c4f40c865fac34944d76165587),
(0xeeade5a31484d26ded,0x869877b71183f6bc3c028f5a1),
(0xbf7c7c6beec6dacded,0xc4dea432b45b2b3e8fb852b02b3ed898579),
(0xb9cc382be6c6dadded,0x2b9520d52fcd30a6e24f41c270e245b51b),
(0xd107aca319d9d27ded,0x535cc7ab30d5dc82e458d94550),
(0xb2ae5a6bd6c6dacded,0x23bcbe68b2f4b183548b55f47b724b7458e),
(0x45db14854257fd8d,0x55b41fef66dd42532),
(0x75940d633cec6d8d,285769510479171),
(0x25660c1a0f57dd8c,0x90b2f10cd95588),
(0x42db148542580d8c,0x55b41fef66dd42532),
(0x2c62055460d2337bb6,0x2bebcd3336e7e0bf5c2ab561),
(0x8b3e63f0d22788dbb0,0x2d8414c026a764b967a7eb40576),
(0x14adea43259c759ac1,0x4e1910987b2d2d17fde87c4e2571),
(0xa9d78e1437e577ac3,0x8c4083f8eb9962f24e92fbce5bf52b),
(0x163101fb7cd2337bb7,0x2bebcd3336e7e0bf5c2ab561),
(0x459c76e6277cde2bb4,0x2d8414c026a764b967a7eb40576),
(0xa582f5b9e8d668ac1,0x4e1910987b2d2d17fde87c4e2571),
(0xa3bd50143f6cffabb,0x8c4083f8eb9962f24e92fbce5bf52b),
(0x3ffd42ba31484d27,0x3af7c5a5d6b023b573),
(0x1c88275f869d9d28,0x4b9dfb9a81593),
(0x2fee6f12319d9d27,0x2ca68d748a04da4d0c56b),
(0x59810b84dbf2fd26,0xa2fb6b9a3c9e538),
(0x5ffbe9eabd6c6dad,0x56a85089ad048bff69655c),
(0x2abc215ec06c6dad,0x59db02aaf74f2752d),
(0x47fba9eabd6c6dad,0x1b7ccb6c60db103fda61d155f),
(0xb7d135fdc786f67c6d,0x5726979726066529991f545),
(0x592ec1d3d1355becbc,0x9a8b05114f60caa84b934f47dd65a28a76a14584),
(0x39472d0d7afae32ded,0x4e228a035acd90328613e3ed695bc82ad0559),
(0x968067d5b27cf58cbc,0xa9f598e9af2e5ea7e03a1ff18903e1c58a),
(0x55c458aae27cf58cbc,0x4997888225cc9143f339f4fda661e59a4de19f6535),
(0x11a33895df53c7dcad,0x12d5c035855c0ba90759e),
(0x8ac51dab1d0b085ad2e,0x7ca490bc31e7264e90dc777151e),
(0x11a86eb79bcb2e4caa,0x2283e1a5cb057f4786e758f),
(0x8418c50c9d5d268ac0,0x1686e71376fa2269ea27da52d),
(0x3d3e0f462dbc212c6e,0x290173be4a25c4a24c5578),
(0x56dd3c1c7554823eccd,0xa2a013c1ad02a9e7bb415365d752e),
(0x3d74cbcc00d8a12c6c,0x6787925cc153eedaa2c27dc52b),
(0x1a822d48f087cdb3abe,0x3b9d067c239b0f9599d1d93a541),
(0x1893062da4af7e69,0xff2f8163113a1175d9559),
(0x3258967a6f3734d83,0x3448ba50902b1857703a540),
(0x23fe77ee57af19d82,0x541a8a00e977440d9410526c83f15a2),
(0x10068c3257ef19d82,0x2cdf7d5f61f151326470719f6594),
(0x1afe5fee57af34d83,0x1297d7c53f47c34bdd5d9385eb3b9546),
(0x1a3193a9d7e734d83,0x9eb94165f56c35a3a5328cb57531),
(0x3860fc9c30ca3e69,0x98c5596d239df85f554),
(0x11f0e3cb82af5e32,0x1536314fd30d56525f551d),
(0x157ab0d84faf4e69,0x1f684ef09f90d279af47531),
(0xe0b05e16f3719d82,0x3334b969d4fc344df9f8532),
(0x2c17867a6f3734d83,0x1a245d28481566ec26c696527),
(0xe0644bad7f719d82,0xb37df57d87c544cb89197e751c531),
(0x1917f8ff57bf34d83,0x69d0d643f8f2ce6d212874de7db561),
(0x1678064cdaae333ecc2,0x370b0f722ea598b93d140a544),
(0x46793679dabe6b3dcc5,0xd68a545f4c6825d5f8dac3552a),
(0x4a7ed5d91e5393bac0,0x466741204704011d3cbf2bcaeb50e),
(0x593981b37745577ac3,0x1ba84c369e56b75443d45477198593),
(0xc7b9184c3e84b1bccc,0x38e285d935f0bc0f2683d1531b07f254f),
(0x27a39febb80ec893babe,0xada79969d42c06d92e64cb7889a9c3567),
(0x116b519244a5d2f71bcca,0x11a1af3094695895b3517b4e1c072fe1b8f582),
(0x12679d379830bfcf7abb,0x19b9c6a2e49d8d3ce78d36790d750206c55d),
(0x211b12c4b3cc5b660ac3,0x23019bff02d4c3d2b3589090567874babc8529),
(0x3bab5d0904e16a2d82,0x1d12d51cbef41b5bae037f4754590),
(0x12fe42936c806a2d83,0x202425a0bf81d37727b0694085e95452b),
(0x1ffe15080c7f6a2d83,0x601bce41a35551c8095a36f9d4eba1c61e9587),
(0x1f0b5b32b729ea3d82,0xd874ae282c19bf3a4310546fdfbc71e55e),
(0x14e18cf77a05f17d44,0x179d5f6f79b18451256a59d),
(0x6a511ff4f958fdd46,0x2dc83a710d853b36c78105a0),
(0x7f48d5a5434e52d44,0x133ae4dd202d21b85e0675255a),
(0x10a4c4974a366a3d82,0xe138f76d2598712eefdf274520),
(0x3441ced022366a2d83,0x1d12d51cbef41b5bae037f4754590),
(0x109f261644806a2d82,0x202425a0bf81d37727b0694085e95452b),
(0x1dbd9baa2f296a3d82,0xd874ae282c19bf3a4310546fdfbc71e55e),
(0x35426dbcc9bfd473dcc4,0x362cf58434e7c4d6c9207f71c554),
(0xa70c5b2e99bed473dcc5,0x3b40624e0771860abad9fc92e85f598),
(0xb095110a037410c3ab8,0xb43f6ae1e6b23142eff5d3e512d532),
(0xd37eb9c962caa759ac1,0x143b26d5860ed460a92354556ef897588),
(0x1d96a4fe5deb2f71bcca,0x33f4e00932e6998882ae12fac05727457f),
(0x5cd08553b179d9f1bccc,0x2d12b0bf868b2d969b9c07f5503ac48535559),
(0x626e03dbb53e2fcaab5,0x41c3be36fe4808d8ba0e692c949ee568584),
(0x996182150f16d46ded,0x628854c9c7610c3ecfb6a2aeb9a17541),
(0x11e5e6486d46cd46ded,0xced9955f436630dc9b016f39290517),
(0x998cc4dce8fcd44ded,0x277a087598fba492116e8a644621317bce6f516),
(0x6d382592f3a7d45ded,0x52df33d7aa4877d8db3db60b641f28d517573),
(0x1ead10e41cb0f58cba,0x43a7367e6253bc94358bab389ff0be89a651b),
(0x39485f5efdf88f2cbc,0x27b7a26ecb51f635fe7af72d174ac5f5e595),
(0x1eb344c851cf8f2cbc,0xcefbca2e2acb8dc186cdbfb4135b8790f44e96e01526),
(0x4e8c4a5f286c6d8d,0x1024d7a3cee1670157b),
(0x2a12d643286c6d8c,0x5465e110333bb542),
(0x4b590a5b296c6d8c,0x1024d7a3cee1670157b),
(0x531bdf7b7c606c6bb0,0x9282599dc3aa3c3aae997587554),
(0x957e449b7e2788dbb0,0x97dc90d584c638cd256745efa11527),
(0x23fe7b57286c6d8c,0xf483a66c115fb2fd53e),
(0x1006882f286c6d8c,0x5465e110333bb542),
(0x1afe61bf286c6d8d,0xba6694e0c4bf755f0a3558),
(0x5a7e2b0e0ffe55dbc,0x41f6628503addc5417fe5dda6ac9af43543),
(0x88411e0270958fb,0x7fc1cc43d080cb44af42459e),
(0x12ed99de974766e55dbc,0x14b574dc19dd2e4d1a708b0156e01547),
(0x97ddcedd99e865905,0x10336c5e2e8581d7463568530),
(0x42ae109a6d5c1abb16,0x1c8dfe4a0f89094b58570),
(0x261ed5b51a424ddb19,0x1c8dfe4a0f89094b58570),
(0x132c63813c61b9acaa,0x12335a9f60a4eea9c2514),
(0x3c22d7767bdeb98cab,0x12335a9f60a4eea9c2514),
(0x131ea2b36038b9acae,0x12335a9f60a4eea9c2514),
(0x51fe602fdeaecdcad,0x12335a9f60a4eea9c2514),
(0x168d1b6197a1038b9acae,0x10907b7b4bf0cbab54e),
(0x72b7fdc4fc1472200caa,0x20ad740ef03e09408539),
(0x1f740181caabdeb98cac,0x20ad740ef03e09408539),
(0x2658cf4b1ad9701fecab,0x5008cd423531556),
(0x7866d66646dd05867cad,0x5008cd423531556),
(0x264bed42bb4fd6865cae,0x9de37a6a01c6c521),
(0x44deaf73519578531cae,0x9de37a6a01c6c521),
(0x2658c71088ddca201cab,0x10907b7b4bf0cbab54e),
(0x7845e6a8c1b309b98cac,0x10907b7b4bf0cbab54e),
(0x263d5466d87f11ecbcaa,0x20ad740ef03e09408539),
(0xa7b3f5ce13309b98cae,0x20ad740ef03e09408539),
(986432568428,29716354450),
(0x81f1ad0740d05,32802346350),
(0x1437611cf56ec4d88,0x1109c1664e1034f89e0b49cbc568),
(846105084050411,0x238070796407564),
(4654820356738026,0x23b5205eb4e52391e953f),
(0x921862c212c6f,0x25ef6eedcb7546),
(0x79becf1bd0740d04,0x3856bbcb5f48f576),
(0x4f9f76027bb48,0x5f8a66889f0c325653a),
(0x503c27bb4f40d04,0x17fcb023ea4f58fd0d52f),
(321267529473005,588002574890310),
(0x79b1cd0adadade,4065326448),
(0x9f6966d69be8,0xf73c27a304a54f53a),
(7413162054441691,21762596083017),
(0x40a442a1b213c7c,0x1376318e23dd5257ba950e),
(0x2efca432d35e7d97,98970235602296),
(0xe9e1414afde6d97,0x464b4da0fe331564),
(0x177dbba6bcdf7d97,9606753338698),
(0x34339e1137a14c77,0x13986f22793d6588),
(0x26d007588c83fdc02,0x137bfd5e9c2545b50d),
(0x1ce0e8c3f95ebcf,0x6bba5069a56cd3541),
(0x19defce215b88ac05,0x7467540d71d518),
(0x28aac0a6a1a8e7429e2,83037895650321728),
(0x19db0558fe91afc01,0x26ee73bc255fbab546),
(0x11f8084ca8dfa489db,0x1b6d3ca49b8e599),
(0x241a2448ce98d2f,1061864777),
(0x2e96eff5126b82,0x18a97429df44455d),
(0xcef7b06decd21c06,0x6166335bc6533),
(0xa2eb8d262061a59eb,5670264),
(0x292163c9ac0b81,0xaf400764d03a1584),
(0xcf13f6ada3ad8c00,0x2982010df16a6755b),
(0xd36e61384deb7e9de,757650726),
(0x6061ea1373efd31,0xb8d7b81206e4511),
(0xb12c6221112b58,0x8a9b7cf1f0738515),
(0x2423c4a33a7c3bcf,0x46032d4c6396cc564),
(0x192e2c8a5f5fbcb,0xbdafa8457f7a578),
(0x4845a7438779bef,0xfaa6b6e654a),
(73023950608112616,66399462776),
(0xcbaa4de0926b86,15543178531),
(0x5bc0b658f8db83,361926800777),
(0x2dedd965f53749ee,0x683790b91bb583),
(0x5cf1bd60a7f269e4,2281022985608),
(0x24a3fb1a31d4d9d8,73278869652802),
(0x6c88fc1387d2bcf,48079524218236),
(0x3e189d7b8b5fbcf,0x42a22c067e50f),
(0x908f77b46fd2bcf,0x25b7481e02923597),
(0xd0837d9695fbce,0x1445b6c35cb3c6c595),
(0xe74c26ebbe7338bc9,0x9dc2802c39598),
(0x1e9d8003c641c06,13142132088),
(0x1dbe5b760f66c05,0x9f29afb3e538),
(0x5969b0c8588bc02,0xe88646f2d510),
(0x526dbe67f1b4c01,342508103045),
(0xfd8186c785d4a45,0x711a68d0fb224552),
(0x10f5aac9e567fa3c,0xd45c97785ad37f537),
(0x4c8a1d9307fb27ea4a,0x2f26d73ac99d7d2d37d001592),
(0x3b67fa509625d29a47,0x8c2d9285615e051e),
(0x20d45de631d9483a4f,0x12b26ea904174055c),
(0xe393cfb4125d29a42,0x6862cf783aeb4370517),
(0x189ce167bff5c83a4e,0x12e2f8f18a24fec53a),
(0x2c8cdc3db2bb27ea4d,0x4813abe736ae31db0e057b),
(0x18a2f6506aa072ea47,0x13051b3a03b1e0cfb650c),
(0xdd19b0e5d507d4a3a,0x23bc9592e5b45b1a35f7a7563),
(0x49fa884f170dbd4a45,0x8eaf781890c3b84f7b5b58b),
(0x57740730b1a567fa3a,0xe49f054e14080ed97db583),
(0x2fdfc18a84718a47,0x43172afea1e31f882db70cdd1b1a5355c1500570),
(0x2760ee8960e6da3b,0x215a502899e630cddbef26677ac6cc550),
(0x4c5f53009c711d5a4c,0x6b271cbb6fc4a186055b),
(0x93d2154eb6e0e6da47,0x7a3ff7658a8672c0d19a475786d4dac585),
(0x17bf2f5e1258c80a42,0xf5e1961cf5dff5b0d070569),
(0x189cddfefaa307fa3f,0x864ce227c4460e5a1),
(0x262fad081f3abd4a41,0x5140a5db0b5ff44543),
(0x189f502aa54dbd4a46,0x34795197951b599b0a545),
(0xbd850966850129a4e,0x1be6d097288a2b4c91e587),
(0xff8f54604718a3a,0x6e1707647a37379e9a754c),
(0x197560f8a806da3b,889506357716286),
(0xff6f77f27fc2a4c,0x6c3ff9183cc730ebbed95559e),
(0x3139c2e9e0c4718a46,0x497a7734724a4c6593),
(0x65d468605b64fd5a4c,0x2e16725b7f3d7ad050c),
(0x314608d47059c6da45,0x7961e43db78cb2abab50c),
(0x189cde0808e3129a4b,0x15875263389aeb7553f),
(0x17f57690a072ea46,0x11f22c5d8dad13ae38255d),
(0x26300f154b283a4b,5213676316016),
(0x17f4bfe5f5bd9a3d,0x3cccb5a1dc8f68314887b570),
(0x49d6a459612ebd9a3d,0xbca38c36a019c5a2),
(0x85a6d96d08107d4a3f,0xe9189c09cdccd5f6158f),
(0x49e9076d9a12483a4d,0xe6bf563378982ea2515),
(0x24eb4e50963b27fa3b,0x2a60b97d39c4585),
(0x1275a71dd12a6da4f,0x9fa719065b42f816b3dce0b366564),
(0xc605e4141c3a3c,0xa1b8d1e97a23e57b),
(0x9c068764fd5a4a,0x20188d4cbca9fe756e),
(0xa50acd67885a3a,0x39fc3776584ed55420cd552a),
(0x3d2b40969cda4f,0x874eb680c748a074ab3f52d),
(0x80bdb2a849078a44,0x129a6ce1e8876886e428d5484950f),
(0x39c1b72f0541c3a3b,0x8542a7bd2f6b04ce54522),
(0x2d759002df752ba3a,0x2313559a5d3bfa20a552f),
(0x3029c612c2eb2fa4c,0x2d9985aa71a0fdc3c7f27c12f9c5555),
(0x13c3487a350c78a4b,0x1da2a69470325ba3e108903a55a),
(0x1ce0dd01837b17a4c,0x4caf5552e27e9f4fd543),
(0xb5e8d9b40fb2ba3b,0x1892955af555ae12c153c),
(0x3018f43c3d972fa48,0x3e5ec1449fd86c0f286ea3e08b250c),
(0x569d3009b8eed26,79787379),
(82449579520805858,2376566334866),
(0x41ed4be84b1d9a3d,68781382),
(0x775571b2bb27ea4f,508208559385),
(0x81ebb1ad7d69dad,8394958197),
(0x4203ce341252ea47,20666052572563),
(0x3ca5e379e5d29a46,0x2b8322bb003537),
(0x185c30ff57d65d83,0x384b20e7895a754c9519),
(0x1d02aab543efb50,0x5ae8593bf8a541f7),
(0x1cdba2d17a0885a3a,0x61ba92f61dcb5330594),
(0x1beff0e4f3b23a3d,0x9d8c0963bfeabf70452d),
(0x1369ada45c684cb4d,0x849653278c354274),
(0x2e7bf794c5dc678a48,538811731694949),
(0x6170ba4ca0e3acf,0x6ba8b9787a53f),
(0xf722e7ee3e318a44,0x3466ccda056593),
(0x2f0df966595b2ba3d,0x45b3a3bb11d90fe555f),
(0x12b56ccc1b2d3c8b,0x39bd83fea92b5d014c4a598),
(95564963220790410,0xe9a12c07af2cd4549052a),
(0x784cb62c169fadec,0x62977e0c247a2e91e936bab79b095a2),
(0x1d636d26339f3dec,0x11f7b1acd04820fd6645ae9a2a527d2454a),
(0x70c16a113ebbdbec,0xb032b71d6241e44b8e580),
(0x9b35a7b3f3bdbec,0x19cf2e4af97a69bf5b57581),
(0x190ffc46f5320a00dec,0xe926f1565cc393aa6a55e48e357eb54d510),
(0x620e3ec4881e9f9dec,0x4db7a5c774414d69a7a4ae1304583cb7cb8586),
(0x12d25a344f3dfbdbec,0x801ccf3dc5bd2f92ab459f),
(0x1baeb822293efbdbec,0x12c40a2a385e0e29b2f7c590),
(0x70c256f5320a00dec,0xf3bea85ef5a80213f10fd98a4409b12dbfb1513),
(0xab00a521149f2dec,0xd1246e807052b13da7127193921231ca1767895453c),
(0xe1832644501dba01dec,0x946568bb1ffdcaf25697ef220dfc37f5f54c),
(0x13be526caafcc9fddec,0xa34c551786fdb62a95633254ac3764ef2d0b510),
(0x4b2ba9c6ef5b09f0dec,0x34e87ef35516834ac5d0dd28d13f9582560),
(0x68637dde78c29fddec,0x1978c8195e64a6cf204e78cac8aaad7cd5b51a),
(0x3860c993123c79f5dec,0x88c4d0023f5b9f44d5ef67fdb1550),
(0x4ef96bb634eb9f6dec,0x952f4655a864b6bd51b1daae8591c58c),
(0x4fbed1b9836bebc1bc87,0x13264e2fb0556b536),
(0x2414e4f2dcffe0dc53c8b,0x1c0b15a3a2fc2c6a735529),
(0x14b4b5605a504e38fabc,0x1b20eec4f04d58559b),
(0x2f94bf6f16f50cdab8,0x4417d373f84cee6ab40a208f719eba7739585),
(0x67d5cbb5aac8b32ccd,0x3eebdfd678d3bb22628865b42d57bf540),
(0x31b2f9441e132d3ccd,0x23ee343ed03c7289eb817d4017a3c59327f21e568),
(0x159190e7bbf2edeac2,0x3eebdfd678d3bb22628865b42d57bf540),
(0xdeac339f08a13abf,0x11f71a1f681e3944f5c0bea3f3bbfb2fdd458559),
(0x15241213dda311d04ab7,0x21249f3b23eb2c295e476188d0537),
(0x33eae60f78ddc8b33cca,0x26baada0f71bc8e4acf332625754f),
(0x212b23c45f9f2a6d3ccb,0xdac40d156abfbdc6e2df0fed1a99561),
(0xacc996cc4586b757ab6,0x3412a8e9a24c148ff79b88d6cf259f),
(0x3f05ad9b3aef2bf5aba,0x5bfa5320861764757a79be0f8d5d54d),
(0x1626c89724edeef4ec8b,0x9c43c6d68f7ef56d571),
(0xa05dc127601c742bac88,0x35484667594655b7c23a2f531),
(0x5c174dbbf14d9edaac0,0x5c40fcf1712a5212e531),
(0xfdd455401294f672ac3,0x2abe1ec668ec39acea210fb3d521),
(0x229c98b89c11c8b32ccd,0x35a63778befcd93d0a2dc4e54f),
(0x1092394ebd3db62d3ccd,0x9a361ea7f2357cb75a73739cc4d528),
(0x7306831881c2f393abc,0x48222c775289befa2edb1faf52b),
(0x8f92659ca8df922ab9,0x3905f730c680b0554fcd4dafc4d59d),
(0xb13644c04807e5b4c8a,0x835e474d3994a086056d),
(0x47461c92d9ac91c41c8a,0x65e7fef42e00bea914534e510),
(0x2e0ba650c623738fabd,0x4d8e45c687b665a23a542),
(0x70d75f7c085e4a31aba,0x51bf953f386111d1db7ff5220579),
(0x114e4e967c11c8b32ccd,0x5403de8af9535d192fb47f258544),
(0xb0bf2847a989eed3ccc,0x21b97ba1bfcd5c774bec6bbe0162577),
(0x398b25db488a7b1bab4,0x70f624c375f34fff72e4a000df520),
(0x84e8b3994f92822d8c8b,0x20d36f050292bf292f3857baf7e51f),
(0x1e1197d1556d7f593c8b,0x3d7f7a8835851acfa16688283f058e),
(0x11445dbc6d9603fddab3,0x5e2ad9dcc97ad37e2cd9a755c),
(0x2f91269fe4d4392babf,0x42b4773d6b910b213df3a5c4d697589),
(0xed5664bf7c0b2733ccb,0x14d0d4053af316144b5476e82ea254e),
(0xc702e9d645c41ad4ccb,0x4912ece2ee80c2ece03888b35fdb3e67a56d),
(0x315e2d982a193666ab9,0x2affe87491cfb09d4d7d05c4e293c573),
(82306977457421732,0x47464aa4f4fb2cee95d98b7db58658f),
(80312892802645412,0x2137a62069eac749070d62c55f8e8993b577),
(0x35bb83dbe2ada4,0x373aead8826eee602e78926593c534),
(0x7e094bee714ed7daf,0x497d2a037e30585764a662d7f0238a22a80150054c),
(0xb3835297dbe2ada4,0x54ca93dab8e689cbcdd5389f03023b545),
(0x6c13f698f15ed7daf,0x32a5b0acd328f0b72df9a55c052850ddc4357d8517),
(0x1150584974281c8b,0x5a81d1215c5e76fd77fe8523),
(0x455adad32abbf4ec89,0x5a604d28f64905782027032e8759f),
(0x11ecd7aa2aadac53c8a,0xf812a30b723edcbe27cc522d03707e07b3d514),
(0x1710e93cfabbf4ec89,0x26e3a135e638a3d58787db4057519),
(0xf5effc55dfa75edc88,0x2f71635df3b32b051ff90ee51d129502148525),
(0x2728ea31e4ae4be04e04,0x1ede5c60623129f9a6a20989e00acf154e),
(0x4c12b95ed1affe04e04,0x19d326799db3adccfe52842c01ed8d96529),
(0x273179b7a194ac4acd26,0x47487e3a86d2c28339fc8703c81554),
(0x21a09d46d7df02702dac,0xe9ce64dec3b85c486fbbe2f0d32b3e54a),
(0xd121462f6ea01a01d27,0x2005c8a0bbd60dacbfdb8736e550f),
(0x177dba32e24e4be04e04,0x375e4be68d5b347b44abbefe54529),
(0x8f9c42497cafae04e04,0xa1726ba8976db528e80010630287c51f),
(0xeb457bcdcaf75ed7dae,0x1b5d734919d983836dba1ba6ea17d569),
(0x159d9640b5ff75ed7dae,0x2a8e64fea4c660e0d31ba0e72f769ae82e542),
(0x1275b54277a1cc281c8a,0xdc547cab4854f51e),
(0x85d7df6b22dadac53c8b,0x1bd2d40ae1af7770ebd576),
(0x4c9ef6608c96029eabf,0x14dfaf4c6f1619859d),
(0x330e747c7fb6041beab7,0x1cd19ccfab49d864e2d698a51b),
(0x8475b3bd9dbd60c33,0xfe105719808414c952867752f),
(0x180da54b143a92c33,0x3a88078f12d01c93c37e6e539),
(0x844fa629e6d1f2c36,0x217b28699e2bf7a70329163a82fd51f),
(0x33cce455827f10d9d7,0x2b9765691967992b0e8ece89ac1d54c559),
(0x2d707e16233564b6d39,0x60cd785769d4e3eda4b944bcbbc3577),
(0xa4c5247f7fd43f7d38,0x67e8713865be592383281270583),
(0x87895140207413eb56,0x5c48e0189001e8577),
(0x5d8da0fe68dccb7b58,0xb093c993eebf481477552),
(0x189cda18269a05e23e01,0x2de428c731c3c7f79c1651e3fb1547),
(0x593cdbcda7f7cbe5e00,0x188b77acb2bdf494b3d1a52a68556),
(0xa3a41e419669491abf,0x64f8e576ae8a18ec0506e564),
(0x2eba98f68016658ac0,0x2196014be300d3ae0025aca86159f),
(0x3c18ff7f8a9d8d9c2d79,0x2833b69639cf141ee3da8b1537),
(0x105ea19794b174e00d79,0xea08abba851fc03edbd7a6938353e),
(0x3c1b5a59e239fe9c2d79,0xb5aef0531adc00e7abb2760b5902596),
(0x12f59b48542b677cbe9e3,0x2b3c4cf7186ecfba902dab7d67fdc7523),
(0xaa4b90059d5bc22d79d6,0x13b61ab481619ddf09d59870cefca98588),
(0x82f4e26937f52dfdd79,0x6f668ad5cc9cedb5b5f810dd556),
(0x1f752e66f585af59c09dd,0x987f393c2a555c9e26020951c19756c),
(0x16895bb86b39ab9e0d79,0x10dd6f532cada40fad378cd4b7156c),
(0x5b1eb56e73b3a57d719e3,0x9398bbf4c97676a4d90cdd02ee441ca0546),
(0x82f4f18f8d107dfbd79,0x490680c7c37f1bc3ba17c896d813585),
(0x50c8ab9c512a8d55c9da,0x12ff0ed7eb65b59b670de594),
(0x1685e7107c4c539e1d77,0x11ad606d17a3de3bea342ae26b0097bd599),
(0x26209361a623641aa9eb,0x429b5aab1417f428c1036b48a32511),
(0x574dec454ebb28a6d77,0x4578c0950f81ace55c2baef57c),
(0xdfb30d98b251c49209ea,0xc3c240efbc19a2efb42e5153d01b52a),
(0x14084f358ce4a946dd77,0x1cf7428502f44d0bd66c771d58d),
(0x287ec01ae741b9d4349e2,0x7c6058cc3054c02c1b68b085bda0eb08516),
(0x574dfe26e0218dfdd78,0xb7adb94965c44070ea4a2ad8c3053d),
(0x35da30fbf286a2df99de,0x32e894e04c6581fcfb9b5f3557),
(0x25dc535255f5201aa9e4,0x752d3c667037bfbf3f163a1aa889951b),
(0x9fac7bc13716fff269e3,0x87214c3cbf2a1e0bd7f9ee73a8437334d545),
(0x417a712f2952aa0fc59,0xc0b51741f1bc04307a456d),
(0x53e3252defd4e581229e9,0xfcaaf03b4010902685ae2818e80d773b74538),
(0x5a257f3f4ff974a6c59,0xb35ee9c5e3155798fcc0d5d59a),
(0x97db5add1b67be1f4a9da,0x1dfd8fed2a0b2cc3a578265cdb9f2f825a8a63586),
(0x417a866ae50b920ec5e,0x6d3a3ecc80b74dc4c86c4d54a),
(0xd7691c9628e43b06f9e4,0xd919923ce922fd135826d186e9515),
(0x5ecb73d60d59524209ea,0xf467afd0c5a5e3adc2be1a5f86908d52b),
(0x4a90ff1b7b4e382d79e5,0x51fe0f40658f3410e295c07254c),
(0x86f132fbe9d5dd2399e3,0x4947d7e13d6c28c0887e4a55b5a735518),
(0x41ccc8d9e17dc50fe9e9,0x7dfda209d44c38a6198a09e85565),
(0x3561e6d20107da19c9dc,0x4f7c3936673fae1776ffc12e243003654f),
(0x110a23d5c02fda9f9,490145744921925),
(0x3daf6b04f9b4feda2,0xd101f3231f81157a),
(0x110c28fc54cc039fa,0x3b7021c8291543),
(0x132d3468ef7502da3,0x11ec24098092d7c1556c),
(0xb5c16df02bf369fc,2503260640643),
(0x36d1e4f6c89dfbd48,79118044245955876),
(0xb5c5a110b6a17a05,71237848306996),
(0x4541647194718a9d36,0x775b94c08126a1248d3f5a1),
(0x4de3683b71a948bd36,0x43db51fee41574d656b397d7b516),
(0x2e3c9530b9fd8a8d37,0x22e9f1c2ab26723772f7b56b),
(0x1c577d06afcbb42,0x19b65d800b94c30426214b9153641567),
(0x69761fab8d5a90b3f,0x3e0a806e57fa3fe503669bbd708eb530),
(0xcc7e65956ae92a03,0x59977235a332f569),
(0x63c7831c91329fd,0x96569c3e98a4392),
(0x464cf5493d4fada3,0x2620f817cd503ec59801fd24c),
(0xa622dfb2c0f53fbf3,0x71683259c87f56e),
(0x4b2b9589709f5b4bf2,0x47c1ce06c3e01437e7db52c),
(0x63c7752aebf59f5,0x269e779bd30b326a),
(0x4634be140f501da2,0x3494a40ab2613d0acc2b00590254),
(0xa63905aab7ff3fbf7,0x1774c9e1507428f553),
(0x66fb7ebff9f9b4bf3,0x173a8af80800fb62d2195ba62588),
(0x14c990aa550a27a9f5,0xac03c641e9183),
(0x2eddf6bccc1e501da3,0x46dc070bc53862d81272e03d),
(0xfd29b58f031993fbf0,2752513070395),
(0x72b9128bca39f9b4bf3,0x8d26ff53bdd24c9595),
(0x14c98ab8eabf1b89f3,0xac03c641e9183),
(0x2efa9f0ef97fd03da2,0x7c34eddc260bc1cb095bf02e1),
(0xfd11c2b3784cb40bf5,0xf50e9fb52dc5a0),
(0xa8bcffa7a149f1b4bf2,0x5961bdb4415fc50dea62952d),
(0x29a8db63be9dfdd38,0x1d4015dfe0edec54a3020532),
(0xe46ce27bb290fb7b43,0x46a0405eddd56957a),
(0xf87bbefe1025cb5a,0x46c45902de74c5d753c),
(0xd05b5621575939cb41,0x170fc2af36560f550),
(0x19156dd79983f6f59f4,0x2a3fa55f20f9d73c180170e5d236df78d84358f),
(0xe5df242cfaadea39f6,0xe15371fb5a89d1406841a1e06466509faa31ea55c),
(0x2eddfb4f3dffea5a03,0xa0aee7f56abf2edb6eef652f),
(0x1316cfab43c3322bb3e,0x95c18b4c6856d),
(0x2ed40ad0cf70c999f5,0x11da8b8d0be42fe836165491522),
(0x8887966175b177fb41,0x2acc1794fc6ef351f),
(0x14c45c03f4fcd7fe01,0x3f0bfa1032ad0d953d09e3a9d54e),
(0x12d0134d00ef5da3e01,0x179682835429e2729f72eba6a98255054c),
(0x11475cc20c3fdaab7,0x3c2c849ed639d8c9d0791cb74f57c),
(0x8eb23a2d2c32afab7,0x1247ba4912e1ec21313d0af678b68980a658a),
(0xc91f85df7de5e2cde5,0x317e43c791edd512),
(0x7c2efbde3de5e2cde5,0xac45bf20d54f),
(0x2ce62b61df1bfeca3f09,0x815044b43c8dfef583e9b65299efe8a577),
(0xf3aed8e95b8bf9f09,0x40a3a2009b8243a18f26bcca42251c552),
(0x17c18bf8cf9cca1f09e0d,0x17e5d576367748642b274a7d5cf8b77cae6955a),
(0x2ce61df1bfeca3f09,0x263e34cb33eb623387e077d9293d2557),
(0xf3ae95b8bf9f09,0x8147473ddb7c02943ea747a558459f),
(0x18bf8cf9cca1f09e0d,0xbc484f247833367878171067bdc0d209535),
(0x2f832463430031cca2f00,0x1777b0a377f62c3d11bd42e1448ac7e3faa5d630297392eefb5bb57b),
(0x32463430031cca2f00,0x7556733157cfe1324e1951823d56cd2dc0b1592b54cf039f540),
(0x1c2a6f1b9fe2a7d9c1d46,0x6e1f625e0e2706aa2ce3e7b4f5c882f70d29ff88b74e9f561),
(0x18b8d06f86ff199f17d45e99,0x15cef50d4ba34d297aff833aafb8db73569),
(0x94848b3896c33ff16d3d,0x14a099d0c4deeaf3265af4899190f811da1620855c),
(0x8683fd97675c2346cd3be99,0x54579c042b356ebecb23e061fc414ca71275561),
(0xc78d3298187c6c3046cd46,0x2cfe1bb9e9fa3092cc9348d84a580f598),
(0x699518c39ab6db46cd44e0d,0x2ba9a3f504ae1435888530e7d60d6e1965c543),
(0xc78d0fc0aa513f17d44,0x538bad4b6dec34f0d9cb8d76e538),
(0x6dfe00c7df79c1d46e0d,0xa226f1270af42c67ef65911e2ae07155b),
(0xd3299f0e7f1d3edf79c1d46,0xb21b41eaefbf014a9d0e9b1813e73c64bf141e87f54f),
(0xd2d4762ab77c309c1d45,0x1c10fa23b48e16e68e57e3a25088dd3067b58a),
(0x1399727cae50da1e09e3e,0x29af3aa4681cfbe7a06d8e9e06e460dd528),
(0x2d72cafb1c90f95ca1dea,0x88f61b168532aadc900a45744056cc52e),
(0x2c3c61963c90fcaca0,0xc0a7b855f677b36dc86906b58655c),
(0x2c7f97c96fc42fdca1,0x380b8e0fb2c1139d9c0b6c5e0cee516),
(0x2c3c7e95dc62ca0dea,0x27da77be4e0e214ff0aa865d5515),
(0x2cafb1c90f95ca1dea,0xb97fd991b5c8c04a30d41cf53656f),
(0x5d78c2e3cbc648652da0,0x1a1fcc7c3d621649f4f09bb5594ab4fb59e),
(0x163fddb22ca47e5650da0e55,0x29875c988c7bcc2d465e6cb53c6d65635a76756e955d),
(0x5d7b07d8e48652da0e09,0x1744819df61ab67b0622507f8a69c8685bc166e36527),
(0x1774a5b0ae31650da0e09e3e,0x78255dfc6078dd43b61d4646f6a162596770b91562),
(0x175e30cbc648652da0,0x5293b634fc2e6a3e1b490255b),
(0x163fef9714b1e51da1e55,0x29875c988c7bcc2d465e6cb53c6d65635a76756e955d),
(0x651c4cc38da959ca0e2ce9c,0xc6bc65653d2897022392acf59b),
(0x65b647b68dac8cca1e2ce9c,0x8e261e2d778ad9586e066ebd534),
(0x651caf405fbca3e2ce2de2d,0x3a8b62bba52a767fe1d21d5d573),
(0x6bcbdf4092eca4e2ce2de2d,0x698b831fcf9f7b437f424ca9d521),
(0x651c4c0dfbfca2e2ce9c,0x67e90c508710752c8b2bb72512),
(0x35699418ad3651da1e2ce9c,0x33361c2ded635ea693f161543),
(0xfe47b620f5ef9ada1e06e06e06,0x5f2420774a288b572e052f),
(0x6b5a661dfaf940ca1e41e3e,0x1014e4195b5ae470623005188a32ad89ad2a36e9741465f33f0525),
(0x65c0d61dfaf94fca4e55,0x120dcc00593b58859798d01b3e2fb9ec94f3424517),
(0x2732eac7c60dca0e41e3e,0x8688aef820bdf8438c2b2826cccc8c3023e6444004768c4643517),
(0x2c7fbb61dfaf94ffafca1e55,0xff358e9f24bed17d9221670fcad2c9e27376ac565882a51d),
(0x2ee9512e2c73948ca4e41e3e,0x2bcb825613b9670dd917e4962892f276c3f2e73f34efbee78be662d9554e),
(0x79f6f3f47fcc7b3f1eda1,0x19388785dfafe9eab314b3d0e1afcbd72fe34512),
(0xde7e8ff98e1bdfddefdeff7e,0x53d3d7cee40e2e34a4d5913344ee2e0ba0261c31c5bb527),
(0xf02e41deae02defdefe09,0x19477c4da457b4e24ed23bfe89e8a578),
(0xd8d3c8c5f00234f35d3d,0x2f05e64619fc2e6864957cbe575),
(0x1958a851f9bef4ff4fd3df7e,0x285cb3d58ef1ce56a),
(0x235083107a5d13e41f5ae41,0x4d60e02039d67375adf4105763ab45b1a38585acdf345667e309200a667de2a9d7a6f5a106e357e),
(0x8d2c870ffa5d13e8ff5a,0x4820cd05504b28a6b6d6ef9801210a92c876862591),
(0x7f310bac39b7a3ed9db3e55,0x6e8b4357db55d32ac969169091e8c144aa580),
(0x8d310fa5d13e41f5ae41,0x5f1cc102e812bed6e56d9e72d80ecc58d4d28e9096befe67a55c),
(0xae37b9b0c58fbe9bfd3be3e,0x2a8400bf3aa0b3a63fff9d2dceebb4bc552dfb6b0b2d907547),
(0xf70de7397a5d13e8fef3f5a,0x55b9b507ae9acc1ada34234fa640fe7f5ebee56d187c4ee72b67c0b26ad3983bcb119b57a),
(0x379faa3ac39b7a3f9b6d9db2e55,0x40191be8f2cc2da3063397e450415484623681db73516),
(0xd07ed6228cac5b6daf14d3ce3e,0x173bc4f1178effa28bd6789f19a96fb8c8d8784eaf8ea96491d19856b),
(0x6e370ff0fdc7,0xbebc3f16cc9c548),
(0x3c3fadecdf53746da1e30,0x4213c681fb4384bd05a69f8d23c565),
(0x3833adecdfe8da0,0x7b9e17d34198f51c),
(0x3adecdf53746da1e30,0x827e838cb2fac21a89670151d),
(0x383ce2fcbef8e2ee2e,0x3c38528faa2a590e3f9b3738c40e023f541),
(0xf0ff1def8e2ee6fe27e27,0x14ab31289acbf06a0e145ae5e70e1cd9cc6b96e564),
(0x3c3fc9d12eb7e6fe89,0x43a60653b3c31e81df2fb8dde81b3c3e4d29579),
(61795835399863,0x6084dd9d4a41df15f4790ae878751e),
(0x3c9d12eb7e6fe89,0x6679ea838e13d6f1208c38721771d1548),
(0x3bf78cfa1b7efa4cc7,0x7921d3330330008eaa705f27357e),
(0x38cf99fa1b7efa4cc7,0x2eb8eeb83f669f8c54b42ba8559),
(0x3bf7a1b7efa4cc7,0x1108c1b32c72c013c6acfb91594),
(0x35bbd4d14dfb367b9cd7,0x203c0f12e46286830fe7de664ac544),
(0x3d4d14dfb367b9cd7,0x7783c065cf5cdd2862138fcb90554),
(0xfae1bb6f06f53d76ee5,0xa05ca673d108ba5c2ebc94a5e1e52ec0692597),
(0xd6ee51e98dfb367ae7a6cd6,0x24c03dc386550151128a7f479f8555),
(0x1399a26c52a75dcdeee5,0xd425e4db0c3c5ff2bd7dfab832f415387691aa9c569),
(0x35bba637ecd9ba3d7374cd7,0x25a668831ba2cd2556e0b96c1658c),
(0x2756b8dcceaaf6335cd9,0x851860553fcbcb58528df727f0f75b0a1da6456c),
(0x107aa1edc4e4527d74,0x103eac8a5b89d51fad1fa983f155f),
(0x6b7dcceaae66f6335cd9,0x374abe373aa3d244d6059c3df9a7572),
(74215472322813301,0x2382a130d1d767b0c4d24512),
(0x760dcceaaf6335cd9,0x851860553fcbcb58528df727f0f75b0a1da6456c),
(0x14995194a68e75dcdf,0x4905dda781dde32bf8efeba8867b51a),
(0x13ab5c3aabc8cdb37cd8,0x1d95e58bc0ae63054cf62928f5782b51857e),
(0x14994a68e69f35dcdf,0x92efb995e90f7efd9cb877e87e6803263259512),
(0x35bbaab99bc8cdb37cd8,0xe999adde44c69af0e18fb3544),
(0x1923c57f0bf9f5eede,0x2412e89ce6aea3cd3a8e6577),
(0x7db715faaffcdff5eede,0x7de8fa0d71a03bc56e9bbbca76f5e582),
(0x715faaffcdff5eede,0x6f473f5079fd6233a1d99ab77572),
(0xc91f65f49df9df9ee4,0xa0bd8b572933bb57ffc86008d6a20bbfe7c13edd4093e1b6ad549),
(0x3debd97c8b7ecdfdf9ee4,0x1897687b9ea756c060bff4f1b9dac4fa0da34277b1181511),
(0x3d97c8b7ecdfdf9ee4,0x70fab5ea7a7b9c3aa035dd0fdab84c70734584),
(0x1ef5e2fe93bfbf9df9f17,0xab04e1f204261307e8c9ef1b6964f295b2c97e3d815d9f9740c563),
(0x1e2fe93bfbf9df9f17,0x825fb6d1c20335ebb8b9b2a05c96a2eefb1115414d88b651f),
(0x1dd5ca3c75cbbfddffdffe5d,0x11ce8c1168e693cca056f6e2a920514),
(0x1ca3c75cbbfddffdffe5d,0x33488c4c7dd78ab0a35b58524),
(0xeeae3ae5dfedd1dffdffe5d,0x330b3156af3015f5a8f74c278000547),
(0xc91e67e38f2be38,0xdcf2165c758e09bf71c250c0541),
(0x3c3f99f8e3cace1e38,0x3a26ae55361510fb533582408c1b4787f549),
(0x3bf78e3cace1e38,0x105164d0170dfef9d3bc5a1d817c58d),
(0x399f8e3cace1e38,0x7833148d57389cd460389a3583519),
(0x1dcfd93cd1d1bf8ebaec9,0x756b07405692b8f3a00221f53e),
(0x1d7dd93cd1d1bf8ebaec9,0x685170b64cbc0962de6955b),
(0x4bbd4cebef0debadf9f26df9,0x20c6035f0c3e2e0c55b21ac3fd4302d46a0de759d),
(0x478d4af0debadf9f26df9,0x2fef951d3b0cb46a798236f769d55dd06d0e54f),
(0xd4aebef0debadf9f26df9,0x143913f691675491091f4cd6096a4524ab6586),
(0xd68e33f0de77ebadf9f26df9,0x949423f82ce0c2d36ce121a9a720dda256c7db0569),
(0xe33ebef0de77ebadf9f26df9,0x3eae7f2dca19deebfda90dab2d31f8d0d190a5529),
(0x282ea5764d9be88ee0df9ee0,0x55379c083900484fc4aa416555d),
(0x6a5764d9be88ee0df9ee0,0x6e8a8b883f59bc772ab528),
(0x787f64d9be38e88ee0df9e38,0xa180a2560e96ffb4044c2c83556),
(0x225ea5d9bfaee68f0de4ae4a,0x6b00e1bf36a69e550b615f818208e596fc19b0d0d72878c896b9e9f64455a),
(0x3cc7d9ce8f49f93f0e,0x1007b47f379468ed667cc84ace0c42d7eaf655ae474aca052a),
(0x3d9ce8f49f93f0e,0xb1d3bffd736c9f7068b18f8cbd2fba2a769e5c01c57a),
(0xd6fb09c31eabfee4fe4f,0x93304baccd0a2b6208549),
(0x1d3fed3f9dd3bffe46,0x104d87814faa4883f54cffb7b7c9d56f),
(0x42d889debd3bffe46,0xcf2be8a47048e0563cec556a715f49bf59a),
(0x887d2b1bfe5c19,0x7002ee71659754c325dafc288b1b3f56b),
(0x61ff4bd84f0be3d,0x2783201341a944652118068d6b6cb33abc1a547),
(0x2836a5f4bd84fbbe3d,0x1c2bb2a5cc753081a831aee6a29ed0335f4c30b0d15641d5f1a087589),
(0x5bea9e22f40d84e3d,0x10d3a1ef82a788351fccdb03a3a1a9ca862534),
(0x147d809abaebfb35f93cd9,0x17acbddb3524b8ddfa7e6f61528),
(0x82a9abaebfb35f93cd9,0x17acbddb3524b8ddfa7e6f61528),
(0x26bfe0f41d74dfddfd,0x16c00982007f91e51276f760d9531),
(0x259496d75e15dfde15,0x1450644cdb208560),
(0x8de7aef34b1f54a07d4d,0x3315ab9fca55a57dd547),
(0x5069327aeffd74dfddfd,0x62b38b5c73fd0cc2135a40417c30585),
(0x9327aefed76dfddfd,0x8aba2ec2906536),
(0x3603b77f60b67ec17,0x989b49d9653f72a2f682780e524),
(0x1dbcc78ee735fd1ecc17,0x254b79ecd7092febe4728dcbf2304bcc25a3dcb59e),
(0x1bf9c31e566372bda1dfc,0x8e9d510a038e56f46840f473e3a97d3430c18f343ecb802151a),
(0x6d37619d1c31e566372bdbb,0x4948abaadc091865e664b21ab897dc6bebde74da4497cd18471aeaeef97e7aebc57d),
(0xf8339baecd332395cd5e4e,0x47d10ee32fe17bee5b14cf9e4b7aecacea4fd55f),
(0x109b17c4744fa4cc8e57,0x8c55013d565f340f9c65503755570),
(0x1f3c4344bcacc6e1edfedfe,0x2faee44240b6468de87fd21c606696d419860d69ab656c),
(0x1ebc4344cd731b87b7fcd4e4e,0xc3d43a2f9b196a838a34ae0cae1c13dfcf52e),
(0x213c4344cd731f95cd5,0xefe8f65ecff9ac6a523),
(0xc3f45cd332787b7fcd4e4e,0x3f704d3da4b9ab10aec66c2dd91592c456d),
(0x1d0e72da7457ecfa4cc8e57,0x2921c48a0e4dc971c93d61734b7f76d33ae5bb983445eef9347766184ebb8ed9592),
(0x6b7da7453c67cacc6e1edfedfe,0x24c6ab7544e423b6ab78c6daf3f5bab328a3c7e4e1a9d2c359a),
(0x80da66cfff71247baf8c15,0x1bc97157c8fa81489e097d9a9592f8e3e8c08ce544),
(0x48d0902cba430bb83a409d4d,0x51c1d5803b722e011229d48cf8535533),
(0x122eb8912c806daf8c15,0x11c90b3e07a90c2c59ac4f0184843a3c1d9887ea9bdc97f2a99520),
(0x80dab6d27ffe9665c1a,0x1b034ecff92b37d8768fada72b5f97056e),
(0xaa84ae9b5c248fd95cd4e,0xb246b85e6985db876fece925b09fba3501625f2a7378c541),
(0xd83fbf736daf52e407d4f,0x51c1d5803b722e011229d48cf8535533),
(0x146135f5cfabbd93a4cc7,0x7fa47615334e0fbebe1a618778b715c2762ae567564),
(0x9afae7d5dec9d2361cc9,0xbb9e6f40c970e97d590d12c47487e41669598a518),
(0x6a3c97e3e97747cc9dfedfe,0x90a4ba965c9195f1375540945d73202151d),
(0x8f69c9f67a3b61cc9dfedfe,0x41c95133345d477e71dad682162368511),
(0x1ee08cb5a75d1d68f9f664dbb,0x1a706c6f0ef22dab2fa0d751e2c0022665d6df80e3f261ec50526),
(0x28fb013ae8eb47cfbb0e64dbb,0xe1bd8c5621335ec34c18d1425405b9a6b01078dd3b7251d),
(0x5ca0b275d1d68f9f664dbb,0x1a706c6f0ef22dab2fa0d751e2c0022665d6df80e3f261ec50526),
(0x10553ae8eb47cfbb0e64dbb,0xe1bd8c5621335ec34c18d1425405b9a6b01078dd3b7251d),
(0x480bf237275d0468f9f664dbb,0x11f344b7f04441902c4c5d19251a5843dd4407b04f647a32517),
(0x5f91b93ae82347cfbb0e64dbb,0xafc80bf30ed6a6aa252e8f4e6262e07ad8aaba17f567),
(0xd8237275d0468f9f664dbb,0x11f344b7f04441902c4c5d19251a5843dd4407b04f647a32517),
(0x11b93ae82347cfbb0e64dbb,0xafc80bf30ed6a6aa252e8f4e6262e07ad8aaba17f567),
(0x2ea5abdffd6f477fe63dbb,0x949e78cd15c33206bd5bd77b703b9c1a3df0b448df08cd352e),
(0x82a9aa961a3bffb0e64dba,0x1b673b72a8a73139d27ffa45b7390d85b3ba540),
(0x6cbc968aa817d77477fe64dba,0x136f02f24ef95045529904cb7805189fc6d417298efb942d3cd4095451d),
(0x8f49aa961411a3bfdb0e64dbb,0x2356a3e8e972d6a482e3dd8b79d5bf1360735174bf44535),
(0x1463dffd6d2cb477fe64dbb,0x136f02f24ef95045529904cb7805189fc6d417298efb942d3cd4095451d),
(0x3090bda9f609a9d41c15,0x17bc80625831e7705ad2bbac28f5ad62fed9a22c73879b2fae7a05f1b3c7040f50a1cf74003519),
(0x3cc42d6728bbe9665c1b,0x1bbf3611c8630ad7d1352e1a36650f01e7f29d5a1543),
(0x45df7c8bd672c6f60af7c1b,0x2d92f3a99a4b79abd33d989ab9861f5a3138a7212f17e0b19f3d1acc02463e649fcec06d581),
(0x2076a8fcbac9f97571d3c19,0x4fed856ba308d99f2ccf1343c8fc17bd525b48a10b9a03c9270578),
(0x45df98d4e34ace665c19,0x2ed493021401626f8cfab75c27552257a166d6c1a84e0096dbdf9b24081662a3845a1),
(0x216b39637b050df8ac18,0xca7ab1b72d9c5070baedc1c09225fd356334b22e07057e),
(0x3054fd9e2cdbf2e3c1d3c17,0xaa70dbd199fb65b51b30fb96ac87d926ed858cc65efe696c029d382d58d24cfdb11cc6b57a),
(0x15a3ccd496728bbe9665c1b,0x97ad1a12e4683991adfb5c99b75b2a6874c2128257d7f1d7960210028b4579),
(0x28f2f8f36207059fe6371edba,0x1e2147a5dd569402ba2760e58a),
(0x3d6c7710382b857f663f53dbb,0x1ed29b7c8c21d2594cbac2c59e524),
(0x2650bdb2ece51d1d3c17,0xaace44edfca09f04265e98510b899214e250e),
(0x13a3cc8b28bbb31a341cc1a,0x148c815bc24ce44dcb5688506d6ade46611430ffa50acea29d25d7b547),
(0x3cc42042969f5a1d3c19,0xdb70eedbd994b625e9a9454acdc767a654e),
(0xd6397b4e42969f5941cc1a,0xbad9bac821521063e46d03580cdb8f17faac016a20c74a12559),
(0x21745945dd98d135a1d3c19,0xeb3a2d23cc868e77d82d3a010678834a10283f4dde57f8b72559),
(0xf4ff13b9bfafb7,0x5f57cfc5e06319c8a5945ffc5f9d24c7592),
(0x3c4ee6fecd737cd4,0xe9703328db568ece381c2eaeee641536),
(0x310e5fde6856db14c18,0x3f57c41bf0d4d6a60620e6a50e),
(0x72ecaa1e44324682c16,0xa02c2850ae9e94d7aec6b56c),
(0x1eabef5ceb06db411fac1a,0x75915979dee458893d0ecb0460ddbde75744960dff582),
(0x3ae89e33b46247d368dc15,0xb32804d16cf608a40adc9748b3b39a292edbdd79540),
(0x3eda16b3db58a443c1a,0x1bebabbbd5aaa5f00a5560),
(0x7a9a54674921c8d6c15,0x17d4c7cf07699e30f4259f),
(0x405a16b3db58a443c1a,0xb880fbb07a4ffc4e22155c),
(0x7a9a60f992465b1fc17,0xd0f095a78b8050cd7473b511),
(0x40bea8fcffeaed68c18,0x992b89ac36289b7223cc4b539),
(0x622634e6b08d448d5dc18,0xf3100c988f8045f7540fa6ff1fb5595bba7906530),
(0xbc82ac5fd868b24438c1b,0x5aafe65fa843257e6073da16b2646473812513),
(0x18872fd51f8db1efc1b,0x172e537bbfc30e52d3696596),
(0x3975846ab1d6d682c16,0x12dff592bed2fba18b25572),
(0xf55f7ea8fc6d8f7fb1c18,0x58a8f9d15b70ab956e86bd25bb5332b84987d1351a57e),
(0x1d762fec3459221c8d6c15,0x80756b6b22c770146ebcbf30dd7e2681d9c64a4d547),
(0x3d50f220ffd8a443c1a,0x98ed64c3e770400ab6561),
(0xd95e16551e8922c306cd2,0x5f80dd2b79a2119a0cee120f0cd7fd9559f),
(0xc42a1f064907b05cd4,0x2b5b32f0f7b9631d938559),
(0xcdf05b0d2475705cd3,0x443ac494787b137f259b),
(0xc4397f7adabe706cd3,0x24ab3a8a83acd4c9fa6181157d),
(0x3976551e8922c306cd2,0x29bc9e3643d6b0022ed657b),
(0x3ed6a8ebd67b6b14c18,0x120ad0d731679233c260cd1c4898b664a5d441b97a3577),
(0x7a9b37ee669ffd5dc18,0x7b9dd98eb024cd5577a7e54e3258cb917674e0e9d2a27678c51b),
(0x45ff7334fb0db438c1b,0xb491605d67ed76304a8533ed38e9206b8d9c7ed9c111e35525),
(0x1ea694fd691f187eb06cd4,0x8beaac436fbb6e0098785d88f23b2537ea059b),
(0x202b43fcfb6ccec7f05cd5,0x8027ecbb03e541c1ce0fb7fc32993dc15574),
(0x7a9b38b2d7448b14c18,0xca69439955e9a76b79a2e0a9b43674352034463df277e3453c),
(0x45fc7470b1e921efc1b,0x369d5f97aa2a7232f922c3e517108b498eb47ddfa94fe52f),
(0x1ea6b1b2b243aa35b05cd4,0x2ace3b3f56785a45a960c1a184868e78819014b535),
(0x21f698461fff17ec706cd3,0x40339178e8619bb9aef2b73f4ab93a664c9e554),
(0xf543fda9ff8cbc17,0x9f93f4ab1cb4f4f8dc06c967160f4bbe4511),
(0xfb5aa44324682c16,0x18a65ed3114cfc14551f444034e0a0fd2359f),
(0x1ea6cdfb9ffb14c17,0x4ef272bc525a54e5ad5e06844c95311b531752d),
(0x117fdcd67b6b14c17,0x1792841cdaad778d80d862dce8e5a71ded5f251f),
(0xf543fb6ccf5a305cd5,0xb37fc3d90337a6557b),
(0x1f6b3d6da85a3705cd3,0x10ff88e128479573),
(0x1ea6956d5f3ec706cd2,0x2907429af2f30fb1a053542),
(0x202b3d6da85a3705cd3,0x125f51e1e9af1cddc655c),
(0x1ea698db16110f06cd5,0x1086197c846a0b875050db08582),
(0x62156d3963adabe706cd5,0x92efd34b1ad6161f3471d3dd2c2c6561),
(0x6caf0b3d63adabe706cd5,0x2e7c1dcc017d8272284ef398d7a257e),
(0xf5358d6691f187eb06cd4,0xe207cd4fef7fb1a642366ba75bdbe2e0152b),
(0xa7909938560822895cd52,0xed6532f76a75a9eb352243f6fbf9dd04609d38534cf9ea9300bcc9420c56ffbbfd0857b),
(0x28e31b457e348fd360cdbb,0x2917405ecd5f6aad74580b569555a71662145582),
(0x7ad8ea2c354ffeaee0cdbb,0x18e0c9bc7875b9f53070d1cff2acf547),
(0x7aa20ebeb6b4160adbb,0x2917405ecd5f6aad74580b569555a71662145582),
(0xfc599ec2b6c65e0bdbb,0x18e0c9bc7875b9f53070d1cff2acf547),
(0x51c6359a246aec77e0bdba,0x31b8fe81561cb3cc2bcebcc6018c64c17547),
(0xf5a2c354ffeaed9c60bdbb,0x5b6b63ef7e0927a897f86089521),
(0xf5350ffd8a35360adbb,0x31b8fe81561cb3cc2bcebcc6018c64c17547),
(0x10a4ed6f6ba9c64a54a5d50,0x354d68bd8275368e09ac58b036a40461b618f90a52f703b3b7500531),
(0x116adf9de159c5f4ff4fd52,0x617c27f09ed7361b7f7fa0a1b6a5d1f9c6d63c169671ca70279ac37b16c85510),
(0x10a3c32c9c5f4ff4fd52,0x1be70eb95775042d46795654848f51254284c5589),
(0x47881a87470f4ff4fd52,0x237617c5d4dede7d097db712af71ee7a8c1bdb285708b566),
(0x5338a32c9c5f689fa9fad51,0x254483552b4906a2877b2dca8e9b8174d45ec0de0588f29977eb254a4b22cc9e591),
(0x57164fdc9c64bdf4ff4fd52,0x720c841cc9125504b72c540953d4d31ad7534547a1c7063f5176ecffd31c9191904f8a7c0538),
(0x2ecc95f133acfaf92,0x7356be70d3a6063b665b279fe1605f0e533),
(0xc91f733a7bbcfdec1,0x12b5fe05397b79eaf518551),
(0xea338bc4ceb3ebe4ce0,0xd697614a5f1a281480c94bdaceb966aee7454530d55adc9512),
(0x338bdcce9eef3f7b0cdf,0x5f93b123c087c38bc549d8a3db873e8b4f57f6af571),
(0x3a83c4ceb3ebe4ce0,0x319d6554e93ae25692ef1a70a22e2da24331593),
(0x3dcce9eef3f7b0cdf,0x19beda2b57bc4b26538322c4569),
(0x9b890c08513b5407d51,0x1d025760d46be4bad10085e8e1e211b7022fc7c6a2c7524),
(0xfdc7af8572c6fdf95cd51,0x163569e53bb620a572c13f38bfc38b389e4f16a23942459c),
(0x37daded7db50f47195ed50,0x321d67f6ffeb38f25399ae2d0d766a6568f77eda932c7e37a63595),
(0x27a734805f72c9cd95dd50,0x566b55f11e8798be0dde959886905090bc0bde2bb9f1ae13e1426574),
(0x72f951aad68ed8cbc17,0x34bcd8344e2ce9ac3fdf6977331257b),
(0x3aea61f9d8fe47d368dc15,0x5d5f3ae3c82aa539618ec50f545f65d9d3d8994d2010eed2f3875d7544),
(0x7a9aa67076c65b1fc16,0x1aabd9b86668afd33018908bb807bd4a744e2583),
(0x42ea5fb108fd368cc1b,0x30678d4e74dfd830e66000de888c5a97b47759c),
(0x7ab02b46bfeaed68c18,0x23ca5b93c0b77adc21285c21250b33bb532),
(0xef1f9d8fe47d368dc15,0x518dc88fa10f79658e2773afff81b5bc58b),
(0xc42aa3dc53a8c5b1efc1b,0x509381a7ef6b70e50e075e45496eb31577fe9a7f9d82a58a),
(0x15c6e4ce2717da245ea8dba,0xdb0e19f9024641cd7c555ddc000256e),
(0xbf1888abe170711c2456a9dba,0xa2cbecbe23926a05647cc89568aa02a0d97700a3533),
(0x1888abe170711c2456a9dba,0x7b628218f63a42ce63992b3427e70dc089dbb130519),
(0x17e18f6fa953c6e84cf06a8dbb,0x21d5e5d72a550523b0b2387a2efbb629a8aecbb558),
(0x24663397eddbda71a456a9dba,0x52b7ed258001878ff35cc2c9b58589),
(0xda652e8571eb83bef596a8dba,0x3af810e7ad52831de7591ca29e321e1051684b9059f7510),
(0x1c09f328c6f175caeea8dba,0x2cb16d14ef5be12b1c93b73de4cdfe6126a84961e22357d),
(0x1b4af73907f545058a046a9dba,0xca679e6617416ce3d74b7b94cc4f840c5d013fb1d254b),
(0x1d2a6bed0b2bc6758ea9dba,0xca679e6617416ce3d74b7b94cc4f840c5d013fb1d254b),
(0xe17f12e7339bdace0,0x310838ca8b21845f932e70be3584),
(0x54b559536bfb69a0d4d,0x48bb51bdcb8534c9ad23b14bc656f),
(0x310a88f75e08fa10b14c17,0x3c0e0621c233f8ffd77d9b698df17f5401e4f50918b3a2e597),
(0x19c411cbf61b4335438c1b,0x43683826f496b45068a2d0be373c795f113100a08b154a),
(0x122c0c1ee28fdc81e5c408d4d,0x1c88424fd5c6e17d781bf105af60924900e50a4d25a561),
(0x36994ba3bdfd935d53795ed4d,0x11f1993a8c6c1ece1bd720df293a41ac588551),
(0xc42a23988fa10b14c17,0x111647540b8366886d127dfbe06e55c),
(0x3680ea18bcc81d99407d4f,0xeeb1412af2612c0b8a05ce7992db9ec39945ff7aea576),
(0x7027f2bb46ecb0a5409d4d,0x961cad3b5ce687d8e46cd74a72b6e4745a551),
(0x7a9a5669fc7516aed68c17,0x93d46188c8bd2de454d422cba0f981187b33b42de42a9587),
(0x406a2b1e8ebe3b411fac19,0x48ed64d971e9bf2917cd49083373a6998ac24d0ecef594),
(0x245817cf9835d474912eb2d4e,0x2875c7d3c051d226801e778a7b3a44e946108273541),
(0x6d2c02fc4afef9c9da5407d4e,0x133da3553e47b063326ae8ce1ae1693b578),
(0x28f2f9a03d7f710eb4160adbb,0xfa75d63d136ca08106dc831cbac2fa44c8a5587f544),
(0x542c4cfc895a0fd360cdbb,0xfa75d63d136ca08106dc831cbac2fa44c8a5587f544),
(0x51e32cfc40357d8a35360adbb,0x11dee57ba1d05b3817e7ef1513d7fe96b976af54d),
(0x264c094163664871cda1,0x3b88af7c962fffdc8252a77d96907e613bac4a8a0a97bbc7d08a539),
(0x1f5bfff3c74e4671cda1,0x35d29ef7017c8e3b276bb793853f),
(0x6990d9709794196a647da0,0x1b75bdd8008aef892b8bf0fc4b3f524f9a835cb049868726a7a6d44025d803b520),
(0x202deb78e0e49d648da0,0xfcbb872e61285fa7dc26fe3d2a116457fc63d98d730807a4755557),
(0x20fd47a1e0e169e46f1cda1,0x49e54155c44555109a58890aff38841a166b6f3b8a9670230da1f0f566),
(0x4059fbd3e1df474e46da1,0x4ef3cf72bff1b49c6124bbf21593a9b56598),
(0x41e337cc33cac74e47da1,0x1ee1080be6e61980a5b0757651102b7a99aa536),
(0xf14b154485127a7e48da0,0x295abd5f160530917f7919b95699004f2a67a3577),
(0x141c20ae08474e4671cda1,0x23e3a90b623317f3da41d94fddc0f96084521fc31510),
(0x8950dbaa3a581b23ce0,0x436a557a9deb05e2d15e7c950ed4b57538),
(0x4965049fd3fe8323cde,0x127bba7aeb04d120169a4d51da3f0577),
(0x4810bfa7073e8323cde,0x1bc388457fee6cee663685c217a3571),
(0x8950ba6a3a3e8323cde,0x4e369686daa3799414ae48b59e79282e578),
(0x4862ab2ca0b1b324cde,0x1dd179892634090bf899a8c1819d0a597),
(0x1a6437da325abf4ffc4c8f,0x1169e031016c67074f3424e812f2a441f95c2534f6831557a),
(0x36f16058df28362bc8c,0x24fc63158411cf14d6f630bc197704e557c),
(0x80c5513a26f4f95ec8d,0x2a31e82b98482167572cc1587a8154b),
(0x112d1586dba3a581b23ce0,0x1dc4027e6bcc50faecd898f3a42745905dc8990eda69e6ae9c458575),
(0x20fe22630496d981b23ce0,0x6bdbc625c30ed827958fd2ae5cff778a8f3d0a3eafed2945854a),
(0x44b49420a0be8323cde,0x23af4508d24156cb712f2ae9adb8643578),
(0x85e8bfa56da4e723ce1,0x778a5baac6ecc9a2345c59c0f4fb574),
(0x83cd0577f979f4fc8e,0x72025fdf1557f257e),
(0xfb2ae0990127f4fc90,0x22278843da8bd4d6760d557),
(0x24c69bdc755a2f4fc8d,0x1d7a08b7578691a30581),
(0x292e03eb6f0256d724cde,0x5e21ec0932d8ec2e899dae02ca8bf75abbcf2542),
(0x4e84f4207d91b07324cde,0x101476c59a98c97f0ba3d3e787f7328f467818f4359f),
(0x96ce601464c4e3a723cdf,0x1128a96becdde659d015c9ab1777ff3d70a629585),
(0x9cf84f89bf07323cde,0x138b7f3b158f2f280272593),
(0xa0e2a27543d3f24cde,0x5cb3d906e636f1ae8a571),
(0x139dcfd9e396db23ce0,0x154a9e3592668d0f21d3f56a),
(0xa4b9acb2b4a0b24cde,0x4c8da3a6825e2311aee535),
(0x139dd1c53fbd4323cde,0x1c6edd284a4d33afa853ccd8519),
(0xa55d8dfa6307323cde,0xbbbede30e693ff53fc5056535),
(0x1f6862d94d0eea1c1cc8e,0x888839b393275e88f73d75ec4e02afcf5e596),
(0x3c52ca6781dbacac1cc8d,0x758157bd309b6dc107b32374ba3d553d),
(0x7d956be04a26f4fc8e,0xebb2cf9879655d12f54c),
(0x12640263235abf50c8c,0x112b33f013189f9566),
(0x274279b064753d3f23ce1,0x51b8a9dcf16621db4bebf1a58d552ba2c71e86b3d58d),
(0x4b7b898c8d6afd3f24cde,0xdadbab2efa46d45e845e7e8dbf1ef1886333350f),
(0xdbc20ab2a78e5b6607c8f,0x2636d3a5d5391efffbb0f600260caed5de7e3503f94b07571),
(0xe13af1637e98c1c2d4c8e,0xd4c60ae36f6fe3a27b254f09d5df31b06ae3fdf75350e),
(0x1b7689a0ed084282fa1c8d,0x19d9001763e62707b03b99aab4612869e53b2ba2a45f907c0546),
(0xe69b4349e4ff28293ac90,0xefdceec556c943ce8b222ced5622148a764198435460d544),
(0x1b7b567de6c095b62d4c8e,0x186c49148935a4647f62d0002ffb0a84708f0dececc6ba479534),
(0x34c86ca6b2cad282c6ec8c,0x127eb93ee18e83450f7dbcfeff6c9c2c017d7fef72f14b58e),
(0x36f08203b75b6607c8f,0xd44460e2cf8404e4961d63fb04ad8dfd52f),
(0x112b28d60c8a0d81b23ce0,0x21938c4ec915ed327ace066e935957820812472e1f02050f),
(0x11989b6f0256d71b324cde,0x109c450a7a49b867525319623d745f1180d3094d0d59e),
(0x22542c093fbd40b4f23cdf,0xf7dc92948b18b7da6d960f04f4b8bfad30cb91df196ecd8553),
(0x116bff035aea7199fd52,0x2ca27f61a33cf9ce35ee905066d1898db8c236c2db3a3c6ca513),
(0xea97386329dd6fd0f1bd51,0x2f66356c3fd6eac2af9d38aa60b8e7c0ceca5d8321ae59765a54437446991beee5a345fa6f1ab6518),
(0x478257c932c198470d50,0x36d84faf7f1ec6842ba51463bce69f6dc0929a6887ef3663e3ac6087482857d),
(0x1253d1808593f43c6ef5d51,0x2c4c2f21e5ac1b70974fc138d8f147ff1d7a134700a6227286b12fc2af3d14374fb433cb3a81def2590),
(0x2183540051aa132c470d52,0x1e4ed42c21698a17b45fe464abe4a20a86c847951ef4b21d235a0),
(0xa378f9b9eb32c470d50,0x33d993796fe2769a7f145a2aad7b519),
(0x29ef4b3b4793ce719a0d50,0x152d97e80d26785ded5aea9dd2aa16ae4beec4fb769724543b04d63df587b560),
(0x8b7439ae366f88388cdf,0x5b07ed3c942a6d166df7c552),
(0x861465ae673d9be26e21,0xa6ae0e1e5da4336ff00315e2cb9d33858379db391d2281bb167b52c),
(0x225d28eb99d366b88388cdf,0xa049d15840784d78c8f8afde21327301f50242402ef9167b4ffde359e),
(0x27e6b99cf66f88388cdf,0xa93304b73d83de34e92f78c5ca8a42ea2887a353b),
(0x13282d439ae673d9be21,0x1d14623164eba6853e),
(0x4ea0ad0e6b99cf66f88cdf,0x2c9b4066e889e00d07a7aba0176e5cfe1d576),
(0x20aa636b99d366f88cdf,0x45f908d62d0839f527),
(0x1b7db898dae674d9be26e21,0xbabece48b2f44187cd276216a5403ac2fdaab44897fd747e275539),
(0x225d0e6b99cf66f88388cdf,0x634ab4475b7046fdbc12a9cf3ed4ad1a4b7b92626571),
(0x1327712d7836b9d9be21,0x627e11c34af9551d),
(0x4e8b7cb5363ae766f88cdf,0x78d2ac3f217f362f5ff0077805494f9ffe9530),
(0x55cb5e0fae366f88cdf,0x9f9a603aebf562),
(0x5620be0dae766b88cdf,0x2bb8a2fc9315590),
(0x1f6b1ec116f5cecddcae21,0xfe33e9ad9ba5cbc6db287a25df4012164557),
(0x994166c75cecddcbe21,0x559db9508535533),
(0x275059b0d73b3772f88cdf,0x80287f7b43a61f70f3f3482ef749b7f359f541),
(0x754eb30f836b9d9ae26e21,0x1cb6318f53c82ee6ac71386eea46425c79c7bf351cfe787581),
(0x781b88622deb9d9be26e21,0xf994bd2fb98398cdedee76a01508dabb9d438829a176ecd7ad253d),
(0x1b7db896cd8eb9d9ae26e21,0x135119b29219c082b2ebc97a2c38f0131026db7962c6e909fb537),
(0x1d530f836b8d9be26e21,0xd46c836a171def7bf5fb7bf39f0286159d),
(0x92a268b7ae766b88388cdf,0xbd4cb1815ca2f7a9f29be3dcc50416288b12b0bf593),
(0x962268b7ae766b88388cdf,0x502c8769fd11d21ab2d171a76c46ebcb483c94cc4aed6589),
(0x10c2199482dae673d9be21,0x3c1739e1244b5a7af1c24660daf579),
(0x421883617d17fe70dbb,0x27045df5bb9398020ebfec23b9054379848ff6f8828b590),
(0x30fec2f5efff866c3dbb,0x17cb477e45d553b),
(0x14475bee6d84e18e9dffdbb,0x2dd3566d185fddf6653f760e428417fef7e3f0659646402abeb580739c1539),
(0x1adf736c270c75effec3dbb,0x277de2a294c7ea16ee22f21860e59c),
(0x9a1ae3613863a77fe70dbb,0x10975dfeeaa59b1e91b4227879634fff94ad1d3b41e4bfdd8b45a0),
(0x35bec270c75efff866c3dbb,0x4392199046781dbaeabc7593),
(0x37e9ce21f4bd84f8c,0x380de32598ee73f1197a6169e457ab3a2f021555),
(0x72f10fa7ec27c6d86,0x3297c56050aacf25fa5a9568de2051b),
(0x420d53885deb613cece1,0xd5dc5753d0a2586c32b0d5243c1858c7524f7f32b23511),
(0x857103a7ec279df0cd87,0x25d61641d2b10710a4936ca7c5a63540),
(0x421883deb613cece1,0x6f478c74af112583fd858eda8131950e),
(0x30ffa7ec279df0cd87,0x6ff6b9556b2c9bb7bfa50d),
(0x206d476e6a574bd84e26,0x25d05a45a1d34b0ae70b9ce0bee9c968d18a519f934bcba2fba65cfa91d530),
(0x3e3b6f533a7ec2713d86,0x6057d21d7451c8cf423c7343fa82582874de353d),
(0x81cc36a574bd84e26,0x2a7979de1caddd2b86d438374f7273558e625f4353a2b208b58f),
(0x10c352fa7ec2713d86,0xb164d097e7fc8dcb9ce819e33eba82b7be558),
(0x268899a95deb61388cde,0xca185ce9240b7ed4b34d279e8a42de8487e6a74f9d19f389956f),
(0x137352ba7ec271070cd87,0x940aa30debf4748ed5d892a3d9e28b592),
(0x4a1e5a20f361ff40d84,0x201712ed782c3ef982d0cf464d8b3ea6c3abf9ec34e43d573),
(0x8e3eb5530ffa06c2d86,0xfc2261413d93f506cff6a84aff2facf0089568),
(0x128ae33c620f40d84,0x2db6ca6a22499a76f595c116715b59d6349158d),
(0x2650bf107a06c2d86,0x34ffb681b156bc037910642db5dc9ea057565),
(0x5813a85f881d0361cde,0x160735e87108a715136407a4c53d9a10f32acadf4052744ad54f),
(0x2c754f113a06c270cd87,0x15464ecac4979abbcb2536b86a284924276cbe355d),
(0x3f77f399d81effaebfb36cd7,0xc0eaa57f68eb6c0988ea9151eda11fffa6ccc43d1529),
(0x51e5f415a2ad75fd9b361cd8,0xf54ae7d909f9618b915c03e9d6bf80ea5544),
(0xbe5e32d5effaebfb36cd7,0xc0eaa57f68eb6c0988ea9151eda11fffa6ccc43d1529),
(0xa8416a2ad75fd9b361cd8,0xf54ae7d909f9618b915c03e9d6bf80ea5544),
(0x1d5a74b5d35ebafecdb37cd8,0x2f72142698d6230bb5c3e32604dc52fcf999c0572),
(0xa3ec0516d75fd9afc3361cd9,0x7dd5c5bf9c006ac5fe832288f5ab455f),
(0x5820afe06bafecdb37cd9,0x2f72142698d6230bb5c3e32604dc52fcf999c0572),
(0x415516d75fd9afc3361cd9,0x7dd5c5bf9c006ac5fe832288f5ab455f),
(0x12a205a1f9a0a7d59c1b,0xb0e5ddc8e8b6a1c202de530bf2c42383d3f545),
(0x8dac73b9787d18cac16,0x2547d224b7d64ffa9738291694558),
(0x1234460390967ec17e82,0x6f704a28e2c06e1533526),
(0x897ba9d0f61eec1ae82,0x70f7b48d4fb77f6554),
(0x3cb1ad754e83b4079ffd4e,0x3f0952f5ed45797bdc6e855b40c529),
(0x3816551ec83b14079ffd4e,0x159dfbfd9f64e4310ab7e8a558),
(0x2c08dcefa77afe8f6443c1a,0xc2eeccf71951f7a2e1134dabcb260a907460b4257f2533f5f568),
(0x2c48df6c5a9463c6f8cac16,0xfe5ebc0d87523a14dfb2e3d05fe27afcc1f3fc0da51f),
(0x5b055e755fd1ec45dc15e82,0x407f7569d5fda9f09bde58d),
(0x2af3aafe8f6226681c15e82,0x4080028937474cf9851b),
(0x287899a6118fe2fa95cf54d4f,0x47c946eb7331ad7b275ae751542),
(0x369c6bfa35f315fa408f54d4f,0xcde5e1f4e111fe3ab72577),
(0x2c08dcf19787d18d6c16,0x76500cf42229439d788948061c2f6e12ba2a754a),
(0x2c490ecdd885941eec1a,0xcd53a75a67d6508f999fd3f9a2fc577),
(0x5b055e5eb10d81c19e82,0x533d00b6451093f6154a),
(0x2af2f5886b8b13c17e82,0x57415386451627537),
(0x79699b009ca98eb34aad4d,0x3668480f7c6ed15ca4b64ad055f),
(0xa22d5a3a9f167eb3f54d4f,0x9c0d3b194a8c3fa77da539),
(0xa21504f33f34afa5c19,6174421083751764),
(0xab9b11233f5941eec1a,0x174d4e850f4d94564),
(0xb0232bfa36d8868cc1b,0x37b233c38ca0b21231c9da973589),
(0xaca741e6ad101d5cc18,0x1c914974b74e2588),
(0x11c7d6c08ee060f61eec1a,0x23e70b8c34518269a58f9f25db152f),
(0x250996a5b009e67ec17,0x345d4f1a20e3f20e72db8a25857c),
(0x4c9ccbfa36d88680c1b,0x13572711fd60f5f551),
(0x5811c4776a4e17d18d6c15,0x51563b8f018e39a73c74f5a8a4a5f8cf51e43c9d52b),
(0x58e5f08c7fead101d5cc18,0x831addadb315e118d663bcebd81057a),
(0x5816b398b0b3f443c1b,0x27a235f7b15ea1335c010086157a),
(0xa82d5a47d1a26681c15,0x6511e0beb3a0543),
(0x58119fe53cd888d6c15,0x87096182cb8cbe4666974cede4557),
(0x56f2230b3f34afa5c19,0x67546a35ce834b560),
(0x1c4bf5bffe24df4df4,0x211455de466b178dc959b),
(0xf390f2f5fa4c9dca0e81,0x9ecbb76906f7bed4dd4ad8725859453cf3dbc0399347b5d455b),
(0xef90efb9fa4c9dca0,0x3286918e4025fae713695c31d274530),
(0x513d4bea1e37f11,0x341700c9d3451a12b14dbc92451e953a),
(0x2a895c60b303ca2e81,0x11d4c1d251e55813b9c91c49ca1653572c1561),
(0x2ce62095393e636cb1ca4,0x809419f6897c5a27d4b528ef51accdd6b12fabb31c11c1552515),
(0xf3aea2ea1e37f11f79,0x1e2465f3f7d5a3518dc8d81906e6e86edfd56d7659a),
(0x2ed6292d7fd064bca2e81,0x69f395b25b0e8b005b5df0ce194de0a7082dfb8b42ede799770bbe3592),
(0xeb6e25fedb3eb2df4df4,0x1653e82be8945e525),
(0xe25f5dffdb3eb2df4df4,0x11291baecca106ccab91a08314550),
(0x919eb1ec3a3bffe4fdf2e4f,0x33501ad65a3fa7a5d5bb552),
(0x8f4a3896fa3bfde4fdf4e4ee4e,0x3cec5f1a9cd3c53bff78753b),
(0xa3896fa3bfde4fdf4e4ee4e,0x10b9082a6c4e8432e9f56f),
(0xe25e1af83f0bf29e3d,0xa6822da16f2e2a29645eddf95510),
(0xface25f0af6de8ce8c,0x13696d9866a6e8905525dc8b53d0c3bc82e539),
(0xd4af69e25ef1e8ce8c,0x25746c7c1850c2c2d3d4a6650c),
(0xe33f69e25ef1f79e8ce8c,0xf2177e874d7979ca24ab62b35562bc3824bebf30675c171965e2df589),
(0x4bbd4ce25f0aef1e8ce8c,0x1e1fd3b15de189a73b55b60c1b35a0),
(0xd12f7ff68e25f29eb2eb2,0x1e23ff31a25a3aa2473f50e6ba83afd27591),
(0x1c6769f8dfda389ce7f29e3d,0x1b7fbd6ed3b6b96a95998b593),
(0xeb6e33e2739fa3cfadf2df2,0x3aea47c76fd85f77c6291f54a),
(0x95bae3c6fe3bf8e15e15,162024473941),
(0xd71e37f18e0de15e15e0d,309882307923),
(0x141b52fb378dfba6d9db3e81,0x42dffeb18d6d8663b3c71fbfda1b2352a),
(0x12b752ba878dfba6d9db3,0x5c6295252338f735a3263bc41cddb3f514),
(0x352bb378dfba6d9db3e81,0x769ff31ec51f02a1c1550f),
(0x381fc4fa878dfba7c2ed9db3,0x25d80420bbfc8ffbf640506e3bfd59f8c7b9151cc33a3a20659e),
(0x3c4fb378dfba7c2ed9db3e81,0xef4ad39eae484643e485e2f47e56338ee0dd8c98959e),
(0x28350b48cf61ffa5fc56,0x1a0e69117da29ae7c7c1e9562),
(0x8576da609dfa0caac54,0x12afe4753fa6c6b6c0b6a973e34f518),
(0x8508576da609e24b754c58,0x169f6547d6420214287a6c7d7889925655e),
(0x3e3b6fdaf9bd0655241c54,0x44c46fecb9ce3a0b23577),
(0xa64a6b42d233d87ff7ac56,0x2e1ab44095c0cd310aafd933723c6e7907bef5585),
(0x8f6a7226fcd7bbc53e23e23,0x5b8812c6e935aa01c797e5694571),
(0x16882b43229d19facc56,0x28b7c4e7b4fd721082e57956542),
(0xaf96bbfbe253679ac58e3c,0x3e800cd6dd23da87ad8844592),
(0x4154c3bf937a8bcf0c54e3c,0x5276d04789d7cdc33b095467858b),
(0x266897f2e96f7f7c4a57c54,0xc3a21f8f6b5413424ea397a8381d0562683066abdc817da0f84fab24fe629d8cc56f),
(0x897483fb89877f26f501c58,0x4a623c2111d72ea99facc49a27a7909b364a1b0e7a66923925f79b0105224569),
(0x4cca89a7bbfa8cfe1245c56e3c,0x3cc0a7c656804d1eff3500c4bd41e5d7dae41f4ba8145d0b98c764fa4db2936cae6a534),
(0x534525f6e6a3e253679ac58e3c,0x44f40d7a61081084d1d7233f9860e3ff3171f0478df93d4a45b374f61dcc8abd50bae522),
(0xa834f4d1a92fc4a65d01c58e62,0x8a768a2661f2502bb234ee7d44196db141aef6d9473f7ef13b7a2e35b6f37b5bc07f636e6d84236149351d),
(0xa4a26fe8519fbb257c54e62,0xbbc219390b61c1b8779d65c51b746bb8521e3429ff0a9ef90a34bc5b76753562),
(0x18082cd8ff1ff6fbb257c54e62,0x3fe110de47843f3016f06785c99cb14634d6e29b37a6298d95c506e3541),
(0x5f06020ad362805147bfc53,0x6881e64e4ad76d9c09daf7bf67313c524bce608c17c3233e4fad353f),
(0x13358f6028b7d07e0c57ee2,0x226f91bf51daa0e12aa6ee6bae6729b8a5aec398bad519),
(0x18e24abda6760268511c55,0x975c3a4d2844c2c92989fd9d6763cd28ea9ab4034ca513),
(0x53c84e34b6281512fbcc53,0xd2bdead42dee1c058a50c655888ce89e834ea1bb71ec055c),
(0x6387481cb5fbda66c57,0xdf4457d792fb3d08fbdb83a644f28fca532),
(0x198b2a0afd6a68511c55,0x23021c476e836735872b8e0d46fae17587),
(0x1f1ade37d8344bef225c53,0x9fb067f390b2596494510ed6333dbff940752aee60f5bc4e696567),
(0x68bef2d5f5a9a14477ac55,0xa4a2208d1844c1f61f0fb78c7ad4ea97b18c0aafbcbd52ac15f058e),
(0x7c5d682def699ccfc57,0x4b8f7b9e9fe6f2036726780ed3f25cf5459baea51a),
(0x1305fe03760d12fd4a66c57,0x22ee94c479cdbb772913decd47fde566d52ec7b20faef1578),
(0x11da1f60d2bfbda7f511c55,0x2baef2293deb801d4d3beb89024676733f22a0b067f5e8a9b546),
(0x1b4c9c5e0fa9a656470eb2d43,0x146995225916e66e8766a5aca6bc6bc1a4cbdbce0e88513),
(0x377cbc685140d227eb1d43,0x146995225916e66e8766a5aca6bc6bc1a4cbdbce0e88513),
(0xa3cb8a976db6b42dc1be4ee4e,0x11d4d82ba238e932e90ae0b1f719bb4dcc640c523),
(0x9193deaba86edaaa89408d42,0xe51d95cca5b91fcd3575f74622882b4a3835d200f7590),
(0x236ce48bfd138d9595dd42,0xe51d95cca5b91fcd3575f74622882b4a3835d200f7590),
(0x39b3e5479c4e43c81c2c1a,0x7d70911fa04eb5681bc22a1609f8d0c54a),
(0xd48d5b4afc9e0655c19,0x1fdafad36ba5155bd9f1d259539),
(0x53da59a7a68bf6cf37cdc54ef9,0x10982684a5bd50b9ba800a52eac2ff41fa95c70131fc67ba060e7d5fd92233d88ffe3cf10f03360d52b),
(0x4f3517a7a68bf0a48d01c58,0xae88ba3ebbb3eaba43a5bf0c245a789595ca45106e6a4ff23600459ae20565a2),
(0x504525136a179e277c58ef9,0x961f6b77d9df368d3f842bb79ebd10b32348e290d96c0977d961148ad8403bef15bfe551e),
(0xd34e7d03345411247a52576a1dde,0x618cc3250db535e38aef776ab402269b322e1a074339ddd65c7e00456c),
(0x108da6dcb6237334cfc89c0d42,0x63017e3f1eb36989282fff61394095a02838d0591),
(0x23d25889a96679cfa7cd6a178addf,0x9ecfb3bf555e92e1b460cf8ce39f5da1f75f6e30023c4c6d1b2a9587),
(0x279a5889a96679cfa7acea0ddf,0x618cc3250db535e38aef776ab402269b322e1a074339ddd65c7e00456c),
(0x31a320b78c88a251df15d43,0x1c4b8ba1314abb02d717ed6b5cc91ba2c33259515),
(0x25889a96679cfa7cd6a178addf,0x1006a04e2e6021244563f4c70af9fae0341b78e53046374cc9cb9541),
(0x4b2a7fc1a4351525bd01c58,0x17232afc9a1c0678b3f6fda605fbc4bf152c39d3f2835d6b919040db26bd7a2c4be8c3454f),
(0xfec2c5ac63896fc9e0146bd4f,0x4a2bb61cd71da4885252cd9e501c667098df1a195019c454aa53e),
(0x4b26c798a6a7b1257c54,0xa02f52d79adbb66874d7749708446304bfaac8530e9c358c),
(0x3dfe8ff1c2535818f9c0d4f,0x4a2bb61cd71da4885252cd9e501c667098df1a195019c454aa53e),
(0xabced96c90c9aa26d01c58,0x41ad0b60d1023269a758d2414609befac558fdcce8ac07bc4564),
(0x246d5758225cfc253569c1d4d,0x946738c74aaa665679f3191e20a49f9fce11150f),
(0xb50abced96d16e8aa48d01c58,0x10bc5a4fc2403de2b10dda402dc8619083830ecda3d17b3050b42905ba5028e5251d),
(0xabcf096bc19354f37cdc54e63,0x416171a775cbd8111e6c13f27e712b76351bda469e044b7223985e50539),
(0xd6a92afa646aa846db3569c1d4d,0x27601fa959a8733c162618117dc4bda50693a8866d9d1534fe203badb43ee593),
(0x6d480b9f070c634cfde46b9fad4d,0xe9051cbff2cd96748f5e1fb604e279c6d2f7dfa5aa4dd5460d253c1c1e0e1222521),
(0xb50abec116fdff9e257c54,0x729737e7245acf7fc4fdcbebf059b34c4143ef560),
(0xabec116fdff9e277c58e63,0x9109ce532e757e3c8021cce9cc0e9087ccb675e671b3e516),
(0x2847676ec97d9a698abf16d4e,0x27601fa959a8733c162618117dc4bda50693a8866d9d1534fe203badb43ee593),
(0x2b8ba1b1b70df7a88f164a4d4f,0x2ecfe258d8c703edaedeb01aac0d400f9dd79e8523e28e04459487444e60a6857f),
(0x503bde833de13c248c57,0x15aa7e40860159b657ada737c3f9ccd1ce596),
(0x2267c97bc27888c96b15cd2,0x58dc7877901ad37093d568),
(0xfd8ff4edae33e8fe33f67f05,0x19411dd9e500b39840a01ad81edb8997a62ed178cefdc04eab59523),
(0xf8fedae33e8fe33f67f05f8f,0x3bd75cbcf409e3c2c4d2b1e6b7ad14f934b2004521),
(0xfd9f1efc3ea8e8fe33f67f05f1e,0x6d99dcba0b2cec6fa3542e9b233b1f0397b4ae81896b46acf59a),
(0xfd3fd6fc3fe2e8fe02e02,0xb37d61a6351b2818d6e0a6d00b3c6cbf48990581b12e1b9e108ce8bbab599),
(0xff3ff2f87fe2f20ef6,0x90db038a3aa20f3e219244fcd4faf9b64bf9f4f065d713a1251b),
(0xf3ff82fb4f8bfbe,0xfc72ed022be1ed56a),
(0xf82faef84f88e8de8d,0xc4c1479fedff8e0cb1716354b),
(0x51f51a54bd4aea1eedeed,0x699a6927cffd871d8a1a3c2270f651786cb436bda0ec6e165dca56e),
(0x51a54bd4aea1ed3eeded3,0x89b62b0973b669ceaaca71acc5f4274048b51aea9a295e18f0f10577),
(0x3db3f8fcbfd03f8d12f2feaf,0x30f68d0bf47ca3045b1caac379eb3caceb43d046d2497beccdbabdb0571584db8ba8576),
(0x3cfff8fcbfd03f8d12f2feaf,0x463deaa4a5f31acb1a562b373cd0b0442f9e6584b8447be1fa64ebdf6ce78a539),
(0x3febf0be57fc7fdd13e92e6f,0xea9788d4e992f5996485e070f5b61e81e515f1ae10679c2e88cedbd3efaf1b73bde6ca536),
(0x3f03e57d03fad13e92fb0e6feaf,0x3d528f9f4b45f19225c2ecf60d6ef4774771562745e370cd0aa42c2ca052f),
(0x6a954d1eaa729f45ca62d70,0x49cc40dec9efcdb725c5777d967188eaa45cba59e),
(0x3daffdfff3fdbfed13fc6,0xd7a103207c34f09a17a7ea8f3ae3776d850c96cccee6d8574d3ad65a57e9823ab43337a89552f),
(0x552feed4cf77ec2fa6fb2fa6,0xe335665f9e15dc1d7a961a9a89cee8fccf80e348b24704527f36469954599),
(0x54fffafd3d4cfddfbcfbc,0xad79e9ccd460959430b801ab9b3861946d0e511135d1fca537),
(0x4f1fcea7ed4bf99ea1fbd,0x1042ba09c6860c2b2ebc51b),
(0x2f062cc91eb1f74fdfe5c,0x1c6dc138b610d59ad9a5dc26352ac6916a0b8f9e1c7e99f2e3fdd0bbde587),
(0x2d0c92c93fc7f74e5cfd4,0x10f3dba524f888ed73393366b830955b89b592c004587),
(0x307ff4f9d956c94eb1,0x11190de5c0496c798be21ba58a04e97e63e9caa236cc556),
(0x30fc6a652c95eb1e9de9d,0x2fc15ca9e3ab05e816a807095999d9e1d41c48e2111576),
(0x2f7970937c91fc7e5cf2c,0x3342fa537dfe242a677b501c3f9f3a72df2b514),
(0x30a3182d0c94fc7e5cf2c,0xbb82e94c3cc5f3dd8ef02275d3ee633d2ef5569),
(0xeb1edce44e43f74fdfe5ce43,0xbed4ba3bd01ab1f238985843a0d542d6bf375d509a62b28c83f6451f058a6206f567),
(0xe13edce94e43f74e5ce43e94,0x3991a75942b1e9b15f5bdf568bba21d40bbedf169651b),
(0xf27fc8e13eb1e44e43e43,0x316cf12ec02d92e07553703b5778beeb58a3c491eaf4d04cd0a451f),
(0xffdfc8e13eb1e44eb1fdc,0xc150767f820318ea32da3729a39b86123308023e1d47700333e8ab84ffcaf9970171ea517),
(0xfa2f4ee13f9ee44eb1e9de9d,0x15be757f4d646f71c554f98b939cae16dc75ea18abb946a632b5ddb3c4828c6854e),
(0xf4ee13f9ee44e43e9de43e9d,0xeb431f962befd37cd848deb6634e7a402bbb2d8df016cb801428c51b),
(0xed5fe4fdee13e44e44e5c,0x11b15227416873c1af00998230657e44744b71a0fb256d),
(0xfe4fdef78e13e44e44e5c,0x11b15227416873c1af00998230657e44744b71a0fb256d),
(0xfa2ed5f32e13e44e44e5cf2c,0x29174e16bf218a46021b0f17b5ec3936aa914d72d1560b9f21da44daec51b),
(0xed5f32e13e44e43e5ce43f2c,0x12df1fe3ab97bb4d72cc54b9210ae7f7abaae7c0573),
(0xfa2f32f78e13e44e44e5cf2c,0x4e96eb3cdb7d3874360ea469966886466120d68dcfb19e16b6e1bf5587537),
(0xf32f78e13e44e43e5ce43f2c,0x420852cbc4b18e733c9147cb6843981ae77d4a80544),
(0xfa2ed5e13e44e44e9de5ce9d,0x6458dd8cefc013268ba96288b64ee8b34b57cf6b290330e2633df88840c54d),
(0xed5e13e44e43e9de5ce43e9d,0x8bcf4b2c079669e6386bc342e1667b0da6eb9f6253a),
(0xffbfd1f6ee7df03f03e0be0b,0x29e551c40a332eaec2644f267d9f88d01b751f335633bcee9a9eaa4bc136732f872092766690de1557ead0563),
(6146587752623067,0x1a9a6ed82673cb0856a),
(0x5dad92a6642aa4,0xe7f3d4c8198468920354d),
(67295394997215,0x57ff5f5f70bb7750d),
(581174346083290,0x33747bef4fa9e55b),
(0x8e193c145faaa,0x45d60c2413845aca2524),
(40387588113368,0xe6ac21aa4c528),
(0x701d980217dc,0x1c97d0c4156bcd6a215ff782c546),
(279022385152,920842179924),
(27063473764336,1391117202775),
(824770918430,3332637414798),
(29384228497422,227728835977),
(331514379368,224018056498),
(1404487125026,920842179924),
(0x9304de53b3b,49901561159),
(0x8049c1b8c817,82814963553594),
(276261399650,428446115092),
(4226571651057,0xefd2d1d1595),
(1469229267302,1391113557276),
(40661840148495,6971561788715),
(8586502494194,8782374305),
(232873896111,17586087212),
(6562647660535,117617521992),
(1473865168907,670008710),
(4536906508295,883766650)
]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def localFloorPool : Array Nat := #[107773, 143743, 144271, 158293, 193327, 194911, 237163, 262111, 388111, 390751, 570991, 579583, 699007, 770047, 862207, 1140967, 1163263, 1397761, 1728511, 1735807, 2094991, 2534953, 3079627, 4600447, 10154743, 11184127, 12404803, 12407047, 12458791, 13620223, 15184627, 16404757, 16759681, 16777183, 18466303, 20562481, 22368223, 24412447, 24812497, 24922111, 25010143, 25083391, 33292033, 33548287, 33554167, 36792991, 36803071, 36829951, 37224163, 38200381, 44728351, 45083263, 49209343, 49211527, 49217527, 54172633, 55181311, 55220107, 61215631, 66113041, 67108351, 67400743, 67412647, 73357483, 74148511, 80939743, 89456671, 90166183, 99551743, 100323367, 100335583, 109758463, 134825983, 135133183, 147214303, 148296991, 148897663, 197755807, 198514207, 199102471, 206202061, 219000577, 220725247, 222618511, 242841373, 294428671, 296545663, 297758947, 297793303, 297994471, 357826687, 484120807, 524955007, 529000447, 529793023, 532610821, 536866807, 584171551, 584175103, 588775423, 590938111, 593080321, 593198071, 593421001, 593492863, 794067583, 796413697, 860000085, 875987071, 882789847, 887343103, 940000093, 979450111, 1049719261, 1059584671, 1073733343, 1186985983, 1191032383, 1191172963, 1191178927, 1305877723, 1308819073, 1315910377, 1420000141, 1431308287, 1562466013, 1574767393, 1574961151, 1752003607, 2130434143, 2147205121, 2147477503, 2336417221, 2382060223, 2393112223, 2540000253, 2640031903, 2851343293, 2885156863, 3153719551, 3190029823, 3210331393, 3210739711, 3467126527, 4260888607, 4658403433, 4710218167, 4786126753, 4884248841, 5264436577, 5264495503, 5660000565, 5769609343, 6402473983, 6420658807, 7062305311, 7835600767, 8522760703, 8588877823, 9346735687, 9489450241, 10279297663, 10360287103, 10560320521, 11405447887, 11450451967, 11450458111, 11539174663, 12499172863, 12501251857, 12597568033, 12598133143, 12598139143, 12599687167, 12704816881, 12705168031, 12705168271, 12803637247, 12838666591, 12842598721, 12842857801, 13975453411, 14016049183, 14135883577, 14135961121, 16928014303, 16930829287, 16930832383, 17043546271, 18635385751, 18840669823, 18907114873, 18982365823, 19058862847, 20717133823, 20720198143, 20720574463, 22810458823, 23082543103, 25232740327, 25312567327, 25405694563, 25606672033, 25610398207, 25677455623, 25682160001, 25685392351, 25685917687, 27890654083, 28098166783, 28272692233, 37681332223, 37725421567, 37820006647, 37963685887, 41268912127, 41434255633, 41593784857, 45965708167, 50465480671, 50677989463, 50819268607, 51031212031, 51364515967, 51371181313, 51371835391, 56497394053, 56504090623, 61220006121, 61766989513, 62186431903, 62677728583, 62685446143, 68718952447, 75427643743, 75630032161, 75637981183, 75639554047, 83579571871, 91592433661, 92324315263, 92341796863, 100784824831, 100785192961, 100797496831, 100931600383, 102441680863, 102741573631, 111763200511, 111822145663, 112997369983, 113011195903, 113011324927, 124373200087, 135446632927, 137422045183, 137437872127, 151275673831, 151856150527, 152470173187, 166352415703, 166372883617, 167210893567, 168468329983, 183207262207, 183218122783, 183240753151, 201569265151, 201595027327, 203877801793, 205487273983, 222742080481, 223153316863, 224757573097, 226020926167, 272729643007, 273964609537, 274842255487, 274842779647, 274842779713, 301450057477, 303662231647, 303712237567, 331473564511, 331811713951, 332705624737, 366480965503, 369297162001, 369300078463, 369366460927, 374889574207, 403119762337, 403119870463, 403726131583, 406554099583, 407761860607, 409763584927, 410923927423, 445418376373, 450761725663, 451976898577, 451980014623, 452045176831, 501486891007, 537464407111, 542409490243, 549686607871, 552244404223, 598103742463, 598191669247, 602804052511, 609883610851, 729934523701, 732961931263, 732962914303, 738594522103, 738598704391, 799977260857, 806281527313, 821843661061, 821943604231, 883876900063, 894577159303, 940000000093, 1002946746391, 1002972656533, 1099374264577, 1099500093463, 1099503239167, 1196183068543, 1210205318521, 1214871759487, 1219761373183, 1471361860447, 1477189044223, 1586660158665, 1600152141823, 1626216562687, 1626216594943, 1638200016381, 1788856523281, 1809365326393, 1982659107223, 2181560338423, 2198746432261, 2199006445567, 2385329370751, 2392781225983, 2403774960127, 2411602759711, 2420461112863, 2439536771071, 2540000000253, 2931310637053, 2954576789503, 3224977224991, 3224983568383, 3287790145537, 3615853912063, 3616288456831, 3616345825297, 3616351371271, 3618804650023, 3632677018183, 3632677140991, 3647381700607, 3919340391933, 4011827654143, 4383439631617, 4417875026497, 4784034161173, 4823205231937, 4828853768191, 4832006575111, 4840816946047, 5406775096831, 5660000000565, 5862620225533, 6459581421823, 6480010896511, 6504866244607, 6556248814207, 6575441899903, 6575548441921, 7232669623903, 8023655309311, 8420000000841, 8668569646591, 8668584593407, 8727304620031, 8796067856383, 9541317099877, 9568068002497, 11819716176511, 11819749993087, 13009827110911, 13048442028031, 13063964922367, 13151018888977, 14200000000141, 14352011644153, 14465018747671, 16047335003263, 19142133415423, 19315415842627, 19363802556421, 19445172376117, 19447611907231, 21366529224967, 21458467860607, 23639453499391, 25400000000253, 25838523240703, 26096759078911, 28402061838463, 28772466192607, 28929865920727, 28930305930271, 31727623086517, 31844469530623, 34488263448825, 34905182830591, 35067519924223, 35184036545023, 35184094183423, 35343033917791, 35343099920383, 38721769165063, 41937864193785, 42789821850751, 46900985921473, 52038831797863, 52038927884287, 52193518026751, 52598036946943, 52603270255903, 57545045049343, 63455282971207, 64181406873607, 64189119060193, 64189707310207, 70359915184837, 70367987107381, 70368206127103, 70368542818303, 70687283707903, 70687283740543, 77158908864007, 84857379746641, 84871506174463, 85612489365511, 86509728957697, 93801479137501, 103199176835077, 104077065698833, 104857401048573, 104899942744327, 113593944066103, 115089870581761, 115720156878847, 127227528259393, 128363938692607, 141349560000511, 154342433204551, 154887519851527, 154910568185887, 156111456977023, 171131211492223, 172478824742911, 188334277518847, 191300601913005, 206407281415063, 206432677658737, 206433273511903, 207333261194497, 210388756404223, 210414132408343, 227216490758143, 231445101332551, 231447196565503, 232535251666303, 256759082371711, 256761067471231, 256761734769907, 279273814360063, 281474439839743, 281580495300127, 306274134622207, 308684832854737, 309007749046081, 309046653452287, 309812265672757, 309813170929663, 312222469357951, 339485570416711, 340729949518207, 345013679896663, 419378604193785, 420775690029151, 462892975522687, 505994628338047, 562879086460927, 565418428333183, 617295238141951, 619550112884281, 619625089528897, 619626341570791, 622421684160007, 624517293674503, 684525546318463, 750324528907543, 825594202030111, 825594218676223, 825631102748887, 832517981481343, 925674450715141, 1019021843103871, 1026891999840991, 1100600000011005, 1109394324979711, 1109578850674687, 1125761394137983, 1125762467889151, 1125891048464383, 1243627754733073, 1244843369103871, 1369791991775743, 1506426012865237, 1586660000158665, 1665290384179327, 1683304581080593, 1683346949146111, 1839908618399085, 1851577044303871, 1867444736321767, 1867459422322687, 2008409858295481, 2030243246191903, 2442576732479263, 2489686738207231, 2509358020363351, 3025469105204977, 3025482303930367, 3302524461320983, 3317768824684543, 3356783286321151, 3366696874805377, 3703122552504391, 4071304034631751, 4076023090566913, 4076060081525671, 4468381163913727, 4502997128466943, 4957000682676817, 4957147636957183, 5431731307118161, 5435735313212527, 6050950103957503, 6605051971912831, 6660160387100887, 6660163554917527, 6661162128146431, 7327156219674751, 7406287166915071, 8150961034723327, 8215220079559711, 8216139691263487, 9006069680463871, 9006073438618111, 9889417460416513, 9912796476023647, 9913993071951967, 9952217956081663, 9958746555805447, 10777400000107773, 10870885429400077, 10986261180059551, 11073062555615743, 13320320002545151, 13321966073151487, 13466437586747713, 13980140001398013, 14539836547891231, 14812575216723967, 14822320441739263, 15631340001563133, 16285215831461761, 17751093711604807, 18012036026040703, 19694998013940631, 19752680368185343, 19903904946632197, 19984513086435031, 21806888981433727, 22024915543904263, 24203609297076487, 26419065379899391, 26420195019562111, 26423407939692031, 26455317055275007, 26545957136987263, 26929696605200383, 26929798274220031, 29190929705124013, 34488260003448825, 39657181077190657, 41937860004193785, 58785951792385273, 65509877942025247, 71494098590367997, 71494507702517791, 71817073085976703, 72057452270452801, 80299453939453633, 87633532720497151, 96797612866277503, 96827207303823361, 106574891921165077, 106575730439094271, 118483088591126911, 131460963197285503, 143042592586675927, 144169889197760497, 144747533418747991, 158021471767965853, 173811975368572927, 192106360312037503, 215437564261203967, 262921542503224447, 288194092335890527, 288194916767514751, 289530674187075583, 317248669704376327, 318588944002648063, 335543660033554365, 369326060036932605, 387261734898893317, 422723334742081543, 426250240014344287, 426301693336252927, 473945409513979903, 501667820050166781, 521724772975904767, 576385281631076881, 576389833798713343, 576455065238808607, 579065810447302663, 634497371916468223, 636737410388461567, 671083340067108333, 700953943710113791, 956139223783979233, 984186860098418685, 1390533149812245511, 1417375405004353831, 1718683939252208671, 1723714111665217663, 1803323660180332365, 1968701060196870105, 2547454359910564183, 2549439219923162143, 2557709678677396807, 2834706593019002887, 3300033740330003373, 3382203318007758847, 3792001953580463263, 4206706192849669633, 4550051639503357951, 4575621084090466303, 4611087886249639933, 4611105474140708863, 5075354507570282497, 5561452509216155911, 6764405540261986303, 7940510540794051053, 9223299189914502271, 10196051974851559441, 11869857261186985725, 12391629996576219457, 13161588261316158825, 13528787467800428671, 13788044115067602943, 15084973199105617921, 15631340000001563133, 15881021061588102105, 18176316607708627117, 18444325165241237887, 18444457085229875197, 24589501542489915391, 24780283427341827841, 27054292601913999397, 27057621325962021247, 27280029952121501767, 27280783191288148351, 27283386534994116607, 27580035034203033727, 30356112763262079103, 40928677935234171007, 41937860000004193785, 42949672944294967293, 45355305488645163007, 47646928464764692845, 54566773069954678783, 73777318247530563583, 83885420000008388541, 88993969817150170897, 90710528342592978943, 107854788230937194527, 108216830059369422847, 108229633816227741847, 117755084601177550845, 121329861432642242047, 121409455444208123281, 160557228137744975671, 171777556477177755645, 218266666617494400001, 267128287166096169991, 295109263952479273537, 396604997395776798721, 439979749434527326207, 970759889278189174783, 1432945183449996664831, 1764865366303755353401, 2361165186354391304191, 3530173587868262334463, 4722330451804900294687, 5197752831113855629663, 10435574468908624060693, 16053370220001605337021, 17093766063784102467583, 124256254417852162179073, 225930463334660598923263, 975887416559845876170751, 2630447559477487210201087, 4031900546540403190054653, 23779174371068945893979143, 28918871776556366326517791]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def excluded : List Nat := [7, 31, 473257, 1254523, 2097421, 2842591, 2855221, 3467923, 4200583, 4204807, 5143807, 5680963, 5709601, 5724007, 5725273, 7580527, 8371927, 8400823, 8409403, 8566177, 9022513, 9377371, 3537151447, 3856895257, 5643236407, 6200761537, 7074302551, 8536047991, 1456051318681, 4370457100201, 7941394530217, 8809976983207]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def tailData : Nat → Nat × List Nat
  | 100000 => (17,[])
  | 1000000 => (31,[3, 7, 31, 47, 233])
  | 10000000 => (31,[3, 7, 31, 233])
  | 100000000 => (31,[3, 7, 233])
  | 10000000000 => (61,[3, 7, 23, 31, 127, 223, 431, 2351, 6361, 13367, 179951])
  | 100000000000 => (61,[3, 7, 23, 127, 223, 431, 2351, 6361, 13367, 179951])
  | 10000000000000 => (61,[3, 7, 23, 127, 2351, 6361, 179951])
  | 100000000000000 => (61,[3, 7, 23, 127, 2351, 6361, 179951])
  | 10000000000000000 => (61,[3, 7, 23, 179951])
  | _ => (0,[])
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def data : Data := ⟨primeValues,children,divisorValues,entries,locals,excluded,tailData⟩
end OMA.CompactOdd.Slim.Content
end

section
namespace OMA.CompactOdd.Depth
open OMA.ExponentThirteenParent Erdos1052.Research
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def universal (c : Nat) : ℚ := (c:ℚ)/((c:ℚ)-1)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def ceiling (p : Nat) : ℚ := ((p:ℚ)+1)/((p:ℚ)-1)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def peak (f : Nat → ℚ) (b : ℚ) : List Nat → ℚ
  | [] => b
  | p::ps => max (f p) (peak f b ps)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_peak (f : Nat → ℚ) (b : ℚ) (xs : List Nat) : b≤peak f b xs := by
  induction xs with
  | nil => exact le_rfl
  | cons p ps ih => exact ih.trans (le_max_right _ _)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mem_peak (f : Nat → ℚ) (b : ℚ) (xs : List Nat) (p : Nat) (hp : p∈xs) : f p≤peak f b xs := by
  induction xs with
  | nil => contradiction
  | cons q qs ih =>
    rcases List.mem_cons.mp hp with eq|h
    · subst p; exact le_max_left _ _
    · exact (ih h).trans (le_max_right _ _)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem peak_le {f : Nat → ℚ} {b B : ℚ} {xs : List Nat} (base : b≤B) (h : ∀p∈xs,f p≤B) : peak f b xs≤B := by
  induction xs with
  | nil => exact base
  | cons p ps ih => exact max_le (h p (by simp)) (ih (fun q hq => h q (List.mem_cons_of_mem p hq)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ceiling_le {p c : Nat} (hc : 1<c) (hp : 2*c≤p+1) : ceiling p≤universal c := by
  have pl : 1<p := by omega
  have x : (0:ℚ)<(c:ℚ)-1 := by exact_mod_cast (show 0<(c:Int)-1 by omega)
  have y : (0:ℚ)<(p:ℚ)-1 := by exact_mod_cast (show 0<(p:Int)-1 by omega)
  have e : (2:ℚ)*c≤p+1 := by exact_mod_cast hp
  apply (div_le_div_iff₀ y x).mpr
  nlinarith only [e]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem factor_universal {p : Nat} (hp : 1<p) : supportFactor p*universal p=ceiling p := by
  have nz : (p:ℚ) ≠ 0 := by positivity
  unfold supportFactor universal ceiling
  field_simp
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem parent_large (T c : Nat) (hc : 1<c) : 2*c≤firstParent T c+1 := by
  let j := (T+1)/(2*c)+1
  have jj : 1≤j := Nat.succ_le_succ (Nat.zero_le _)
  have hj : 1≤adjust j c := by
    unfold adjust
    split
    · exact jj
    · split <;> omega
  have pm := Nat.mul_le_mul_right (2*c) hj
  change 2*c≤adjust j c*(2*c)-1+1
  omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def bound (T : Nat) (parents : Nat → List Nat) : Nat → Nat → ℚ
  | 0,c => universal c
  | d+1,c => peak (fun p => supportFactor p*bound T parents d p) (ceiling (firstParent T c)) (parents c)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem decreases {C : Finset Nat} {T : Nat} {parents : Nat → List Nat}
    (large : ∀c∈C,1<c) (links : ∀c∈C,∀p∈parents c, p∈C ∧ 2*c≤p+1)
    (d : Nat) : ∀ c∈C, bound T parents (d+1) c≤bound T parents d c := by
  induction d with
  | zero =>
    intro c hc
    apply peak_le (ceiling_le (large c hc) (parent_large _ _ (large c hc)))
    intro p hp
    obtain ⟨mem,ge⟩ := links c hc p hp
    change supportFactor p*universal p≤universal c
    rw [factor_universal (large p mem)]
    exact ceiling_le (large c hc) ge
  | succ d ih =>
    intro c hc
    apply peak_le (base_peak _ _ _)
    intro p hp
    have pv := (links c hc p hp).1
    exact (mul_le_mul_of_nonneg_left (ih p pv) (by unfold supportFactor; positivity)).trans
      (mem_peak _ _ _ p hp)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edges {C : Finset Nat} {T : Nat} {parents : Nat → List Nat}
    (large : ∀c∈C,1<c) (links : ∀c∈C,∀p∈parents c,p∈C ∧ 2*c≤p+1)
    (d p c : Nat) (cp : c∈C) (mem : p∈parents c) :
    supportFactor p*bound T parents (d+1) p ≤ bound T parents (d+1) c := by
  exact (mul_le_mul_of_nonneg_left (decreases large links d p (links c cp p mem).1)
    (by unfold supportFactor; positivity)).trans (mem_peak _ _ _ p mem)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cross (T : Nat) (parents : Nat → List Nat) (d c : Nat) :
    ceiling (firstParent T c)≤bound T parents (d+1) c := base_peak _ _ _
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ge_one {T c : Nat} (parents : Nat → List Nat) (d : Nat) (large : 1<c) :
    1≤bound T parents (d+1) c := by
  apply le_trans _ (cross T parents d c)
  have p := parent_large T c large
  have en : 1<firstParent T c := by omega
  unfold ceiling
  apply (le_div_iff₀ (show (0:ℚ)<(firstParent T c:ℚ)-1 by exact_mod_cast (show 0<(firstParent T c:Int)-1 by omega))).mpr
  linarith
end OMA.CompactOdd.Depth
end

section
namespace OMA.CompactOdd.Depth
open Finset OMA.SharpNode Erdos1052.Research OMA.ChainCertificate
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def parentsFor (candidates : List Nat) (c : Nat) : List Nat :=
  candidates.filter (fun p => decide (p%3=1 ∧ 2*c≤p+1 ∧ c∣p+1))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem odd_growth {c p : Nat} (oddC : c%2=1) (oddP : p%2=1) (div : c∣p+1) : 2*c≤p+1 := by
  obtain ⟨k,e⟩ := div
  have pos : 0<k := by
    by_contra! bad
    have z : k=0 := by omega
    simp [z] at e
  have ne : k≠1 := by intro h; rw [h,mul_one] at e; omega
  have h := Nat.mul_le_mul_left c (by omega : 2≤k)
  omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def shortOK (d T b K : Nat) (ds : List Nat) (z : Row) : Prop :=
  let I := z.found.toFinset
  let C := z.possible.toFinset
  let U := (unused z.found).toFinset
  let L := (pureLeaves z.found z.possible).toFinset
  let B := bound T (parentsFor z.possible) (d+1)
  (∀p∈C, 3<p ∧ p%2=1) ∧
  (∀c∈I, c∉U → ∃s∈I,c∣s+1) ∧ (∀p∈U,p∈C ∧ p≤T) ∧ (∀p∈L,p∈C ∧ p≤T ∧ 3<p) ∧
  (∀p∈C,p∉I → p+1=2^((p+1).log2) → p∈L) ∧
  K%2=1 ∧ (2:ℚ)/2^K<3/4 ∧
  (∀i∈List.range K, 2^i-1≤T ∨ ∃v∈ds,2≤v ∧ v<2^i-1 ∧ v∣2^i-1) ∧
  (1+1/(2:ℚ)^b)*(2^15/3^9)*(∏p∈I,supportFactor p)*(∏c∈U,B c)*
    (∏p∈L,(supportFactor p * B p))*(1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹<2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
instance (d T b K : Nat) (ds : List Nat) (z : Row) : Decidable (shortOK d T b K ds z) := by
  unfold shortOK
  infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem short_sound {P : Finset Nat} {a d T b K : Nat} {ds : List Nat} {z : Row}
    (r : Residual P a) (hz : z.Holds P T) (hb : b≤a)
    (res : ∀p∈P, p∉z.found.toFinset → p%3=1)
    (pass : decide (shortOK d T b K ds z)=true) : False := by
  obtain ⟨odd,budget,iu,il,pure,par,big,floor,numeric⟩ := of_decide_eq_true pass
  have large (p : Nat) (hp : p∈z.possible.toFinset) : 1<p := by have := (odd p hp).1; omega
  have rel (c : Nat) (_ : c∈z.possible.toFinset) (p : Nat) (hp : p∈parentsFor z.possible c) :
      p∈z.possible.toFinset ∧ 2*c≤p+1 := by
    obtain ⟨inList,test⟩ := List.mem_filter.mp hp
    exact ⟨List.mem_toFinset.mpr inList,(of_decide_eq_true test).2.1⟩
  apply rejects r (fun p hp => hz.1 p (List.mem_toFinset.mp hp)) res
    (fun p hp ht => List.mem_toFinset.mpr (hz.2 p hp ht)) hb budget
    (fun p hp => ge_one _ d (large p hp)) iu il pure _ _ par big floor numeric
  · intro p hp c hc pm _ dvd
    apply edges large rel d p c hc
    exact List.mem_filter.mpr ⟨List.mem_toFinset.mp hp,decide_eq_true ⟨pm,odd_growth (odd c hc).2 (odd p hp).2 dvd,dvd⟩⟩
  · exact fun c _ => cross T _ d c
end OMA.CompactOdd.Depth
end

section
namespace OMA.CompactOdd.Depth
open Finset OMA.SharpNode
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def depthLeaf (l : Labels) (T b K : Nat) (ds F : List Nat) (tag : Nat) (z : Row) : Bool :=
  if tag<4 then decide (F.toFinset⊆z.found.toFinset) && decide (shortOK tag T b K ds z)
  else leafTest l T b K ds F (tag-4) z
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem depthLeaf_sound {P : Finset Nat} {a T b K : Nat} {ds F : List Nat} {tag : Nat} {z : Row} {d : Labels}
    (r : Residual P a) (hz : z.Holds P T) (hb : b≤a) (res : ∀p∈P,p∉F.toFinset → p%3=1)
    (v : depthLeaf d T b K ds F tag z=true) : FoundNext P T d F := by
  unfold depthLeaf at v
  split at v
  · obtain ⟨sub,pass⟩ := Bool.and_eq_true_iff.mp v
    exact False.elim (short_sound r hz hb (fun p hp hn => res p hp (fun h => hn (of_decide_eq_true sub h))) pass)
  · exact leafTest_sound r hz hb res v
end OMA.CompactOdd.Depth
end

section
namespace OMA.CompactOdd.Slim.Content.Shallow
open OMA.CompactOdd.Slim.Content
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def vals (w : Nat) : List Nat := (wordKeys w).map (fun j => data.primes[j]?.getD 0)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure HData where
  p : Nat
  yes : Nat
  no : Nat
  deriving Inhabited
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def rulesRaw : Array HData := #[
⟨5,0x1,0x46302805⟩,
⟨7,0x433c931b,0x410a4187⟩,
⟨10,0x11cd1c324e06e,0x4a481c4a⟩,
⟨13,0x10b1,0x4294d⟩,
⟨18,0x1,0x52⟩,
⟨33,0x5207b,0x1061⟩,
⟨41,0x1,0x49069⟩,
⟨59,0x10b7,0x5207b⟩,
⟨77,0x1,0x10ad⟩,
⟨81,0x1,0x10b1⟩,
⟨81,0x10b7,0x10b1⟩,
⟨87,0x1,0x10b7⟩,
⟨18,0x540a8,0x52⟩,
⟨33,0x544ce06e,0x1061⟩,
⟨50,0x1,0x1072⟩,
⟨69,0x1,0x10a5⟩,
⟨82,0x1,0x10b2⟩,
⟨46,0x4a0a5,0x419ce06e⟩,
⟨60,0x10e3,0x107c⟩,
⟨99,0x1,0x10e3⟩,
⟨69,0x10af,0x10a5⟩,
⟨79,0x1,0x10af⟩,
⟨108,0x1,0x160207d0e90ec⟩,
⟨132,0x540b8068131,0x1162124⟩,
⟨144,0x1,0x42f16130⟩,
⟨145,0x164f231,0x1131⟩,
⟨166,0x1222,0x1166⟩,
⟨185,0x1,0x10ec179⟩,
⟨108,0x1,0x5807f0e90ec⟩,
⟨103,0x1269,0x10e7⟩,
⟨108,0x1,0x550c207d0e90ec⟩,
⟨110,0x530be167,0x10650ac07b0ee⟩,
⟨112,0x130e0c114d3917d6145167,0x10f0⟩,
⟨133,0x58165,0x4a125⟩,
⟨165,0x1,0x58165⟩,
⟨167,0x168318d3917d6171,0x1167⟩,
⟨172,0x144148e1f7,0x116c⟩,
⟨177,0x119b1f7,0x5a0757d6171⟩,
⟨189,0x1,0x117d⟩,
⟨213,0x1545232,0x107f1b5⟩,
⟨247,0x144114d225,0x11f7⟩,
⟨300,0x1,0x126c⟩,
⟨261,0x1441237,0x1225⟩,
⟨274,0x126c,0x1232⟩,
⟨274,0x1501237,0x1232⟩,
⟨279,0x10d1238,0x1237⟩,
⟨280,0x1269,0x1238⟩,
⟨172,0x52237,0x116c⟩,
⟨213,0x55237,0x107f1b5⟩,
⟨276,0x1,0x1234⟩,
⟨297,0x1,0x1269⟩,
⟨177,0x1232,0x5a0757d6171⟩,
⟨213,0x5a232,0x107f1b5⟩,
⟨199,0x123b,0x42bdf1a7⟩,
⟨230,0x1275,0x11e6⟩,
⟨261,0x52237,0x1225⟩,
⟨309,0x1,0x1275⟩,
⟨279,0x43269,0x1237⟩,
⟨261,0x1269,0x1225⟩,
⟨112,0x4c38106345f58516c,0x10f0⟩,
⟨169,0x123a,0x10ac169⟩,
⟨172,0x4f0631f7,0x116c⟩,
⟨177,0x1,0x5a0757d6171⟩,
⟨177,0x11f7,0x5a0757d6171⟩,
⟨172,0x10721f7,0x116c⟩,
⟨245,0x1,0x11f5⟩,
⟨283,0x1,0x123b⟩,
⟨112,0x130e0d33917d6145167,0x10f0⟩,
⟨143,0x1,0x112f⟩,
⟨167,0x5a0d33917d6171,0x1167⟩,
⟨172,0x514ce1f7,0x116c⟩,
⟨177,0x10611f7,0x5a0757d6171⟩,
⟨247,0x1453225,0x11f7⟩,
⟨261,0x51238,0x1225⟩,
⟨172,0x1269,0x116c⟩,
⟨258,0x1,0x1222⟩,
⟨106,0x41109081485241a1730b0710f0,0x10780ea⟩,
⟨110,0x1167,0x10ac07b0ee⟩,
⟨162,0x1,0x1162⟩,
⟨169,0x1,0x10ac169⟩,
⟨213,0x126c,0x107f1b5⟩,
⟨167,0x168906c7d6171,0x1167⟩,
⟨110,0x13d30be167,0x10650ac07b0ee⟩,
⟨112,0x4d3410c548945f58516c,0x10f0⟩,
⟨161,0x10b41af,0x57161⟩,
⟨207,0x1263,0x11af⟩,
⟨291,0x1,0x1263⟩,
⟨184,0x1,0x1178⟩,
⟨161,0x450630711af,0x57161⟩,
⟨172,0x10601f7,0x116c⟩,
⟨177,0x5b1f7,0x5a0757d6171⟩,
⟨172,0x430601f7,0x116c⟩,
⟨172,0x515c91f7,0x116c⟩,
⟨177,0x564891f7,0x5a0757d6171⟩,
⟨112,0x4d3430453452517d6145167,0x10f0⟩,
⟨112,0x4d34168945f58516c,0x10f0⟩,
⟨103,0x1,0x10e7⟩,
⟨351,0x143a,0x12bf⟩,
⟨355,0x15476062ce45c0732f7,0x5b2e3⟩,
⟨375,0x5308194b3e5,0x161f0e02f7⟩,
⟨378,0x1,0x12fa⟩,
⟨410,0x1,0x133a⟩,
⟨426,0x13a6,0x136a⟩,
⟨454,0x1,0x13a6⟩,
⟨471,0x142e,0x5f3b7⟩,
⟨378,0x1437,0x12fa⟩,
⟨426,0x550652df3a6,0x136a⟩,
⟨454,0x154194b3e5,0x13a6⟩,
⟨485,0x10653f0,0x10a53e5⟩,
⟨554,0x1,0x146a⟩,
⟨496,0x1435,0x13f0⟩,
⟨355,0x501476062ce45c0732f7,0x5b2e3⟩,
⟨382,0x1,0x12fe⟩,
⟨426,0x10b43a6,0x136a⟩,
⟨526,0x1,0x142e⟩,
⟨454,0x143a,0x13a6⟩,
⟨502,0x1,0x13f6⟩,
⟨321,0x4449a0683a0,0x12a1⟩,
⟨324,0x44441c0665c35625b08a2b7,0x12a4⟩,
⟨321,0x10b43a0,0x12a1⟩,
⟨350,0x14842924c1842041d952f2,0x12be⟩,
⟨355,0x5507007b36a,0x5b2e3⟩,
⟨355,0x11113d23c1ec18d52f2,0x5b2e3⟩,
⟨343,0x4f10b2057c38162e1,0x12b7⟩,
⟨416,0x1427,0x10bf360⟩,
⟨353,0x13c83fb,0x12e1⟩,
⟨375,0x16880bf360,0x161f0e02f7⟩,
⟨416,0x5a427,0x10bf360⟩,
⟨375,0x16841040bb360,0x161f0e02f7⟩,
⟨348,0x16d419d0774972be,0x113e2bc⟩,
⟨350,0x1291506741dd22f5,0x12be⟩,
⟨373,0x16d419d077327,0x12f5⟩,
⟨391,0x5f29150675436a,0x1327⟩,
⟨426,0x1069426,0x136a⟩,
⟨446,0x5b5063bb,0x137e⟩,
⟨475,0x12d46d43e1,0x13bb⟩,
⟨518,0x1,0x1426⟩,
⟨481,0x12913f5,0x13e1⟩,
⟨548,0x146f,0x1464⟩,
⟨559,0x1,0x146f⟩,
⟨501,0x1430,0x13f5⟩,
⟨518,0x146f,0x1426⟩,
⟨548,0x1,0x1464⟩,
⟨518,0x5f430,0x1426⟩,
⟨528,0x1,0x1430⟩,
⟨475,0x546d43e1,0x13bb⟩,
⟨481,0x5b3f5,0x13e1⟩,
⟨349,0x1,0x12bd⟩,
⟨321,0x1,0x12a1⟩,
⟨597,0x1,0x14b5⟩,
⟨651,0x1041578,0x5352b⟩,
⟨5,0x1,0x104628c0811070c22041020c134b10948a646302805⟩,
⟨7,0x420470810410cb04204a0451831c104b0c80422010c8281b480c918931b,0x11833010810810c804a0410421812c22412ce50a0cc04804a07a187⟩,
⟨10,0x11c624138608638124a0c33840d71840d4289388066,0x11c33442c1e41f4a481c4a⟩,
⟨13,0x494cc2c10c630254e06d28a0a7,0x4108420e25706d34d20294d⟩,
⟨15,0x4650b1851c1389245101dd40a7,0x4811b2d80700b84cf⟩,
⟨20,0x10620622820610e5,0x11d238258150148d6944ce2ca194⟩,
⟨26,0x4e0ad06e0b0,0x11c189605405206706738b29a⟩,
⟨33,0x4304510f30f0c14072c2b1207b,0x17d6130061⟩,
⟨36,0x1,0x11c189605405206706738b064⟩,
⟨41,0x1,0x4b616282cc9069⟩,
⟨59,0x4910d08228f0c14072c507d0b7,0x4599207b⟩,
⟨71,0x17171030423872450a50b1,0x17c1842c940a7⟩,
⟨87,0x4d101fc5134,0x10b7⟩,
⟨91,0x5f06116d,0x10bb⟩,
⟨108,0x1,0x10e90ec⟩,
⟨144,0x1,0x56130⟩,
⟨148,0x511b8,0x10a8134⟩,
⟨153,0x5f1ae,0x1139⟩,
⟨166,0x1,0x1166⟩,
⟨173,0x1,0x116d⟩,
⟨220,0x1,0x11bc⟩,
⟨173,0x5f1ae,0x116d⟩,
⟨206,0x1,0x5f1ae⟩,
⟨153,0x4444a1ae,0x1139⟩,
⟨81,0x17025441023872c307f0b7,0x10b1⟩,
⟨148,0x11e9,0x10a8134⟩,
⟨155,0x117c,0x113b⟩,
⟨213,0x1,0x11b5⟩,
⟨188,0x1,0x117c⟩,
⟨233,0x1,0x11e9⟩,
⟨87,0x4d3420991172c5134,0x10b7⟩,
⟨33,0x10c610f30f0c14072c2b1207b,0x17d6130061⟩,
⟨50,0x5858a125,0x1136072⟩,
⟨71,0x158a7850a50b1,0x42c940a7⟩,
⟨80,0x10ad0fe,0x10b0⟩,
⟨87,0x4a11159d134,0x10b7⟩,
⟨91,0x116d,0x10bb⟩,
⟨148,0x11b8,0x10a8134⟩,
⟨177,0x11b8,0x17d6171⟩,
⟨216,0x1,0x11b8⟩,
⟨199,0x1,0x5f1a7⟩,
⟨230,0x1,0x11e6⟩,
⟨177,0x1,0x17d6171⟩,
⟨126,0x11ab,0x10fe⟩,
⟨203,0x1,0x11ab⟩,
⟨80,0x4e0ad0fe,0x10b0⟩,
⟨81,0x139110a21b07f0b7,0x10b1⟩,
⟨148,0x1,0x10a8134⟩,
⟨155,0x1,0x113b⟩,
⟨150,0x129e13b,0x1136⟩,
⟨71,0x169114a7850a50b1,0x42c940a7⟩,
⟨13,0x118330730a0410c630254e06d28a0a7,0x108108420e256041b4a0cd20294d⟩,
⟨15,0x453443011414451092d338c074066,0x130b7170700b84cf⟩,
⟨20,0x4478a0640610e5,0x108706009605404f0cd6944ce2ca194⟩,
⟨26,0x41f5006e0b0,0x421c189605405206706738b29a⟩,
⟨33,0x4a144341b833c19d44ce06e,0x17d6130061⟩,
⟨34,0x12dc0a70fa,0x1062⟩,
⟨41,0x1,0x1616282cc9069⟩,
⟨69,0x517d614a5142860ea,0x10a5⟩,
⟨80,0x41f500fe,0x10b0⟩,
⟨82,0x4e3895810770ea,0x550b2⟩,
⟨106,0x168e38930b4de0f0,0x10780ea⟩,
⟨112,0x145f5857940fa,0x10f0⟩,
⟨122,0x13c2256190171,0x10fa⟩,
⟨126,0x107d12e,0x10fe⟩,
⟨142,0x41b1f16c,0x112e⟩,
⟨161,0x138e1a1,0x57161⟩,
⟨172,0x11f7,0x116c⟩,
⟨177,0x11f7,0x17d6171⟩,
⟨193,0x591af,0x5c1a1⟩,
⟨221,0x1,0x11bd⟩,
⟨247,0x1,0x11f7⟩,
⟨207,0x1,0x11af⟩,
⟨232,0x1,0x11e8⟩,
⟨46,0x5714406b2860cb7866ca0a5,0x418028019c19ce06e⟩,
⟨69,0x57241aca1832de19b0af,0x10a5⟩,
⟨79,0x5714406b2860cb7860ea,0x10af⟩,
⟨82,0x492175810770ea,0x43d150b2⟩,
⟨106,0x572485cc2c539e0f0,0x10780ea⟩,
⟨153,0x1,0x1139⟩,
⟨112,0x57241ad00cb12e,0x10f0⟩,
⟨161,0x11af,0x57161⟩,
⟨153,0x15c907b13c,0x1139⟩,
⟨156,0x15c906b16c,0x113c⟩,
⟨161,0x12481af,0x57161⟩,
⟨172,0x571e0,0x116c⟩,
⟨207,0x491b7,0x11af⟩,
⟨215,0x571e0,0x11b7⟩,
⟨224,0x11f7,0x11e0⟩,
⟨207,0x11b7,0x11af⟩,
⟨215,0x1,0x11b7⟩,
⟨172,0x1,0x116c⟩,
⟨142,0x15d57d013c,0x112e⟩,
⟨153,0x11b7,0x1139⟩,
⟨161,0x481af,0x57161⟩,
⟨50,0x5858a125,0x1072⟩,
⟨69,0x15c906b2860cb50a19b0af,0x10a5⟩,
⟨82,0x138e257161,0x43d150b2⟩,
⟨103,0x11bb,0x10e7⟩,
⟨219,0x1,0x11bb⟩,
⟨82,0x138e257161,0x550b2⟩,
⟨122,0x11e8,0x10fa⟩,
⟨122,0x12dc1a1,0x10fa⟩,
⟨82,0x431883895810770ea,0x43d150b2⟩,
⟨112,0x42ad00df0fa,0x10f0⟩,
⟨122,0x4f0af139,0x10fa⟩,
⟨153,0x10bb13c,0x1139⟩,
⟨156,0x10ab16c,0x113c⟩,
⟨156,0x116c,0x113c⟩,
⟨156,0x106f16c,0x113c⟩,
⟨153,0x5c07f13c,0x1139⟩,
⟨106,0x570c620e24c2c506c0f0,0x10780ea⟩,
⟨112,0x57241ad00df0fa,0x10f0⟩,
⟨112,0x10ab4032d40fa,0x10f0⟩,
⟨60,0x10600a00670e3,0x107c⟩,
⟨300,0x1,0x107126c⟩,
⟨316,0x1,0x127c⟩,
⟨359,0x1,0x12e7⟩,
⟨409,0x1,0x1339⟩,
⟨272,0x1,0x10e0230⟩,
⟨252,0x105635511f2d66852a7,0x11fc⟩,
⟨248,0x1,0x11f8⟩,
⟨252,0x15c61d50632c1c052a7,0x11fc⟩,
⟨276,0x1,0x10e00e6234⟩,
⟨309,0x10f22b2,0x1275⟩,
⟨276,0x1,0x10e6234⟩,
⟨278,0x136e,0x1236⟩,
⟨301,0x4e64c06f2fb,0x126d⟩,
⟨252,0x10563550632c1c052a7,0x11fc⟩,
⟨274,0x10477010772df24819a26c,0x1232⟩,
⟨326,0x4906e327,0x4e2a6⟩,
⟨274,0x5d066441a8939a26c,0x1232⟩,
⟨252,0x10563550632d66852a7,0x11fc⟩,
⟨274,0x411dc0410762df24819a26c,0x1232⟩,
⟨318,0x1,0x127e⟩,
⟨274,0x1741a019d207126c,0x1232⟩,
⟨300,0x13bb,0x107126c⟩,
⟨315,0x12ef,0x127b⟩,
⟨252,0x118920d1ce4c52cb04706815a26d,0x11fc⟩,
⟨315,0x1,0x127b⟩,
⟨438,0x13af,0x1376⟩,
⟨463,0x1,0x13af⟩,
⟨367,0x5c077327,0x12ef⟩,
⟨378,0x13ba,0x12fa⟩,
⟨383,0x1,0x12ff⟩,
⟨391,0x171436a,0x1327⟩,
⟨426,0x1,0x136a⟩,
⟨446,0x13ba,0x137e⟩,
⟨474,0x1,0x13ba⟩,
⟨274,0x5d07761207126c,0x1232⟩,
⟨438,0x1,0x1376⟩,
⟨252,0x41882c910a81ff,0x11fc⟩,
⟨258,0x1,0x116b222⟩,
⟨272,0x13e4,0x10e0230⟩,
⟨300,0x5f32d,0x107126c⟩,
⟨255,0x587c17c1d512a7,0x11ff⟩,
⟨316,0x12b8,0x127c⟩,
⟨327,0x10b22b8,0x11252a7⟩,
⟨344,0x1,0x12b8⟩,
⟨368,0x1,0x12f0⟩,
⟨397,0x136d,0x5f32d⟩,
⟨429,0x1,0x136d⟩,
⟨428,0x1,0x136c⟩,
⟨397,0x41dc236b,0x5f32d⟩,
⟨427,0x107736d,0x136b⟩,
⟨429,0x13e4,0x136d⟩,
⟨484,0x1,0x13e4⟩,
⟨427,0x1,0x136b⟩,
⟨256,0x10d414194d2871cd24b141845263,0x1220⟩,
⟨264,0x1,0x113f228⟩,
⟨285,0x1,0x123d⟩,
⟨258,0x13a8,0x1222⟩,
⟨266,0x53049301bdb50e3c458b232,0x122a⟩,
⟨271,0x10a82ea,0x122f⟩,
⟨274,0x5424c06f6cb24e3cb26c,0x1232⟩,
⟨285,0x410a46c1c44273,0x123d⟩,
⟨291,0x10e80612a9,0x1263⟩,
⟨326,0x174c372,0x4e2a6⟩,
⟨329,0x12ea,0x11292a9⟩,
⟨362,0x1372,0x12ea⟩,
⟨291,0x10af6427d6273,0x1263⟩,
⟨311,0x53049302f8e2a6,0x1277⟩,
⟨326,0x5424c372,0x4e2a6⟩,
⟨340,0x1,0x12b4⟩,
⟨456,0x1,0x13a8⟩,
⟨307,0x12810a46427d2277,0x1273⟩,
⟨311,0x1049301bdb50e2a6,0x1277⟩,
⟨326,0x49301bdb2e8,0x4e2a6⟩,
⟨362,0x1,0x12ea⟩,
⟨329,0x16422e8,0x11292a9⟩,
⟨434,0x4937e,0x1372⟩,
⟨360,0x4124c0a82ea,0x5b2e8⟩,
⟨311,0x53049301bdb50e2a6,0x1277⟩,
⟨326,0x1509301bdb2e8,0x4e2a6⟩,
⟨285,0x10ed2bb,0x113e23d⟩,
⟨302,0x137b,0x10ed26e⟩,
⟨411,0x1,0x133b⟩,
⟨302,0x12bb,0x10ed26e⟩,
⟨250,0x542431d94cb30f1c73023c708460822a,0x4f1fa⟩,
⟨265,0x1,0x1229⟩,
⟨279,0x14de26c,0x10b1079237⟩,
⟨285,0x13a8,0x123d⟩,
⟨330,0x1,0x12aa⟩,
⟨266,0x542430732cc3c71cc08f1c634b232,0x122a⟩,
⟨279,0x10b74de26c,0x10b1079237⟩,
⟨302,0x1,0x10ed26e⟩,
⟨336,0x1,0x10b12b0⟩,
⟨302,0x10ea2aa,0x10ed26e⟩,
⟨274,0x15097592cc3c52442023cb093237,0x1232⟩,
⟨285,0x106b270,0x113e23d⟩,
⟨302,0x470ea2aa,0x10ed26e⟩,
⟨302,0x10b945a270,0x10ed26e⟩,
⟨279,0x419c1b0b30f15368426c,0x10b1079237⟩,
⟨285,0x43b0190d26a,0x113e23d⟩,
⟨302,0x439ce2a6,0x10ed26e⟩,
⟨298,0x12418c28073023c926e,0x126a⟩,
⟨302,0x11ce2a6,0x10ed26e⟩,
⟨285,0x42d960641c626a,0x113e23d⟩,
⟨300,0x10b3328,0x107126c⟩,
⟨302,0x470e02842a6,0x10ed26e⟩,
⟨298,0x5424a6532cc3c71cc08f1c226e,0x126a⟩,
⟨302,0x10b91ca116270,0x10ed26e⟩,
⟨266,0x14c12430732cc3c71cc08f1c634b232,0x122a⟩,
⟨250,0x15090c76532cc3c71ce3c708460822a,0x4f1fa⟩,
⟨266,0x15090c1ccb30f1c738f1c634b232,0x122a⟩,
⟨279,0x10720654de26c,0x10b1079237⟩,
⟨330,0x1072322,0x12aa⟩,
⟨386,0x5b339,0x1322⟩,
⟨436,0x1,0x1374⟩,
⟨274,0x5425d64b30f14910a3cb093237,0x1232⟩,
⟨304,0x41c819d12aa,0x1270⟩,
⟨279,0x106706c18530f15368426c,0x10b1079237⟩,
⟨326,0x137e,0x4e2a6⟩,
⟨417,0x1,0x1361⟩,
⟨443,0x1,0x137b⟩,
⟨298,0x490630a01ce3c926e,0x126a⟩,
⟨311,0x4937e,0x1277⟩,
⟨311,0x490e31ce2a6,0x1277⟩,
⟨354,0x107c322,0x5b2e2⟩,
⟨326,0x10a16d82aa,0x4e2a6⟩,
⟨302,0x4706c0742842a6,0x10ed26e⟩,
⟨298,0x15092994cb30f1c738f1c226e,0x126a⟩,
⟨304,0x5307214c3c7453277,0x1270⟩,
⟨302,0x106c06d1ca116270,0x10ed26e⟩,
⟨304,0x14c1b0614c3c7453277,0x1270⟩,
⟨285,0x1068273,0x113e23d⟩,
⟨291,0x1044a56273,0x1263⟩,
⟨302,0x10f82bb,0x10ed26e⟩,
⟨307,0x1043dd22a9,0x1273⟩,
⟨329,0x13b3,0x11292a9⟩,
⟨347,0x13b3,0x12bb⟩,
⟨250,0x11cc2431d91d11871480460851ce3c604210278a220,0x4f1fa⟩,
⟨276,0x1321,0x10e6234⟩,
⟨285,0x5d0f5273,0x123d⟩,
⟨291,0x43e502a9,0x1263⟩,
⟨329,0x12b9,0x11292a9⟩,
⟨330,0x410682b9,0x12aa⟩,
⟨345,0x41321,0x12b9⟩,
⟨385,0x1322,0x1321⟩,
⟨386,0x1339,0x1322⟩,
⟨291,0x135d0af416273,0x1263⟩,
⟨330,0x41321,0x12aa⟩,
⟨307,0x4d742bd02a9,0x1273⟩,
⟨256,0x4704b08728c51104110714804608714a0433c408118215922a,0x1220⟩,
⟨285,0x12bb,0x113e23d⟩,
⟨266,0x14c21c34d44461c520118214738f10204608b23d,0x122a⟩,
⟨291,0x1043e502a9,0x1263⟩,
⟨302,0x5f0ea2aa,0x10ed26e⟩,
⟨276,0x1321,0x10e00e6234⟩,
⟨285,0x109d0654893419040c626a,0x113e23d⟩,
⟨291,0x1041f9e3491d0609268,0x1263⟩,
⟨296,0x11c150a0604851cd1c21c52810d5271,0x1268⟩,
⟨302,0x581c2ac930a115271,0x10ed26e⟩,
⟨305,0x470540c70605c73472452c32a6,0x106f271⟩,
⟨291,0x104d75444d341207416089268,0x1263⟩,
⟨298,0x5324a65e30f1c738f1c226e,0x126a⟩,
⟨296,0x4704b08728c5110451c52011821c52810cf10204626a,0x1268⟩,
⟨298,0x11cc08728c3474461c520118214738f10204226e,0x126a⟩,
⟨302,0x17c2ac9147284541270,0x10ed26e⟩,
⟨304,0x130244c5110451c52011821423d3102271,0x1270⟩,
⟨250,0x120c2431d91cc1461c520118214738f18108409620a220,0x4f1fa⟩,
⟨250,0x15070830602c806d18138f24460822a,0x4f1fa⟩,
⟨266,0x150708307306d1ce3cd34b232,0x122a⟩,
⟨302,0x107b2b5,0x10ed26e⟩,
⟨274,0x1507081d81ac938f2c226a,0x1232⟩,
⟨250,0x473070830602cd6c814604e3c60c406022a,0x4f1fa⟩,
⟨285,0x1273,0x123d⟩,
⟨291,0x44a56273,0x1263⟩,
⟨307,0x11292a9,0x1273⟩,
⟨329,0x1,0x11292a9⟩,
⟨466,0x1,0x13b2⟩,
⟨291,0x11292a9,0x1263⟩,
⟨285,0x1135273,0x123d⟩,
⟨266,0x14c70830786c814738f1021cd23d,0x122a⟩,
⟨251,0x5a04188188160638955e223,0x16c58d11fb⟩,
⟨268,0x13aa,0x116322c⟩,
⟨259,0x168106206264606c261,0x107c223⟩,
⟨308,0x1,0x1274⟩,
⟨310,0x1,0x1075276⟩,
⟨319,0x1,0x127f⟩,
⟨363,0x1,0x12eb⟩,
⟨289,0x10a6797276,0x16c1881899072261⟩,
⟨339,0x5b06232e,0x592b3⟩,
⟨364,0x1,0x12ec⟩,
⟨310,0x1371,0x1075276⟩,
⟨251,0x13cb04188188160638955e223,0x16c58d11fb⟩,
⟨287,0x12a3,0x4491923f⟩,
⟨323,0x1,0x12a3⟩,
⟨333,0x1371,0x12ad⟩,
⟨289,0x4b0a6797276,0x16c1881899072261⟩,
⟨310,0x4b371,0x1075276⟩,
⟨312,0x137c,0x1278⟩,
⟨433,0x137c,0x1371⟩,
⟨444,0x1,0x137c⟩,
⟨398,0x1,0x5b06232e⟩,
⟨432,0x1,0x5b370⟩,
⟨333,0x1,0x12ad⟩,
⟨312,0x1,0x1278⟩,
⟨251,0x5a04188188154318e25405e223,0x16c58d11fb⟩,
⟨251,0x4b3cb04188188160638955e223,0x16c58d11fb⟩,
⟨251,0x5a0418818960c639d05e223,0x16c58d11fb⟩,
⟨259,0x1681062062583181ac1261,0x107c223⟩,
⟨289,0x42ec906b262,0x16c1881899072261⟩,
⟨290,0x106507f2ad,0x1074262⟩,
⟨342,0x1,0x12b6⟩,
⟨396,0x1,0x132c⟩,
⟨433,0x1,0x1371⟩,
⟨251,0x13cb04188189918e79e223,0x16c58d11fb⟩,
⟨287,0x12a3,0x5923f⟩,
⟨476,0x1,0x13bc⟩,
⟨289,0x10e42ad,0x16c1881899072261⟩,
⟨289,0x4b0e42ad,0x16c1881899072261⟩,
⟨251,0x4f2c106206264639e159223,0x16c58d11fb⟩,
⟨284,0x137c,0x123c⟩,
⟨284,0x13cb041881899072261,0x123c⟩,
⟨251,0x168106206258318e741159223,0x16c58d11fb⟩,
⟨251,0x12da0418818960c639d05e223,0x16c58d11fb⟩,
⟨259,0x4b681062062583181ac1261,0x107c223⟩,
⟨272,0x12a2,0x10e0230⟩,
⟨289,0x41942ec906b262,0x16c1881899072261⟩,
⟨291,0x44a472a2,0x1263⟩,
⟨322,0x11292a9,0x12a2⟩,
⟨396,0x13a9,0x132c⟩,
⟨409,0x13a9,0x1339⟩,
⟨457,0x1,0x13a9⟩,
⟨459,0x1,0x13ab⟩,
⟨290,0x135806507f2ad,0x1074262⟩,
⟨291,0x1104a472a2,0x1263⟩,
⟨251,0x4b3cb04188189918e79e223,0x16c58d11fb⟩,
⟨458,0x1,0x13aa⟩,
⟨259,0x4b68106206264606c261,0x107c223⟩,
⟨289,0x168b0e42ad,0x16c1881899072261⟩,
⟨291,0x441292a9,0x1263⟩,
⟨289,0x10650e42ad,0x16c1881899072261⟩,
⟨251,0x5a04188189918e79e223,0x16c58d11fb⟩,
⟨251,0x14490520cd06220e0c638d10c05e223,0x16c58d11fb⟩,
⟨259,0x51241062062583181ac1261,0x107c223⟩,
⟨302,0x107a072272,0x10ed26e⟩,
⟨306,0x1,0x107a072272⟩,
⟨289,0x12530c1dce25b10c262,0x16c1881899072261⟩,
⟨290,0x124194107e2ad,0x1074262⟩,
⟨251,0x4f0890520cd06221118e34435e223,0x16c58d11fb⟩,
⟨251,0x144905240188838318e35005e223,0x16c58d11fb⟩,
⟨431,0x1,0x136f⟩,
⟨251,0x4f08905240188844638d45e223,0x16c58d11fb⟩,
⟨259,0x12ad,0x107c223⟩,
⟨320,0x1,0x12a0⟩,
⟨251,0x4f08905208e06221118e08b45e223,0x16c58d11fb⟩,
⟨251,0x14490524018811ce0c638911005e223,0x16c58d11fb⟩,
⟨306,0x1075276,0x107a072272⟩,
⟨289,0x12530731ce257110262,0x16c1881899072261⟩,
⟨290,0x4906507f2ad,0x1074262⟩,
⟨356,0x133e,0x12e4⟩,
⟨414,0x1,0x133e⟩,
⟨306,0x490a6075276,0x107a072272⟩,
⟨259,0x4906b262,0x107c223⟩,
⟨251,0x4f0890524018811d118e24445e223,0x16c58d11fb⟩,
⟨259,0x5124106206264606c261,0x107c223⟩,
⟨306,0x10b1075276,0x107a072272⟩,
⟨251,0x4f08905208e0620474463821c445e223,0x16c58d11fb⟩,
⟨325,0x5006f0622ed,0x12a5⟩,
⟨365,0x5037e,0x10622ed⟩,
⟨399,0x1,0x132f⟩,
⟨274,0x5d06f06009061926c,0x1232⟩,
⟨274,0x5d06f0624014462ce26c,0x1232⟩,
⟨325,0x140106e0622ed,0x12a5⟩,
⟨365,0x140137d,0x10622ed⟩,
⟨395,0x5307d32c,0x132b⟩,
⟨325,0x50041b818022ed,0x12a5⟩,
⟨274,0x174106e06009061926c,0x1232⟩,
⟨310,0x137c,0x1075276⟩,
⟨250,0x5714220107648906c276,0x4f1fa⟩,
⟨279,0x44a4e06326c,0x10b1079237⟩,
⟨335,0x10b132b,0x11372af⟩,
⟨279,0x5606507126c,0x10b1079237⟩,
⟨286,0x107d32c,0x123e⟩,
⟨286,0x10a532c,0x123e⟩,
⟨300,0x1338,0x107126c⟩,
⟨408,0x1,0x1338⟩,
⟨423,0x1,0x1367⟩,
⟨271,0x1372,0x122f⟩,
⟨272,0x13be,0x10e0230⟩,
⟨274,0x17410e007126c,0x1232⟩,
⟨274,0x5d04b0b507126c,0x1232⟩,
⟨286,0x1541f4232a,0x123e⟩,
⟨286,0x41f4232a,0x123e⟩,
⟨274,0x5d06607b07126c,0x1232⟩,
⟨250,0x432cd14a7cd2db1820a8232,0x4f1fa⟩,
⟨279,0x106507126c,0x10b1079237⟩,
⟨386,0x1070339,0x1322⟩,
⟨250,0x15c5041201ddb2e2,0x4f1fa⟩,
⟨335,0x10ba322,0x11372af⟩,
⟨486,0x1,0x13e6⟩,
⟨250,0x111a081a450740852b5,0x4f1fa⟩,
⟨321,0x5107007b2b5,0x12a1⟩,
⟨346,0x41801a490702bc,0x12ba⟩,
⟨348,0x1060069335,0x12bc⟩,
⟨341,0x1441ac50762ba,0x12b5⟩,
⟨250,0x5b08206c201b070a3232,0x4f1fa⟩,
⟨274,0x5b081d81ac107026c,0x1232⟩,
⟨321,0x107007b2b5,0x12a1⟩,
⟨341,0x1101b08328,0x12b5⟩,
⟨348,0x5d37e,0x12bc⟩,
⟨348,0x16c2076328,0x12bc⟩,
⟨348,0x137e,0x12bc⟩,
⟨446,0x1,0x137e⟩,
⟨341,0x1070330,0x12b5⟩,
⟨348,0x4237e,0x12bc⟩,
⟨400,0x1,0x1330⟩,
⟨321,0x107b2b5,0x12a1⟩,
⟨400,0x13a0,0x1330⟩,
⟨446,0x13a0,0x137e⟩,
⟨448,0x1,0x13a0⟩,
⟨341,0x4406c330,0x12b5⟩,
⟨250,0x436c206914806c0850a3232,0x4f1fa⟩,
⟨321,0x13b1,0x12a1⟩,
⟨396,0x13b1,0x132c⟩,
⟨465,0x1,0x13b1⟩,
⟨250,0x168204106c07b2b5,0x4f1fa⟩,
⟨250,0x5a08206c07b07923c,0x4f1fa⟩,
⟨257,0x4c0c10a8075276,0x1221⟩,
⟨491,0x41b100924a0,0x10a33eb⟩,
⟨491,0x11cb06724295442b,0x10a33eb⟩,
⟨498,0x17410a144530842b,0x13f2⟩,
⟨523,0x5306f062433,0x43d5442b⟩,
⟨531,0x55615475,0x1433⟩,
⟨548,0x14f6,0x1464⟩,
⟨612,0x1,0x14e4⟩,
⟨630,0x1,0x14f6⟩,
⟨548,0x414f6,0x1464⟩,
⟨565,0x1,0x1475⟩,
⟨586,0x14e2,0x14aa⟩,
⟨597,0x14e2,0x14b5⟩,
⟨610,0x1,0x14e2⟩,
⟨498,0x120a07718b464,0x13f2⟩,
⟨491,0x12d648807541442b,0x10a33eb⟩,
⟨498,0x5620a07718b15442b,0x13f2⟩,
⟨523,0x106f475,0x43d5442b⟩,
⟨543,0x1534,0x143f⟩,
⟨548,0x120a07d46f,0x1464⟩,
⟨601,0x1,0x14b9⟩,
⟨660,0x1,0x1534⟩,
⟨671,0x1,0x153f⟩,
⟨559,0x418484f6,0x107d46f⟩,
⟨491,0x11cb59104807541442b,0x10a33eb⟩,
⟨498,0x178285115442b,0x13f2⟩,
⟨492,0x14a4,0x11333ec⟩,
⟨570,0x1,0x147a⟩,
⟨580,0x1,0x14a4⟩,
⟨603,0x1,0x14bb⟩,
⟨569,0x59536,0x1479⟩,
⟨613,0x1,0x14e5⟩,
⟨662,0x1,0x59536⟩,
⟨687,0x1,0x156f⟩,
⟨503,0x5407b4bd,0x13f7⟩,
⟨487,0x152f,0x10a43e7⟩,
⟨504,0x115b07f1136463fe,0x13f8⟩,
⟨509,0x106207007c25442b,0x13fd⟩,
⟨509,0x41881141a81c0c242487424,0x13fd⟩,
⟨510,0x115b481b444d9424,0x13fe⟩,
⟨516,0x10456cf07011109242b,0x1424⟩,
⟨523,0x4506a06f475,0x43d5442b⟩,
⟨494,0x14ee,0x13ee⟩,
⟨563,0x1567,0x1473⟩,
⟨609,0x1,0x14e1⟩,
⟨679,0x1,0x1567⟩,
⟨508,0x10aa470,0x10a15933fc⟩,
⟨524,0x1,0x142c⟩,
⟨541,0x5f741ad03c8468,0x5743d⟩,
⟨552,0x42a1047f,0x112e468⟩,
⟨560,0x14fa,0x1470⟩,
⟨569,0x165c4fa,0x1479⟩,
⟨582,0x1,0x14a6⟩,
⟨634,0x59536,0x14fa⟩,
⟨569,0x1601536,0x1479⟩,
⟨575,0x1601536,0x5047f⟩,
⟨662,0x1537,0x59536⟩,
⟨663,0x1,0x1537⟩,
⟨569,0x5805c4fa,0x1479⟩,
⟨575,0x1,0x5047f⟩,
⟨591,0x1,0x14af⟩,
⟨634,0x1,0x14fa⟩,
⟨560,0x10644b6,0x1470⟩,
⟨569,0x14fa,0x1479⟩,
⟨573,0x1,0x107f07747d⟩,
⟨598,0x1,0x14b6⟩,
⟨598,0x14fa,0x14b6⟩,
⟨628,0x1,0x107f4f4⟩,
⟨691,0x1,0x1573⟩,
⟨493,0x1521,0x13ed⟩,
⟨493,0x5c521,0x13ed⟩,
⟨565,0x153d,0x1475⟩,
⟨574,0x1,0x147e⟩,
⟨565,0x156b,0x1475⟩,
⟨548,0x10654b1,0x1464⟩,
⟨560,0x14b1,0x1470⟩,
⟨568,0x10754b1,0x1478⟩,
⟨593,0x504f6,0x14b1⟩,
⟨548,0x410644b1,0x1464⟩,
⟨593,0x14014f5,0x14b1⟩,
⟨504,0x17c80a3470,0x13f8⟩,
⟨495,0x1,0x593ef⟩,
⟨560,0x1,0x1470⟩,
⟨555,0x1,0x146b⟩,
⟨573,0x1528,0x107f07747d⟩,
⟨504,0x4c6c1fc44df3fe,0x13f8⟩,
⟨510,0x150c6d206d11343d,0x13fe⟩,
⟨552,0x410b24ae,0x112e468⟩,
⟨573,0x5807a4ae,0x107f07747d⟩,
⟨590,0x1058528,0x14ae⟩,
⟨541,0x5504631b065788468,0x5743d⟩,
⟨504,0x16c1fc44df3fe,0x13f8⟩,
⟨510,0x10606d206d11343d,0x13fe⟩,
⟨552,0x10b24ae,0x112e468⟩,
⟨573,0x10b24ae,0x107f07747d⟩,
⟨590,0x1560,0x14ae⟩,
⟨541,0x5649b065788468,0x5743d⟩,
⟨565,0x1563,0x1475⟩,
⟨573,0x156e,0x107f07747d⟩,
⟨643,0x1,0x1523⟩,
⟨609,0x156e,0x14e1⟩,
⟨686,0x1,0x156e⟩,
⟨643,0x1563,0x1523⟩,
⟨675,0x1,0x1563⟩,
⟨565,0x48563,0x1475⟩,
⟨573,0x1066528,0x107f07747d⟩,
⟨692,0x1,0x1574⟩,
⟨648,0x4656e,0x1528⟩,
⟨675,0x156b,0x1563⟩,
⟨683,0x1574,0x156b⟩,
⟨512,0x104f49a064461,0x1420⟩,
⟨499,0x1216460,0x13f3⟩,
⟨521,0x14c45071c33094082da436,0x1429⟩,
⟨524,0x14a8,0x142c⟩,
⟨534,0x12537c70ca0894082ce462,0x1436⟩,
⟨546,0x107b28a4be,0x1462⟩,
⟨560,0x14c198330940847b,0x1470⟩,
⟨584,0x418144f9,0x14a8⟩,
⟨606,0x14f2,0x14be⟩,
⟨626,0x1,0x14f2⟩,
⟨649,0x1,0x1529⟩,
⟨606,0x107b4f2,0x14be⟩,
⟨633,0x1,0x544f9⟩,
⟨626,0x418144f9,0x14f2⟩,
⟨571,0x530660cc2504a3,0x147b⟩,
⟨579,0x494c45113144a8,0x16104a3⟩,
⟨595,0x1,0x584b3⟩,
⟨584,0x12531144f9,0x14a8⟩,
⟨493,0x41449689067477,0x13ed⟩,
⟨546,0x14f2,0x1462⟩,
⟨7,0x10c918931b,0x104804a07a187⟩,
⟨10,0x54289388066,0x4a481c4a⟩,
⟨13,0x128a0a7,0x120294d⟩,
⟨15,0x54061066,0x14cf⟩,
⟨34,0x1,0x1062⟩,
⟨69,0x10b1,0x10a5⟩,
⟨7,0x4204918931b,0x104804a07a187⟩,
⟨10,0x105f066,0x42b4a⟩,
⟨15,0x1074066,0x14cf⟩,
⟨29,0x53073,0x5935d⟩,
⟨38,0x550a5,0x1066⟩,
⟨10,0x150a24e06e,0x4a481c4a⟩,
⟨7,0x10c918931b,0x4120b07a187⟩,
⟨10,0x1513388066,0x1481c4a⟩,
⟨13,0x540a7,0x120294d⟩,
⟨10,0x5f066,0x42b4a⟩,
⟨15,0x10ba,0x14cf⟩,
⟨82,0x10ba,0x10b2⟩,
⟨85,0x1,0x10b5⟩,
⟨90,0x1,0x10ba⟩,
⟨35,0x1,0x1063⟩,
⟨59,0x1,0x5207b⟩,
⟨5,0x1,0x42b05⟩,
⟨7,0x4918931b,0x104804a07a187⟩,
⟨5,0x1,0x1482805⟩,
⟨15,0x1,0x14cf⟩,
⟨7,0x158c07f0c918931b,0x104b06228330120b07a187⟩,
⟨10,0x10c1d440a0066,0x44a8a⟩,
⟨13,0x41ed40a7,0x106d34d20294d⟩,
⟨15,0x419da0ba,0x14cf⟩,
⟨5,0x1,0x4948a646302805⟩,
⟨7,0x138804b07f0c918931b,0x412c188a0cc04804a07a187⟩,
⟨10,0x10c1bc610185f066,0x41f42b4a⟩,
⟨13,0x107b28a0a7,0x106d34d20294d⟩,
⟨15,0x419da0ba,0x10b84cf⟩,
⟨5,0x1,0x135c646302805⟩,
⟨7,0x15812c1fc33c931b,0x1041dc35410a4187⟩,
⟨10,0x4649a18750a24e06e,0x41f4a481c4a⟩,
⟨13,0x10b1,0x107a54294d⟩,
⟨5,0x1,0x49481a42b05⟩,
⟨7,0x12012c288918931b,0x4b06234c04804a07a187⟩,
⟨5,0x1,0x5c646302805⟩,
⟨10,0x41c860650a5,0x41f42b4a⟩,
⟨7,0x434cc07f0c918931b,0x104b06228330120b07a187⟩,
⟨10,0x430d20dd103513388066,0x10a7481c4a⟩,
⟨5,0x1,0x110948a646302805⟩,
⟨7,0x432c804b07f0c918931b,0x412c188a0cc04804a07a187⟩,
⟨10,0x430d20d71840d4289388066,0x41f4a481c4a⟩]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def rule (i : Nat) : Hints := let r := rulesRaw[i]?.getD default;⟨data.primes[r.p]?.getD 0, vals r.yes, vals r.no⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def byStage : Array (Array WordBlock) := #[
#[⟨0,0,0x41106⟩,
⟨0x44041041040,0x471450420850c30c30490821421862450c1082041041040,0x4310a⟩,
⟨0x1082041041040,0x11c51410821432412441483c50c1082041041040,0x114e1c92cd3d55c1b0191c4530700684c1810410410⟩,
⟨0x1082041041040,0x11ca0421c324a10520f144082041041040,0x47012⟩,
⟨0x44082041041040,0x472831c324a10520f144082041041040,0x59016⟩,
⟨0x1144082041041040,0x510ca24a10520f144082041041040,0x16da35f00075f0610a0078410⟩,
⟨0x1144082041041040,0x1443289284157144082041041040,0x13418c001e⟩,
⟨0x57144082041041040,0x1443289284157144082041041040,0x106374406906b061002f0001d0650610019c00b40610ac0a406506106707c0740670e00b80610b00a8⟩],
#[⟨0,0,0x106d06f071101cc4075101dc0401c40410⟩],
#[⟨0,0,0x1079010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x107b190⟩,
⟨0x106920f144082041041040,0x490ce04204308d0cb08f44e28c14308105504a54209a06920f144082041041040,0x41f41f8a⟩,
⟨0x5a06920f144082041041040,0x490ce04204308d0cb08f44e28c14308105504a54209a06920f144082041041040,0x107f390⟩,
⟨0x5a06920f144082041041040,0x490ce0c10c23432d144e28c14504154129511a06920f144082041041040,0x10a1490⟩,
⟨0x5a06920f144082041041040,0x124338304308d0cb45138a30514105504a65a06920f144082041041040,0x10a3590⟩,
⟨0x5a06920f144082041041040,0x490ce0c10c23432d144e28c14504154191a06920f144082041041040,0x1071690⟩,
⟨0x5a06920f144082041041040,0x124338304308d39144e28c145081e5a06920f144082041041040,0x4294189e⟩,
⟨0x41e5a06920f144082041041040,0x124338304308d39144e28c145081e5a06920f144082041041040,0x429c2a42ac2b42bc2c42d42e42ec2f40000002dc0002cc3b03910410410⟩,
⟨0x5a06920f144082041041040,0x124338304308d39144e585141eda06920f144082041041040,0x429c1982fc38400e30e50fc0f40e50e8410⟩,
⟨0x5a06920f144082041041040,0x490ce0c10c234e45139614281a06920f144082041041040,0x10a906a0e70e90038c4903c10⟩,
⟨0x5a06920f144082041041040,0x124338304308d39144e58295a06920f144082041041040,0x42ac006e⟩,
⟨0x4295a06920f144082041041040,0x490ce1033df44e58295a06920f144082041041040,0x43ac38400f5104072⟩,
⟨0x158295a06920f144082041041040,0x12434833df44e58295a06920f144082041041040,0x43841d90⟩,
⟨0x158295a06920f144082041041040,0x12434927df58295a06920f144082041041040,0x43b41e90⟩,
⟨0x158295a06920f144082041041040,0x124349207e58295a06920f144082041041040,0x43bc3cc3942cc3c47906f03c46d06b02cc3c46905f03c45d05b03c45904f02cc3c44d04b03c43e10⟩,
⟨0x106920f144082041041040,0x4c3810930cb08f7ca3050c204154129509c06920f144082041041040,0x107f0b60a2⟩,
⟨0x5c06920f144082041041040,0x130e0582c23df28c1430c154129509c06920f144082041041040,0x43dc2990⟩,
⟨0x5c06920f144082041041040,0x4c38160b08f7ca3050c305504a5dc06920f144082041041040,0x428c2a90⟩,
⟨0x5c06920f144082041041040,0x130e0582c23df28c1430c154189c06920f144082041041040,0x41c42b90⟩,
⟨0x5c06920f144082041041040,0x130e0418c23df28c143101ddc06920f144082041041040,0x42942c83e43ec3fc40ad0eb110403f42b44810410⟩,
⟨0x5c06920f144082041041040,0x130e0418c23df5850c1edc06920f144082041041040,0x43e43ec3fc0003f400eb0101210ff003ac48c01250039400100fd1231ec410⟩,
⟨0x106920f144082041041040,0x4c3834c32d17ca30514105504a55e06920f144082041041040,0x449c2e828c1c48410⟩,
⟨0x106920f144082041041040,0x4c3834c32d17ca30514105504a07306920f144082041041040,0x428cc0be⟩,
⟨0x107306920f144082041041040,0x4c3834c32d17d614505604a07306920f144082041041040,0x1129071101d44ac4b4c0fd000004ac4b44bc0003f400eb003b404040e2⟩,
⟨0x4a07306920f144082041041040,0x4c3834c32d17d614505604a07306920f144082041041040,0x107112b12d303f400000e6⟩,
⟨0x104a07306920f144082041041040,0x4c3834c32d17d614505604a07306920f144082041041040,0x41d43a84ac4b44bc4c44cc4007d10410⟩,
⟨0x104a07306920f144082041041040,0x130e0d30cb45f58515704a07306920f144082041041040,0x112b0ee135010⟩,
⟨0x104a07306920f144082041041040,0x4c3834c32d17d615c04a07306920f144082041041040,0x112d0f20fd010⟩,
⟨0x104a07306920f144082041041040,0x4c3834c32d17d606104a07306920f144082041041040,0x44bc00eb003b44dc3d43943c49908f03c48d08b03c48907f03d43943c44c04a10410⟩],
#[⟨0,0,0x44e44986⟩,
⟨0x10a120f144082041041040,0x12511c240d3d138a3080810434812970820a120f144082041041040,0x41b43e8a⟩,
⟨0x420a120f144082041041040,0x12511c240d3d138a3080810434812970820a120f144082041041040,0x44ec3c8e⟩,
⟨0x10820a120f144082041041040,0x4944709034f44e28c2030434812970820a120f144082041041040,0x428d212907113d13f0e7110410410⟩,
⟨0x10820a120f144082041041040,0x12511c240d3d138a3080c10d20620820a120f144082041041040,0x41c42f96⟩,
⟨0x10620820a120f144082041041040,0x12511c240d3d138a3080c10d20620820a120f144082041041040,0x44f41c9a⟩,
⟨0x520620820a120f144082041041040,0x12511c240d3d138a3080c10d20620820a120f144082041041040,0x4295e07513f0e70ad203a44dc2dc2cc4e10410410410⟩,
⟨0x520620820a120f144082041041040,0x12511c240d3d13962031120620820a120f144082041041040,0x41d41884fc39c4410⟩,
⟨0x520620820a120f144082041041040,0x4944709034f44e5881d20620820a120f144082041041040,0x44fc19839c3a40110⟩,
⟨0x520620820a120f144082041041040,0x494470907113963d20620820a120f144082041041040,0x439c006a⟩,
⟨0x13d20620820a120f144082041041040,0x12511d27113963d20620820a120f144082041041040,0x43ac006e⟩,
⟨0x563d20620820a120f144082041041040,0x496127113963d20620820a120f144082041041040,0x45843b40137002cc02e40ed1370e30f100af03c4ad0ab038c3c4a909f03c49d09b10⟩,
⟨0x10620820a120f144082041041040,0x4944709034f44e28c2030550620820a120f144082041041040,0x10a50aa076⟩,
⟨0x550620820a120f144082041041040,0x4944709034f44e28c2030550620820a120f144082041041040,0x107507a13f0e70ad103a42dc2ccbf0bd0bb10410⟩,
⟨0x550620820a120f144082041041040,0x12511c240d3d138a3081150620820a120f144082041041040,0x113f0a207e⟩,
⟨0x11150620820a120f144082041041040,0x12511c240d3d138a3081150620820a120f144082041041040,0x10e70ad103a448c4dc40b70b336c36433c1370b70b333432c3240b70b3160410410⟩,
⟨0x550620820a120f144082041041040,0x12511c241c44e28c3150620820a120f144082041041040,0x439c40a6⟩,
⟨0x13150620820a120f144082041041040,0x4944749c44e28c3150620820a120f144082041041040,0x42b43ac0161103b441370e33e4170403ac58401370e31253bc3b41253ac3a40e312537c374125168410⟩,
⟨0x10620820a120f144082041041040,0x4944709034f44e5880d60620820a120f144082041041040,0x10750ae13f0e7003ac0161103b400e33ec1780e7110⟩,
⟨0x10620820a120f144082041041040,0x12511c240d3d13962190620820a120f144082041041040,0x113f0e70000b2⟩,
⟨0x590620820a120f144082041041040,0x12511c240d3d13962190620820a120f144082041041040,0x439c00b6⟩,
⟨0x12190620820a120f144082041041040,0x4944748d3d13962190620820a120f144082041041040,0x43ac40ba⟩,
⟨0x562190620820a120f144082041041040,0x125848d3d13962190620820a120f144082041041040,0x458440ed123004dc00e3003c50f10d048c4dc38c042c0e34243fc1370e33f4410⟩,
⟨0x10820a120f144082041041040,0x4944709d3d138a3081030740820a120f144082041041040,0x113d0a5104fcc0e70040e2⟩,
⟨0x10740820a120f144082041041040,0x4944709d3d138a3081030740820a120f144082041041040,0x42944fc40e70000e6⟩,
⟨0x430740820a120f144082041041040,0x4944709d3d138a3081030740820a120f144082041041040,0x113f0e70040ea⟩,
⟨0x11030740820a120f144082041041040,0x4944709d3d138a3081030740820a120f144082041041040,0x439c40ee⟩,
⟨0x481030740820a120f144082041041040,0x12511df3d138a3081030740820a120f144082041041040,0x42b43ac0161103b448c00e30f1012f03c52d12b048c38d2910403ac58441230e312547c47412546c464410⟩,
⟨0x420a120f144082041041040,0x4944709071138a30a0410d204a6420a120f144082041041040,0x428c40f6⟩,
⟨0x16420a120f144082041041040,0x4944709071139628111204a6420a120f144082041041040,0x44a41c4013d101d44163000071104f41d458c00058c39c00000751630e70000058c39c0200⟩,
⟨0x10a120f144082041041040,0x5a64d3df28c2020410d204a5c40a120f144082041041040,0x44ec00fe⟩,
⟨0x440a120f144082041041040,0x169934f7ca3080c10d204a5c40a120f144082041041040,0x428c4122⟩,
⟨0x15c40a120f144082041041040,0x169934f7d620311204a5c40a120f144082041041040,0x44a44071104f41d4413f003f40001d44fc00fd00013f0fd0000fd008⟩,
⟨0x120f144082041041040,0x12440442010810c234308908f44620a1471430810444412950820a320f144082041041040,0x41f4594817f00812a⟩,
⟨0x10a320f144082041041040,0x12440442010810c234308908f44620a1471430810444412950820a320f144082041041040,0x116517d10812e⟩,
⟨0x420a320f144082041041040,0x12441480430c24022423d11882851c50c30444412950820a320f144082041041040,0x116717a132⟩,
⟨0x10820a320f144082041041040,0x493d23418064853c30444412950820a320f144082041041040,0x10a3162136⟩,
⟨0x550820a320f144082041041040,0x493d23418065cf0c54412950820a320f144082041041040,0x44a44e81c45a44fc5ac5845b42cd3f13d02cd3b13910410410⟩,
⟨0x550820a320f144082041041040,0x124f48d0601973c31512d50820a320f144082041041040,0x41c45a4413f16f0058400e357441013e⟩,
⟨0x12d50820a320f144082041041040,0x124f48d0601973c31512d50820a320f144082041041040,0x45a41d44fc5ac5844dc5b42cd5b15902cd4f14d05b42cd4b06a02cd4906810410410⟩,
⟨0x10820a320f144082041041040,0x124f48d06019214f0c11110600820a320f144082041041040,0x41c44166⟩,
⟨0x10600820a320f144082041041040,0x124f48d06019214f0c11110600820a320f144082041041040,0x45a42944075104fc40ad105ac41610048c38d9f19d038d9b1016a⟩,
⟨0x510600820a320f144082041041040,0x161234181814f0c11110600820a320f144082041041040,0x42941d4413f005bc01611048c38d9918f1016e⟩,
⟨0x11110600820a320f144082041041040,0x161234181814f0c11110600820a320f144082041041040,0x107517213f16f0ad0058400e35ac5a40ad1610038d5f10410⟩,
⟨0x11110600820a320f144082041041040,0x5848d0606053c41110600820a320f144082041041040,0x44fc4176⟩,
⟨0x441110600820a320f144082041041040,0x5848d0606053c41110600820a320f144082041041040,0x45bc2b401610048c4dc00e3018d04dc38d8b189038d7f17d02b458441231370e35ec5e40e35bc5b4410⟩,
⟨0x420a320f144082041041040,0x491052010c309008908f44620a1471430c111104a5c20a320f144082041041040,0x428c417e⟩,
⟨0x15c20a320f144082041041040,0x491052010c309008908f44620f1c50c315104a5c20a320f144082041041040,0x44a41c44171101d440f9105cc80e70041a2⟩,
⟨0x4a5c20a320f144082041041040,0x491052010c309008908f44620f1c50c315104a5c20a320f144082041041040,0x41c481a6⟩,
⟨0x104a5c20a320f144082041041040,0x491052010c309008908f44620f1c50c315104a5c20a320f144082041041040,0x1171075303e4c17917b0000e70041aa⟩,
⟨0x5104a5c20a320f144082041041040,0x494410c30902c23d138f1c50c315104a5c20a320f144082041041040,0x10751b61ae⟩,
⟨0x115104a5c20a320f144082041041040,0x12510430c26c23d138f1c50c315104a5c20a320f144082041041040,0x43e45dc5d401039c016f003ac0161003b400e373c7341b2⟩,
⟨0x4315104a5c20a320f144082041041040,0x494440c26c23d138f1c50c315104a5c20a320f144082041041040,0x45cc5d4416f103ac40e1103b448c00e30f101cb03c5c91bf048c38dbd1bb100e7105bc3ac41610ed123002cc3c5b91af03c5ad1ab048c2cda906c10410⟩,
⟨0x5104a5c20a320f144082041041040,0x12510430c240b08f44e3c714321104a5c20a320f144082041041040,0x43e45dcc0e70041ba⟩,
⟨0x121104a5c20a320f144082041041040,0x494440c240b08f44e3c714321104a5c20a320f144082041041040,0x45cc5d401039c016f103ac0161103b441231371038ddf1dd04dc38ddb1d910⟩],
#[⟨0,0,0x11a106d13b110410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x11a3386⟩,
⟨0x42ac1fc1b81eda06920f144082041041040,0x14c21d818b3917107040d4102ac1fc1b81eda06920f144082041041040,0x11a5290⟩,
⟨0x42ac1fc1b81eda06920f144082041041040,0x530876062ce45c401803602ac1fc1b81eda06920f144082041041040,0x469c6cc6ac41b51b7100006ac6d46dc6e46f40006ec07ac7a44101a91ab1ad1af1b1110410410⟩,
⟨0x41fc1b81eda06920f144082041041040,0x14030876062ce45c41c103502bc1fc1b81eda06920f144082041041040,0x46fc69c41a9106ac41e31e7006c401e901f906c4795ef1ed101b31e1006ac0407846ac0410⟩],
#[⟨0,0,0x47ac41ed100⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x47bc7c47d44007cc0010⟩],
#[⟨0,0,0x11f71fb2210001fd1ab107fc0006ac6c401e97ec4101ab1f90001f9010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1223190⟩,
⟨0x580d20620820a120f144082041041040,0x4b50a45419d5104d25c58580d20620820a120f144082041041040,0x1225290⟩,
⟨0x580d20620820a120f144082041041040,0x12d4291506754413485e180d20620820a120f144082041041040,0x1227390⟩,
⟨0x580d20620820a120f144082041041040,0x4b50a45419d5104c6a980d20620820a120f144082041041040,0x1229490⟩,
⟨0x580d20620820a120f144082041041040,0x12d4291506754406f580d20620820a120f144082041041040,0x11ab22b22d10022d26326523900000023d063f06e16⟩,
⟨0x46f580d20620820a120f144082041041040,0x12d4291506754406f580d20620820a120f144082041041040,0x122b690⟩,
⟨0x46f580d20620820a120f144082041041040,0x12d4291506741906f580d20620820a120f144082041041040,0x122d790⟩,
⟨0x46f580d20620820a120f144082041041040,0x4b50a454182846f580d20620820a120f144082041041040,0x48bc1888c5fd10⟩,
⟨0x46f580d20620820a120f144082041041040,0x12d42915029c6f580d20620820a120f144082041041040,0x1233066235237060b018247fc⟩,
⟨0x46f580d20620820a120f144082041041040,0x4b50a442ec6f580d20620820a120f144082041041040,0x48e48fc9848d48dc18f4063b018e4235237062f018b4062b08f418a4061f08ec8d48dc1874061b0186423d060f01834⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1267110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x49a40267110⟩],
#[⟨0,0,0x49ac026d010⟩],
#[⟨0,0,0x126f106⟩,
⟨0x47041041040,0x410810410410410410410410410410410410410410410410410410410410410410410410410410410410810410410410410410410410410411010410410410410410810410410820410410410410410440c40c31040830410412010c50410420c30830c20411440810450810820460461420420c2041041040,0x127110a⟩,
⟨0x1142041041040,0x410810420c10410410850420410410410410430c10410410410430410420810420420410410440410440410810810410420c20820410c10810411c41841020c10410480431410410860880412430450c20811c61420420c2041041040,0x49cccd8e⟩,
⟨0x420c2041041040,0x10810450410810880410410410410460410820411010420810420440410440811010430c10820c20820440c20471062050812410c50410c62822431850811c61420420c2041041040,0x1275490⟩,
⟨0x420c2041041040,0x420411410420422820410811c10820411010c20410850410440811010460420830820811030811c438704910604318a0890c61420471850c20c2041041040,0x1277590⟩,
⟨0x420c2041041040,0x10c11420832820410811c30810441020410850410440850411810820c20820440c204748704910604318a0890c61431c62020c2041041040,0x127901a⟩,
⟨0x12020c2041041040,0x10c11420832820410c70c20411040810421810440850411810820c21011061d220910604318a0890c61431c62020c2041041040,0x49ec2e9e⟩,
⟨0x462020c2041041040,0x10c11420832820831c50411040810421810440850411810820c210110664824418418a0890c61431c62020c2041041040,0x49f41890⟩,
⟨0x462020c2041041040,0x10c114208d0820c71411440810421811421410460420830840441992091061062822431852862020c2041041040,0x49fc1990⟩,
⟨0x462020c2041041040,0x10c610d0820c718510204108c0850412420c210129944418418c2493c62020c2041041040,0x4a841a90⟩,
⟨0x462020c2041041040,0x431843420831cb1030423021422420c21019111061063018462020c2041041040,0x4a8c1b90⟩,
⟨0x462020c2041041040,0x12443420831cb1030423021422420c2101911106281b462020c2041041040,0x12a50a6072⟩,
⟨0x41b462020c2041041040,0x443440c70611cd144064444401b462020c2041041040,0x4a9c1d90⟩,
⟨0x41b462020c2041041040,0x110d1031c1847345101911501b462020c2041041040,0x4aa41e90⟩,
⟨0x41b462020c2041041040,0x110d1031c1847345101901941b462020c2041041040,0x4aac1f90⟩,
⟨0x41b462020c2041041040,0x44344281847345102a41b462020c2041041040,0x4ab480a2⟩,
⟨0x42a41b462020c2041041040,0x44344281847345102a41b462020c2041041040,0x12af2bd1042b12b310ae4aec000adc1964064f0accad402b7064d07a0ad4adc192c064910⟩,
⟨0x462020c2041041040,0x4d3420834840c108e1422420c2101915181dc62020c2041041040,0x12bf2eb0040aa⟩,
⟨0x41dc62020c2041041040,0x4d1d958b1c40646c1dc62020c2041041040,0x4aac00ae⟩,
⟨0x16c1dc62020c2041041040,0x4d1d958b1c40646c1dc62020c2041041040,0x4ab440b2⟩,
⟨0x10646c1dc62020c2041041040,0x4d1d958b1c40646c1dc62020c2041041040,0x12e12e310acc02e52e90689019fc2e9067d019ec0b6⟩,
⟨0x440646c1dc62020c2041041040,0x11d958b1c40646c1dc62020c2041041040,0x4b8caccb9c42e510adc19e4066f0b9cb94adc19b4066b0adc19a4065f0b94adc197422040accb94adc196c1f82b71f0410⟩,
⟨0x12020c2041041040,0x431840ca0810431c30c11040810422040850412420c210128749110604318c24920d2020c2041041040,0x12ed2a100bbca8c010a8c43331040be⟩,
⟨0x4d2020c2041041040,0x4a0c10ca0c110610810704a14210128749110604954920d2020c2041041040,0x4a8440e2⟩,
⟨0x120d2020c2041041040,0x4a0c10ca0c110610810704a14210128749110604954920d2020c2041041040,0x4bbc3990⟩,
⟨0x120d2020c2041041040,0x4a0c10ca1041842041c128508404a1d244418125e20d2020c2041041040,0x12f12e60ea⟩,
⟨0x5e20d2020c2041041040,0x4a10328428c10705110128749110725e20d2020c2041041040,0x12f31a20ee⟩,
⟨0x125e20d2020c2041041040,0x4a10338a3041c144404a65110725e20d2020c2041041040,0x4bd43c90⟩,
⟨0x125e20d2020c2041041040,0x12840ce28c10705110129944b25e20d2020c2041041040,0x4bdc3d90⟩,
⟨0x125e20d2020c2041041040,0x4a10338a3041c144404a65c25e20d2020c2041041040,0x12ab12e0fa⟩,
⟨0x5c25e20d2020c2041041040,0x4a10338a3041c144404a65c25e20d2020c2041041040,0x428c3f90⟩,
⟨0x5c25e20d2020c2041041040,0x12840ce28c10705110191c25e20d2020c2041041040,0x4ab44890⟩,
⟨0x5c25e20d2020c2041041040,0x12840ce28c108441a1c25e20d2020c2041041040,0x4be44990⟩,
⟨0x5c25e20d2020c2041041040,0x138338a304201e5c25e20d2020c2041041040,0x10a512a2b52fb0ad2e52fd230228410410⟩,
⟨0x5c25e20d2020c2041041040,0x138339610285c25e20d2020c2041041040,0x12b52fb2e52fd069d01a6c2fd069901a3c2ff2e5068d01a2c2e53212704102fb2e52fd2682602fd238410⟩,
⟨0x125e20d2020c2041041040,0x128444a3041c144404a07525e20d2020c2041041040,0x10a3172132⟩,
⟨0x107525e20d2020c2041041040,0x128445610748404a07525e20d2020c2041041040,0x1129162136⟩,
⟨0x4a07525e20d2020c2041041040,0x128445610748404a07525e20d2020c2041041040,0x12ad13e13a⟩,
⟨0x104a07525e20d2020c2041041040,0x128445610748404a07525e20d2020c2041041040,0x12f92b32b52fb2fd06ab01aa42ff069f0c84ae102fb2fd2b02a840ad4becbf4a809e10410⟩,
⟨0x4a07525e20d2020c2041041040,0x128445611914a07525e20d2020c2041041040,0x4be4ad4bec000bec000ad4c8c42ff2b706bf01af42b732106bb01ae43212e040c8cadc1abc06ad10⟩,
⟨0x107525e20d2020c2041041040,0x4a1115841d210b07525e20d2020c2041041040,0x4ab4be442b5323000323000166⟩,
⟨0x4b07525e20d2020c2041041040,0x4a1115841d210b07525e20d2020c2041041040,0x12f916e16a⟩,
⟨0x110b07525e20d2020c2041041040,0x12955841d210b07525e20d2020c2041041040,0x12b32b53232b7001b742ff2b706db01b642b732106cf0be0c84bc103232b706cd0ba102b53232b706cb01b24410⟩,
⟨0x4b07525e20d2020c2041041040,0x4e45610758b07525e20d2020c2041041040,0x4accad4bec000bec02ff00c84006eb0ad4bec02ff00c84006e90becbf4000bfc1b7c321328320⟩,
⟨0x125e20d2020c2041041040,0x128444a3041c14440a025e20d2020c2041041040,0x4ab44176⟩,
⟨0x10a025e20d2020c2041041040,0x128444a3041c14440a025e20d2020c2041041040,0x4be429442b310ad402fb00017a⟩,
⟨0x440a025e20d2020c2041041040,0x4a54a3041c14440a025e20d2020c2041041040,0x10a52b310ad4032300017e⟩,
⟨0x14440a025e20d2020c2041041040,0x4a54a3041c14440a025e20d2020c2041041040,0x4accad4c8c000c8c000ad4c8c010c8c00ad10bfc02b7321001be432106ef01bb4⟩,
⟨0x5e20d2020c2041041040,0x12840ca10a3041c144404a1d244441e20d2020c2041041040,0x12f51e61a6⟩,
⟨0x141e20d2020c2041041040,0x128e40705504a1d244441e20d2020c2041041040,0x12f71aa2ab3250a32ad20294accc9c1bf406fb10410410⟩,
⟨0x141e20d2020c2041041040,0x4a3901c154128749541e20d2020c2041041040,0x4aacc9400a3004a402ad00acc02b5001d2c1ae⟩,
⟨0x5541e20d2020c2041041040,0x4a3901c154128749541e20d2020c2041041040,0x13251ba1b2⟩,
⟨0x149541e20d2020c2041041040,0x16101c154128749541e20d2020c2041041040,0x428c6d90⟩,
⟨0x149541e20d2020c2041041040,0x16101c155249541e20d2020c2041041040,0x12ad0a510ad42b402e5001c640ad2e5070f01c342e5070b0cc0294accad4b941c2406ff10410⟩,
⟨0x5541e20d2020c2041041040,0x128e40705504a65541e20d2020c2041041040,0x428c41be⟩,
⟨0x165541e20d2020c2041041040,0x129e1d604a65541e20d2020c2041041040,0x44a4788ab4ad403272e5072901c7c2e5071d01c6c2b32b53272e5338410410⟩,
⟨0x165541e20d2020c2041041040,0x4a78758b65541e20d2020c2041041040,0x12ad00accad443272e5074901cfc2e5073d01cec2b53272e5073901cbc2e5072d01cac3272e5360410⟩,
⟨0x5e20d2020c2041041040,0x4a10328428c10705110128749151e20d2020c2041041040,0x4bdc81ea⟩,
⟨0x151e20d2020c2041041040,0x12840ca10a30b05110128749151e20d2020c2041041040,0x12ab2ae1ee⟩,
⟨0x5151e20d2020c2041041040,0x12840ca10a30b05110128749151e20d2020c2041041040,0x13252361f2⟩,
⟨0x149151e20d2020c2041041040,0x4a10338a30b05110128749151e20d2020c2041041040,0x10a31f61292ad2f92fb2e52fd368410410410⟩,
⟨0x149151e20d2020c2041041040,0x4a10338a30b05111249151e20d2020c2041041040,0x12ad22a1fa⟩,
⟨0x5249151e20d2020c2041041040,0x4a10338a30b05111249151e20d2020c2041041040,0x12f91fe0a52b33232e52b73a03782b7370410410⟩,
⟨0x5249151e20d2020c2041041040,0x4e0ce28c2c155249151e20d2020c2041041040,0x10a5226222⟩,
⟨0x155249151e20d2020c2041041040,0x4e0ce28c2c155249151e20d2020c2041041040,0x12b32fb0ad2e52fd075f01d742fd075b01d642e52fd3e8074f0bf4f80ee02b4bfcb941d343b04102fb0ad2e52fd3a8410410⟩,
⟨0x5249151e20d2020c2041041040,0x4e0ce58b59249151e20d2020c2041041040,0x4accbec42ff2e5078d01e2c2e5321078901dfc321077d01dec2fb2e52fd077901dbc2fd076d01dac2ff2e507690fc10⟩,
⟨0x149151e20d2020c2041041040,0x4a10338a30c45649151e20d2020c2041041040,0x12f90a52fb0002fb00422e⟩,
⟨0x5649151e20d2020c2041041040,0x128738a30c45649151e20d2020c2041041040,0x10a532300bfc42e52b7321001f6c32107d901f3c2b732107cd01f2c32107c901efc232⟩,
⟨0x145649151e20d2020c2041041040,0x128738a30c45649151e20d2020c2041041040,0x13230ad2e52b707bd01eec2b707b901ebc2e52b707ad01eac2b707a901e7c0ad2ff2e52b7079d01e6c2b707991080b94adcc841e3c41040bfcb94adcfe10410⟩,
⟨0x5151e20d2020c2041041040,0x4a10328428c2c144404a65151e20d2020c2041041040,0x428cab442f91029442b332300032300423a⟩,
⟨0x165151e20d2020c2041041040,0x4a10328458b48404a65151e20d2020c2041041040,0x112927a23e⟩,
⟨0x4a65151e20d2020c2041041040,0x4a10328458b48404a65151e20d2020c2041041040,0x12ad26e262⟩,
⟨0x104a65151e20d2020c2041041040,0x4a10328458b48404a65151e20d2020c2041041040,0x4be49990⟩,
⟨0x104a65151e20d2020c2041041040,0x4e0ca1162d604a65151e20d2020c2041041040,0x4acc9a8becc9cb94bf50e01f742fd43040b94bf50a10410⟩,
⟨0x104a65151e20d2020c2041041040,0x4e0ca11606104a65151e20d2020c2041041040,0x12fb3272e52fd0a0d0282c2fd0a0901ffc2e52fd07fd01fec2fd07f901fbc2ff3272e507ed01fac2e507e911c0c9cb94c841f7c468321460410⟩,
⟨0x4a65151e20d2020c2041041040,0x4a10328459d14a65151e20d2020c2041041040,0x12f92fb000272⟩,
⟨0x114a65151e20d2020c2041041040,0x128728459d14a65151e20d2020c2041041040,0x4c8cc9cb9442b70029642e52b70a4f029342b70a4b02924276⟩,
⟨0x5d14a65151e20d2020c2041041040,0x128728459d14a65151e20d2020c2041041040,0x4bfcc9cb94adc28fc0a3d0adc28ec0a390b94adc28bc0a2d0adc28ac4a83272e52b73210a290287c3210a1d0286c2b73210a191280c851e102e52b73210a0f10410⟩,
⟨0x165151e20d2020c2041041040,0x12840ca1162d210b65151e20d2020c2041041040,0x4ab4be4032300027e⟩,
⟨0x4b65151e20d2020c2041041040,0x12840ca1162d210b65151e20d2020c2041041040,0x12f92b32fb0042fb10bfc43272e5321002b2c3210ac902afc2e53210abd02aec3210ab902abc2a2⟩,
⟨0x110b65151e20d2020c2041041040,0x4a1ca1162d210b65151e20d2020c2041041040,0x12b32a63233272e52b70a690297c2b70a5d1380b94adc296c4b82b74b0410⟩,
⟨0x110b65151e20d2020c2041041040,0x128728459d10b65151e20d2020c2041041040,0x13233272e52b7002ab42b70aab02aa42e52b70a9f02a742b70a9b02a642aa⟩,
⟨0x5d10b65151e20d2020c2041041040,0x128728459d10b65151e20d2020c2041041040,0x4bfcc9cb94adc2a3c0a8d0adc2a2c0a890b94adc29fc0a7d0adc29ec5283272e52b73210a79029bc3210a6d1480adcc8429ac4f83214f040b94adcc853a10410⟩,
⟨0x151e20d2020c2041041040,0x4a10d10a30b05110128706351e20d2020c2041041040,0x4c9442b2⟩,
⟨0x106351e20d2020c2041041040,0x128444a30b05110128706351e20d2020c2041041040,0x428c42b6⟩,
⟨0x4706351e20d2020c2041041040,0x12844562d210128706351e20d2020c2041041040,0x44a4ab402f900acc03230002ba⟩,
⟨0x128706351e20d2020c2041041040,0x12844562d210128706351e20d2020c2041041040,0x4ab442be⟩,
⟨0x4128706351e20d2020c2041041040,0x12844562d210128706351e20d2020c2041041040,0x12f92b32fb0002fb0002e2⟩,
⟨0x110128706351e20d2020c2041041040,0x4a5562d210128706351e20d2020c2041041040,0x4accc8c02ff00adcc8400aeb0c842ba40adf0c8cadc2b740adb0bfcadc2b640acf0adcc842b34410⟩,
⟨0x120d2020c2041041040,0x4a0c10ca10418420b04a14210128749518106720d2020c2041041040,0x4ca4cacbd400042ea⟩,
⟨0x106720d2020c2041041040,0x12840ce1061082c128508404a65518106720d2020c2041041040,0x4cacbd402ab0028c412910ab443311042ee⟩,
⟨0x4106720d2020c2041041040,0x11d85c12871012996c106720d2020c2041041040,0x4aac42f2⟩,
⟨0x16c106720d2020c2041041040,0x11d85c12871012996c106720d2020c2041041040,0x10a33222f6⟩,
⟨0x596c106720d2020c2041041040,0x4706f2c71012996c106720d2020c2041041040,0x11292fe2fa⟩,
⟨0x12996c106720d2020c2041041040,0x4706f2c71012996c106720d2020c2041041040,0x4ab4cb4cbc02e50aef15a0cbcb94adc2bb45602b753841032d32f2b32e5530410410⟩,
⟨0x596c106720d2020c2041041040,0x11c1bcb1c42d96c106720d2020c2041041040,0x4ab4cb4432f00b94adc2c3c0b0d0adc2c2c0b090cb4cbcacc02e50aff02bf42b32e50afb1681032f2b32e52b70af915e0add5c10410⟩,
⟨0x16c106720d2020c2041041040,0x4761704a1c40646c106720d2020c2041041040,0x4ab44326⟩,
⟨0x10646c106720d2020c2041041040,0x4761704a1c40646c106720d2020c2041041040,0x4cb4432a⟩,
⟨0x440646c106720d2020c2041041040,0x4761704a1c40646c106720d2020c2041041040,0x4cbc832e⟩,
⟨0x11c40646c106720d2020c2041041040,0x4761704a1c40646c106720d2020c2041041040,0x42944332⟩,
⟨0x4a1c40646c106720d2020c2041041040,0x4761704a1c40646c106720d2020c2041041040,0x4acc2b442e52b70b3d02cec2b70b3902cbc0ad2e52b70b2d02cac2b70b2902c7c2e52b70b1d02c6c2b70b1910⟩,
⟨0x1142041041040,0x10420820c20420850420420410810430c10810410410c10410820410810810410411010411010420420410410831020410c10810411c41841020c104104804804104808804a0c1143082047185081142041041040,0x4cd4433a⟩,
⟨0x41142041041040,0x10c21c10821820420820410c30c10410411840410c20410410450840410810810410421c20410c10c104710610408304104124808128804a0c1143082047185081142041041040,0x4cdc433e⟩,
⟨0x1081142041041040,0x430870420860c21010430c40410861051010411421010c10c104324104304404710a1020c204144204a201283045142047185081142041041040,0x4ce44362⟩,
⟨0x45081142041041040,0x430870420860c21021840410861051410451810c10c10432410430451c42840830c144204a201283045142047185081142041041040,0x4cecd990⟩,
⟨0x45081142041041040,0x4d0821830840861010c61051c51810c114324104414710a1020c444204a24a1051c1345081142041041040,0x133d3ee36a⟩,
⟨0x1345081142041041040,0x4f08920610418414714604305104124710a1020d508b4c91c1345081142041041040,0x4cfcdb90⟩,
⟨0x1345081142041041040,0x13c22481841061051c51810c14410491c42840835422d3248345081142041041040,0x4d84dc90⟩,
⟨0x1345081142041041040,0x4f0892061041891c518405109010a1020d508b064345081142041041040,0x4d8cdd90⟩,
⟨0x1345081142041041040,0x13c224818410624714610144240428408354206f345081142041041040,0x4d94de90⟩,
⟨0x1345081142041041040,0x4f0892061041891c518405109010a1020d5071345081142041041040,0x4d9cdf90⟩,
⟨0x1345081142041041040,0x4f0892061041891c518405109010a1020a9345081142041041040,0x4da4e890⟩,
⟨0x1345081142041041040,0x4f0892061041891c51854424042840ab345081142041041040,0x4aace990⟩,
⟨0x1345081142041041040,0x4f08938410624714615109010a0af345081142041041040,0x4dacea90⟩,
⟨0x1345081142041041040,0x13c224e1041891c51854424040b9345081142041041040,0x4db4eb90⟩,
⟨0x1345081142041041040,0x4f0893841062471461510900bd345081142041041040,0x4dbcec90⟩,
⟨0x1345081142041041040,0x13c224e1041891c51854420ed345081142041041040,0x4dc4ed90⟩,
⟨0x1345081142041041040,0x4f0893841062471461510ef345081142041041040,0x4ab4ee90⟩,
⟨0x1345081142041041040,0x4f08938410624714b120345081142041041040,0x4dccef90⟩,
⟨0x1345081142041041040,0x4f08938410640512b345081142041041040,0x4dd4f890⟩,
⟨0x1345081142041041040,0x13c224e104190130345081142041041040,0x4ddcf990⟩,
⟨0x1345081142041041040,0x4f2ce10a160345081142041041040,0x13793ea32737b37d0b4902cfc37d5a8410⟩,
⟨0x1345081142041041040,0x4f64416a345081142041041040,0x4c9cdfce84df42dbc0b6d0df42dac0b690e84df42d7c0b5d0df42d6c0b590dfce84df56e02d3c37d5b00b4d0e84df42d2c410⟩,
⟨0x45081142041041040,0x4d0880c21021840491053060430450c90411051c4284083111081289284147385081142041041040,0x133f47e3f2⟩,
⟨0x1385081142041041040,0x4d28510218404d14c1810c1143241044147384083111081289284147385081142041041040,0x4d84fd90⟩,
⟨0x1385081142041041040,0x4d28510218405230610114324210c38408311108128938c385081142041041040,0x4e8cfe90⟩,
⟨0x1385081142041041040,0x15c51021844cc1840450c909038408354204a063385081142041041040,0x4e94ff90⟩,
⟨0x1385081142041041040,0x5714408611330610114324240e1020d508106d385081142041041040,0x4e9d0890⟩,
⟨0x1385081142041041040,0x15c51021844cc1840450c909038408354206e385081142041041040,0x4d950990⟩,
⟨0x1385081142041041040,0x5714408611330610114324240e1020d5070385081142041041040,0x4ea50a90⟩,
⟨0x1385081142041041040,0x15c908611330610114324240e1020a8385081142041041040,0x4ead0b8aacc94ab443ad0042ad3ad104f405e83ad13d2b35e0410410⟩,
⟨0x1385081142041041040,0x15c90861133061450c90903840aa385081142041041040,0x12ab3af36f10432500ab403b12b300dfc382c0e090acc5bc2ffc0bfd10432⟩,
⟨0x10aa385081142041041040,0x15c90861133061450c90903840aa385081142041041040,0x13af43a436⟩,
⟨0x440aa385081142041041040,0x461134854523840aa385081142041041040,0x4c94ab4ec4c9cdfc42e5002e2437f2e5002dfc2e50b7d02dec16f3272e50b7910410410⟩,
⟨0x10aa385081142041041040,0x572421844cc1851432424120aa385081142041041040,0x136f47a43e⟩,
⟨0x520aa385081142041041040,0x572421973061450c94920aa385081142041041040,0x12ad476462⟩,
⟨0x14920aa385081142041041040,0x572421973061450c94920aa385081142041041040,0x4ecd1990⟩,
⟨0x14920aa385081142041041040,0x15c90865cc18514c4920aa385081142041041040,0x13b546a3b12b337f2e55f0410410⟩,
⟨0x14920aa385081142041041040,0x572421973061514920aa385081142041041040,0x13b746e2b337516f2e537d6205f8410410⟩,
⟨0x14920aa385081142041041040,0x15c90860631964920aa385081142041041040,0x12b34723b93bb2e53bd3bf37d6700b8b19a1980ef4efcdf58e18c1040b94df58a10410⟩,
⟨0x14920aa385081142041041040,0x572421818dc4920aa385081142041041040,0x4ee4eecb94ef4efcdf42eec0bb902ebc00ef4efcdf42eb40bab02ea40b9f0b94df42e740b9b0df42e640b8f0f84b94f8daa02e343e36a040b959e10⟩,
⟨0x520aa385081142041041040,0x5724219730b1436d20aa385081142041041040,0x13b33b53b710dd4416f2e50be902f7c2e50bdd1b80ec4016f2e50bdb02f642e56b840ec4f94437f2e50bcf02f342e50bcb02f243e516f2e50bbf02ef42e56b0410⟩,
⟨0x10aa385081142041041040,0x572421844cc1851432420620aa385081142041041040,0x13e72ad10ecced4410ec442b310f94416f00c9c42e5002fec2ad20fa4fac410ec442b316f00b942fe40bef05bcb942fb40beb10⟩,
⟨0x45081142041041040,0x134220308408610124414c1810c114324104414710a1020c444204a24a105545081142041041040,0x136176e4a2⟩,
⟨0x1545081142041041040,0x134220308408610124414c1810c114324104414710a1020c444204a24a105545081142041041040,0x4e8d2990⟩,
⟨0x1545081142041041040,0x13c80c210218428414c1810c11432410491c428408354204a4c9545081142041041040,0x4fb52a90⟩,
⟨0x1545081142041041040,0x4f20308408610a1053060430450c904124710a1020d508129c545081142041041040,0x13ef5be4ae⟩,
⟨0x5c545081142041041040,0x4b0861842841520444412874855422dc545081142041041040,0x12f352e4b2⟩,
⟨0x12dc545081142041041040,0x4b08618e10548111104a6455422dc545081142041041040,0x4fc52d90⟩,
⟨0x12dc545081142041041040,0x12c818e10548111104a65c2dc545081142041041040,0x4aac84ba⟩,
⟨0x5c2dc545081142041041040,0x12c818e10548111104a65c2dc545081142041041040,0x10a34ea4be⟩,
⟨0x165c2dc545081142041041040,0x12c818e25215104a65c2dc545081142041041040,0x44a53890⟩,
⟨0x165c2dc545081142041041040,0x4b20638948544b65c2dc545081142041041040,0x4ab53990⟩,
⟨0x165c2dc545081142041041040,0x4b2063895dc65c2dc545081142041041040,0x137337937f2e53a10e0f038343a17687602e53a17387303a17287202e537b6f86f037b6e8410⟩,
⟨0x5c2dc545081142041041040,0x4b20638415204444191c2dc545081142041041040,0x4ab4dcc40a5005bc40ad00b9403a1003a6c4ee⟩,
⟨0x4191c2dc545081142041041040,0x4b20638415204444191c2dc545081142041041040,0x13734fa4f2⟩,
⟨0x144191c2dc545081142041041040,0x14d815204444191c2dc545081142041041040,0x10a54f62b316f0ad2e53a17b07a83a17a07782e53a1770410410⟩,
⟨0x144191c2dc545081142041041040,0x14dd48544191c2dc545081142041041040,0x4acc5bcb94e8438bc0e2d0e8438ac0e290b94e84387c0e1d0e84386c7f016f2e53a10e191fa0e85f81ee10⟩,
⟨0x4191c2dc545081142041041040,0x4b2063845c154191c2dc545081142041041040,0x10a552a4fe⟩,
⟨0x154191c2dc545081142041041040,0x4b2063845c154191c2dc545081142041041040,0x12b3526522⟩,
⟨0x4154191c2dc545081142041041040,0x4b2063845c154191c2dc545081142041041040,0x42b4de4dfcb94e8438ec0e390e8418b0062a0b94e8418a0061e0e841870061a0b94dec1860060e0dec183040de4dfcb94e84182806080e85fe10410⟩,
⟨0x154191c2dc545081142041041040,0x12c818e11854191c2dc545081142041041040,0x42b4de4dfcb9403a10039ec2e53a10039e43a10e6f039b42e537b0039ac37b0e690397c37937f2e53a10e5d0396c3a10e590393c2e53a10e4d0392c3a10e49018e82e537b0e3f038f437b0638018b8⟩,
⟨0x4191c2dc545081142041041040,0x4b20639b58191c2dc545081142041041040,0x4accde4000de4dfcb9403a1003a642e53a1003a3c3a10e8d03a2c2e537b003a2437b0e7f039f4⟩,
⟨0x5c545081142041041040,0x12c218610a10548111104a1d215535c545081142041041040,0x4fc44532⟩,
⟨0x135c545081142041041040,0x4d18a39705504a1d215535c545081142041041040,0x13f356e536⟩,
⟨0x5535c545081142041041040,0x14ca39705504a1d215535c545081142041041040,0x4aad4e90⟩,
⟨0x5535c545081142041041040,0x174e5c15412875d535c545081142041041040,0x4c954f90⟩,
⟨0x5535c545081142041041040,0x5d39705504a79535c545081142041041040,0x10a35621292ad3273a10eab03aa43a10e9f03a74410⟩,
⟨0x5535c545081142041041040,0x174e5c1541a5535c545081142041041040,0x4ab40566⟩,
⟨0x41a5535c545081142041041040,0x174e5c1541a5535c545081142041041040,0x4294456a⟩,
⟨0x1541a5535c545081142041041040,0x174e5c1541a5535c545081142041041040,0x4acc2b403273a1003b2c3a10ec903afc0ad3273a10ebd03aec3a10eb903abc3273a10ead018f83a1063c10⟩,
⟨0x135c545081142041041040,0x134628e5c154128749a35c545081142041041040,0x12ab3250028c012910ab402b33f53a10f0b03c243a1003bfc3f53a106a801a783a1069c10572⟩,
⟨0x5a35c545081142041041040,0x134628e5c154128749a35c545081142041041040,0x13255a2576⟩,
⟨0x149a35c545081142041041040,0x4d1985c154128749a35c545081142041041040,0x428d5e90⟩,
⟨0x149a35c545081142041041040,0x4d1985c155249a35c545081142041041040,0x4ab55f90⟩,
⟨0x149a35c545081142041041040,0x134661806749a35c545081142041041040,0x10a52e53f53a10ee903b7c3a1003b743f53a10edb03b643a10ecf03b340ad2e53f53a1064e019303a1064a103f53a1064810410⟩,
⟨0x5a35c545081142041041040,0x4d18a39705504a65a35c545081142041041040,0x428c85a6⟩,
⟨0x165a35c545081142041041040,0x134628195604a65a35c545081142041041040,0x11295b25aa⟩,
⟨0x4a65a35c545081142041041040,0x134628195604a65a35c545081142041041040,0x4ab56b90⟩,
⟨0x4a65a35c545081142041041040,0x1346281f0a65a35c545081142041041040,0x4c9cb94fd4e843be40eef0e843bb40eeb0fd4e8419b8066c0e8419a806680b94fd4e841978065c0e84196840fd4e841960410⟩,
⟨0x165a35c545081142041041040,0x4d18a06558b65a35c545081142041041040,0x4ab445b6⟩,
⟨0x4b65a35c545081142041041040,0x4d18a06558b65a35c545081142041041040,0x4acd6e90⟩,
⟨0x4b65a35c545081142041041040,0x1346281ecb65a35c545081142041041040,0x4c9cb94fd4e843bf4069a0e843bec06980fd4e841a38068c0e841a2806880b94fd4e8419f8067c0e8419e840fd4e8419e0410⟩,
⟨0x1545081142041041040,0x4f20308408610a1053060430450c904124710a1020d5081066545081142041041040,0x13a76765e2⟩,
⟨0x1066545081142041041040,0x12c818428415204444128710e155081066545081142041041040,0x12f35fa5e6⟩,
⟨0x41066545081142041041040,0x12c818e10548111104a2ce155081066545081142041041040,0x13f75ea1a12ab3f90a32ad0a53a10f0f03c34410410410⟩,
⟨0x41066545081142041041040,0x12c818e10548111104a2ce701066545081142041041040,0x12ab3fb0045ee⟩,
⟨0x1701066545081142041041040,0x12c818e10548111104a2ce701066545081142041041040,0x13fb0a3004a442ad00dcc42b3005bc02e53a1003d743a10f5b03d645f2⟩,
⟨0x4e701066545081142041041040,0x4648548111104a2ce701066545081142041041040,0x428cab403b11029442b3105bc2b402e50f4f03d340ad2e50f4b03d242e50f3f03cf45f6⟩,
⟨0x12ce701066545081142041041040,0x465d215104a2ce701066545081142041041040,0x11292ad3b1005bc02e50f3b03ce43b12b337f2e50f2f03cb42e50f2b03ca44102ad3b137f2e50f1f03c742e50f1b03c64410⟩,
⟨0x1066545081142041041040,0x4b20610a10548111104a1c4385543066545081142041041040,0x4fdc45fe⟩,
⟨0x43066545081142041041040,0x14ca39705504a1c4385543066545081142041041040,0x11a166a622⟩,
⟨0x1543066545081142041041040,0x14ca39705504a1c4385543066545081142041041040,0x12ab662626⟩,
⟨0x45543066545081142041041040,0x14ca39705504a1c4385543066545081142041041040,0x4fe58a90⟩,
⟨0x45543066545081142041041040,0x5328e5c1541287485543066545081142041041040,0x4c958b90⟩,
⟨0x45543066545081142041041040,0x14ca39705504a645543066545081142041041040,0x10a36321292ad3272e53a10f6f03db43a10f6b03da42e53a10f5f01ab03a106aa10410⟩,
⟨0x45543066545081142041041040,0x5328e5c1541905543066545081142041041040,0x4ab40636⟩,
⟨0x41905543066545081142041041040,0x5328e5c1541905543066545081142041041040,0x4294acc03272e53a1003f743a10fdb03f642e53a10fcf03f343a10fcb03f2463a⟩,
⟨0x1541905543066545081142041041040,0x5328e5c1541905543066545081142041041040,0x12b363e0ad3272e53a10f8903dfc3a10f7d03dec2e53a10f7901ae83a106b8103272e53a106ae10410⟩,
⟨0x1541905543066545081142041041040,0x14ca398541905543066545081142041041040,0x10ad3272e53a1003efc3a10fbd03eec2e53a10fb903ebc3a10fad03eac3272e53a10fa903e7c3a10f9d03e6c2e53a10f9903e3c3a10f8d03e2c⟩,
⟨0x1543066545081142041041040,0x174e5c1541287113543066545081142041041040,0x13f93251028c01292ad00acce84482c12090e843ffc0ffd0ab4e8400ffb10666⟩,
⟨0x53543066545081142041041040,0x4e5c1541287113543066545081142041041040,0x13250a3104a4ab402b33270ff903fbc3270fed102ad327003fac4028cab429400ad0fe903f7c410⟩,
⟨0x43066545081142041041040,0x5328e5c154128710e683066545081142041041040,0x12ab3f910866e⟩,
⟨0x1683066545081142041041040,0x5328e5c154128710e683066545081142041041040,0x4fe4c9400a3004a442ad00accb94e8448f4123b0e8448e4122f10672⟩,
⟨0x4e683066545081142041041040,0x128e5c154128710e683066545081142041041040,0x13250a3004a442ad00accc9cb9448b4122b0b9448a4121f100a32ad00294accb940121d0b94486c12190acc2b4b94483c120d10410⟩,
⟨0x1545081142041041040,0x13c80c210218428414c1810c11432410491c4284083542067545081142041041040,0x4d94ff443f32ab110c4400aad0c44010c5084420467a⟩,
⟨0x1067545081142041041040,0x4f20308408638414c1810c114324128b284083542067545081142041041040,0x13fd42d2ab110bc400867e⟩,
⟨0x42067545081142041041040,0x13cd1984460490c904a2ca105542067545081142041041040,0x13f372e6a2⟩,
⟨0x1542067545081142041041040,0x4f4d84460490c904a2ca105542067545081142041041040,0x12ab7226a6⟩,
⟨0x45542067545081142041041040,0x4f4d84460490c904a2ca105542067545081142041041040,0x4ffdaa90⟩,
⟨0x45542067545081142041041040,0x13d361118124324128b385542067545081142041041040,0x5085ab90⟩,
⟨0x45542067545081142041041040,0x4f4d84460490c904a645542067545081142041041040,0x10a36b66b2⟩,
⟨0x1645542067545081142041041040,0x13d306918a0c904a645542067545081142041041040,0x44a4ab508d094dd4b94e84df44934124b0df41b2812490e84df41b20123f0df41af806bc10410410⟩,
⟨0x45542067545081142041041040,0x13d3611181243241905542067545081142041041040,0x12ad4234251080a510f9440ad2e53a1004c2c3a1130904bfc2e53a112fd04bec3a112f904bbc6ba⟩,
⟨0x41905542067545081142041041040,0x13d3611181243241905542067545081142041041040,0x14236e26be⟩,
⟨0x1241905542067545081142041041040,0x14d844604c241905542067545081142041041040,0x10a52b33e52e53a1125d0496c3a112590493c2e53a106dc01b683a106d8103e52e53a106ce104102b33e50ad2e53a106cc10410410⟩,
⟨0x41905542067545081142041041040,0x4f4d8446049301905542067545081142041041040,0x14256ea6e6⟩,
⟨0x1301905542067545081142041041040,0x53617049301905542067545081142041041040,0x10a52b32e53a1126d049ac3a112690497c2e53a106f801bb83a106ec102b30ad2e53a106ea01ba03a106de10410⟩,
⟨0x41905542067545081142041041040,0x13d3611181541905542067545081142041041040,0x10a56fe6ee⟩,
⟨0x1541905542067545081142041041040,0x13d3611181541905542067545081142041041040,0x12b36f66f2⟩,
⟨0x41541905542067545081142041041040,0x13d3611181541905542067545081142041041040,0x4dd42b4b94e84df449f4127b0df41c3012790e84df41c28126f0df41c2006fe0b94e84df41bf006fa10410⟩,
⟨0x1541905542067545081142041041040,0x4f4d8447541905542067545081142041041040,0x13756fa0ad2e53a1127f01ca03a1071e01c702e53a1071a01c603a1070e10⟩,
⟨0x1541905542067545081142041041040,0x13d3618541905542067545081142041041040,0x10ad2e53a137d12bd0037d12bb04ae43a137d12af04ab437d12ab04aa42e53a137d129f04a7437d129b04a643a137d128f04a3437d128b04a24⟩,
⟨0x41905542067545081142041041040,0x4f4c1a46581905542067545081142041041040,0x4accdd402e53a112ed04bac3a112e904b7c3752e53a137d12dd0037d12db04b643a137d12cf04b3437d12cb04b242e53a112bf01cb83a1072c01ca8⟩,
⟨0x1542067545081142041041040,0x13c1ad118124324128b289542067545081142041041040,0x13ff7260a32ad0029402b3002b4e84013190e844c3c130d04a4ab40410⟩,
⟨0x1542067545081142041041040,0x4f06b4460490c904a2d3542067545081142041041040,0x508428c41292ad1108c400ab444234251042b300f9403a1004c7c72a⟩,
⟨0x53542067545081142041041040,0x5118124c04a2d3542067545081142041041040,0x10a32ad1109c4204a4ab509c00109caccf944c74073c0f941ce84102ad4273e5131b01ce0410⟩,
⟨0x42067545081142041041040,0x4f34661118124324128b284682067545081142041041040,0x4aacffd0840100732⟩,
⟨0x1682067545081142041041040,0x4f34661118124324128b284682067545081142041041040,0x13ff762736⟩,
⟨0x44682067545081142041041040,0x134661705504a544682067545081142041041040,0x428c473a⟩,
⟨0x1544682067545081142041041040,0x4d181bd604a544682067545081142041041040,0x44a5cf8ab4b94fd4e844cfc133d0e844cec13390fd4e844cbc132d0e844cac132910⟩,
⟨0x1544682067545081142041041040,0x134606f58b544682067545081142041041040,0x4ab402b32e53f53a1135f04d743a1135b04d643f53a1134f04d343a1134b04d242e53f53a1073e10410⟩,
⟨0x1682067545081142041041040,0x13cd1984460490c904a2ce682067545081142041041040,0x508428c412910ab4442b104766⟩,
⟨0x4e682067545081142041041040,0x4661118124c04a2ce682067545081142041041040,0x428c876a⟩,
⟨0x12ce682067545081142041041040,0x1181a4628c04a2ce682067545081142041041040,0x44a4ab444292b310f9442e53f5138b04e243f5137f04df42b310b944dec13790ab50a44010a4accf94b94fd44dbc136d0fd44dac136910410⟩,
⟨0x45081142041041040,0x134220308408610124930610114324210c10a1020c444204a24e685081142041041040,0x4e8c4772⟩,
⟨0x1685081142041041040,0x422c818404925215118c10e14444250e685081142041041040,0x50cc4776⟩,
⟨0x4e685081142041041040,0x4b20610a25215148438554250e685081142041041040,0x4bcc877a⟩,
⟨0x150e685081142041041040,0x4b20638948545638554250e685081142041041040,0x4fdc01a12ab10fe4000aacfe4000fe4ab402b310b94e844e6c13990e844e3c138d10⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x50d50dd0e4043b1ab139f01d201ab139d10410⟩],
#[⟨0,0,0x50f50d44410⟩],
#[⟨0,0,0x143f004⟩],
#[⟨0,0,0x146146310446343d111944410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x143d110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1461104dc443d010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1137010f40467110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44dc443d110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1461010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1461011a51ac0410⟩],
#[⟨0,0,0x113746b110d51b40011b40410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x51bd1c40010⟩],
#[⟨0,0,0x1137465473000410⟩],
#[⟨0,0,0x44dd1d48010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x51dd1e44010⟩],
#[⟨0,0,0x1137111a44940410⟩],
#[⟨0,0,0x1137011a4047b110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44950d40410⟩],
#[⟨0,0,0x51a44125010⟩],
#[⟨0,0,0x51bc447d47f4a1110410⟩],
#[⟨0,0,0x14a3004⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1137110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44dc4469125012940410⟩],
#[⟨0,0,0x51a519c0439006ad29d2a44eec13b904ebc4a74a913ad04eac13a910⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x51a44125112950e46a46ac4efc13bd10410⟩],
#[⟨0,0,0x1465006⟩,
⟨0x107f28195210b65151e20d2020c2041041040,0x171440148814b07406707f28195210b65151e20d2020c2041041040,0x14a1290⟩,
⟨0x107f28195210b65151e20d2020c2041041040,0x171440148814b0bb07f28195210b65151e20d2020c2041041040,0x14ab390⟩,
⟨0x107f28195210b65151e20d2020c2041041040,0x5c5100522050e607f28195210b65151e20d2020c2041041040,0x14ad490⟩,
⟨0x107f28195210b65151e20d2020c2041041040,0x17144014880eb07f28195210b65151e20d2020c2041041040,0x14af590⟩,
⟨0x107f28195210b65151e20d2020c2041041040,0x5c5100520f307f28195210b65151e20d2020c2041041040,0x14b1690⟩,
⟨0x107f28195210b65151e20d2020c2041041040,0x171440112507f28195210b65151e20d2020c2041041040,0x50ec6ad2cd2d52dc4f3c13cd01d384b54b713cb04f24412cd2d52dc1d30410406ad2cd2d52dc1d28410410⟩],
#[⟨0,0,0x14b9104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1137469467010e401ab4bb13df04f744bb13db04f64410⟩],
#[⟨0,0,0x1137110⟩],
#[⟨0,0,0x44dc0435010⟩],
#[⟨0,0,0x11374691049444a54391a91ab13eb04fa4410410⟩],
#[⟨0,0,0x14bd192fd38538c0437010410⟩,
⟨0x412996c106720d2020c2041041040,0x161f04240d7531512d070e0c3bc12996c106720d2020c2041041040,0x14e5284dd0f48410⟩,
⟨0x412996c106720d2020c2041041040,0x587c109035d4c544b41c383c812996c106720d2020c2041041040,0x14bf10e⟩,
⟨0x43c812996c106720d2020c2041041040,0x587c109035d4c544b41c383c812996c106720d2020c2041041040,0x14e1112⟩,
⟨0x1383c812996c106720d2020c2041041040,0x17c109035d4c544b41c383c812996c106720d2020c2041041040,0x14e3590⟩,
⟨0x1383c812996c106720d2020c2041041040,0x5f04240d75844b06c383c812996c106720d2020c2041041040,0x14e7690⟩,
⟨0x1383c812996c106720d2020c2041041040,0x17c109035d611077383c812996c106720d2020c2041041040,0x14e9790⟩,
⟨0x1383c812996c106720d2020c2041041040,0x104240d7580a8383c812996c106720d2020c2041041040,0x14eb06a062⟩,
⟨0x10a8383c812996c106720d2020c2041041040,0x104240d7580a8383c812996c106720d2020c2041041040,0x53b41993bc6ad2cd3c44fb4410410⟩,
⟨0x10a8383c812996c106720d2020c2041041040,0x104240d0750a8383c812996c106720d2020c2041041040,0x14ef1ab4b34f10004f1161b058644b34f1160f058344f1160b058241ab4b34f313ff04ff44f313fb04fe44b34f313ef01d684f3075810⟩,
⟨0x1383c812996c106720d2020c2041041040,0x4109035d0e0383c812996c106720d2020c2041041040,0x14ed4ef0004ef1ab112cd3c40013c458e4162f06ad2cc44f30058b44b34f3162b058a44f3161f05874⟩],
#[⟨0,0,0x14e1111a50dc0410⟩],
#[⟨0,0,0x14e10138c04370099c4439113b46ac04b3164b059241ab4b3163f058f44b3163b10⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x52fd3844469437110410⟩],
#[⟨0,0,0x14bf786⟩,
⟨0x41982a042d96c106720d2020c2041041040,0x107704105035d24a06141c381982a042d96c106720d2020c2041041040,0x14e1290⟩,
⟨0x41982a042d96c106720d2020c2041041040,0x107704105034198a061401a81982a042d96c106720d2020c2041041040,0x14e3390⟩,
⟨0x41982a042d96c106720d2020c2041041040,0x1077041050341981ac1e81982a042d96c106720d2020c2041041040,0x1437012⟩,
⟨0x41e81982a042d96c106720d2020c2041041040,0x1077041050341981ac1e81982a042d96c106720d2020c2041041040,0x1439590⟩,
⟨0x41e81982a042d96c106720d2020c2041041040,0x1077041050342c41e81982a042d96c106720d2020c2041041040,0x53d5a1ab4b34f3075c10410⟩,
⟨0x41e81982a042d96c106720d2020c2041041040,0x1077081402f81e81982a042d96c106720d2020c2041041040,0x11ab4b34f74f94fb165d0596c077c059644f74f94fb164f05934077a01de04b34f74f94fb076e01db0076a01da04f74f94fb075e10410⟩,
⟨0x42a042d96c106720d2020c2041041040,0x107804140d749281850701d02a042d96c106720d2020c2041041040,0x53840062⟩,
⟨0x41d02a042d96c106720d2020c2041041040,0x104140d749281850701d02a042d96c106720d2020c2041041040,0x538c0066⟩,
⟨0x1701d02a042d96c106720d2020c2041041040,0x41401a89281850701d02a042d96c106720d2020c2041041040,0x50dc006a⟩,
⟨0x50701d02a042d96c106720d2020c2041041040,0x41401a89281850701d02a042d96c106720d2020c2041041040,0x1267439113b401ab112cc44fd00006e⟩,
⟨0x41850701d02a042d96c106720d2020c2041041040,0x41401a89281850701d02a042d96c106720d2020c2041041040,0x50e53b401ab112cc44fd000072⟩,
⟨0x1281850701d02a042d96c106720d2020c2041041040,0x41401a89281850701d02a042d96c106720d2020c2041041040,0x53b46ad2cc44fd0004b34fd167d004fd167b059e41ab4b34fd166f059b44fd166b059a44b34fd07880597c4fd077e10⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x14ff000⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x15215231ab167f10410⟩],
#[⟨0,0,0x1525190⟩,
⟨0x4c4920aa385081142041041040,0x124a0493185d908b24b0cf1072462c3143b8c4920aa385081142041041040,0x1527290⟩,
⟨0x4c4920aa385081142041041040,0x4928124c6176422c92c33c41c918b0c3ccc4920aa385081142041041040,0x1529390⟩,
⟨0x4c4920aa385081142041041040,0x124a0493185d908b24b0cf1072462c3d8c4920aa385081142041041040,0x152b490⟩,
⟨0x4c4920aa385081142041041040,0x4928124c6176422c92c33c41c918484c4920aa385081142041041040,0x54b5652f47f531533535004410410⟩,
⟨0x4c4920aa385081142041041040,0x124a0493185d908b24b0cf1072449cc4920aa385081142041041040,0x54dda47f53953b014f46ad4fc5a34168b14fc5a24078a10410⟩,
⟨0x4c4920aa385081142041041040,0x4928124c6176422c92c33c41c4c0c4920aa385081142041041040,0x147f56156f571000014c4001e⟩,
⟨0x44c0c4920aa385081142041041040,0x128124c6176422c92c33c41c4c0c4920aa385081142041041040,0x55841890⟩,
⟨0x44c0c4920aa385081142041041040,0x4a0493185d908b24b0cf2c4c0c4920aa385081142041041040,0x558c1990⟩,
⟨0x44c0c4920aa385081142041041040,0x128124c6176422c92c3684c0c4920aa385081142041041040,0x156556926756d00056d100267006ac456b10006a⟩,
⟨0x1684c0c4920aa385081142041041040,0x4a06e0703492c3684c0c4920aa385081142041041040,0x54cc1b90⟩,
⟨0x1684c0c4920aa385081142041041040,0x41b81c0d24e684c0c4920aa385081142041041040,0x54f499d59c00159c01ab53f169f05a7453f169b102675671ab53f00053f169905a3c410⟩],
#[⟨0,0,0x54955cd0d44579004435575006ad5dc1e30410410⟩],
#[⟨0,0,0x55ec652557d57f10457f5a14355a3000410410⟩,
⟨0x514920aa385081142041041040,0x14c12431d318148b30f1421c418208f1c20823461482038514920aa385081142041041040,0x15255eb5af10410a⟩,
⟨0x438514920aa385081142041041040,0x542431d318148b30f1421c418208f1c20823461482038514920aa385081142041041040,0x15a53969d0d445ad0005a9016ac6ad5dc016ad15dc5aac16a910⟩,
⟨0x438514920aa385081142041041040,0x15090c74c60522cc3c50871060823c708208d1854038514920aa385081142041041040,0x15af5b75e15e75e3117a481005e3117940016e56f56fc41005bb1045b15b51005b3000⟩],
#[⟨0,0,0x15ed190⟩,
⟨0x41a564920aa385081142041041040,0x542431d318105118530f1421c41843c708208d185201ec1a564920aa385081142041041040,0x15ef48a⟩,
⟨0x41ec1a564920aa385081142041041040,0x14c60415c194d19c095341ec1a564920aa385081142041041040,0x15f1390⟩,
⟨0x41ec1a564920aa385081142041041040,0x16410570654dc081881ec1a564920aa385081142041041040,0x14355ad1045ad5f3267117d50ec6ac45f716c905afc1ab5f70005f716bd05aec1ab16b905abc410⟩,
⟨0x41a564920aa385081142041041040,0x15090c74c604144614c3c508710610f1c20823461428c1a564920aa385081142041041040,0x57e565b15b55fb000016cd7cc0010⟩,
⟨0x41a564920aa385081142041041040,0x542431d318105118530f1421c41843c708208d182a01a564920aa385081142041041040,0x57f41c9a⟩,
⟨0x42a01a564920aa385081142041041040,0x490da181041f8710a3c910d182a01a564920aa385081142041041040,0x15b96255bf62910062700401e⟩,
⟨0x1182a01a564920aa385081142041041040,0x436860410a510a611182a01a564920aa385081142041041040,0x56ec1890⟩,
⟨0x1182a01a564920aa385081142041041040,0x10da1c10a510a069182a01a564920aa385081142041041040,0x57fc0066⟩,
⟨0x1069182a01a564920aa385081142041041040,0x5a1c10a510a069182a01a564920aa385081142041041040,0x56ac406a⟩,
⟨0x4a069182a01a564920aa385081142041041040,0x5a1c10a510a069182a01a564920aa385081142041041040,0x54f4006e⟩,
⟨0x110a069182a01a564920aa385081142041041040,0x5a1c10a510a069182a01a564920aa385081142041041040,0x50ec6ad884462300062162316eb05ba462316df05b741ab62162300062316db05b6462162316cf05b3462316cb10⟩,
⟨0x41a564920aa385081142041041040,0x15090c764105118530f1421ca10f1c2082342b81a564920aa385081142041041040,0x15e16315e3635637100117a58cc40041178d8bc0017958b440099c462b000⟩],
#[⟨0,0,0x51a58e58ed8f58fd98598c443b1ab16f905bbc1ab16ed01e38410410410⟩],
#[⟨0,0,0x1665686⟩,
⟨0x41941bd64920aa385081142041041040,0x135d3815c11c184f05640624b3c1941bd64920aa385081142041041040,0x157d290⟩,
⟨0x41941bd64920aa385081142041041040,0x4d74e0570470613c1590189681941bd64920aa385081142041041040,0x1667390⟩,
⟨0x41941bd64920aa385081142041041040,0x135d3815c10683c15901818c1941bd64920aa385081142041041040,0x59a59dd9ec4679000679673100412⟩,
⟨0x418c1941bd64920aa385081142041041040,0x41e015c10683c10661818c1941bd64920aa385081142041041040,0x166b590⟩,
⟨0x418c1941bd64920aa385081142041041040,0x1078057041a0f041b018c1941bd64920aa385081142041041040,0x59b59bd9c59cd9d50ec6ac0171906ac5c3c170d06ac5c2c170910ec6ac5bfc16fd06ac5bec410410⟩,
⟨0x41bd64920aa385081142041041040,0x11c12c21c31cc3410454410440c41480460850852810cf10204210214624a281ac1bd64920aa385081142041041040,0x59f4189e⟩,
⟨0x41ac1bd64920aa385081142041041040,0x10600417df06d449501ac1bd64920aa385081142041041040,0x51a59fc457500067f579006a50ec6ad5dc5ca4171f15dc5c74406ad5dc5c6c410410⟩,
⟨0x41bd64920aa385081142041041040,0x4704b0870c730d04115104110310520118214214a0433c4081084085189281d41bd64920aa385081142041041040,0x5a8419999c46a36a50005ad100⟩,
⟨0x41bd64920aa385081142041041040,0x11c12c21c31cc3410454410440c41480460850852810cf102042102146241fc1bd64920aa385081142041041040,0x5a9c406a⟩,
⟨0x41fc1bd64920aa385081142041041040,0x4704b0870c730d0411510450c41480460850852810cf102042102146241fc1bd64920aa385081142041041040,0x16a96b36b76b96bb6bd10010011ad57a481006ab6ad6af6b10000045e5000⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x16bf104⟩],
#[⟨0,0,0x16e152511b8db9c8110d446e500052557d116850d40269110415f548d0d49a40410410⟩],
#[⟨0,0,0x16e952511be44106⟩,
⟨0x41941a5c4920aa385081142041041040,0x1281b81801c483901892c7201941a5c4920aa385081142041041040,0x54955f4446911bdc46f5109a46a401ab005d3c40a⟩,
⟨0x1201941a5c4920aa385081142041041040,0x41e01801c483901892c7201941a5c4920aa385081142041041040,0x157d391a5badbb5bbc9a406f1006adbcc5cb4172b10410410⟩,
⟨0x1201941a5c4920aa385081142041041040,0x107806007120e406252201941a5c4920aa385081142041041040,0x1469112⟩,
⟨0x52201941a5c4920aa385081142041041040,0x107806007120e406252201941a5c4920aa385081142041041040,0x5badbb5bbc0109a401a91ab005d341ab174b05d246f52696f1006a46ac06f3173f05cf41ab6f3173b05ce46f3172f10410⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x54855fd48c44350168c42671ab175b05d644148c0410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x5bec66fd43d469010410⟩,
⟨0x5407c65c2dc545081142041041040,0x168158c50a101606389093344341b9407c65c2dc545081142041041040,0x16ff58a⟩,
⟨0x41b9407c65c2dc545081142041041040,0x4180a141b09081804341b9407c65c2dc545081142041041040,0x143d46911c85c8c011c8c47257271a91ab176b01e7041040e⟩,
⟨0x1341b9407c65c2dc545081142041041040,0x4180a141b09081804341b9407c65c2dc545081142041041040,0x1469490⟩,
⟨0x1341b9407c65c2dc545081142041041040,0x41a8506c242064341b9407c65c2dc545081142041041040,0x5c85c8c47257274ed006ac0176913b46ac0175f06ac1e684107237254ed1ab005d741ab079810410⟩,
⟨0x5407c65c2dc545081142041041040,0x168158c50a1016065c24cd101ed407c65c2dc545081142041041040,0x143d21a⟩,
⟨0x41ed407c65c2dc545081142041041040,0x168158c50a1016065c24cd101ed407c65c2dc545081142041041040,0x51a5ca4401e⟩,
⟨0x1101ed407c65c2dc545081142041041040,0x168158c50a1016065c24cd101ed407c65c2dc545081142041041040,0x5ca5c84472f00072101cac472d4ed106a401ab005de44ed1a9006ac0176f06a46ac5db4079e10⟩],
#[⟨0,0,0x5bedbfc421bf4443d110⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x1731190⟩,
⟨0x14c60aa65c2dc545081142041041040,0x4f2c158c50a1016062841c25422c435b4c60aa65c2dc545081142041041040,0x16ff290⟩,
⟨0x14c60aa65c2dc545081142041041040,0x13cb05631428405818a2c25422c40684c60aa65c2dc545081142041041040,0x143d391a5ccdca5cbdcd44737013b401ab177d05dec410410⟩,
⟨0x14c60aa65c2dc545081142041041040,0x13cb05631438160628b09508b06c4c60aa65c2dc545081142041041040,0x146973372910073973b00476901cadd8c6ac1ee0410412⟩,
⟨0x106c4c60aa65c2dc545081142041041040,0x13cb05631438160628b09508b06c4c60aa65c2dc545081142041041040,0x173359ce5cedcf5cdc6a46adcfdd845e2c178905dfc73f76107a810410410410⟩,
⟨0x106c4c60aa65c2dc545081142041041040,0x5a05631438160628d54d06c4c60aa65c2dc545081142041041040,0x172972f01cd4476711c9c6a46ac0179b06ac5e6407ae06a46ac1eb041073572b1a97631ab178f05e341ab76507aa10410410⟩],
#[⟨0,0,0x176b104⟩],
#[⟨0,0,0x1731104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x176d104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x176f190⟩,
⟨0x160444191c2dc545081142041041040,0x168158c09c10f1c318e4ca0513410a560444191c2dc545081142041041040,0x1137290⟩,
⟨0x160444191c2dc545081142041041040,0x5a0563027043c70c639328144d0a660444191c2dc545081142041041040,0x5dc4e43d435725010410⟩,
⟨0x160444191c2dc545081142041041040,0x168158c09c10f1c318184a0510b360444191c2dc545081142041041040,0x143d773775000012⟩,
⟨0x10b360444191c2dc545081142041041040,0x168158c09c10f1c318184a0510b360444191c2dc545081142041041040,0x1773590⟩,
⟨0x10b360444191c2dc545081142041041040,0x15ce7131c90612920b360444191c2dc545081142041041040,0x1775690d5ddd3b46ac5e7407ba10410⟩,
⟨0x10b360444191c2dc545081142041041040,0x15ce71340185c0b360444191c2dc545081142041041040,0x143501e⟩,
⟨0x5c0b360444191c2dc545081142041041040,0x15ce71340185c0b360444191c2dc545081142041041040,0x17370622674ed7791ab17a901ef01ab179f10410⟩,
⟨0x5c0b360444191c2dc545081142041041040,0x5739c4c1c5c0b360444191c2dc545081142041041040,0x499d3b40779106ac477b000066⟩,
⟨0x41c5c0b360444191c2dc545081142041041040,0x5739c4c1c5c0b360444191c2dc545081142041041040,0x53b5de46ac477b0001ab77b00077b17bf05ef47791ab77b17bb05ee477b17af01f201ab77b17ad05eac77b07be10⟩],
#[⟨0,0,0x5df461376fd43d46901dfc076901046977f010410f51a5dfc0410410⟩,
⟨0x14c1c0444191c2dc545081142041041040,0x513cb0563142846462841d708b10d05a4c1c0444191c2dc545081142041041040,0x11376ff43d111a4473311e940110f4846921ccdc94473511040a⟩,
⟨0x5a4c1c0444191c2dc545081142041041040,0x513cb0563142846462841d708b10d05a4c1c0444191c2dc545081142041041040,0x16ff48e⟩,
⟨0x105a4c1c0444191c2dc545081142041041040,0x4180188180a06d10764b10d05a4c1c0444191c2dc545081142041041040,0x50f51a5ccc473d7251ab7617a117db05f647a117cf05f347617a117cb01f307a117c901f28410410⟩,
⟨0x5a4c1c0444191c2dc545081142041041040,0x513cb05631428464628b5c22c439a4c1c0444191c2dc545081142041041040,0x50f41a96⟩,
⟨0x139a4c1c0444191c2dc545081142041041040,0x513cb05631428464628b5c22c439a4c1c0444191c2dc545081142041041040,0x51a5ccde8c011e95cf40737113b46ade8401a1d1e84686c1a1906ade84683c1a0d1041a⟩,
⟨0x4439a4c1c0444191c2dc545081142041041040,0x513cb05631428464628b5c22c439a4c1c0444191c2dc545081142041041040,0x1733790⟩,
⟨0x4439a4c1c0444191c2dc545081142041041040,0x5168158c50a11918a06234439a4c1c0444191c2dc545081142041041040,0x5e8c1890⟩,
⟨0x4439a4c1c0444191c2dc545081142041041040,0x106b5c180a063281bc439a4c1c0444191c2dc545081142041041040,0x17350667374ed1a91ab77b7a117eb05fa47a117df05f7477b7a107ce10410410⟩,
⟨0x4439a4c1c0444191c2dc545081142041041040,0x41ad70602818c1e4439a4c1c0444191c2dc545081142041041040,0x5cdc44ed1a9006ade84682c1a091e845ffc17fd06a46ade845fec17f91e845fbc17ed06ade841f60410⟩,
⟨0x5a4c1c0444191c2dc545081142041041040,0x513cb05631439918a2d708b49a4c1c0444191c2dc545081142041041040,0x51a5ccc47a500006e⟩,
⟨0x149a4c1c0444191c2dc545081142041041040,0x513cb05631439918a2d708b49a4c1c0444191c2dc545081142041041040,0x17337a3000072⟩,
⟨0x4b49a4c1c0444191c2dc545081142041041040,0x144f2c158c50e64655708b49a4c1c0444191c2dc545081142041041040,0x5e944076⟩,
⟨0x108b49a4c1c0444191c2dc545081142041041040,0x516d63143996d708b49a4c1c0444191c2dc545081142041041040,0x5da5cac072d1a9006ac07a11a3d068ec1a91ab7a11a39068bc7a11a2d068ac1ab7a11a290687c410⟩],
#[⟨0,0,0x176f104⟩],
#[⟨0,0,0x177d104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x17a719bf50f51a4077f01da44411a5dfc441043d46977f010410⟩,
⟨0x14c1bc544191c2dc545081142041041040,0x4f2c15812d42846462841d708320435b4c1bc544191c2dc545081142041041040,0x16ff43d311a5eac401eadccc47a500420a⟩,
⟨0x5b4c1bc544191c2dc545081142041041040,0x418817ca06d10764320435b4c1bc544191c2dc545081142041041040,0x143d48e⟩,
⟨0x135b4c1bc544191c2dc545081142041041040,0x418817ca06d10764320435b4c1bc544191c2dc545081142041041040,0x14697a973301cf40725013b4043b006ac01a491dfc441ea5ccdc9447354ed106a4043b006ac01a3f10410⟩,
⟨0x5b4c1bc544191c2dc545081142041041040,0x418817c1dc41d90c845b4c1bc544191c2dc545081142041041040,0x14697a90007a911dfc0769725006a50ec6ac01a5b06ac01a5910ec6ac693c1a4d06ac692c410⟩],
#[⟨0,0,0x17ad104⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x17af190⟩,
⟨0x585c154191c2dc545081142041041040,0x441c26015812c248a1160c61070dc041344341b985c154191c2dc545081142041041040,0x17b1290⟩,
⟨0x585c154191c2dc545081142041041040,0x441c26015812c248a1160c61077c104d101ed85c154191c2dc545081142041041040,0x17b3390⟩,
⟨0x585c154191c2dc545081142041041040,0x441c26015812c248e5831841df041341fd85c154191c2dc545081142041041040,0x1469490⟩,
⟨0x585c154191c2dc545081142041041040,0x110709805604b0818160c61077c1042b185c154191c2dc545081142041041040,0x5ed41f96⟩,
⟨0x42b185c154191c2dc545081142041041040,0x470995812c206064a1df082b185c154191c2dc545081142041041040,0x17b7690⟩,
⟨0x42b185c154191c2dc545081142041041040,0x470995812c206064a1c1842b185c154191c2dc545081142041041040,0x17b979cadeedd8def46adefc697c1a5d1efc1f70406ac1f68410410⟩,
⟨0x42b185c154191c2dc545081142041041040,0x11c265604b081819281a02b185c154191c2dc545081142041041040,0x16f172b01cb407bb110ec01ab006c34062⟩,
⟨0x41a02b185c154191c2dc545081142041041040,0x11c265604b081819281a02b185c154191c2dc545081142041041040,0x5cac1990⟩,
⟨0x41a02b185c154191c2dc545081142041041040,0x11c265604b0828c1a02b185c154191c2dc545081142041041040,0x17bb07206a⟩,
⟨0x428c1a02b185c154191c2dc545081142041041040,0x476d604b0828c1a02b185c154191c2dc545081142041041040,0x176343b1ab6f3006a7c6f31a9d06a6c1ab6f31a9906a3c6f31a8d06a2c06e⟩,
⟨0x10828c1a02b185c154191c2dc545081142041041040,0x476d604b0828c1a02b185c154191c2dc545081142041041040,0x50ec6add95bcc6a241a7f1f85bcc69f41a7b1bcc69e407de1d95bcc69bc1a6d101ab7656f31a6b069a4410⟩,
⟨0x41a02b185c154191c2dc545081142041041040,0x470995812c2941a02b185c154191c2dc545081142041041040,0x5d8def46ac07bf6f3006c2c006ac06f31b0906bfc076⟩,
⟨0x42941a02b185c154191c2dc545081142041041040,0x470995812c2941a02b185c154191c2dc545081142041041040,0x5ef41e86add95bcc6ae41aaf1f85bcc6ab41aab1bcc1fe007ee1d95bcc6aa407ec1f85bcc1fa807e810⟩,
⟨0x42941a02b185c154191c2dc545081142041041040,0x11c2656302941a02b185c154191c2dc545081142041041040,0x46add95efdbcc01afd007bf7e16f31afb06be46f31aef06bb47e16f31aeb06ba46f31adf06b747657bf6f31adb06b646f31acf06b347bf7e16f31acb06b246f307fe01ff07e16f31abf06af46f31abb01fe8⟩,
⟨0x585c154191c2dc545081142041041040,0x110961704d0762441df042b585c154191c2dc545081142041041040,0x17e37e51040a2⟩,
⟨0x42b585c154191c2dc545081142041041040,0x10780428cd1df042b585c154191c2dc545081142041041040,0x5eddee5bc40777010ec6adbcc01b2b1bcc6ca41b1f06adbcc6c741b1b1bcc6c641b0f1ddc4410⟩],
#[⟨0,0,0x5f9c1b86⟩,
⟨0x5306b5c154191c2dc545081142041041040,0x121b5410694d418128c2443c445306b5c154191c2dc545081142041041040,0x16fd290⟩,
⟨0x5306b5c154191c2dc545081142041041040,0x48070041a5350604a30910f55306b5c154191c2dc545081142041041040,0x17b3390⟩,
⟨0x5306b5c154191c2dc545081142041041040,0x1201c0107c50604a30910191306b5c154191c2dc545081142041041040,0x5dfd27b74357697b96f143b1ab01fa46cfc1b3d06adfa46cec1b391fa46cbc1b2d10410410⟩,
⟨0x5306b5c154191c2dc545081142041041040,0x1201c0107c506056241a1306b5c154191c2dc545081142041041040,0x17b7590d5cd40410⟩,
⟨0x5306b5c154191c2dc545081142041041040,0x48070041f14181581c5306b5c154191c2dc545081142041041040,0x143511a⟩,
⟨0x41c5306b5c154191c2dc545081142041041040,0x48070041f14181581c5306b5c154191c2dc545081142041041040,0x5ee5e73526743b1ab7e91b5b06d647e91b4f06d341ab7e91b4b06d247e90a0810410⟩,
⟨0x41c5306b5c154191c2dc545081142041041040,0x1201c0107c5065c1c5306b5c154191c2dc545081142041041040,0x5cd4189bc499d0ec6ac07e9006dac1ab01fa46da41b5f10ec6adfa46d74410410⟩,
⟨0x41c5306b5c154191c2dc545081142041041040,0x48070041f14741c5306b5c154191c2dc545081142041041040,0x5bc40066⟩,
⟨0x1741c5306b5c154191c2dc545081142041041040,0x48070041f14741c5306b5c154191c2dc545081142041041040,0x499d0ec01ab01fa406f3006e2406a⟩,
⟨0x54741c5306b5c154191c2dc545081142041041040,0x48070041f14741c5306b5c154191c2dc545081142041041040,0x50ec6adfa5bcc6dfc1b7d1bcc6dec1b791fa5bcc6dbc0a181bcc2838406adfa5bcc6db40a0c1bcc2828410⟩,
⟨0x106b5c154191c2dc545081142041041040,0x441cf2c15812de10f2861060431cc24208f35b06b5c154191c2dc545081142041041040,0x17eb0ea072⟩,
⟨0x5b06b5c154191c2dc545081142041041040,0x15818810694d41810c730910f35b06b5c154191c2dc545081142041041040,0x17b30a6076⟩,
⟨0x135b06b5c154191c2dc545081142041041040,0x56062041a5350610730910f35b06b5c154191c2dc545081142041041040,0x5ccc1e90⟩,
⟨0x135b06b5c154191c2dc545081142041041040,0x1078041a5350611325335b06b5c154191c2dc545081142041041040,0x5bd41f90⟩,
⟨0x135b06b5c154191c2dc545081142041041040,0x41e010694d41844dc35b06b5c154191c2dc545081142041041040,0x50d42890⟩,
⟨0x135b06b5c154191c2dc545081142041041040,0x41e0106906718406f35b06b5c154191c2dc545081142041041040,0x172573511bc53b4043b006ac01b9b107356f14ed43b1ab006e641ab1b8f06e3443b1ab1b8b028701ab0a1a10410⟩,
⟨0x5b06b5c154191c2dc545081142041041040,0x158188107c5060431cc24471b06b5c154191c2dc545081142041041040,0x5ccdedc443501c9447350099c043b1ab006fac1ab1be906f7c0aa⟩,
⟨0x171b06b5c154191c2dc545081142041041040,0x56062041f141c31cc24471b06b5c154191c2dc545081142041041040,0x5edc2b90d5cf44410⟩,
⟨0x171b06b5c154191c2dc545081142041041040,0x158188107c5070c730d71b06b5c154191c2dc545081142041041040,0x143573d11c9447b91000b2⟩,
⟨0x4d71b06b5c154191c2dc545081142041041040,0x158188107c5070c730d71b06b5c154191c2dc545081142041041040,0x173d0b67257b96f1267010ec6ac6eac1ba906ac6e7c1b9d10410⟩,
⟨0x4d71b06b5c154191c2dc545081142041041040,0x56062041f141c34cd71b06b5c154191c2dc545081142041041040,0x17257b91000ba⟩,
⟨0x14cd71b06b5c154191c2dc545081142041041040,0x56062041f141c34cd71b06b5c154191c2dc545081142041041040,0x5ee42f899d0ec6add846ebc1bad10410⟩,
⟨0x14cd71b06b5c154191c2dc545081142041041040,0x158188107c50a4cd71b06b5c154191c2dc545081142041041040,0x5bc440e2⟩,
⟨0x4a4cd71b06b5c154191c2dc545081142041041040,0x158188107c50a4cd71b06b5c154191c2dc545081142041041040,0x499c3990ec6add85bcc2878410410⟩,
⟨0x4a4cd71b06b5c154191c2dc545081142041041040,0x56062042c0a4cd71b06b5c154191c2dc545081142041041040,0x50ec6ac47616f31bdd06f6c6f31bd906f3c1ab7616f31bcd06f2c6f3006f247616f31bbf06ef46f31bbb06ee4⟩,
⟨0x106b5c154191c2dc545081142041041040,0x11073cb05604b7843ca18418128c24208f06806b5c154191c2dc545081142041041040,0x5ecdccc47ed1040ee⟩,
⟨0x106806b5c154191c2dc545081142041041040,0x441cf2c15812de10f2861062cc24208f06806b5c154191c2dc545081142041041040,0x173317e0f2⟩,
⟨0x4f06806b5c154191c2dc545081142041041040,0x11073cb05604b7843ca18444c24208f06806b5c154191c2dc545081142041041040,0x17ed7ef110d4473d1100f6⟩,
⟨0x108f06806b5c154191c2dc545081142041041040,0x11db5812de10f28a44c24208f06806b5c154191c2dc545081142041041040,0x16f51260fa⟩,
⟨0x4208f06806b5c154191c2dc545081142041041040,0x16d604b7843ca6cc24208f06806b5c154191c2dc545081142041041040,0x50d43f90⟩,
⟨0x4208f06806b5c154191c2dc545081142041041040,0x16d604b78465b54208f06806b5c154191c2dc545081142041041040,0x5da44890⟩,
⟨0x4208f06806b5c154191c2dc545081142041041040,0x16d604b784641c0208f06806b5c154191c2dc545081142041041040,0x5cad3b40763010ec6ac076501f8401e0d06ac07651e0b1f8478241bff1cb53b50ec6ac01bfd06ac6fec1bf910ec6ac6fbc4104ed43b1ab1bed10410⟩,
⟨0x108f06806b5c154191c2dc545081142041041040,0x476d604b7843ca29130b08f06806b5c154191c2dc545081142041041040,0x50d4812a⟩,
⟨0x4b08f06806b5c154191c2dc545081142041041040,0x476d604b7843ca29130b08f06806b5c154191c2dc545081142041041040,0x5da44b90⟩,
⟨0x4b08f06806b5c154191c2dc545081142041041040,0x11db5812de10f28a74b08f06806b5c154191c2dc545081142041041040,0x16f1176132⟩,
⟨0x174b08f06806b5c154191c2dc545081142041041040,0x11db5812de10f28a74b08f06806b5c154191c2dc545081142041041040,0x5cac4d899dcb53b50ec6adbcc78641e0f10410410⟩,
⟨0x174b08f06806b5c154191c2dc545081142041041040,0x11db5812de4d474b08f06806b5c154191c2dc545081142041041040,0x126716213a⟩,
⟨0x5474b08f06806b5c154191c2dc545081142041041040,0x11db5812de4d474b08f06806b5c154191c2dc545081142041041040,0x53b44f90⟩,
⟨0x5474b08f06806b5c154191c2dc545081142041041040,0x11db5812c1c5474b08f06806b5c154191c2dc545081142041041040,0x5d8d0ec6adbcc78f41e3b1bcc78e41e2f06adbcc78b41e2b1bcc78a4410ec6add95bcc787c1e1d1f85bcc786c410410⟩,
⟨0x174b08f06806b5c154191c2dc545081142041041040,0x11db5812de06774b08f06806b5c154191c2dc545081142041041040,0x14ed16e166⟩,
⟨0x106774b08f06806b5c154191c2dc545081142041041040,0x11db5812de06774b08f06806b5c154191c2dc545081142041041040,0x5d8d0ec6ac06f31e89079fc1ab6f31e7d079ec6f31e79079bc16a⟩,
⟨0x5e06774b08f06806b5c154191c2dc545081142041041040,0x11db5812de06774b08f06806b5c154191c2dc545081142041041040,0x50ec6add95bcc79b41e6b1f85bcc79a41e5f1bcc79741e5b1d95bcc79641e4f1f85bcc79340a381bcc28b8406add95bcc792c1e491f85bcc78fc0a2c1bcc28a841d95bcc28a0410⟩,
⟨0x174b08f06806b5c154191c2dc545081142041041040,0x476d604b0a574b08f06806b5c154191c2dc545081142041041040,0x5d8c0172⟩,
⟨0x10a574b08f06806b5c154191c2dc545081142041041040,0x476d604b0a574b08f06806b5c154191c2dc545081142041041040,0x143b1ab01d9407e16f3007ab46f31eab07aa41ab76501f8406f3007a7c7656f31e9d07a6c7e16f31e9907a3c6f31e8d07a2c⟩,
⟨0x4b08f06806b5c154191c2dc545081142041041040,0x5b5812de10f2819cb08f06806b5c154191c2dc545081142041041040,0x5cac417a⟩,
⟨0x419cb08f06806b5c154191c2dc545081142041041040,0x4106910f2819cb08f06806b5c154191c2dc545081142041041040,0x499c472d4ed010ec6ac01ecb06ac7b241ebf13b50ec6ac01ebd06ac7aec1eb910ec6ac7abc410⟩,
⟨0x106806b5c154191c2dc545081142041041040,0x11076815812de10f2861065c909106806b5c154191c2dc545081142041041040,0x5fc441a2⟩,
⟨0x5106806b5c154191c2dc545081142041041040,0x476d604b7843ca2865c909106806b5c154191c2dc545081142041041040,0x5bd441a6⟩,
⟨0x109106806b5c154191c2dc545081142041041040,0x5b5812de10f2905c909106806b5c154191c2dc545081142041041040,0x50d401aa⟩,
⟨0x4909106806b5c154191c2dc545081142041041040,0x5b5812de10f2905c909106806b5c154191c2dc545081142041041040,0x5cd481ae⟩,
⟨0x15c909106806b5c154191c2dc545081142041041040,0x5b5812de10f2905c909106806b5c154191c2dc545081142041041040,0x172b1ba1b2⟩,
⟨0x505c909106806b5c154191c2dc545081142041041040,0x4106910f2905c909106806b5c154191c2dc545081142041041040,0x499c6d9cb53b50ec6ac7b34410410⟩,
⟨0x505c909106806b5c154191c2dc545081142041041040,0x1041a446505c909106806b5c154191c2dc545081142041041040,0x5cb53b50ec6ac01eed06ac01eeb10ec6ac7ba41edf06ac7b74413b50ec6ac7b6c1ed906ac7b3c410⟩,
⟨0x15c909106806b5c154191c2dc545081142041041040,0x5b5812de4da5c909106806b5c154191c2dc545081142041041040,0x499d3b40763010ec01ab01d9407e1007ca41be⟩,
⟨0x5a5c909106806b5c154191c2dc545081142041041040,0x5b5812de4da5c909106806b5c154191c2dc545081142041041040,0x53b5d8c443b1ab01d9407e11f1f07c741ab76501f8401f1b1d947c647e11f0f07c3476343b1ab007c2c1ab1f0907bfc43b1ab7651efd1f847bec0a3a1d947be4406add947bbc410⟩],
#[⟨0,0,0x17af104⟩],
#[⟨0,0,0x5fcc66fd43d469010410⟩,
⟨0x546c154191c2dc545081142041041040,0x145a05604b50a11918e2d3344341b946c154191c2dc545081142041041040,0x16ff78a⟩,
⟨0x41b946c154191c2dc545081142041041040,0x428817ca0712c1804341b946c154191c2dc545081142041041040,0x143d10e⟩,
⟨0x1341b946c154191c2dc545081142041041040,0x428817ca0712c1804341b946c154191c2dc545081142041041040,0x1469490⟩,
⟨0x1341b946c154191c2dc545081142041041040,0x10a2041a41c4b064341b946c154191c2dc545081142041041040,0x1721116⟩,
⟨0x1064341b946c154191c2dc545081142041041040,0x10a2041a41c4b064341b946c154191c2dc545081142041041040,0x1725690⟩,
⟨0x1064341b946c154191c2dc545081142041041040,0x4288106907c064341b946c154191c2dc545081142041041040,0x53b50ec6ac07a11f3d07cec1ab01e847ce41f2f10ec6ade847cb41f2b1e8429280a4806ade8428f80a3c10⟩,
⟨0x546c154191c2dc545081142041041040,0x145a05604b50a1191994cd101ed46c154191c2dc545081142041041040,0x50f44062⟩,
⟨0x41ed46c154191c2dc545081142041041040,0x145a05604b50a1191994cd101ed46c154191c2dc545081142041041040,0x51a44066⟩,
⟨0x1101ed46c154191c2dc545081142041041040,0x145a05604b50a1191994cd101ed46c154191c2dc545081142041041040,0x5e8c006a⟩,
⟨0x4d101ed46c154191c2dc545081142041041040,0x145b5812d428465f4cd101ed46c154191c2dc545081142041041040,0x5c84006e⟩,
⟨0x14cd101ed46c154191c2dc545081142041041040,0x145b5812d428465f4cd101ed46c154191c2dc545081142041041040,0x5cac4072⟩,
⟨0x5f4cd101ed46c154191c2dc545081142041041040,0x10a205f28465f4cd101ed46c154191c2dc545081142041041040,0x5cb53b441a9110ec6ac07a11f8907dfc1ab7a11f7d07dec7a11f7907dbc076⟩,
⟨0x165f4cd101ed46c154191c2dc545081142041041040,0x10a205f28465f4cd101ed46c154191c2dc545081142041041040,0x14ed1a9110ec6ac07a11f6d07dac1ab7a11f6907d7c7a11f5d07d6c1a943b1ab7a11f5907d3c7a11f4d07d2c1ab7a11f4907cfc7a10a5a0296043b1ab7a10a4e02930410⟩],
#[⟨0,0,0x17f321bf4443d110⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x177d190⟩,
⟨0x53181a4154191c2dc545081142041041040,0x144f2c15812d42846462841d708b10d6d3181a4154191c2dc545081142041041040,0x16ff290⟩,
⟨0x53181a4154191c2dc545081142041041040,0x513cb05604b50a11918a2d708b101a13181a4154191c2dc545081142041041040,0x143d58e⟩,
⟨0x41a13181a4154191c2dc545081142041041040,0x513cb05604b50a11918a2d708b101a13181a4154191c2dc545081142041041040,0x1469490⟩,
⟨0x41a13181a4154191c2dc545081142041041040,0x513cb05604b78464628b5c23c1a13181a4154191c2dc545081142041041040,0x5ccde8dcd44737013b4443b1ab7a11fa907e7c7a11f9d07e6c1ab7a11f9907e3c7a11f8d07e2c410⟩,
⟨0x53181a4154191c2dc545081142041041040,0x513cb05604b50e64628b5c22c1b13181a4154191c2dc545081142041041040,0x51a42a9a⟩,
⟨0x41b13181a4154191c2dc545081142041041040,0x513cb05604b50e64628b5c22c1b13181a4154191c2dc545081142041041040,0x5ccc1c9e⟩,
⟨0x12c1b13181a4154191c2dc545081142041041040,0x144f2c15812d43991955c22c1b13181a4154191c2dc545081142041041040,0x5e941890⟩,
⟨0x12c1b13181a4154191c2dc545081142041041040,0x10602d705f06d5592c1b13181a4154191c2dc545081142041041040,0x5cf41990⟩,
⟨0x12c1b13181a4154191c2dc545081142041041040,0x10602d705f06d06e2c1b13181a4154191c2dc545081142041041040,0x5cdc1a90⟩,
⟨0x12c1b13181a4154191c2dc545081142041041040,0x10602d705f0bb2c1b13181a4154191c2dc545081142041041040,0x11a906e43b1ab73f7617a10a5c10410410⟩,
⟨0x12c1b13181a4154191c2dc545081142041041040,0x4180b5c10fa2c1b13181a4154191c2dc545081142041041040,0x143b1ab73f7617a11fed07fac7a11fe907f7c7a11fdd07f6c73f7617a11fd907f3c7a11fcd07f2c7a11fc907efc1ab73f7617a11fbd07eec7a11fb907ebc7a11fad07eac73f7617a10a5e10410⟩,
⟨0x41b13181a4154191c2dc545081142041041040,0x516815812d439918a062341b13181a4154191c2dc545081142041041040,0x5e8c4076⟩,
⟨0x1341b13181a4154191c2dc545081142041041040,0x516d604b50e650062341b13181a4154191c2dc545081142041041040,0x5cd41e90⟩,
⟨0x1341b13181a4154191c2dc545081142041041040,0x145b5812d4399072341b13181a4154191c2dc545081142041041040,0x5cac1f90⟩,
⟨0x1341b13181a4154191c2dc545081142041041040,0x145b5812d40b9341b13181a4154191c2dc545081142041041040,0x46a4289d8d0ec6ade847fbc0a6810410⟩,
⟨0x1341b13181a4154191c2dc545081142041041040,0x516d604b0ed341b13181a4154191c2dc545081142041041040,0x176343b1ab7a1221b088647a1220f088341ab7a1220b088247a11fff029e80a6⟩,
⟨0x10ed341b13181a4154191c2dc545081142041041040,0x516d604b0ed341b13181a4154191c2dc545081142041041040,0x50ec6add95e847ff41ffb1f85e847fe40a781e8429b841d95e8429b04101ab7657a10a6a10410⟩,
⟨0x53181a4154191c2dc545081142041041040,0x144f2c15812c189918a2d7081dd3181a4154191c2dc545081142041041040,0x5ccde8c001e94076901cadd8d0ec6ade84887c221d1e8429f8406ade8429f0410410⟩],
#[⟨0,0,0x176f104⟩],
#[⟨0,0,0x177d104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x17e7104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x176f104⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x17f57f746911ff5ffc410046911fe5fec01046fd110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41821104⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x418237f7211a447fb0046fd111a529407791ab0609488a40a8810410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41827104⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x41829191a5dfdc944060ac4735010410⟩,
⟨0x4d18298a65a35c545081142041041040,0x165c06006d2832192c1b0d18298a65a35c545081142041041040,0x146900a⟩,
⟨0x41b0d18298a65a35c545081142041041040,0x165c06006d2832192c1b0d18298a65a35c545081142041041040,0x177f00e⟩,
⟨0x12c1b0d18298a65a35c545081142041041040,0x59701801b4d2192c1b0d18298a65a35c545081142041041040,0x1769112⟩,
⟨0x592c1b0d18298a65a35c545081142041041040,0x59701801b4d2192c1b0d18298a65a35c545081142041041040,0x1060ac0767006a46ad29c00129d2a488fc223d088ec1ab4a74a92239088bc222d129d2a488ac410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x4182d100⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x4182f184ddbf444694a501de46ac1825224b08924060942a28410410⟩,
⟨0x1281ecb65a35c545081142041041040,0x5124148430248e04738318e10511004d44106d281ecb65a35c545081142041041040,0x44ddfdd1a44060cc8011a44060c4810a⟩,
⟨0x106d281ecb65a35c545081142041041040,0x5124148430248e04738318e10511004d44106d281ecb65a35c545081142041041040,0x17f748e⟩,
⟨0x4106d281ecb65a35c545081142041041040,0x443923c706510511e44106d281ecb65a35c545081142041041040,0x1469060c5c8d294072501de46ac8964224f06ac893441295c9404104a5725110410⟩,
⟨0x106d281ecb65a35c545081142041041040,0x5124148430248e04738319214440135206d281ecb65a35c545081142041041040,0x1469060cc1835101831100016⟩,
⟨0x5206d281ecb65a35c545081142041041040,0x5124148430248e04738319214440135206d281ecb65a35c545081142041041040,0x41833684⟩,
⟨0x5206d281ecb65a35c545081142041041040,0x494c43923c738948511039206d281ecb65a35c545081142041041040,0x41835060ec811e⟩,
⟨0x139206d281ecb65a35c545081142041041040,0x110180f1ce6c511039206d281ecb65a35c545081142041041040,0x1060c41892944777060dc6a46ac1839225b10410410⟩,
⟨0x139206d281ecb65a35c545081142041041040,0x4180f55b15439206d281ecb65a35c545081142041041040,0x5c8c44a501dddc9c6a401ab0089ac1a91ab0089a41ab225f107271a91ab225d10410⟩],
#[⟨0,0,0x113710183d110d444a511c944060ac0267779006ac0226f1de46ac89b4410⟩],
#[⟨0,0,0x1060fc4dc4061848733110d480618c4106⟩,
⟨0x53741ecb65a35c545081142041041040,0x5b541f5a20330d4ca1d3741ecb65a35c545081142041041040,0x113710a⟩,
⟨0x11d3741ecb65a35c545081142041041040,0x5b541f5a20330d4ca1d3741ecb65a35c545081142041041040,0x16fd20e⟩,
⟨0x4a1d3741ecb65a35c545081142041041040,0x1541f5a20330d4ca1d3741ecb65a35c545081142041041040,0x5dfd0d444a511cd499c6ac0060940227906ac18250a8c104104357694a5010410⟩],
#[⟨0,0,0x4182f100⟩],
#[⟨0,0,0x44dc6060a51a5dfc182b11cd447671ab4bb227d089ec4bb0a8e10410410⟩,
⟨0x4d18294b65a35c545081142041041040,0x1701801b4a0c11d92d16cd18294b65a35c545081142041041040,0x4182946901dfc076910182b01d9c01a91ab112ec8a3c228d06ad2ec8a2c228912ec89fc411a5dfdc944060ac4735010410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41865104⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41821104⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x519528440619c186901de44061ac01ab008a64410⟩],
#[⟨0,0,0x4186d104⟩],
#[⟨0,0,0x4186f104⟩],
#[⟨0,0,0x1465190⟩,
⟨0x1281941541905543066545081142041041040,0x4e14b0418c128305c081a0a0e6281941541905543066545081142041041040,0x14a1061dc000a⟩,
⟨0x10e6281941541905543066545081142041041040,0x13852c106304a0c1781a0a0e6281941541905543066545081142041041040,0x41871390⟩,
⟨0x10e6281941541905543066545081142041041040,0x4e14b0418c128305e0720e6281941541905543066545081142041041040,0x418731018757bb10186b110ec6ac07a1008aa41ab01e848a7c229d0186b010ec01ab008a6c⟩],
#[⟨0,0,0x41879104⟩],
#[⟨0,0,0x143d111a4473310187b004⟩],
#[⟨0,0,0x1061f4457d110f4466701dfc0769110⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x1137214850f44061fc0010f4187f000061fd0d418a1000410⟩],
#[⟨0,0,0x5484443d2018a31018a5000⟩],
#[⟨0,0,0x44dd4850f51a418a7110410410⟩],
#[⟨0,0,0x44dc652143d77f062a4026911cd442671ab22ab104018a9769269010410410⟩,
⟨0x41f13241905542067545081142041041040,0x4d081a1368224c34f201801f13241905542067545081142041041040,0x5484188a⟩,
⟨0x41801f13241905542067545081142041041040,0x4d081a1368224c34f201801f13241905542067545081142041041040,0x50f5dfc4062a4476926901040e⟩,
⟨0x1201801f13241905542067545081142041041040,0x4d081a1368224c34f201801f13241905542067545081142041041040,0x177f490⟩,
⟨0x1201801f13241905542067545081142041041040,0x4d081a1368255c201801f13241905542067545081142041041040,0x418a9590⟩,
⟨0x1201801f13241905542067545081142041041040,0x4d081a01b42071201801f13241905542067545081142041041040,0x1269690⟩,
⟨0x1201801f13241905542067545081142041041040,0x134206806d073201801f13241905542067545081142041041040,0x1735790⟩,
⟨0x1201801f13241905542067545081142041041040,0x13420680e0201801f13241905542067545081142041041040,0x14ed062ac6ac4062b48b2422bf06ac4062b48af422bb018ab1ab062b48ae422af018ad0a98101ab062b48ab4410⟩,
⟨0x41f13241905542067545081142041041040,0x420684da08930d3c1a01f13241905542067545081142041041040,0x50f40066⟩,
⟨0x41a01f13241905542067545081142041041040,0x420684da08930d3c1a01f13241905542067545081142041041040,0x177f1018a911da49a40267013b401ab008b3c2692674ed1ab22cd08b2c1ab0a9a10410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44dc18af062c40465010062c51940410062bc18b1465010410⟩],
#[⟨0,0,0x1137062bc843d1018b311dfc0769013b401ab01e84022d906⟩,
⟨0x16828c9301905542067545081142041041040,0x105d04b601a9368b30d34204d6828c9301905542067545081142041041040,0x1062bd0f418b5000062d5dfc447f11da4441dfc4410f418b377f011fc076901077f010062cddfd1fdcd44410410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x1062bc18b14651018b7000465062e40010062c519418b7000410⟩],
#[⟨0,0,0x418af210f44062ec477f01da404ed010ec01ab008b6c⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x50f40435010⟩],
#[⟨0,0,0x1062f4457d43d2018bf11043d062fd0d402671018e1000410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x418e3006⟩,
⟨0x524c1bc1541905542067545081142041041040,0x12828815c11ca06130b64b1073d24c1bc1541905542067545081142041041040,0x157d10a⟩,
⟨0x13d24c1bc1541905542067545081142041041040,0x12828815c11ca06130b64b1073d24c1bc1541905542067545081142041041040,0x143d10e⟩,
⟨0x473d24c1bc1541905542067545081142041041040,0x12828815c11ca06130b64b1073d24c1bc1541905542067545081142041041040,0x1667112⟩,
⟨0x11073d24c1bc1541905542067545081142041041040,0x4a0a205720a06130b64b1073d24c1bc1541905542067545081142041041040,0x177f116⟩,
⟨0x4b1073d24c1bc1541905542067545081142041041040,0x12828815c828185764b1073d24c1bc1541905542067545081142041041040,0x1769690⟩,
⟨0x4b1073d24c1bc1541905542067545081142041041040,0x12828815c8281841c0b1073d24c1bc1541905542067545081142041041040,0x418e511e⟩,
⟨0x41c0b1073d24c1bc1541905542067545081142041041040,0x10ac05f281841c0b1073d24c1bc1541905542067545081142041041040,0x14ed106a50ec01ab0018e722fd08bec43b1ab0639c022f9018e722ef08bb41ab0639c8bac22e9018e722df08b74⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x1063a44dc18b1465063ac18f1104063b418ef11de46ac0230b06ac8c2422ff00410410⟩],
#[⟨0,0,0x418f3190⟩,
⟨0x106b447541905542067545081142041041040,0x16c208188a2184c11d208930d34239a06b447541905542067545081142041041040,0x113778a⟩,
⟨0x5a06b447541905542067545081142041041040,0x16c208188a2184c11d208930d34239a06b447541905542067545081142041041040,0x143d390⟩,
⟨0x5a06b447541905542067545081142041041040,0x5b08206228806b04748224c34d41a06b447541905542067545081142041041040,0x418f5490⟩,
⟨0x5a06b447541905542067545081142041041040,0x16c208188a201ac11d208930d75a06b447541905542067545081142041041040,0x17335978dcf418f7063e418fd100063ec0010410⟩,
⟨0x5a06b447541905542067545081142041041040,0x16c206428806b047482541a9a06b447541905542067545081142041041040,0x15e311a⟩,
⟨0x41a9a06b447541905542067545081142041041040,0x108190a073047482541a9a06b447541905542067545081142041041040,0x1063ddcd419231040648c19251099c00649c00018ff1099c01ab231b08c64735063fc4267006ac8c3c230d018ff2671ab064842a70410410⟩,
⟨0x106b447541905542067545081142041041040,0x16c208188a2184c11d208930d34206806b447541905542067545081142041041040,0x50f418f5104062⟩,
⟨0x106806b447541905542067545081142041041040,0x16c208188a2184c11d208930d34206806b447541905542067545081142041041040,0x418f5066733064a44110⟩,
⟨0x106806b447541905542067545081142041041040,0x5b08206228861304748224c34f06806b447541905542067545081142041041040,0x5ccc406a⟩,
⟨0x4f06806b447541905542067545081142041041040,0x16c208188a2184c11d424c34f06806b447541905542067545081142041041040,0x15e373d1018f710406e⟩,
⟨0x134f06806b447541905542067545081142041041040,0x4208188a0604c11d424c34f06806b447541905542067545081142041041040,0x173d0a6072⟩,
⟨0x4c34f06806b447541905542067545081142041041040,0x108190a0604c11d424c34f06806b447541905542067545081142041041040,0x1063dc1d90⟩,
⟨0x4c34f06806b447541905542067545081142041041040,0x4206428181304774c34f06806b447541905542067545081142041041040,0x10648c1e90⟩,
⟨0x4c34f06806b447541905542067545081142041041040,0x4206428181304190c34f06806b447541905542067545081142041041040,0x1064941f90⟩,
⟨0x4c34f06806b447541905542067545081142041041040,0x108190a0604c194c34f06806b447541905542067545081142041041040,0x499c2890⟩,
⟨0x4c34f06806b447541905542067545081142041041040,0x42064281801e0c34f06806b447541905542067545081142041041040,0x53b4192b1ab064b4192f233d08cec23390192d064bc8cbc232d08cac1ab064848ca4231f01921231d10064ac6ac192d064bc2a78410410⟩,
⟨0x134f06806b447541905542067545081142041041040,0x108206228181304751534f06806b447541905542067545081142041041040,0x1063dc19311018ff0040aa⟩,
⟨0x5534f06806b447541905542067545081142041041040,0x4206206a4c16d534f06806b447541905542067545081142041041040,0x418ff267113b441ab761064848de4236f01921236d08dac761064848da4235f01921235d08d6c2674ed006add84001d848d64234f13b46add848d34234b1d848d24233f10⟩],
#[⟨0,0,0x1064cc4137115f4443d010d44064d499d3b419371ab064e48df4237b019390aa810410410⟩],
#[⟨0,0,0x4193b004⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x4193d004⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x4193f000⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41961010⟩],
#[⟨0,0,0x41961110⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41963000⟩],
#[⟨0,0,0x41965190⟩,
⟨0x1402f81e81982a042d96c106720d2020c2041041040,0x5d05208d2d54453080e1402f81e81982a042d96c106720d2020c2041041040,0x41967290⟩,
⟨0x1402f81e81982a042d96c106720d2020c2041041040,0x105208d2d54510e9402f81e81982a042d96c106720d2020c2041041040,0x1065a41971101973065d44101975065dc197910196d010065b48e2c410065ac9ac196d065bc8e24237f10410⟩],
#[⟨0,0,0x4197b110⟩],
#[⟨0,0,0x4197d065fc19a11019a30669419ad0040669c0066a44066ac8e34010410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419af104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419b1100⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419b3065ac4066d44066dc19b9238f10410⟩],
#[⟨0,0,0x4196b066ec19bd065bc0066fc000196f066fc8e6c067848e640aaa10410⟩],
#[⟨0,0,0x419e3010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419e5010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419e7067ac19ed067bc19f10000019a10001019e9066840000⟩],
#[⟨0,0,0x419f30019a1000⟩],
#[⟨0,0,0x419f5101973110⟩],
#[⟨0,0,0x419f5065cc19f70019f9239f08e74410⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x419fb000⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419fd190⟩,
⟨0x139c4c1c5c0b360444191c2dc545081142041041040,0x47601701ac91c614420b12339c4c1c5c0b360444191c2dc545081142041041040,0x419ff290⟩,
⟨0x139c4c1c5c0b360444191c2dc545081142041041040,0x47601701ac91c624812e39c4c1c5c0b360444191c2dc545081142041041040,0x41a21381a23068941a27068a40010410⟩,
⟨0x139c4c1c5c0b360444191c2dc545081142041041040,0x5805c06b24718913639c4c1c5c0b360444191c2dc545081142041041040,0x41a23068cc1a2d001a27101a37001a39008eec068d440689c1a3723b910401a2b068b41a27001a2f068c48ebc23ad019e123ab08ea4410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x419f3106⟩,
⟨0x10f42818c1e4439a4c1c0444191c2dc545081142041041040,0x107919e64424191e0f42818c1e4439a4c1c0444191c2dc545081142041041040,0x419fd068ec1a3d068fc40698c1a65068e40001a39001a67008f24069948efc401a3f069848ef4410410⟩],
#[⟨0,0,0x41a69010⟩],
#[⟨0,0,0x41a69010⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x41a6b069b44069bc0410⟩],
#[⟨0,0,0x41a6b000⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419f3010⟩],
#[⟨0,0,0x419f3001973010⟩],
#[⟨0,0,0x419f3010⟩],
#[⟨0,0,0x419f3001a71010⟩],
#[⟨0,0,0x419f31019fd069cc1a75069dc1a79000410410⟩],
#[⟨0,0,0x419f31019fd069ec1a75069dc1a7d000410410⟩],
#[⟨0,0,0x41a7f010⟩],
#[⟨0,0,0x419fd010⟩],
#[⟨0,0,0x41aa1067f40410⟩],
#[⟨0,0,0x419fd010⟩],
#[⟨0,0,0x41aa1067f40410⟩],
#[⟨0,0,0x419fd010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419e5067f4006a8c4410⟩],
#[⟨0,0,0x419e50019fd101aa5101aa3201a3f069bc0410⟩],
#[⟨0,0,0x419e5067f4006a8c4410⟩],
#[⟨0,0,0x419e50019fd101aa5101aa306a9c4101aa7069bc0410⟩],
#[⟨0,0,0x419e5067f40410⟩],
#[⟨0,0,0x419e50019fd110⟩],
#[⟨0,0,0x419e5067f40410⟩],
#[⟨0,0,0x419e50019fd110⟩],
#[⟨0,0,0x41aa906aac1ab310406ab41a7106abc1ab1000410410⟩],
#[⟨0,0,0x41ab506adc1abf10406ae4197306aec1abd000410410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x419f3010⟩],
#[⟨0,0,0x419f3010⟩],
#[⟨0,0,0x419f306a840410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41ae106b8c4069bc0067dc1a65101aeb101a6723dd08f6c069941aeb06bb48f6423cf10401ae3069bc006b9c1ae506ba48f34410401a6f067dc1a6506b948f2c410410⟩],
#[⟨0,0,0x41aef286⟩,
⟨0x44ec3897081dd3181a4154191c2dc545081142041041040,0x104506614f4c18c1204ec3897081dd3181a4154191c2dc545081142041041040,0x41af1069bc406b9c1ae506bd41ae906bcc8fa4410410401a6f067dc1a6506b941af323df10410410⟩,
⟨0x43897081dd3181a4154191c2dc545081142041041040,0x10450c86c53d30630458c3897081dd3181a4154191c2dc545081142041041040,0x41af110e⟩,
⟨0x458c3897081dd3181a4154191c2dc545081142041041040,0x412080603d30630458c3897081dd3181a4154191c2dc545081142041041040,0x41a6f012⟩,
⟨0x10458c3897081dd3181a4154191c2dc545081142041041040,0x412080603d30630458c3897081dd3181a4154191c2dc545081142041041040,0x419f706994406bac1af706be41a67001af326190983c00006be41a6706bcc9834260b01af3260908ffc0699c8ff423fb01a6506bac1af706be41af323f908fbc23ed01af323eb10410⟩],
#[⟨0,0,0x41afb104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41afd104⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41aff190⟩,
⟨0x41e0c34f06806b447541905542067545081142041041040,0x494c41101c70ca0892c520b38c284f01e0c34f06806b447541905542067545081142041041040,0x41b21290⟩,
⟨0x41e0c34f06806b447541905542067545081142041041040,0x12531044071c328224b1482ce305981e0c34f06806b447541905542067545081142041041040,0x41b23390⟩,
⟨0x41e0c34f06806b447541905542067545081142041041040,0x494c41101c70ca0892c520b385c81e0c34f06806b447541905542067545081142041041040,0x41b25490⟩,
⟨0x41e0c34f06806b447541905542067545081142041041040,0x12531044071c328224b1482c6801e0c34f06806b447541905542067545081142041041040,0x41b2706cdc1b3906cf44101b3b101b2b10006ca4806cac4101b2906cc41b3510006ccc0101b2b06cb41b2f261b10410⟩],
#[⟨0,0,0x41b3f001b61010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41206⟩,
⟨0x41041041040,0x480431410821820c30c11440821420440463020c3041041041040,0x41b6310a⟩,
⟨0x1041041041040,0x480431410821822412441431014820c3041041041040,0x41b65390⟩,
⟨0x1041041041040,0x4804804220224a1050c4052086041041041040,0x41b67490⟩,
⟨0x1041041041040,0x120a088089284143101488041041041040,0x41b69016⟩,
⟨0x48041041041040,0x5208a24a1051c1488041041041040,0x16c1b6b34006300034806311d1019530004c98e4001b6b10d01d06db53262f098b4262b01b6d4c98a4261f09874⟩],
#[⟨0,0,0x41101b6f101b7106d9c406dcc1b75101b77104410⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41103001b79107010⟩],
#[⟨0,0,0x41b7b101b7d101b7f110⟩],
#[⟨0,0,0x41106⟩,
⟨0x4c041041040,0x410c20c12820c32440870811072820830c2041041040,0x41b6300a⟩,
⟨0x1282041041040,0x410c20c12824c90c44420830c2041041040,0x41ba110e⟩,
⟨0x470c2041041040,0x410c20c12952474420830c2041041040,0x41b67112⟩,
⟨0x11030c2041041040,0x430830602474420830c2041041040,0x41ba3590⟩,
⟨0x11030c2041041040,0x430830602581030c2041041040,0x4d01a⟩,
⟨0x581030c2041041040,0x430830602581030c2041041040,0x5d06e941ba75c001706ea4000006e9d70005c99ac001ba506e9d706ea499a4265f01ba9265d0996c5c1ba926590993c06ea49934264b01ba75c9924263f17263d098ec⟩],
#[⟨0,0,0x41b7b106⟩,
⟨0x1302041041040,0x480480c218b0491050c30413840830c2041041040,0x41b7d10a⟩,
⟨0x490c2041041040,0x10481463092460413840830c2041041040,0x41b7f10e⟩,
⟨0x11830c2041041040,0x12054892460413840830c2041041040,0x41ba3490⟩,
⟨0x11830c2041041040,0x120548924608e1830c2041041040,0x4b06eac034074006eb40001bab00d01d06e941ba9267b00267901ba506ea499bc266d02b28⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41baf001bb1001b67101ba3110⟩],
#[⟨0,0,0x41101b63001ba1101b67001ba3010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x41101b63001ba1101b67001ba3010⟩],
#[⟨0,0,0x41bb3001b65001bb5010⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x41101b63001b65101b67101ba3010⟩],
#[⟨0,0,0x41baf001bb1001b67001ba3010⟩],
#[⟨0,0,0x41003001b79007010⟩],
#[⟨0,0,0x41bb3001b65001bb5010⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x41001b63001ba1101b67001ba3010⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x41b7b001b7d101b7f001ba3010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x41001b63001ba1101b67001ba3010⟩],
#[⟨0,0,0x41baf001bb1001b67001ba3010⟩],
#[⟨0,0,0x41bb3001b65001bb5010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x41bb7001bb9101bbb001bbd010⟩],
#[⟨0,0,0x41bbf001be1001be3101be5001be7010⟩],
#[⟨0,0,0x41be9001beb001bed001bef010⟩],
#[⟨0,0,0x48⟩],
#[⟨0,0,0x41bf1001bf3001be5001be7010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x40⟩],
#[⟨0,0,0x41bf5001beb001bf7001bef010⟩],
#[⟨0,0,0x41bf9001bfb101bbb001bbd010⟩],
#[⟨0,0,0x41bfd001bff001c21101be5001be7010⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x44⟩],
#[⟨0,0,0x40⟩]]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def tab (i : Nat) : WordTable := ⟨byStage[i]?.getD #[],vals,data.row i⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def localWitness (k : Nat) : List Nat × List Nat :=
  let h := locals[k]?.getD (0,0)
  ((nats h.1).map (fun n => localFloorPool[n]?.getD 0),getNums divisorValues h.2)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def localLabels (i : Nat) : Labels := {data.labels i with localData := localWitness}
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def eval (i : Nat) := let e := data.entry i; let t := data.tailCert e.cutoff; Depth.depthLeaf (localLabels i) e.cutoff 262 t.1 t.2 (data.row i).found
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def run (i k : Nat) := wordCheck rule (tab i) k (eval i)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def start (i : Nat) := quickTransfer (data.row i) ((tab i).row 0)
end OMA.CompactOdd.Slim.Content.Shallow
end

section
namespace OMA.CompactOdd
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Different rows may use a whole-tree or independently certified block classifier. -/
theorem conclude {D : Data} {P : Finset Nat} {a : Nat} (I : Inputs P a)
    (bad : ∀p∈P,p∉D.excluded) (coverage : ∀i<D.entries.size,D.covered i=true)
    (advance : ∀ i<D.entries.size, Admissible D i P → (D.row i).Holds P (D.entry i).cutoff →
      FoundNext P (D.entry i).cutoff (D.labels i) (D.row i).found)
    (i : Nat) (hi : i<D.entries.size) (h : Admissible D i P) : False := by
  have gen (m : Nat) : ∀ j<D.entries.size, D.entries.size-j≤m → Admissible D j P → False := by
    induction m with
    | zero => intro j hj m _; omega
    | succ m ih =>
      intro j hj jm h
      obtain ⟨k,valid,grow,sub,cap⟩ := advance j hj h (holdsOfCovered I h bad (coverage j hj))
      obtain ⟨lt,size,cut⟩ := of_decide_eq_true valid
      apply ih k size (by omega)
      exact ⟨sub,fun p hp out => h.2.1 p hp (fun member => out (grow member)),
        fun p hp small => List.mem_toFinset.mpr (cap p hp (cut ▸ small))⟩
  exact gen D.entries.size i hi (Nat.sub_le _ _) h
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd.Slim.Content.Shallow
open OMA.CompactOdd.Slim.Content
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem stage_sound {P : Finset Nat} {a i : Nat} (inp : Inputs P a)
    (adm : Admissible data i P) (h : (data.row i).Holds P (data.entry i).cutoff)
    (rulesOk : ∀k,(rule k).Sound P) (first : start i=true) (nonempty : 0<(tab i).blocks.size)
    (valid : ∀k<(tab i).blocks.size, run i k=true) :
    FoundNext P (data.entry i).cutoff (data.labels i) (data.row i).found := by
  apply wordBlocks_sound rulesOk _ valid 0 nonempty (quickTransfer_sound h first)
  intro k z hz pass
  have next := Depth.depthLeaf_sound (d:=localLabels i) (tag:=k) (K:=(data.tailCert (data.entry i).cutoff).1) (ds:=(data.tailCert (data.entry i).cutoff).2) inp.residual hz inp.large adm.2.1 pass
  obtain ⟨j,v,sub,real,cap⟩ := next
  exact ⟨j,v,sub,real,cap⟩

theorem excludes {P : Finset Nat} {a : Nat} (inp : Inputs P a)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
    (i : Nat) (hi : i<data.entries.size) (adm : Admissible data i P) : False := by
  apply conclude inp bad covered _ i hi adm
  intro j hj ad hz
  obtain ⟨first,nonempty,valid⟩ := cert j hj
  exact stage_sound inp ad hz rulesOk first nonempty valid
end OMA.CompactOdd.Slim.Content.Shallow
end OMA.CompactOdd.Slim.Content.Shallow
end

section
namespace OMA.CompactOdd
open Finset
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Caching is sound even if a row elects to omit some available consequences. -/
def admissibleCache (cache : Nat → Cluster) (kids : Nat → List Nat) (p : Nat) : Bool :=
  let children := kids p
  let nodes := p :: children.flatMap (fun c => (cache c).nodes)
  let supply := children.map (fun c => (p,c)) ++ children.flatMap (fun c => (cache c).supply)
  (cache p).nodes.all (fun q => nodes.contains q) &&
  (cache p).supply.all (fun e => supply.contains e)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cache_valid {P : Finset Nat} {cache : Nat → Cluster} {kids : Nat → List Nat}
    (checked : ∀p,admissibleCache cache kids p=true)
    (edges : ∀p,∀q∈kids p, GoodEdge p q ∧ q<p)
    (closed : ∀p∈P,∀q,GoodEdge p q → q∈P) : ∀p∈P,(cache p).Valid P := by
  intro p
  induction p using Nat.strong_induction_on with
  | h p ih =>
    intro hp
    have primitive (c : Nat) (hc : c∈kids p) : (cache c).Valid P :=
      ih _ (edges p c hc).2 (closed p hp c (edges p c hc).1)
    have z := checked p
    simp only [admissibleCache,Bool.and_eq_true,List.all_eq_true,List.contains_iff_mem] at z
    constructor
    · intro q hq
      rcases List.mem_cons.mp (z.1 q hq) with eq|m
      · exact eq ▸ hp
      · obtain ⟨c,hc,mem⟩ := List.mem_flatMap.mp m
        exact (primitive _ hc).nodes _ mem
    · intro e he
      rcases List.mem_append.mp (z.2 e he) with m|m
      · obtain ⟨c,hc,rfl⟩ := List.mem_map.mp m
        exact ⟨hp,(edges _ _ hc).1⟩
      · obtain ⟨c,hc,mem⟩ := List.mem_flatMap.mp m
        exact (primitive _ hc).supply _ mem
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def cachedRules (cache : Nat → Cluster) : Relations :=
  ⟨fun p => (cache p).nodes,fun p q => collide (cache p) (cache q)⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cachedRules_sound {P : Finset Nat} {cache : Nat → Cluster} (vals : ∀p∈P,(cache p).Valid P)
    (unique : ∀ p∈P, ∀ q∈P, ∀ c, GoodEdge p c → c∣q+1 → p=q) : (cachedRules cache).Sound P := by
  constructor
  · exact fun p hp => (vals p hp).nodes
  · intro p hp q hq
    by_contra ht
    have c : collide (cache p) (cache q)=true := Bool.eq_true_of_not_eq_false ht
    obtain ⟨e,he,f,hf,eq,ne⟩ : ∃ e∈(cache p).supply, ∃ f∈(cache q).supply,
        e.2=f.2 ∧ e.1≠f.1 := by simpa [collide,List.any_eq_true] using c
    obtain ⟨left,edge⟩ := (vals p hp).supply _ he
    obtain ⟨right,_,_,other⟩ := (vals q hq).supply _ hf
    exact ne (unique e.1 left f.1 right e.2 edge (eq ▸ other))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def findKey (keys : Array Nat) (target : Nat) : Nat → Nat → Nat → Option Nat
  | 0,_,_ => none
  | fuel+1,start,len =>
    if len=0 then none else
    let half := len/2
    let i := start+half
    let mid := keys[i]?.getD 0
    if target=mid then some i
    else if target<mid then findKey keys target fuel start half
    else findKey keys target fuel (i+1) (len-half-1)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def pairs : List Nat → List (Nat × Nat)
  | a::b::rest => (a,b)::pairs rest
  | _ => []
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure CacheData where
  keys : Array Nat
  kids : Array Nat
  entries : Array (Nat × Nat)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def CacheData.locate (d : CacheData) (p : Nat) := findKey d.keys p (d.keys.size.log2+1) 0 d.keys.size
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def CacheData.hint (d : CacheData) (p : Nat) : Cluster :=
  match d.locate p with
  | none => ⟨[p],[]⟩
  | some i =>
    let row := d.entries[i]?.getD (0,0)
    ⟨getNums d.keys row.1,(pairs (nats row.2)).map (fun e => (d.keys[e.1]?.getD 0,d.keys[e.2]?.getD 0))⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def CacheData.children (d : CacheData) (p : Nat) : List Nat :=
  match d.locate p with
  | none => []
  | some i => getNums d.keys (d.kids[i]?.getD 0)
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd.AllRoots
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def cacheRows : Array (Nat × Nat) := #[
(1292,0),
(1293,4408),
(982,0),
(1443,0),
(1726,0),
(1585,0),
(1845,0),
(50617,92078),
(136502,225876),
(25607,84200),
(63226,145548),
(54817,125073),
(2328,0),
(1824199,265070479),
(29812,133527),
(25730,117086),
(63100,383654),
(243000,295207),
(1918132,375277759),
(71253,281190),
(203044,309605),
(4855594,463276172),
(226585,295323),
(3007552,1283594648),
(2532826,980637593),
(75299,227810),
(12790057,7407720807),
(79357,248380),
(95985,166131),
(15463738,17393136424),
(247056,311816),
(156362260,6311902463866),
(79402,592780),
(333136,295232),
(2622663,969263450),
(10778285,5100571225),
(958179647,0x9e86f9ebf973),
(2943,0),
(447682,3157613437),
(18392574,2634287685),
(6125334,2871859297),
(2543,0),
(1101522319,410853124788550),
(3818615,2998241689),
(2786418,1027991879),
(188855763,6869677787009),
(8910176,137011094447),
(83421555005,0xe566baaf531d8970),
(83411,539477),
(19691299,3837466896),
(367100,1301447),
(23352620,43456090177),
(829580542,0xf882c7a43996),
(42003,502758),
(164929,2654255977),
(554095,7814024200),
(5727723,2759977135),
(19813818,35754523535),
(1348972,312069014073),
(634766724,0x3a0558066a116),
(1922602366,0x7db1d5bc13065),
(7902810073402,0x1c36f3ffe9b4805809964),
(1031046,1723395),
(19691046,13203233345),
(130901395,481862288135071),
(1906353919,284105450440956),
(357859,17060879436),
(1614083341,997715143062346),
(337249,364648),
(427736,4689754912),
(340215071,0x53abb184a307c),
(5739566,0xb486a19d7ac),
(16737246,41424146516203),
(129901714,0x89d8261cfb7b),
(7742998,23004838946),
(3052709293,0x3c0e465a560b8d),
(24352304,86649400150182),
(263554954601,0x59a5a2b65e0e742bb),
(91792,1301639),
(10790253,168932290595),
(19499319,22210636153),
(15980031,35614308587399),
(180819410,0x9d5fbc48784),
(431864,101795355952),
(162002284,0xb37cf2329912d),
(89343257,271886897701),
(345390,381133),
(13129504,341091454617718),
(368804920,422639646689690),
(621769999,0x2c5de289ca50f4),
(392373262,0x38d975b75468784),
(2339075312,0xe6c4ecbaa0597ab),
(12479935489,0x3a739c2ce2aa48d1),
(201139727,37820304775034),
(3360216,4891854749),
(2470348259,939371708115517),
(31155709,31887944535),
(646219105,0x627931ccdb4289),
(1357152,7796794274488),
(2390697364,0x3ae36ebb5e01de),
(9935074093365,0x548f7803cd443110d0967),
(362780,2387222),
(611295,42548497715),
(38961001949,0x119b8a69f6f54798),
(444140,101795335457),
(4777328,1273870328305),
(774612414,0x9419907264a9789),
(13129048,1398543409937),
(3306,0),
(145995144,214421889346),
(244700376,29631289317576),
(562820265,0xfc296b9fe95a),
(440058,101795429734),
(46144,1342810),
(329499305295,0x95585e5efaaf5a154),
(11240843,1522712662892),
(269196444672,0x6c6a7ba665bce8bb78b),
(15984142,0x633b140ed2781),
(1328584,85308529977),
(8689139,125311171940),
(206058988,0xf8c1eff7bbc4c),
(378336,835696188900),
(111670242,459592169072960),
(116905297,7481483656835845),
(3373717170,0x3a22558c1ba51),
(104113,6495744),
(22853934,44381456751),
(551411,5209507),
(228824784,998731904400165),
(2696250817,939379975772739),
(116481,3538348),
(5223788,179128578386),
(87520319,0x124dcbaa362a2776),
(530949,1735798),
(34108819,4620427813031),
(17679649,0xa4a513ea2fba18a),
(95159850,0x43b9d3f4aa78f),
(8462161400,0x8952a4e073dd63),
(2564601188,6630847498514614),
(0x99b1a632928,0xa912fff275299531d896c),
(1332706,767463357972),
(1925454288341,0x12b2cada020f2eca47),
(562882276,4695120800684390),
(287758843,729729551474),
(3326,0),
(45966464,0x476bf5942a8e7),
(3925070,516256165418),
(74622134,252549193050),
(7112485,12895189093),
(2286569,0x939000683eae04),
(6612128,49659798890395),
(39677826531,0x1cddfa43524e2df979),
(9045441,1127032524293),
(13579533,3144888218578),
(72370787796,0x295089b16888b318c46),
(46120,4025908),
(11691280,1522715914445),
(6575809834776871,0xb45bc1b955b17cbeaa33ba7963),
(134732151095,0x2b0bcfae721912964),
(2381837433,5868140389866803),
(6010144,77483757793534341),
(221463988,37820873332611),
(1388677477919,0x2296922c08d7b68387a8),
(125126171,7442273192716879),
(46900532,0x9733a81a9142323),
(543233,2084008),
(2751742,6815120),
(4112602237,0x1b330578e5d618db),
(39999337598,0xc001a7543ebc19a53),
(190671242490,0x145c8bd8b2bc5a8c8),
(117196005,6478025601165652),
(186561873,0x64fd9eed153ab),
(124615,3538334),
(3288171597,0x1206376b70cca783),
(3624645672,0xe34d3dcacaeb7957),
(18670973,0x1676de7282d4c13b),
(3397510714907,0xe8c0eeef702f16a3e896a),
(1238312289,0x5a9cbff5ecc17c),
(2451222824588,0xea66e7a91d63f03db6977),
(0xa514a29893d,0xa912e87a12b480580996f),
(366891,9539085),
(428430409,0x4e2e64a764b92eb7b),
(607495,382810025526),
(26719167929,0xc1d6bed052fa40a46),
(372668212729,0x11648c609537f77a9),
(3479005,14670845820),
(27608568,17599568450),
(79999546716,0x26d984d341b149fc6379),
(1361164,1950674440755),
(468294132,1780041219240),
(22995578180761,0x15779bcb3e10dcfd368da57),
(914437418,0xb74ce6e1ee98b68012),
(146574873872,0xc561b5eb5f1867260),
(5611336850,0x243feffae20beb047a1),
(82115007489,0x3aa03f1b1b1a2c19e78d),
(6612150,793966850725749),
(644887859,0xd93013dc8f4177d398),
(1466070292,0x13fd59aae29e59552a3),
(1597092963824,0x2eb2bf12fa4e741ffd63),
(0xedeb64452b,0x283e42fad53b76980e8),
(793003001,0xc6c7ff4553fbc5),
(0xc3865928c6b0,0x132f9977cf033dce52194f196a),
(1972525294863,0x293ceefa68543288267),
(25372967,66606397807),
(2233444,6194819405975011),
(189624603900,0x7882eeb0baf14afd0876),
(124913927556,0x2b74ca179d3cc8b9e0bc),
(229615072,75610017658790),
(0xf1bdfdbe85e5,0x8fe1a1bc0a76faee2b96a39),
(3279910429,0x1b1f4f44f93fbc7),
(8668889,1344868953628),
(1439159,0x300be974b0edb6),
(255821243,0xf8c3b26a05c4b),
(3464427,13544949),
(34559334,2054169084386),
(59305465173,0xe6a28c43dcc5acd93411b),
(13129437,0xae5ef19bd0866),
(279393533,7206738705029491),
(2801376326985,0x2bf1a048af2f4b15be4634e),
(3371589223721,0x82011bab2f997d5d4c100),
(5763815123,7310206844426354),
(0xdac6ffa44fc,0x1975dd45a3075213326b2790),
(439137241,0x38c9c75140b8679c),
(169129,320064110115),
(40211338585,0x222c59a6c068fb4f0a3be),
(131885593951,0xdb2290c7581207f987314),
(694067668302,0x327d2fa1304ee4f05671b4),
(3397510714908,0x678e2a8e6edc1c996970),
(0x830bc02a75c3,0x21d3ff8b6fab1f4e2caf96f),
(11180426695,77287692558470499),
(0xcb812f17f58d,0x149b14e4e5d9e611aa26a83ac),
(436544489,0xcd6c9867dbe317c48),
(3544161,5149739346),
(755332489,0x2c5ddcd2e033a7),
(2738590992,0x75c839688cb39d),
(0x1162d5b1b769891e,0xaf94ee88a12cb647fec832b3c01d896d),
(0x9aff422da491,0x9c937a554cfff24c45507b85e),
(410034055873865,0x5ad12204131ea93d3929a90d3),
(2734859965999,0x3811fb2ac634792a4a),
(5317293061650,0x416c2cf6e59782d3ebc5),
(23164376,0xd577a4b19eb3a579c),
(4282111438,0xbc01db244492686a),
(0x22017a6515bc554,0x62a6ced642e6f5024b66675043fc065),
(0x5f099865b56a,0xae54358af50aa16a083131216c),
(20190569088259,0x29fc26dcda972ed682fac957),
(0x66c1c5f823f4,0x475645bd3e6a344ebae8d0),
(419208153679143,0x2afbc6832368df876867d5c4cd006),
(452304,18705280021),
(4367869986055,0x27e2c56d56f80f71df790),
(81588594390350,0x7fc098e7f8dbffc8776a0d165),
(14112059,1398537372555),
(25400157546,0x68f3b4ee0374b3365),
(218981467436,0xbedf6b5228f7c83c4),
(3373717172,0x74494d1a03a51),
(2136957785385,0x293cf51545413a8a2b3),
(40334513,348942595057798),
(1536677389,0x86a266e167866f3795),
(5701516318036,0x21aa431e3615ccb7ebd420d),
(3505406,13626906),
(288880337,998744030747428),
(9250193003727,0x3ddd0143193d8cd3fd3e8776),
(1610630144,0x121dfa17ca701a8e0),
(956357320140180,0x1df11669b1c14a6a19f59d77ab322),
(0x1a24fa751e6b530,0x2354c4dce1486d84facbdabe773b00b),
(28084843841,0x5b8ad2d1668b282),
(37825975636,0x4f65567c7a0d180),
(19934491618,0x39365e9d98f5c7955),
(4098708112695,0xcd130b5b77bc6890a7b0006),
(73487180887445,0x44d2164bcc2fa33c8f5250),
(6974680348309,0x60663981929bc1da5f),
(2778924441,0x75c8384d436285),
(45094057260,0x5d9436950468293),
(6290401572,0x384264fa4f0971),
(442709135,0x84e1e9e9b71525f56778),
(103376481,1611709927160),
(53381637,0xf0b693ebc4),
(4562672876,61398835977717),
(3382314137,0x5ab926ca4e6aef961),
(12342560530,0x20ec942aa3fb25879),
(154351401,477533437362),
(8175662104,0x20e4910d2157a95a518e5),
(125787616231,0x3a1e9160a12c7362f78d),
(1263233024988,0x2bcda6425c6bc981cc8cc),
(1242404509074,0x5077c8d6c0f178dc243),
(187684138,20182091620752),
(574944296,554355126909266),
(808743923,8184287640746335),
(12413326438,0xd172f1789a94f),
(0x5eeeaeb0956c,0x17f46c617c86bce8b6e83c873d3),
(24957523283,0xba72643a4d6a7939d),
(82986132614,0xa61db2a8db9418be6951),
(205157916,75610593679239),
(2314843939,0x7919dcbe7037cae970),
(13448054260,7421408383014818),
(902189323506,0x1195310c16b4ec2f11c1df79f),
(93461161080,0x153731a04a9265f1387a792),
(1617126874,0x10c98b360e04a9e8797a1),
(239235200419,0x9767566ce23b4de50789),
(732569814320,0x69af20d3e4bd45502dc018),
(1435059831,0x1b50ac01313ebc6),
(3366124,6774196),
(171628836112,0x154602bd7098ba2a284),
(2485726893388,0x18cc0b0dc9943cc221c),
(43836503199,0xc001b0eaa72b6aa65),
(344292369677,0x7d38e70a4216e9cafbe272),
(60439213456,0xe6a28bb591249d2b2102d),
(3412093654350,0x820126f9f9c8447fec244),
(0xf5f8f894db,0x4f61f6ec8835979186f477f),
(22164035908794,0x1975e51f8810f4565c5ef7ac),
(0xe66b6323a571,0x149b257a25c6b1ebaf877927d),
(145847584106,0x273be2bc7cdc10ba),
(21932655871,0x393601f6fa936a949),
(5939087352835,0x49cc9e50769a3a06945),
(0x21faeb49d0bf57c,0x55332cf6fe1ab770e74461e40e89d384),
(483501653,0x384b0655911973),
(98208573731,0xbd2f21acfc7970),
(10803144178,0xd4cd06a71f87a789),
(2513249592,0x3945315b9c021da),
(8255534830,0x63d0bef0104857b87b),
(845094741800,0x551b84597d89d15b2b),
(6620532579587427,0x15383755da528ad9e1f7fd262b8),
(505976586,0xea6ab78d9f),
(8039346701822,0x8dbb662775093c1f8f97d79e),
(13110609000,0xd172f197aa943),
(1180703368485,0x63d2fcb7f0aa256f7b30a),
(30042457499,0x10a812ed83dc1f41145),
(478897120871,0xdb40139a30fa786967),
(230971274513,0x2fb8c37c9f6cb78243),
(2236059104811,0x1f9430185d0305cb85781),
(225482198,75610025379744),
(583975904988,0x103c9c3b00195ba6980),
(74433815656,0xa4b78161d906c93e41940),
(16086781,0xae5ef35b7a864),
(259421918,998743865383723),
(1560727520592,0x1f6f71b4b82e5cf49a378),
(51961816853,0x37b966789b96ca8),
(160307402451,0x1d783dbed8b95db2),
(0x262222774923516,0x11aa2e6f87e8d3d8a0c5c37b3d1e16e),
(0xfd15a9c9f565,0x149b1f5410f44fdf8b17f22e7),
(86073639875941,0xfb2480abc65d58368f9338),
(0x4ad18b4497689,0x4e6a505cb209960fe504b974),
(47729976625,0x1b10589e400bd11f),
(286213918352529,0xeed47afd7e0ebe4820d46095a),
(49194851669106,0x23306dfb82551745bee5a19e78e),
(356175455736,0x32dd9f2a113587daacbc7786),
(831890957,0x941baf51156d7b0),
(4387652982,0xc0f857f85b502cb1ad),
(22886126982,0x3a346248b94a365382),
(4485544998586,0xa67064c26c1d6c865ca9),
(3182648556,30140963184052),
(3365985858664,0x24f80fed3040486f6a8cd),
(0xf332265d4fb,0x155ba6a24d14da9ebe8d0),
(0xb9ccb65bb515,0x791fb8dc035456fa7391e9a13f),
(272843921,0x86bf009f78cb),
(444148,915825200807),
(822020257469787,0x39c7d93166cfbea05ae1b32a6),
(5945026029745523,0x15a4207e04d2651dbd2fb4c0170),
(6573315258750257,0x1037fece4658bd9621b524bc3310),
(2725099857631,0x6311032d7eea579885),
(4411200194325,0xd5b0c69560a39f7b86f),
(5292613678109,0x90209d956287c30edf5c9dce78e),
(82511586708,0x1f027e5d67898e550fbe1e93aa),
(74075580851578,0xebbe34012935070e76b11d136),
(0xef3c53aed559,0x7bc573a4137aea5312194),
(0x8304be1616057f,0x5c50de291fb70082475300803213),
(29426910494,0x10a812a3b75c853d250),
(67084322149,0xabdaa436f63e610c246),
(1896407549573,0x1577ca3d3779fc2b963),
(6527110236471,0xab0d27d656c26e3b96e),
(40418759893,0x7b13c3617482525a7d940),
(336223122935,0x7fc7c7d74f67c59ff784),
(18539457717799,0x358193e9dc6fd132a27a8),
(7564052210,0x7694007d518179878),
(0x58f6d202445fc,0x10a0ba0727d603935eb9719a776784),
(1563731496,0x10c98b61269084c3a7775),
(243788449301,0x9766fa79283ba46f27a0),
(651276543310,0x424a598ea064afa8d50194),
(3515106641,0x15abe6d846fdb324),
(4837835332844,0x387f9b77d787ceddf5),
(182396687652,0x15461303011deb6c063),
(16086755,0xae5e3ce6d0882),
(1540982501,0x393e92bf46f9ea7),
(0x212fd83ab451c542,0x4e8be46bdaaadbbb6beac9967192b5),
(6611978029,7310305424201824),
(37812704967,0x2db1015bfc54c74),
(223834117888,0x78221cabe9ceadf5),
(103171118879,0x3a5e4e49dce7fd90),
(0x37412ac65fd4e8,0xbfb4bbc7b422c8f21bd240e0d43657b2),
(0x2623cfbcf7d45d,0x1769e33191b8baee0da4a641b0bf9bf77c),
(317976494257467,0x10535a0fc4181fb84ddca5002ce3383),
(4705644463224169,0x38c9292cfeb43e04443ba7708386),
(1414178182,0x16a7d8ed423d1a5),
(15038285121,0x2b5307cbcf5a53c6),
(7688129221243994,0x6efecda02d6f3c8e8be2ec32f046717ac),
(28595430542,0x1f47678e513113950),
(827103028356,0x4bcb2970d65bd4a95c),
(3867831,15445039431),
(45450249,733051465218),
(94712832025941,0xfb2480abc65d58368f9339),
(90132093969800,0x254fe7a6d73c5470e81190b5),
(51664397628,0x1b10566ad31dd134),
(694009977357790,0xff0fbfb171d7f15f352cd0b779),
(13429258035,0xd74a712ba03e137a25879),
(9188596430601,0x5e7fc2f6f2c9e3b6afc7971),
(4829758068270,0x8f2245dc316041f6b0d56c784),
(3828114841,0xc0f9c568d867ea630b),
(1159848162884,0x37b9f0862635d99a9c76),
(4784363246980,0x269ffe8c7a0e3410914b0ba),
(336726529,9089956400760),
(766119166,29832732216721),
(4006,0),
(9162354426889631,0x85f14fade4f6115bd6884380),
(2513249622,0x3945360441ee09c),
(1234871903296,0x9056060fee8cadc37f8c0),
(6533655311516955,0x15a437c2b93866f0d4fbd6db062),
(7126364559250705,0x1038003bef9cd671b77a1cb0c07f),
(3620465088219,0x42072c7abc65d99a9c75),
(0x8a5d4d51571d,0xf60b5a0b2534213363db3),
(32974577427863,0xfa40f76eb4cd6c2398b377),
(0xc92089d1a1661527,0xe51269d612a50defe3dc31a000f23505c),
(0x140a72843452c3578,0x237f8be45c099e08a70a7f93d7afedbbd4236),
(0xf6c1d0f35f5,0x77fce6644b2eca66d5b44799),
(968062899306,0x1f43c4ca1ece50ff676d18ac3784),
(57322320721248,0x2e20a9223a441554430e1),
(3304700892225,0x652ef55a41d870ffbc6619e785),
(0xb808b36531bf94bf,0x6d6c2121159fffcf20a99fd95497cbb98f9679c),
(164017511,857460289882),
(8354870476,78991819404569716),
(53136786555,0x2e485fa2854cae02),
(121349215330,0x2e9792b7aad01e1a),
(0x95bdbb0dd59f,0x8712e7f2a22f00d7ae98224181),
(0x3c9f7f6c8b356c,0x12610c2bd98007804c09cb987326),
(80826685459051883,0x5c56e9725ed5fe3491856ad65169),
(26630898982,0x68df1e98eac85ae1d3),
(180624512322,0xa9e69e9c34d38f1b2fa),
(3775324710256,0xa8cbedbab5543d9f30a),
(11691285,0xc75e32732ea),
(2605399091501,0x4d4987196218536497e),
(26630438,133169195371),
(314357687352,0x273524fac8c371137a5940),
(22625803851567,0xa9fc36d208b8be748f89625865),
(2454618289856,0x196fbf497e8062df97f),
(59308675405227,0x19a5504793ab8c7741fcef774793),
(21984975525236,0x518f0b937bbb4776b6c075),
(294100692280687,0x5748d57ce95ebbe7fb1013f),
(17429337774,0x2f07bbccab99ca7),
(108120,6496130),
(16086759,0xae5fa81079878),
(709744333,0x1a99b4fcb375d9f),
(714906805065468,0x15e9817df4fa5650e1bcf860),
(0x284d3facebc12b565,0x4073561b5e0dddf4f870b9e120a47247b993a013f),
(947052611368226,0xa77a8806d8229e431df7b6adfdb307),
(0xf5ffbe8ec523,0x149b3a587bf2a04bb086bd346),
(0xa52176f77b507,0x7ce9e6a24f47f0f66cd7f14d732379d),
(12254037408,0x828920b8afdb2d7),
(21799953654,0x39365f649dea0795b),
(531722065021,0x2606a8eeaee8d5195a),
(1507712791750,0x4f6418bff3b8e73394f),
(0x5d73c0f0f599,0x899c2909b0d96cd679b017),
(0x1108a465a6734b52c,0x599f408aac6c3f95891c0e5511e8cf4225),
(798274932675881,0x2cab523c5c5ac2a52640224),
(410970534745393,0x18ab82631964c151a9fecc182),
(12616148355,0x92c9cf761fa239),
(0x799487b6592c,0x3453ef1404741809eb70197d),
(233972983,0xe0bb5001567d4b943),
(114098992358,0x2adeae16187caf3945),
(910130345429,0x23c2c6b463c52c78c),
(0x5b6f63b49256e,0x231fa6821e3afdf0f95d435684a195),
(27174955034402,0x5e0f25186fcc3eab179882),
(6151907561088735,0xd4608ac4dea3e0ae1d46d96e),
(826891105782,0x8f05c41ae6e070144d8e787),
(889633546294702,0x1963b8e820381ee4fde79fe79b),
(0x845fe13ebb55d,0x3fbc319773793ee8f18aa5c71bf),
(0xc0bdf8ec555,0x15e4829a752428d8af70d6),
(0x8a8f74c01674,0x66949997d7b7d787ceddf5),
(114083493,403017338254),
(615262708,1780044586149),
(718883366855983,0x1433e89f3f0cbd1f0e34c32f),
(20980795384859,0x12ae1d91fa698269083f2f2954),
(1314451866831,0x55849daf11dbac3d98e7),
(0x1306bcc0be52e415,0x82c1c6c85010e4de801e5848a8d608d4),
(3417461494996,0x24f8295b953c38bebb8c0),
(63679559425,0x59b2720054de42488b),
(60978837289,0x64df24d48b973cf885),
(81555858683,0x2e75af289f5a15496e),
(847000511227173,0x39c7d2199b2343aaebd7d51fa),
(0xbfc7420a26f1,0xc82fa248903b3fecbca8),
(0x71e0f727d104c6,0xd36741c53b3703dd1de3aa2324779),
(6449998918871,0x75349c510a2a9dbd5d8cb),
(99427948987397444,0xa8043b0374a58e7b0461ef080372b3),
(1391464854926,0x5077ec9d0e723987329),
(9830082295076,0x116ffeff8bf3bd1bb3bd),
(0x534a0d2d723ee,0xa97a5f1bef2f3b97f6bb944),
(0xd8b05f4ab4cb,0x10c3c6910138b5cd49733941),
(15105688824,0xd17354eeb7941),
(0xac94314ea56ba1159b,0x59a605b2eea36e9c876f7e1928af480c3fe9e225),
(239297545600,0x118d0c82b36b642b211d),
(0xef41a32930,0x1166a589fc9f1a9e975),
(598651959597,0x9c9c15111e0dc912964),
(72059124812092,0x5f34c76e9e83e525c973),
(0xe4f9ab986c453,0x10bff2761902b3f1975bfe050242779c),
(0x5dd4a2407362d,0x10a0cf7a7b442fa6be705417ccb7a5),
(0xae6eb18796345f1,0x1a64521af70b86cca34e487a02dce786),
(87110030394679,0x4b85d4c800941a09630939a),
(303553820300626,0x8852b28c0008fad7cfc021bd),
(136353118,0x6a4920c0383049),
(8972699824465561,0xae57994d9a2c69f13ca7eccca5),
(0x9f7e7bdaf4a7,0x4bb3398174460a258bff6c5e30dc77f),
(0x2a8b8fb6ea355c,0x1b92748d19cea3e47ac318f5d1852a6),
(4131925202687,0x7bd59e6598051baf515b2b),
(49958915839246,0x414b0b827b6606d6aa7347),
(0x317dea2603b6d5,0x24ad2974facc6ace517a1a7c76),
(3569754440682,0xcdef281c7419da120ac378c),
(24065062581217,0x51855236503cb6b18c89778),
(0x4741b94814d481,0x3d873b04358564068a0eed608dd),
(1632060515,0x48760b11fef6b8ec),
(159359907135,0x273bec8df1ee10e7),
(22223259198549,0x3016ec27ad1f38d14c2e02),
(979441431856421,0x10b79debb912f38e680137a30c),
(0xb321de9f4c18595,0x17b49bae6efecc5ce1e3af79abd18810034),
(0x6b3fa2181f38922f9595,0x5fdb80d461134c884583c77e88f04ae0ec8c9d7407e2cb),
(47649748262,0x1b10569865c4104f),
(467013568608553,0x248cac55734d58bf2191197e),
(0xa38a68fcb922,0x1017f38e887adad31804c969),
(6787955169634588,0xa9720527c4d6feab8ae57496f),
(9482581495,0xd4cdd6f32197d7ad),
(950116599870965,0x1963a7dfaa84544b60f9c087a3),
(0xfef08d9f54ab8514,0x1c8b0bdf3f45c30181874ba76993f8da690ea),
(3571999085680,0x24f8105069a3a7e5318eb),
(0x77a9ee06f4e6,0x47569dbd5b82086994b8d4),
(504017430484199,0x1c35deca9df15b4413d88da),
(79348356314,0x2e75f4cfa45525b97f),
(2703606368006,0xe8e277f791a5e9383d9f),
(841639887734125,0x39c7cb047877b0ec32789d3b1),
(0xf9c9741ec52d,0x4dd94d661faf0e958c4ae29253),
(0xdf7184196726,0x798b9b0bd9b7d787ceddf5),
(0x3f1513c95db0e4fc,0x42267f8cb59e401b2b5e547306afc38d0),
(98152323288626455,0xa804d30e31b20b6006739b86350395),
(0x82e68bf7e50546,0x1188ec86fc1d4a88d8657f67bd825e),
(63888061409,0x2e487f0404500e02),
(0x4eafc3f42454b,0x6f92cc91168decca1bb6cb5f285),
(25518925149,0x68df2bdd12d90b02d4),
(141372610228,0x66257282ceab04b97f),
(0x1dd440d7bc3192d,0x308c06a6a35c2d064a7dd8ba1a973),
(27470115,133168109931),
(0x2f1f19fbdf08614,0x193f6e91e0b71bbf82cbe4cb722177f),
(4608525714913,0x2a250e1791e280d8377a3),
(1687386355154,0x452952278eb46c83877d),
(3755245,13545319),
(0xb41d85f90b26fca578,0x1d9cd5d208bf0ac34bdeb50a474b961234adab67393),
(0xfae2a442ab51e,0x68e87952e7894bd999f600026b132),
(3300650809103,0x3129371126b5b8636624cd67),
(281151167,998755992898346),
(727484150,0x5d08b30a265d67),
(0x241d9869fa11050e,0x9c016bf9ba1709e29a64c32802232d),
(0x687ae652bbbb274ee,0xdbfc7dbd82743c082206c7d8f4f98c08775),
(4905404967777695,0x38c8117ff5d2c7db5b2fec75c71a1),
(0xb78f625c92f0e590,0x6b88019afd7bf6efa31cd0b93d03abfa05e),
(0x75dcc372ba8563,0x35f592c549608816f77eaf0f2),
(179339576588,0xa9af49d9e8e90b3),
(353576,876936),
(684009342017,0x3e25e4aad2b0eb8952),
(3544694334695,0x860ca52a35bb55194b),
(0xacaded8c470,0x4a1aaf2c5000309a954),
(81897629594935,0xa202e0489126330512cf1f5),
(7063411004,0x3842e04b3e8965),
(76878862619,0x19790d80667c976),
(111413879920,0x2ade7f43553ab6c954),
(6262592982025636,0xe6f1ba508f1997f3ef66d8d793),
(482241983948,0x1164aefdb8c9ff783),
(182654662184,0x23d45dd073826078f),
(0xb068481401e525,0x8ae999f3dd560031f29971efcd30ff),
(17766621545763,0xbcb0ff60397eb5b23b6331a),
(621971965,1780071414950),
(5133098221,61400060714485),
(289278686992,0x4bc4f780e78e2c6b2a),
(0x2f0f596ee83505,0xa714f973a1762d26fb4c88e9d8d777),
(0xb959e58d80e41c,0xd5701117d3846eef9abe045d40997ac),
(3269813417360,0x7525e33385e6dfc5e164),
(15013140,0xb7151f30287),
(0x6eee4c2ddb49e,0xa97abcbd8329387c1af5952),
(61258450621421,0x59cef09f4fa1565867a495c),
(13727577240,0x2b1cf74ccd895f),
(62945936593,0x2e488de12e424e02),
(0x1e2917c5f8e76a8,0x133a52cbf063d19095c30c5bc2a966),
(0x80d60336593f,0x6171e25ee1d0e02e0970),
(24173411312887,0xb076d266bc8b381f5225867),
(91459610197,0x3142ed67e5e7fd91),
(43724642806,0x1eb16ebe98c54c71),
(43730680327,0x3b2556a9986fdc74),
(8611188393726,0x970687939cb140c175cb2c),
(840371731699463,0x15c8a68af37c8a5abe638b28),
(0x655e9f0c49e1c52f,0x15b8008d41b67dd1ea2df134ec08f11b3),
(24951024207171,0x3c1d1ff380978e4740c31d),
(77024299230518,0x1fa8eb24c18c27dbf0d4805b),
(43479668121,0x2f697f5fabb741b8),
(0x35f69232ef44561,0x2e62baf26d9e18190afc39272ae),
(311982675225,0xb92f4065e46c3a6),
(1198855091539,0x68380fbe52befa14a),
(0x6078975aa4bd,0x32106694aee56a6b446e02),
(64832438236160,0x32f46101b09b17af3eee02),
(0x77fd70dfa49c,0x3076e16bb3cf5faad01e1a),
(0x36aa078908c255584,0xa16c0320426fffee74fadb8572a0a4100),
(0x7441acdeeb65d,0x4e6a8a24aac836d1c0a9e97f),
(48104842555,0x1b105c3f8c0de28f),
(0x219ca8e2d475519,0xbe4280417f47ad1f03bf36acf2393c299),
(0x262e2ec7c812fa5e4,0x4b690e04bbd94056a296ba9de29bbcb04789),
(0x276af05813ab26a5c7,0xdcf042112b85af4e5e307200348482f147af),
(0x85a30d10d6616,0x1178cb4916538ef5dfd1879791),
(956722685407,0x2358f6e76da4a9793),
(1180072396163,0x98ecb7ee888723b100f),
(18829698077997,0xbcb100b8491e75e732a937d),
(460900852,1459549637748),
(0x240a9a5b678528,0x85f167f0c5e918dc1f79f0f4),
(0xa732efffcde2ecc4e599,0x1ddfd63693efdc275f64084b7713c5a2e953e77211ac6e3ce),
(0x393b786fc4503,0x1f482edb8f1737dbd5cc6cd7946),
(0xd23e2d552551,0x4dd951c46a00cac3e40efa92d6),
(63241416856993,0x2e20a632f6773b206933f),
(7428919805221,0x1c97b8bdb734b201190ad),
(0x9cb89f5f54e,0x33bfafc075f6dc81344180),
(618742885000520,0x2f10dd83f9f83b3d153c5),
(491829187986725,0x2e52560049a29e579b08b),
(13279896660,0xd1741c190f957),
(127641114250,0x6625bb579feeba7962),
(0xf2ab765919,0x1166ad1e3fc9a25b977),
(0x3195e8bd5d01627,0x193f658fa07a58fa22b15856a2a17b0),
(5450782871160277,0xc0d52d2989e38a32d0ca7ccf67278e),
(319507523884348,0x8852d00a7074096838c5130c),
(2116494662132,0x61471a31e9200ca6),
(126641196266,0x6c87399d9ce680d90),
(4033772,13545108),
(7194409636851,0x8154b239c6792535a154970),
(383263930873600,0x148f2a5ef96b271c87accb25),
(727373598,0x1a99a4236b61d9f),
(26558070281593,0x2020e762be8f7d07c5537c),
(49229548905809,0x420e3092c4d2070c32b1ad),
(0x8a991469ead5b7,0x39fae4f21eb51030be91d45f2861b10c11c7a3),
(0xf1b5268861847f,0xcc4de86735dd36aa04b7d6009d515d784),
(187320288531,0xa9af98921e5f386),
(0x499745085f7542a,0xabe6e42678175d2d0693a9d730960),
(0x2c3ecbbfe1e2431,0x3221f88ea6da317519a2b54eb6961),
(3921159,15444564304),
(21390922245271,0x30171185d1751b173fee02),
(0x619d545bc563,0xfb257bf889517220076122),
(0x5b5889dca540,0x9e0e73871828204696eb2b5),
(0x7898d7985f5aa,0x4467c40be360420e31543d0c793),
(6719588486432297,0xe6f1ba7b2287662bde0315d797),
(0x1749e1a79116722,0x3e54a056697648700765a39c6db6974),
(165280946676,0xb1d119c4dc25e511fdca7),
(3736296684,30141802044853),
(976196398814283,0x1f483397947460faf050b988950),
(56942265771210,0x4289d85826368472ba98dc),
(0xe0d3ebe735d06e3,0x155114b301225154ce255dbd75db2b),
(1931253262077,0xe58723a3e58cd5b78d9f),
(0x24c8092ab5a554,0x25ded6c0a3284f2e49fe5dcc29e329d),
(0x722a78a12f4418,0xd36806f40cad9f51ee4ba5f5ad7a2),
(0x3a0a3468517c55c,0x6570ac45ebf3455ff9a9f651d90af),
(0xdb925677576,0x5bf1047de5aecf5962110),
(0x93a39646d64b3,0xc86c9c1662be9cf9d988944),
(383799994185040,0xe4c045eb2eef23c24d69f25e336),
(0x2b6ec597183292d,0x308c422303e644ab08a83d104b971),
(41862306432518,0xab0c57263336a462a277c),
(20472789775865,0x45927ca457130214b8577c),
(682034478904740,0x65682828561798e49e9fa93e677f),
(95099431875982,0x4b86103cd5ecdfad1419174),
(0x9443fd14658c,0x52d3bda59742f07289120f72d8),
(73171022712935735,0x25fa566a60bb889f4c963619e4f08e),
(0x2d4e02bfecd65404,0x20efc953bb7a9e5ae2470c1067818e95e),
(0x24ffffd8f67903df,0x2167834d05f9074a5f24e117925a03958),
(0xeaddf903e3,0xa49f2a77e6f8da3279957),
(0x25b97aa172234fb,0x137315b31c8f6bfccebee1fbf8d2),
(0x4aea5576afaf588,0x1cced7aaf7598a9741cf786e097b101),
(8010534172378,0x97067d1e577de5b12cab29),
(56064249730782,0x9e30cc382269aaa323f0b22),
(84346948495139,0x19f10071224dbe7cf65024860),
(0x23d4eb811c256757f,0xbe4c7943d2f9a556bb1c4db647759839311),
(0x9d2740190f8580,0x322d46fb6d0bb81b30fe5889079),
(0x29b2b76a07dd531,0x1850a0bc08120b6b1807b3ca076),
(0x188fa3b3eea83569,0x31dcdaea5d71d5f22d4ded691b1),
(0xb2ece645455,0x4a1b1a760594aa77959),
(26600633472197,0xb7ca4fcfc3b69bd675db4),
(0x451b3289c6cb9514,0x3cfd2d6e884d8c8131593e1fbe66e724b),
(0x163cb070745aea551,0x599ff00d67c0de6721af3a239fc26980e9),
(771247268321581,0x148f172755a232498bb88d97f),
(0x20de057cd0da56e,0xbe419611fdd0794c3e2997da37369c1cd),
(28392385725938,0x4c84ab8cbc55af3ddd219d78f),
(5119917881427417,0xe7a6ea4317a6cd0dd59693c7ad),
(0xc34ee2904715b9,0x257192ac2ea0b4802445e4e0f783),
(275932886401,0x463eb1fccfc8483527e),
(0x8a3fba7f2d94578,0x4d4e0c9902a70bfbeec3086c9c35b),
(0x9635de0e2686,0x66945917ac77d787ceddf5),
(0x4aae28b78ea07,0x5f8953875edab55decbca7),
(770309375,29832765771153),
(12924237612,0x2f277ccb9327526868),
(0xf2b9d506f7,0x57ba345f329987fb20),
(0x2b2309cce70d716,0xdde092f3709866856d3c2e1287b861),
(234830394345,0x145cbe3d9796e88c9),
(97650942290687416,0x24a2558a4d6b1ffaeca51f26e017782),
(0xb07a8f57556ab498,0x2ee43a9ee16b43fe57e7bb83ea8f15ef25bb447b0),
(0x20fbd8d9c2f51753c,0xcac337a67c5344ae0ac93051dd132),
(2280998646,0xf69f4c7343c15)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def cacheData : CacheData := ⟨OMA.CompactOdd.Slim.Content.primeValues,OMA.CompactOdd.Slim.Content.children,cacheRows⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def fastRules := cachedRules cacheData.hint
end OMA.CompactOdd.AllRoots
end

section
namespace OMA.AnchorPrime
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Binary modular exponentiation with a depth bound. -/
def binary : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, n => 1 % n
  | f+1, b, e, n =>
    (binary f ((b*b)%n) (e/2) n * (if e%2=0 then 1 else b)) % n
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary_correct (f b e n : ℕ) (small : e < 2^f) : binary f b e n = b^e % n := by
  induction f generalizing b e with
  | zero =>
    have h : e = 0 := by simpa using small
    subst e; rfl
  | succ f ih =>
    have half : e/2 < 2^f := by rw [pow_succ] at small; omega
    have repr : e = 2*(e/2)+e%2 := by omega
    have bit : b^(e%2) = (if e%2=0 then 1 else b) := by
      rcases Nat.mod_two_eq_zero_or_one e with h|h <;> simp [h]
    rw [binary, ih _ _ half, ←Nat.pow_mod (b*b) (e/2) n, Nat.mod_mul_mod]
    conv_rhs => rw [repr,pow_add,pow_mul,bit,pow_two]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cast_binary {f b e n : ℕ} (small : e < 2^f) :
    ((binary f b e n : ℕ) : ZMod n) = (b : ZMod n)^e := by
  rw [binary_correct _ _ _ _ small]
  simp
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem factor_mem {q : ℕ} (hq : q.Prime) (xs : List ℕ)
    (primes : ∀ p ∈ xs, Nat.Prime p) (hd : q ∣ xs.prod) : q ∈ xs := by
  induction xs with
  | nil => exact False.elim (hq.not_dvd_one hd)
  | cons p ps ih =>
    rw [List.prod_cons] at hd
    rcases hq.dvd_mul.mp hd with h|h
    · exact List.mem_cons.mpr (Or.inl ((Nat.prime_dvd_prime_iff_eq hq
        (primes p (by simp))).mp h))
    · exact List.mem_cons_of_mem _ (ih (fun k hk => primes k (List.mem_cons_of_mem p hk)) h)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The list may repeat factors. Its product and the Lucas witness are checked. -/
theorem pratt (p g : ℕ) (factors : List ℕ) (hp : 1 < p) (small : p < 2^48)
    (split : p-1 = factors.prod) (primes : ∀ q ∈ factors, Nat.Prime q)
    (whole : binary 48 g (p-1) p = 1)
    (parts : factors.all (fun q => decide (binary 48 g ((p-1)/q) p ≠ 1)) = true) : p.Prime := by
  have e : p-1 < 2^48 := by omega
  apply lucas_primality p (g : ZMod p)
  · rw [← cast_binary e, whole]; simp
  · intro q hq hd heq
    have mem : q ∈ factors := factor_mem hq factors primes (split ▸ hd)
    have ne := of_decide_eq_true (List.all_eq_true.mp parts q mem)
    apply ne
    have le := Nat.div_le_self (p-1) q
    have en : (p-1)/q < 2^48 := by omega
    have z : (binary 48 g ((p-1)/q) p : ZMod p) = ((1:ℕ):ZMod p) := by
      rw [cast_binary en]; simpa using heq
    have hm := (ZMod.natCast_eq_natCast_iff _ _ _).mp z
    change binary 48 g ((p-1)/q) p % p = 1 % p at hm
    rw [binary_correct _ _ _ _ en, Nat.mod_mod, Nat.mod_eq_of_lt hp] at hm
    rwa [binary_correct _ _ _ _ en]
end OMA.AnchorPrime
end

section
namespace OMA.Collision
open OMA.Exponent13Sieve
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prime_cons {x : ℕ} {xs : List ℕ} (h : x.Prime) (rest : ∀ p∈xs,p.Prime) :
    ∀ p ∈ x::xs, p.Prime := List.forall_mem_cons.mpr ⟨h,rest⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prime_nil : ∀ p ∈ ([]:List ℕ),p.Prime := by simp
end OMA.Collision
end

section
namespace OMA.Adaptive383.Proven
open OMA.Collision
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p43 : Nat.Prime 43 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p47 : Nat.Prime 47 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p53 : Nat.Prime 53 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p71 : Nat.Prime 71 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p127 : Nat.Prime 127 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p211 : Nat.Prime 211 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p283 : Nat.Prime 283 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p383 : Nat.Prime 383 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p2 : Nat.Prime 2 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p3 : Nat.Prime 3 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p5 : Nat.Prime 5 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p7 : Nat.Prime 7 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p421 : Nat.Prime 421 := OMA.AnchorPrime.pratt 421 2 [2, 2, 3, 5, 7] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p7 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p751 : Nat.Prime 751 := OMA.AnchorPrime.pratt 751 3 [2, 3, 5, 5, 5] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p5 (prime_cons p5 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p17 : Nat.Prime 17 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p1531 : Nat.Prime 1531 := OMA.AnchorPrime.pratt 1531 2 [2, 3, 3, 5, 17] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p5 (prime_cons p17 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p3061 : Nat.Prime 3061 := OMA.AnchorPrime.pratt 3061 6 [2, 2, 3, 3, 5, 17] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p5 (prime_cons p17 prime_nil)))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p113 : Nat.Prime 113 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p3391 : Nat.Prime 3391 := OMA.AnchorPrime.pratt 3391 3 [2, 3, 5, 113] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p113 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p131 : Nat.Prime 131 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p5503 : Nat.Prime 5503 := OMA.AnchorPrime.pratt 5503 3 [2, 3, 7, 131] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p7 (prime_cons p131 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p11 : Nat.Prime 11 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p13 : Nat.Prime 13 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6007 : Nat.Prime 6007 := OMA.AnchorPrime.pratt 6007 3 [2, 3, 7, 11, 13] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p7 (prime_cons p11 (prime_cons p13 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6121 : Nat.Prime 6121 := OMA.AnchorPrime.pratt 6121 7 [2, 2, 2, 3, 3, 5, 17] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p5 (prime_cons p17 prime_nil))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p139 : Nat.Prime 139 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6673 : Nat.Prime 6673 := OMA.AnchorPrime.pratt 6673 5 [2, 2, 2, 2, 3, 139] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p139 prime_nil)))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6781 : Nat.Prime 6781 := OMA.AnchorPrime.pratt 6781 2 [2, 2, 3, 5, 113] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p113 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p37 : Nat.Prime 37 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p12211 : Nat.Prime 12211 := OMA.AnchorPrime.pratt 12211 2 [2, 3, 5, 11, 37] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p11 (prime_cons p37 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p19 : Nat.Prime 19 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p13567 : Nat.Prime 13567 := OMA.AnchorPrime.pratt 13567 3 [2, 3, 7, 17, 19] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p7 (prime_cons p17 (prime_cons p19 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p24337 : Nat.Prime 24337 := OMA.AnchorPrime.pratt 24337 5 [2, 2, 2, 2, 3, 3, 13, 13] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p13 (prime_cons p13 prime_nil)))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p24421 : Nat.Prime 24421 := OMA.AnchorPrime.pratt 24421 7 [2, 2, 3, 5, 11, 37] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p11 (prime_cons p37 prime_nil)))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p601 : Nat.Prime 601 := OMA.AnchorPrime.pratt 601 7 [2, 2, 2, 3, 5, 5] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p5 prime_nil)))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p39667 : Nat.Prime 39667 := OMA.AnchorPrime.pratt 39667 3 [2, 3, 11, 601] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p11 (prime_cons p601 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p12601 : Nat.Prime 12601 := OMA.AnchorPrime.pratt 12601 11 [2, 2, 2, 3, 3, 5, 5, 7] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p5 (prime_cons p5 (prime_cons p7 prime_nil)))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p10282417 : Nat.Prime 10282417 := OMA.AnchorPrime.pratt 10282417 5 [2, 2, 2, 2, 3, 17, 12601] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p17 (prime_cons p12601 prime_nil))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p769 : Nat.Prime 769 := OMA.AnchorPrime.pratt 769 11 [2, 2, 2, 2, 2, 2, 2, 2, 3] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 prime_nil))))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p2689 : Nat.Prime 2689 := OMA.AnchorPrime.pratt 2689 19 [2, 2, 2, 2, 2, 2, 2, 3, 7] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p7 prime_nil))))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p12407047 : Nat.Prime 12407047 := OMA.AnchorPrime.pratt 12407047 6 [2, 3, 769, 2689] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p769 (prime_cons p2689 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p239 : Nat.Prime 239 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p2647 : Nat.Prime 2647 := OMA.AnchorPrime.pratt 2647 3 [2, 3, 3, 3, 7, 7] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p3 (prime_cons p7 (prime_cons p7 prime_nil)))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p10589 : Nat.Prime 10589 := OMA.AnchorPrime.pratt 10589 2 [2, 2, 2647] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2647 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p15184627 : Nat.Prime 15184627 := OMA.AnchorPrime.pratt 15184627 3 [2, 3, 239, 10589] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p239 (prime_cons p10589 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p41 : Nat.Prime 41 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p463 : Nat.Prime 463 := OMA.AnchorPrime.pratt 463 3 [2, 3, 7, 11] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p7 (prime_cons p11 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p5557 : Nat.Prime 5557 := OMA.AnchorPrime.pratt 5557 2 [2, 2, 3, 463] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p463 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p33343 : Nat.Prime 33343 := OMA.AnchorPrime.pratt 33343 3 [2, 3, 5557] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p5557 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p16404757 : Nat.Prime 16404757 := OMA.AnchorPrime.pratt 16404757 5 [2, 2, 3, 41, 33343] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p41 (prime_cons p33343 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p20564833 : Nat.Prime 20564833 := OMA.AnchorPrime.pratt 20564833 10 [2, 2, 2, 2, 2, 3, 17, 12601] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p17 (prime_cons p12601 prime_nil)))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p101 : Nat.Prime 101 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p373 : Nat.Prime 373 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p75347 : Nat.Prime 75347 := OMA.AnchorPrime.pratt 75347 2 [2, 101, 373] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p101 (prime_cons p373 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p1356247 : Nat.Prime 1356247 := OMA.AnchorPrime.pratt 1356247 3 [2, 3, 3, 75347] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p75347 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p24412447 : Nat.Prime 24412447 := OMA.AnchorPrime.pratt 24412447 3 [2, 3, 3, 1356247] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p1356247 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p24814093 : Nat.Prime 24814093 := OMA.AnchorPrime.pratt 24814093 2 [2, 2, 3, 769, 2689] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p769 (prime_cons p2689 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p229 : Nat.Prime 229 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p2749 : Nat.Prime 2749 := OMA.AnchorPrime.pratt 2749 6 [2, 2, 3, 229] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p229 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p258407 : Nat.Prime 258407 := OMA.AnchorPrime.pratt 258407 5 [2, 47, 2749] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p47 (prime_cons p2749 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6718583 : Nat.Prime 6718583 := OMA.AnchorPrime.pratt 6718583 7 [2, 13, 258407] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p13 (prime_cons p258407 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p134371661 : Nat.Prime 134371661 := OMA.AnchorPrime.pratt 134371661 10 [2, 2, 5, 6718583] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p5 (prime_cons p6718583 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p16930829287 : Nat.Prime 16930829287 := OMA.AnchorPrime.pratt 16930829287 3 [2, 3, 3, 7, 134371661] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p7 (prime_cons p134371661 prime_nil))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p281 : Nat.Prime 281 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p563 : Nat.Prime 563 := OMA.AnchorPrime.pratt 563 2 [2, 281] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p281 prime_nil)) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p163 : Nat.Prime 163 := by norm_num1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p111493 : Nat.Prime 111493 := OMA.AnchorPrime.pratt 111493 5 [2, 2, 3, 3, 19, 163] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p3 (prime_cons p19 (prime_cons p163 prime_nil)))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p3790763 : Nat.Prime 3790763 := OMA.AnchorPrime.pratt 3790763 2 [2, 17, 111493] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p17 (prime_cons p111493 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p7581527 : Nat.Prime 7581527 := OMA.AnchorPrime.pratt 7581527 5 [2, 3790763] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3790763 prime_nil)) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p25610398207 : Nat.Prime 25610398207 := OMA.AnchorPrime.pratt 25610398207 3 [2, 3, 563, 7581527] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p563 (prime_cons p7581527 prime_nil)))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p2081 : Nat.Prime 2081 := OMA.AnchorPrime.pratt 2081 3 [2, 2, 2, 2, 2, 5, 13] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p5 (prime_cons p13 prime_nil))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p8469878101 : Nat.Prime 8469878101 := OMA.AnchorPrime.pratt 8469878101 10 [2, 2, 3, 5, 5, 2081, 13567] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p5 (prime_cons p5 (prime_cons p2081 (prime_cons p13567 prime_nil))))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p50819268607 : Nat.Prime 50819268607 := OMA.AnchorPrime.pratt 50819268607 3 [2, 3, 8469878101] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p8469878101 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p557 : Nat.Prime 557 := OMA.AnchorPrime.pratt 557 2 [2, 2, 139] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p139 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p3343 : Nat.Prime 3343 := OMA.AnchorPrime.pratt 3343 5 [2, 3, 557] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p557 prime_nil))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p12409 : Nat.Prime 12409 := OMA.AnchorPrime.pratt 12409 7 [2, 2, 2, 3, 11, 47] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p2 (prime_cons p2 (prime_cons p3 (prime_cons p11 (prime_cons p47 prime_nil)))))) (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p92341796863 : Nat.Prime 92341796863 := OMA.AnchorPrime.pratt 92341796863 5 [2, 3, 7, 53, 3343, 12409] (by decide) (by decide) (by decide) (prime_cons p2 (prime_cons p3 (prime_cons p7 (prime_cons p53 (prime_cons p3343 (prime_cons p12409 prime_nil)))))) (by decide +kernel) (by decide +kernel)
end OMA.Adaptive383.Proven
end

section
namespace OMA.Adaptive383
open Finset OMA.Exponent13Sieve
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def bad : LookupTree := (.node 8371927 (.node 4200583 (.node 2097421 (.node 473257 (.node 31 (.node 7 .empty .empty) .empty) (.node 1254523 .empty .empty)) (.node 2855221 (.node 2842591 .empty .empty) (.node 3467923 .empty .empty))) (.node 5709601 (.node 5143807 (.node 4204807 .empty .empty) (.node 5680963 .empty .empty)) (.node 5725273 (.node 5724007 .empty .empty) (.node 7580527 .empty .empty)))) (.node 5643236407 (.node 9022513 (.node 8409403 (.node 8400823 .empty .empty) (.node 8566177 .empty .empty)) (.node 3537151447 (.node 9377371 .empty .empty) (.node 3856895257 .empty .empty))) (.node 1456051318681 (.node 7074302551 (.node 6200761537 .empty .empty) (.node 8536047991 .empty .empty)) (.node 7941394530217 (.node 4370457100201 .empty .empty) (.node 8809976983207 .empty .empty)))))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def badList : List ℕ := [7, 31, 473257, 1254523, 2097421, 2842591, 2855221, 3467923, 4200583, 4204807, 5143807, 5680963, 5709601, 5724007, 5725273, 7580527, 8371927, 8400823, 8409403, 8566177, 9022513, 9377371, 3537151447, 3856895257, 5643236407, 6200761537, 7074302551, 8536047991, 1456051318681, 4370457100201, 7941394530217, 8809976983207]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def avoidList : List ℕ := [2, 3, 5, 7, 13, 17, 19, 23, 31, 103, 617, 398581]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bad_excluded {P : Finset ℕ}
    (closed : ∀ p∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (unique : ∀ p∈P, ∀ z∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣z+1 → p=z)
    (avoid : ∀ p∈P, p∉avoidList) : ∀ p∈P, p∉bad.keys := by
  intro p hp hb
  rw [show bad.keys = badList by decide +kernel] at hb
  simp only [badList,List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact avoid 7 hp (by decide)
  · exact avoid 31 hp (by decide)
  · have h5503 := closed 473257 hp 5503 Proven.p5503 (by decide) (by decide)
    have eq := unique 5503 h5503 473257 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h6673 := closed 1254523 hp 6673 Proven.p6673 (by decide) (by decide)
    have eq := unique 6673 h6673 1254523 hp 47 Proven.p47 (by decide) (by decide) (by decide)
    omega
  · have h421 := closed 2097421 hp 421 Proven.p421 (by decide) (by decide)
    have h211 := closed 421 h421 211 Proven.p211 (by decide) (by decide)
    have eq := unique 211 h211 2097421 hp 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h421 := closed 2842591 hp 421 Proven.p421 (by decide) (by decide)
    have eq := unique 421 h421 2842591 hp 211 Proven.p211 (by decide) (by decide) (by decide)
    omega
  · have h421 := closed 2855221 hp 421 Proven.p421 (by decide) (by decide)
    have h211 := closed 421 h421 211 Proven.p211 (by decide) (by decide)
    have h3391 := closed 2855221 hp 3391 Proven.p3391 (by decide) (by decide)
    have eq := unique 211 h211 3391 h3391 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h12211 := closed 3467923 hp 12211 Proven.p12211 (by decide) (by decide)
    have eq := unique 12211 h12211 3467923 hp 71 Proven.p71 (by decide) (by decide) (by decide)
    omega
  · have h12211 := closed 4200583 hp 12211 Proven.p12211 (by decide) (by decide)
    have eq := unique 12211 h12211 4200583 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h211 := closed 4204807 hp 211 Proven.p211 (by decide) (by decide)
    have eq := unique 211 h211 4204807 hp 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h283 := closed 5143807 hp 283 Proven.p283 (by decide) (by decide)
    have eq := unique 283 h283 5143807 hp 71 Proven.p71 (by decide) (by decide) (by decide)
    omega
  · have h211 := closed 5680963 hp 211 Proven.p211 (by decide) (by decide)
    have eq := unique 211 h211 5680963 hp 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h6781 := closed 5709601 hp 6781 Proven.p6781 (by decide) (by decide)
    have h3391 := closed 6781 h6781 3391 Proven.p3391 (by decide) (by decide)
    have h421 := closed 5709601 hp 421 Proven.p421 (by decide) (by decide)
    have h211 := closed 421 h421 211 Proven.p211 (by decide) (by decide)
    have eq := unique 3391 h3391 211 h211 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h3391 := closed 5724007 hp 3391 Proven.p3391 (by decide) (by decide)
    have h211 := closed 5724007 hp 211 Proven.p211 (by decide) (by decide)
    have eq := unique 3391 h3391 211 h211 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h13567 := closed 5725273 hp 13567 Proven.p13567 (by decide) (by decide)
    have h211 := closed 5725273 hp 211 Proven.p211 (by decide) (by decide)
    have eq := unique 13567 h13567 211 h211 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h6673 := closed 7580527 hp 6673 Proven.p6673 (by decide) (by decide)
    have eq := unique 6673 h6673 7580527 hp 71 Proven.p71 (by decide) (by decide) (by decide)
    omega
  · have h24337 := closed 8371927 hp 24337 Proven.p24337 (by decide) (by decide)
    have eq := unique 24337 h24337 8371927 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h24421 := closed 8400823 hp 24421 Proven.p24421 (by decide) (by decide)
    have h12211 := closed 24421 h24421 12211 Proven.p12211 (by decide) (by decide)
    have eq := unique 12211 h12211 8400823 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h39667 := closed 8409403 hp 39667 Proven.p39667 (by decide) (by decide)
    have h211 := closed 39667 h39667 211 Proven.p211 (by decide) (by decide)
    have eq := unique 211 h211 8409403 hp 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h211 := closed 8566177 hp 211 Proven.p211 (by decide) (by decide)
    have eq := unique 211 h211 8566177 hp 53 Proven.p53 (by decide) (by decide) (by decide)
    omega
  · have h6007 := closed 9022513 hp 6007 Proven.p6007 (by decide) (by decide)
    have eq := unique 6007 h6007 9022513 hp 751 Proven.p751 (by decide) (by decide) (by decide)
    omega
  · have h6121 := closed 9377371 hp 6121 Proven.p6121 (by decide) (by decide)
    have h3061 := closed 6121 h6121 3061 Proven.p3061 (by decide) (by decide)
    have h1531 := closed 3061 h3061 1531 Proven.p1531 (by decide) (by decide)
    have eq := unique 1531 h1531 9377371 hp 383 Proven.p383 (by decide) (by decide) (by decide)
    omega
  · have h10282417 := closed 3537151447 hp 10282417 Proven.p10282417 (by decide) (by decide)
    have eq := unique 10282417 h10282417 3537151447 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h15184627 := closed 3856895257 hp 15184627 Proven.p15184627 (by decide) (by decide)
    have eq := unique 15184627 h15184627 3856895257 hp 127 Proven.p127 (by decide) (by decide) (by decide)
    omega
  · have h16404757 := closed 5643236407 hp 16404757 Proven.p16404757 (by decide) (by decide)
    have eq := unique 16404757 h16404757 5643236407 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h24412447 := closed 6200761537 hp 24412447 Proven.p24412447 (by decide) (by decide)
    have eq := unique 24412447 h24412447 6200761537 hp 127 Proven.p127 (by decide) (by decide) (by decide)
    omega
  · have h20564833 := closed 7074302551 hp 20564833 Proven.p20564833 (by decide) (by decide)
    have h10282417 := closed 20564833 h20564833 10282417 Proven.p10282417 (by decide) (by decide)
    have eq := unique 10282417 h10282417 7074302551 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h24814093 := closed 8536047991 hp 24814093 Proven.p24814093 (by decide) (by decide)
    have h12407047 := closed 24814093 h24814093 12407047 Proven.p12407047 (by decide) (by decide)
    have eq := unique 12407047 h12407047 8536047991 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h16930829287 := closed 1456051318681 hp 16930829287 Proven.p16930829287 (by decide) (by decide)
    have eq := unique 16930829287 h16930829287 1456051318681 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h50819268607 := closed 4370457100201 hp 50819268607 Proven.p50819268607 (by decide) (by decide)
    have eq := unique 50819268607 h50819268607 4370457100201 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h92341796863 := closed 7941394530217 hp 92341796863 Proven.p92341796863 (by decide) (by decide)
    have eq := unique 92341796863 h92341796863 7941394530217 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
  · have h25610398207 := closed 8809976983207 hp 25610398207 Proven.p25610398207 (by decide) (by decide)
    have eq := unique 25610398207 h25610398207 8809976983207 hp 43 Proven.p43 (by decide) (by decide) (by decide)
    omega
end OMA.Adaptive383
end

section
namespace OMA.CompactOdd.Slim.Content.Shallow
open Finset OMA.Exponent13Sieve.Outer
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def seeds : List (Nat × Nat) := [(191, 295), (257, 296), (281, 0), (317, 297), (383, 25), (563, 298), (761, 299), (1031, 300), (1523, 301), (1697, 303), (2063, 304), (2531, 305), (2543, 306), (3407, 307), (4127, 308), (5051, 309), (5087, 310), (6143, 311), (6791, 312), (9011, 313), (10103, 314), (18047, 315), (20021, 316), (24251, 317), (33023, 318), (40037, 319), (48767, 320), (54101, 321), (54437, 322), (66047, 323), (73013, 324), (80831, 325), (81023, 326), (81371, 327), (81401, 328), (97007, 329), (108203, 330), (109391, 331), (131063, 332), (132071, 333), (144167, 334), (144383, 335), (146021, 336), (146543, 337), (160781, 338), (161543, 339), (180617, 340), (180623, 341), (193757, 342), (195071, 343), (196583, 344), (216401, 345), (218111, 346), (218783, 347)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def seedCheck (v : Nat × Nat) : Bool :=
  let f := (data.row v.2).found
  decide (v.2<data.entries.size ∧ (data.entry v.2).floor=0 ∧ v.1∈f ∧ F⊆f.toFinset) &&
  f.all (fun p => decide (p∈F ∨ p∈(OMA.CompactOdd.AllRoots.fastRules.forces v.1)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seedChecks : seeds.all seedCheck=true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem starting {P : Finset Nat} {a r : Nat} (s : AtSeed P a r)
    (cache : OMA.CompactOdd.AllRoots.fastRules.Sound P) :
    ∃i<data.entries.size, Admissible data i P := by
  have eval : seeds.map Prod.fst = rows := by decide +kernel
  obtain ⟨⟨q,i⟩,mem,rfl⟩ := List.mem_map.mp (eval.symm ▸ s.listed)
  have pass := List.all_eq_true.mp seedChecks _ mem
  obtain ⟨bounds,found⟩ := Bool.and_eq_true_iff.mp pass
  obtain ⟨ib,fl,qi,sf⟩ := of_decide_eq_true bounds
  refine ⟨i,ib,?_,?_,?_⟩
  · intro p pm
    have f := of_decide_eq_true (List.all_eq_true.mp found p (List.mem_toFinset.mp pm))
    exact f.elim (fun h => s.mandatory h) (cache.forces q s.occurs p)
  · intro p hp out
    apply s.residue p hp (fun h => out (sf h))
    intro e
    exact out (e ▸ List.mem_toFinset.mpr qi)
  · intro p hp bound
    have large := (s.inputs.residual.primes p hp).2
    rw [fl] at bound
    omega
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bad_of_seed {P : Finset Nat} {a r : Nat} (s : AtSeed P a r) : ∀p∈P,p∉data.excluded := by
  have excl := OMA.Adaptive383.bad_excluded
    (fun p hp q qp q3 d => s.inputs.closed p hp q ⟨q3,qp,d⟩)
    (fun p hp z hz q qp q3 d => s.inputs.unique p hp z hz q ⟨q3,qp,d⟩)
    (fun p hp => s.avoids p hp)
  have eq : OMA.Adaptive383.bad.keys=data.excluded := by decide +kernel
  exact eq ▸ excl
end OMA.CompactOdd.Slim.Content.Shallow
end

section
namespace OMA.CompactOdd
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem findKey_sound (keys : Array Nat) (p : Nat) (fuel start len i : Nat) (fit : start+len≤keys.size)
    (ok : findKey keys p fuel start len=some i) : i<keys.size ∧ keys[i]?.getD 0=p := by
  induction fuel generalizing start len with
  | zero => simp [findKey] at ok
  | succ f ih =>
    by_cases z : len=0
    · simp [findKey,z] at ok
    · simp only [findKey,z,if_false] at ok
      split at ok
      · rename_i he
        obtain rfl := Option.some.inj ok
        exact ⟨by omega,he.symm⟩
      · split at ok
        · exact ih _ _ (by omega) ok
        · exact ih _ _ (by omega) ok
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem CacheData.locate_sound {d : CacheData} {p i : Nat} (h : d.locate p=some i) :
    i<d.keys.size ∧ d.keys[i]?.getD 0=p :=
  findKey_sound _ _ _ _ _ _ (by simp) h
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem CacheData.sound (d : CacheData) {P : Finset Nat}
    (edges : ∀i<d.keys.size,∀q∈getNums d.keys (d.kids[i]?.getD 0), GoodEdge (d.keys[i]?.getD 0) q ∧ q<d.keys[i]?.getD 0)
    (valid : ∀i<d.keys.size,admissibleCache d.hint d.children (d.keys[i]?.getD 0)=true)
    (closed : ∀p∈P,∀q,GoodEdge p q → q∈P)
    (unique : ∀p∈P,∀q∈P,∀c,GoodEdge p c → c∣q+1 → p=q) : (cachedRules d.hint).Sound P := by
  apply cachedRules_sound _ unique
  apply cache_valid (kids:=d.children) _ _ closed
  · intro p
    cases h : d.locate p with
    | none => simp [admissibleCache,CacheData.hint,CacheData.children,h]
    | some i =>
      obtain ⟨hi,eq⟩ := d.locate_sound h
      exact eq ▸ valid i hi
  · intro p q hq
    cases h : d.locate p with
    | none => simp [CacheData.children,h] at hq
    | some i =>
      obtain ⟨hi,eq⟩ := d.locate_sound h
      simp only [CacheData.children,h] at hq
      exact eq ▸ edges i hi q hq
end OMA.CompactOdd
end

section
namespace OMA.CompactOdd.Slim.Content.Shallow
open OMA.CompactOdd.AllRoots
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def allowed (k : Nat) : Bool :=
  let h := rule k
  h.yesDrop.all (fun q => fastRules.conflicts h.prime q) &&
  h.noDrop.all (fun q => (fastRules.forces q).contains h.prime)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hints_from_cache {P : Finset Nat} (rs : fastRules.Sound P)
    (valid : ∀k<rulesRaw.size,allowed k=true) : ∀k,(rule k).Sound P := by
  intro k
  by_cases hk : k<rulesRaw.size
  · obtain ⟨yes,no⟩ := Bool.and_eq_true_iff.mp (valid k hk)
    exact (rule k).sound_of_rules fastRules rs yes no
  · have empty : rulesRaw[k]?=none := by simp [hk]
    have z1 : (default : HData).yes=0 := rfl
    have z2 : (default : HData).no=0 := rfl
    have e1 : (rule k).yesDrop=[] := by
      simp only [rule,empty,Option.getD_none,z1,vals]
      rfl
    have e2 : (rule k).noDrop=[] := by
      simp only [rule,empty,Option.getD_none,z2,vals]
      rfl
    exact ⟨fun _ hp => by simp [e1] at hp,fun _ hp => by simp [e2] at hp⟩
end OMA.CompactOdd.Slim.Content.Shallow
end

section
namespace OMA.CompactOdd.Slim.Content.Shallow
open Finset OMA.CompactOdd.AllRoots
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
structure Finished : Prop where
  edge : ∀i<cacheData.keys.size,∀q∈getNums cacheData.keys (cacheData.kids[i]?.getD 0),
    GoodEdge (cacheData.keys[i]?.getD 0) q ∧ q<cacheData.keys[i]?.getD 0
  nodes : ∀i<cacheData.keys.size,admissibleCache cacheData.hint cacheData.children (cacheData.keys[i]?.getD 0)=true
  hints : ∀k<rulesRaw.size,allowed k=true
  coverage : ∀i<data.entries.size, data.covered i=true
  tree : ∀i<data.entries.size,
    start i=true ∧ 0<(tab i).blocks.size ∧ ∀k<(tab i).blocks.size, run i k=true
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem original_bound (done : Finished)
    (forced : ∀n : Nat, Erdos1052.IsUnitaryPerfect n →
      (∀p : Nat,p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) → n.factorization 3=13 →
      ¬23∣n → ¬31∣n → 11∣n ∧ 43∣n ∧ 47∣n ∧ 53∣n ∧ 71∣n) :
  ∃ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
    (∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3) →
    n.factorization 3 = 13 →
    padicValNat 2 n % 2 = 1 →
    262 ≤ padicValNat 2 n →
    (∀ d, 1 ≤ d → d ≤ 400 → d ∉ ({1,3,5,7,8,269,353,383} : Finset ℕ) →
      padicValNat 2 n % (2 * d) ≠ d) →
    (((padicValNat 2 n).primeFactors.filter (fun p => p % 3 = 2)).card ≤ 8) →
    ¬23∣n → ¬31∣n → (∃ r : ℕ, RootProperty n r ∧ r≤220199 ∧ (r+1).factorization 3=1 ∧
      (∀q : ℕ,RootProperty n q → q=r)) → padicValNat 2 n ≤ A := by
  refine ⟨0,?_⟩
  intro n hn one he _ lo _ _ h23 h31 optional
  obtain ⟨P,r,s⟩ := actual_to_seeds hn one he lo h23 h31 (forced n hn one he h23 h31) optional
  have cache : fastRules.Sound P := cacheData.sound done.edge done.nodes s.inputs.closed s.inputs.unique
  obtain ⟨i,bound,adm⟩ := starting s cache
  exact False.elim (excludes s.inputs (bad_of_seed s) done.coverage
    (hints_from_cache cache done.hints) done.tree i bound adm)
end OMA.CompactOdd.Slim.Content.Shallow
end
theorem OMA.CompactOdd.finite_implies_registered (done : OMA.CompactOdd.Slim.Content.Shallow.Finished) : OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H1_R2.H2 := by
  apply OMA.CompactOdd.Slim.Content.Shallow.original_bound done
  intro n hn unique he h23 h31
  obtain ⟨⟨d11,ds⟩,_⟩ := OMA.ChainCertificate.charged_bound_and_support hn unique he
  obtain ⟨d43,d47,d53,d71,_,_⟩ := (ds.resolve_left h23).resolve_left h31
  exact ⟨d11,d43,d47,d53,d71⟩

namespace OMA.CompactOdd
open OMA.AnchorPrime

structure PrimeRow where
  p : Nat
  g : Nat
  factors : List Nat

def PrimeRow.valid (pool : List Nat) (r : PrimeRow) : Bool :=
  let p := r.p
  decide (1<p ∧ p<2^48 ∧ p-1=r.factors.prod) &&
    r.factors.all (fun q => decide (q<p ∧ q∈pool)) &&
    decide (binary 48 r.g (p-1) p=1) &&
    r.factors.all (fun q => decide (binary 48 r.g ((p-1)/q) p≠1))

theorem primeRows_sound (rows : List PrimeRow) (ok : rows.all (PrimeRow.valid (rows.map PrimeRow.p))=true) :
    ∀ p∈rows.map PrimeRow.p, Nat.Prime p := by
  intro p
  induction p using Nat.strong_induction_on with
  | h p ih =>
    intro m
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp m
    have pass := List.all_eq_true.mp ok r hr
    simp only [PrimeRow.valid,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at pass
    obtain ⟨⟨⟨⟨one,small,sp⟩,kids⟩,whole⟩,parts⟩ := pass
    exact pratt r.p r.g r.factors one small sp (fun q h => ih q (kids q h).1 (kids q h).2)
      whole (List.all_eq_true.mpr (fun q h => decide_eq_true (parts q h)))

end OMA.CompactOdd

namespace OMA.CompactOdd
/-- Check an arbitrary contiguous interval without constructing a list of indices. -/
def interval (f : Nat → Bool) : Nat → Nat → Bool
  | 0,_ => true
  | k+1,lo => f lo && interval f k (lo+1)

theorem interval_get {f : Nat → Bool} {k lo i : Nat}
    (check : interval f k lo=true) (lower : lo ≤ i) (upper : i < lo+k) : f i=true := by
  induction k generalizing lo with
  | zero => omega
  | succ k ih =>
    obtain ⟨here,later⟩ := Bool.and_eq_true_iff.mp check
    by_cases eq : i=lo
    · exact eq ▸ here
    · exact ih later (by omega) (by omega)

theorem interval_join {f : Nat → Bool} {a b lo : Nat}
    (l : interval f a lo=true) (r : interval f b (lo+a)=true) :
    interval f (a+b) lo=true := by
  induction a generalizing lo with
  | zero => simpa [interval] using r
  | succ a ih =>
    obtain ⟨one,rest⟩ := Bool.and_eq_true_iff.mp l
    rw [Nat.succ_add,interval,Bool.and_eq_true_iff]
    exact ⟨one,ih rest (by simpa only [Nat.succ_add, Nat.add_succ] using r)⟩

namespace Slim.Content.Shallow
open OMA.CompactOdd.AllRoots
def checkCache (i : Nat) := admissibleCache cacheData.hint cacheData.children (cacheData.keys[i]?.getD 0)
end Slim.Content.Shallow
end OMA.CompactOdd


namespace OMA.CompactOdd.AllRoots
set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
def primeRows : List PrimeRow := [
⟨2,1,[]⟩,
⟨3,2,[2]⟩,
⟨5,2,[2, 2]⟩,
⟨7,3,[2, 3]⟩,
⟨11,2,[2, 5]⟩,
⟨13,2,[2, 2, 3]⟩,
⟨17,3,[2, 2, 2, 2]⟩,
⟨19,2,[2, 3, 3]⟩,
⟨23,5,[2, 11]⟩,
⟨29,2,[2, 2, 7]⟩,
⟨31,3,[2, 3, 5]⟩,
⟨37,2,[2, 2, 3, 3]⟩,
⟨41,6,[2, 2, 2, 5]⟩,
⟨43,3,[2, 3, 7]⟩,
⟨47,5,[2, 23]⟩,
⟨53,2,[2, 2, 13]⟩,
⟨59,2,[2, 29]⟩,
⟨61,2,[2, 2, 3, 5]⟩,
⟨67,2,[2, 3, 11]⟩,
⟨71,7,[2, 5, 7]⟩,
⟨73,5,[2, 2, 2, 3, 3]⟩,
⟨79,3,[2, 3, 13]⟩,
⟨83,2,[2, 41]⟩,
⟨89,3,[2, 2, 2, 11]⟩,
⟨97,5,[2, 2, 2, 2, 2, 3]⟩,
⟨101,2,[2, 2, 5, 5]⟩,
⟨103,5,[2, 3, 17]⟩,
⟨107,2,[2, 53]⟩,
⟨109,6,[2, 2, 3, 3, 3]⟩,
⟨113,3,[2, 2, 2, 2, 7]⟩,
⟨127,3,[2, 3, 3, 7]⟩,
⟨131,2,[2, 5, 13]⟩,
⟨137,3,[2, 2, 2, 17]⟩,
⟨139,2,[2, 3, 23]⟩,
⟨149,2,[2, 2, 37]⟩,
⟨151,6,[2, 3, 5, 5]⟩,
⟨157,5,[2, 2, 3, 13]⟩,
⟨163,2,[2, 3, 3, 3, 3]⟩,
⟨167,5,[2, 83]⟩,
⟨173,2,[2, 2, 43]⟩,
⟨179,2,[2, 89]⟩,
⟨181,2,[2, 2, 3, 3, 5]⟩,
⟨191,19,[2, 5, 19]⟩,
⟨193,5,[2, 2, 2, 2, 2, 2, 3]⟩,
⟨197,2,[2, 2, 7, 7]⟩,
⟨199,3,[2, 3, 3, 11]⟩,
⟨211,2,[2, 3, 5, 7]⟩,
⟨223,3,[2, 3, 37]⟩,
⟨227,2,[2, 113]⟩,
⟨229,6,[2, 2, 3, 19]⟩,
⟨233,3,[2, 2, 2, 29]⟩,
⟨239,7,[2, 7, 17]⟩,
⟨241,7,[2, 2, 2, 2, 3, 5]⟩,
⟨251,6,[2, 5, 5, 5]⟩,
⟨257,3,[2, 2, 2, 2, 2, 2, 2, 2]⟩,
⟨263,5,[2, 131]⟩,
⟨271,6,[2, 3, 3, 3, 5]⟩,
⟨277,5,[2, 2, 3, 23]⟩,
⟨281,3,[2, 2, 2, 5, 7]⟩,
⟨283,3,[2, 3, 47]⟩,
⟨293,2,[2, 2, 73]⟩,
⟨307,5,[2, 3, 3, 17]⟩,
⟨313,10,[2, 2, 2, 3, 13]⟩,
⟨317,2,[2, 2, 79]⟩,
⟨331,3,[2, 3, 5, 11]⟩,
⟨337,10,[2, 2, 2, 2, 3, 7]⟩,
⟨359,7,[2, 179]⟩,
⟨373,2,[2, 2, 3, 31]⟩,
⟨379,2,[2, 3, 3, 3, 7]⟩,
⟨383,5,[2, 191]⟩,
⟨389,2,[2, 2, 97]⟩,
⟨401,3,[2, 2, 2, 2, 5, 5]⟩,
⟨419,2,[2, 11, 19]⟩,
⟨421,2,[2, 2, 3, 5, 7]⟩,
⟨433,5,[2, 2, 2, 2, 3, 3, 3]⟩,
⟨443,2,[2, 13, 17]⟩,
⟨503,5,[2, 251]⟩,
⟨521,3,[2, 2, 2, 5, 13]⟩,
⟨523,2,[2, 3, 3, 29]⟩,
⟨541,2,[2, 2, 3, 3, 3, 5]⟩,
⟨563,2,[2, 281]⟩,
⟨569,3,[2, 2, 2, 71]⟩,
⟨587,2,[2, 293]⟩,
⟨593,3,[2, 2, 2, 2, 37]⟩,
⟨599,7,[2, 13, 23]⟩,
⟨601,7,[2, 2, 2, 3, 5, 5]⟩,
⟨613,2,[2, 2, 3, 3, 17]⟩,
⟨641,3,[2, 2, 2, 2, 2, 2, 2, 5]⟩,
⟨647,5,[2, 17, 19]⟩,
⟨701,2,[2, 2, 5, 5, 7]⟩,
⟨709,2,[2, 2, 3, 59]⟩,
⟨719,11,[2, 359]⟩,
⟨727,5,[2, 3, 11, 11]⟩,
⟨751,3,[2, 3, 5, 5, 5]⟩,
⟨757,2,[2, 2, 3, 3, 3, 7]⟩,
⟨761,6,[2, 2, 2, 5, 19]⟩,
⟨769,11,[2, 2, 2, 2, 2, 2, 2, 2, 3]⟩,
⟨797,2,[2, 2, 199]⟩,
⟨811,3,[2, 3, 3, 3, 3, 5]⟩,
⟨823,3,[2, 3, 137]⟩,
⟨853,2,[2, 2, 3, 71]⟩,
⟨859,2,[2, 3, 11, 13]⟩,
⟨929,3,[2, 2, 2, 2, 2, 29]⟩,
⟨971,6,[2, 5, 97]⟩,
⟨977,3,[2, 2, 2, 2, 61]⟩,
⟨1031,14,[2, 5, 103]⟩,
⟨1049,3,[2, 2, 2, 131]⟩,
⟨1123,2,[2, 3, 11, 17]⟩,
⟨1163,5,[2, 7, 83]⟩,
⟨1187,2,[2, 593]⟩,
⟨1217,3,[2, 2, 2, 2, 2, 2, 19]⟩,
⟨1223,5,[2, 13, 47]⟩,
⟨1229,2,[2, 2, 307]⟩,
⟨1283,2,[2, 641]⟩,
⟨1289,6,[2, 2, 2, 7, 23]⟩,
⟨1297,10,[2, 2, 2, 2, 3, 3, 3, 3]⟩,
⟨1321,13,[2, 2, 2, 3, 5, 11]⟩,
⟨1373,2,[2, 2, 7, 7, 7]⟩,
⟨1399,13,[2, 3, 233]⟩,
⟨1409,3,[2, 2, 2, 2, 2, 2, 2, 11]⟩,
⟨1447,3,[2, 3, 241]⟩,
⟨1483,2,[2, 3, 13, 19]⟩,
⟨1493,2,[2, 2, 373]⟩,
⟨1499,2,[2, 7, 107]⟩,
⟨1511,11,[2, 5, 151]⟩,
⟨1523,2,[2, 761]⟩,
⟨1531,2,[2, 3, 3, 5, 17]⟩,
⟨1543,5,[2, 3, 257]⟩,
⟨1567,3,[2, 3, 3, 3, 29]⟩,
⟨1579,3,[2, 3, 263]⟩,
⟨1607,5,[2, 11, 73]⟩,
⟨1669,2,[2, 2, 3, 139]⟩,
⟨1787,2,[2, 19, 47]⟩,
⟨1879,6,[2, 3, 313]⟩,
⟨1913,3,[2, 2, 2, 239]⟩,
⟨1987,2,[2, 3, 331]⟩,
⟨2003,5,[2, 7, 11, 13]⟩,
⟨2063,5,[2, 1031]⟩,
⟨2081,3,[2, 2, 2, 2, 2, 5, 13]⟩,
⟨2087,5,[2, 7, 149]⟩,
⟨2143,3,[2, 3, 3, 7, 17]⟩,
⟨2179,7,[2, 3, 3, 11, 11]⟩,
⟨2251,7,[2, 3, 3, 5, 5, 5]⟩,
⟨2287,19,[2, 3, 3, 127]⟩,
⟨2351,13,[2, 5, 5, 47]⟩,
⟨2371,2,[2, 3, 5, 79]⟩,
⟨2411,6,[2, 5, 241]⟩,
⟨2543,5,[2, 31, 41]⟩,
⟨2549,2,[2, 2, 7, 7, 13]⟩,
⟨2551,6,[2, 3, 5, 5, 17]⟩,
⟨2683,2,[2, 3, 3, 149]⟩,
⟨2689,19,[2, 2, 2, 2, 2, 2, 2, 3, 7]⟩,
⟨2699,2,[2, 19, 71]⟩,
⟨2741,2,[2, 2, 5, 137]⟩,
⟨2833,5,[2, 2, 2, 2, 3, 59]⟩,
⟨2837,2,[2, 2, 709]⟩,
⟨3023,5,[2, 1511]⟩,
⟨3049,11,[2, 2, 2, 3, 127]⟩,
⟨3061,6,[2, 2, 3, 3, 5, 17]⟩,
⟨3181,7,[2, 2, 3, 5, 53]⟩,
⟨3187,2,[2, 3, 3, 3, 59]⟩,
⟨3391,3,[2, 3, 5, 113]⟩,
⟨3407,5,[2, 13, 131]⟩,
⟨3821,3,[2, 2, 5, 191]⟩,
⟨4111,12,[2, 3, 5, 137]⟩,
⟨4397,2,[2, 2, 7, 157]⟩,
⟨4783,6,[2, 3, 797]⟩,
⟨4973,2,[2, 2, 11, 113]⟩,
⟨5087,5,[2, 2543]⟩,
⟨5101,6,[2, 2, 3, 5, 5, 17]⟩,
⟨5413,5,[2, 2, 3, 11, 41]⟩,
⟨5503,3,[2, 3, 7, 131]⟩,
⟨5669,3,[2, 2, 13, 109]⟩,
⟨5849,3,[2, 2, 2, 17, 43]⟩,
⟨6007,3,[2, 3, 7, 11, 13]⟩,
⟨6011,2,[2, 5, 601]⟩,
⟨6067,2,[2, 3, 3, 337]⟩,
⟨6091,7,[2, 3, 5, 7, 29]⟩,
⟨6121,7,[2, 2, 2, 3, 3, 5, 17]⟩,
⟨6143,5,[2, 37, 83]⟩,
⟨6269,2,[2, 2, 1567]⟩,
⟨6491,2,[2, 5, 11, 59]⟩,
⟨6637,2,[2, 2, 3, 7, 79]⟩,
⟨6673,5,[2, 2, 2, 2, 3, 139]⟩,
⟨6781,2,[2, 2, 3, 5, 113]⟩,
⟨6959,7,[2, 7, 7, 71]⟩,
⟨6967,5,[2, 3, 3, 3, 3, 43]⟩,
⟨7043,2,[2, 7, 503]⟩,
⟨7229,2,[2, 2, 13, 139]⟩,
⟨7253,2,[2, 2, 7, 7, 37]⟩,
⟨7393,5,[2, 2, 2, 2, 2, 3, 7, 11]⟩,
⟨7643,2,[2, 3821]⟩,
⟨8081,3,[2, 2, 2, 2, 5, 101]⟩,
⟨8191,17,[2, 3, 3, 5, 7, 13]⟩,
⟨8231,11,[2, 5, 823]⟩,
⟨8363,2,[2, 37, 113]⟩,
⟨8581,6,[2, 2, 3, 5, 11, 13]⟩,
⟨8681,15,[2, 2, 2, 5, 7, 31]⟩,
⟨8737,5,[2, 2, 2, 2, 2, 3, 7, 13]⟩,
⟨9007,3,[2, 3, 19, 79]⟩,
⟨9871,3,[2, 3, 5, 7, 47]⟩,
⟨10037,2,[2, 2, 13, 193]⟩,
⟨10313,3,[2, 2, 2, 1289]⟩,
⟨10733,2,[2, 2, 2683]⟩,
⟨11149,10,[2, 2, 3, 929]⟩,
⟨11699,2,[2, 5849]⟩,
⟨11801,3,[2, 2, 2, 5, 5, 59]⟩,
⟨12097,5,[2, 2, 2, 2, 2, 2, 3, 3, 3, 7]⟩,
⟨12211,2,[2, 3, 5, 11, 37]⟩,
⟨12241,7,[2, 2, 2, 2, 3, 3, 5, 17]⟩,
⟨12539,2,[2, 6269]⟩,
⟨12601,11,[2, 2, 2, 3, 3, 5, 5, 7]⟩,
⟨12983,5,[2, 6491]⟩,
⟨13567,3,[2, 3, 7, 17, 19]⟩,
⟨13627,2,[2, 3, 3, 757]⟩,
⟨13723,2,[2, 3, 2287]⟩,
⟨14519,13,[2, 7, 17, 61]⟩,
⟨14621,2,[2, 2, 5, 17, 43]⟩,
⟨15287,5,[2, 7643]⟩,
⟨15377,3,[2, 2, 2, 2, 31, 31]⟩,
⟨15887,5,[2, 13, 13, 47]⟩,
⟨16381,2,[2, 2, 3, 3, 5, 7, 13]⟩,
⟨16447,3,[2, 3, 2741]⟩,
⟨17713,7,[2, 2, 2, 2, 3, 3, 3, 41]⟩,
⟨18041,3,[2, 2, 2, 5, 11, 41]⟩,
⟨18097,5,[2, 2, 2, 2, 3, 13, 29]⟩,
⟨18701,2,[2, 2, 5, 5, 11, 17]⟩,
⟨19087,19,[2, 3, 3181]⟩,
⟨19289,3,[2, 2, 2, 2411]⟩,
⟨19571,2,[2, 5, 19, 103]⟩,
⟨19927,6,[2, 3, 3, 3, 3, 3, 41]⟩,
⟨20029,2,[2, 2, 3, 1669]⟩,
⟨20347,3,[2, 3, 3391]⟩,
⟨20393,3,[2, 2, 2, 2549]⟩,
⟨21817,7,[2, 2, 2, 3, 3, 3, 101]⟩,
⟨21977,3,[2, 2, 2, 41, 67]⟩,
⟨23399,17,[2, 11699]⟩,
⟨23609,6,[2, 2, 2, 13, 227]⟩,
⟨23957,2,[2, 2, 53, 113]⟩,
⟨24251,6,[2, 5, 5, 5, 97]⟩,
⟨24337,5,[2, 2, 2, 2, 3, 3, 13, 13]⟩,
⟨24421,7,[2, 2, 3, 5, 11, 37]⟩,
⟨24481,11,[2, 2, 2, 2, 2, 3, 3, 5, 17]⟩,
⟨24821,2,[2, 2, 5, 17, 73]⟩,
⟨26317,6,[2, 2, 3, 3, 17, 43]⟩,
⟨26669,2,[2, 2, 59, 113]⟩,
⟨27799,7,[2, 3, 41, 113]⟩,
⟨30103,3,[2, 3, 29, 173]⟩,
⟨33599,11,[2, 107, 157]⟩,
⟨35051,2,[2, 5, 5, 701]⟩,
⟨36067,5,[2, 3, 6011]⟩,
⟨36791,17,[2, 5, 13, 283]⟩,
⟨39667,3,[2, 3, 11, 601]⟩,
⟨39901,2,[2, 2, 3, 5, 5, 7, 19]⟩,
⟨42571,2,[2, 3, 3, 5, 11, 43]⟩,
⟨45943,6,[2, 3, 13, 19, 31]⟩,
⟨48673,15,[2, 2, 2, 2, 2, 3, 3, 13, 13]⟩,
⟨48847,3,[2, 3, 7, 1163]⟩,
⟨48991,6,[2, 3, 5, 23, 71]⟩,
⟨53593,5,[2, 2, 2, 3, 7, 11, 29]⟩,
⟨53887,3,[2, 3, 7, 1283]⟩,
⟨55331,2,[2, 5, 11, 503]⟩,
⟨55763,2,[2, 7, 7, 569]⟩,
⟨57037,5,[2, 2, 3, 7, 7, 97]⟩,
⟨60223,3,[2, 3, 10037]⟩,
⟨63617,3,[2, 2, 2, 2, 2, 2, 2, 7, 71]⟩,
⟨65789,2,[2, 2, 16447]⟩,
⟨68477,2,[2, 2, 17, 19, 53]⟩,
⟨69623,5,[2, 7, 4973]⟩,
⟨70451,6,[2, 5, 5, 1409]⟩,
⟨71881,7,[2, 2, 2, 3, 5, 599]⟩,
⟨75307,3,[2, 3, 7, 11, 163]⟩,
⟨79147,2,[2, 3, 3, 4397]⟩,
⟨79333,5,[2, 2, 3, 11, 601]⟩,
⟨85447,3,[2, 3, 3, 47, 101]⟩,
⟨90127,3,[2, 3, 3, 3, 1669]⟩,
⟨97687,5,[2, 3, 3, 3, 3, 3, 3, 67]⟩,
⟨106783,5,[2, 3, 13, 37, 37]⟩,
⟨107773,2,[2, 2, 3, 7, 1283]⟩,
⟨116969,3,[2, 2, 2, 14621]⟩,
⟨119563,2,[2, 3, 19927]⟩,
⟨125813,2,[2, 2, 71, 443]⟩,
⟨128341,2,[2, 2, 3, 3, 5, 23, 31]⟩,
⟨130261,7,[2, 2, 3, 5, 13, 167]⟩,
⟨131071,3,[2, 3, 5, 17, 257]⟩,
⟨134951,11,[2, 5, 5, 2699]⟩,
⟨139387,2,[2, 3, 13, 1787]⟩,
⟨143743,3,[2, 3, 23957]⟩,
⟨144271,12,[2, 3, 3, 5, 7, 229]⟩,
⟨144383,5,[2, 7, 10313]⟩,
⟨162391,6,[2, 3, 5, 5413]⟩,
⟨180617,3,[2, 2, 2, 107, 211]⟩,
⟨182011,3,[2, 3, 5, 6067]⟩,
⟨190753,10,[2, 2, 2, 2, 2, 3, 1987]⟩,
⟨191657,3,[2, 2, 2, 23957]⟩,
⟨193877,2,[2, 2, 19, 2551]⟩,
⟨194911,6,[2, 3, 5, 73, 89]⟩,
⟨195967,5,[2, 3, 3, 3, 19, 191]⟩,
⟨216991,6,[2, 3, 3, 5, 2411]⟩,
⟨217163,2,[2, 11, 9871]⟩,
⟨237163,2,[2, 3, 29, 29, 47]⟩,
⟨240007,10,[2, 3, 13, 17, 181]⟩,
⟨262111,13,[2, 3, 5, 8737]⟩,
⟨271969,14,[2, 2, 2, 2, 2, 3, 2833]⟩,
⟨276917,2,[2, 2, 107, 647]⟩,
⟨304457,3,[2, 2, 2, 19, 2003]⟩,
⟨324781,2,[2, 2, 3, 5, 5413]⟩,
⟨335893,2,[2, 2, 3, 23, 1217]⟩,
⟨344917,15,[2, 2, 3, 3, 11, 13, 67]⟩,
⟨390751,3,[2, 3, 5, 5, 5, 521]⟩,
⟨391711,11,[2, 3, 5, 11, 1187]⟩,
⟨422707,2,[2, 3, 70451]⟩,
⟨433981,10,[2, 2, 3, 3, 5, 2411]⟩,
⟨524221,2,[2, 2, 3, 5, 8737]⟩,
⟨524287,3,[2, 3, 3, 3, 7, 19, 73]⟩,
⟨547817,3,[2, 2, 2, 68477]⟩,
⟨557537,3,[2, 2, 2, 2, 2, 7, 19, 131]⟩,
⟨579583,5,[2, 3, 3, 3, 10733]⟩,
⟨602047,5,[2, 3, 3, 3, 11149]⟩,
⟨648931,3,[2, 3, 5, 97, 223]⟩,
⟨692539,2,[2, 3, 7, 11, 1499]⟩,
⟨699007,5,[2, 3, 7, 11, 17, 89]⟩,
⟨754211,2,[2, 5, 199, 379]⟩,
⟨769429,2,[2, 2, 3, 3, 11, 29, 67]⟩,
⟨770047,29,[2, 3, 128341]⟩,
⟨781567,21,[2, 3, 130261]⟩,
⟨783421,2,[2, 2, 3, 5, 11, 1187]⟩,
⟨862207,3,[2, 3, 17, 79, 107]⟩,
⟨903143,5,[2, 17, 101, 263]⟩,
⟨956503,3,[2, 3, 3, 3, 17713]⟩,
⟨1026667,2,[2, 3, 3, 57037]⟩,
⟨1048447,5,[2, 3, 3, 7, 53, 157]⟩,
⟨1048573,2,[2, 2, 3, 3, 3, 7, 19, 73]⟩,
⟨1140967,3,[2, 3, 3, 3, 3, 7043]⟩,
⟨1145107,2,[2, 3, 3, 63617]⟩,
⟨1149943,3,[2, 3, 191657]⟩,
⟨1163263,3,[2, 3, 193877]⟩,
⟨1198451,2,[2, 5, 5, 11, 2179]⟩,
⟨1269343,5,[2, 3, 3, 97, 727]⟩,
⟨1274509,6,[2, 2, 3, 3, 3, 11801]⟩,
⟨1342423,3,[2, 3, 3, 17, 41, 107]⟩,
⟨1367153,3,[2, 2, 2, 2, 85447]⟩,
⟨1397761,11,[2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 5, 7, 13]⟩,
⟨1499963,2,[2, 113, 6637]⟩,
⟨1661503,3,[2, 3, 276917]⟩,
⟨1724413,5,[2, 2, 3, 17, 79, 107]⟩,
⟨1728511,6,[2, 3, 5, 7, 8231]⟩,
⟨1839377,3,[2, 2, 2, 2, 7, 11, 1493]⟩,
⟨2069503,3,[2, 3, 344917]⟩,
⟨2096893,2,[2, 2, 3, 3, 7, 53, 157]⟩,
⟨2240197,5,[2, 2, 3, 7, 26669]⟩,
⟨2257193,3,[2, 2, 2, 7, 17, 2371]⟩,
⟨2304541,2,[2, 2, 3, 3, 5, 7, 31, 59]⟩,
⟨2396903,5,[2, 1198451]⟩,
⟨2520797,2,[2, 2, 29, 31, 701]⟩,
⟨2529367,5,[2, 3, 7, 60223]⟩,
⟨2734307,2,[2, 1367153]⟩,
⟨2795521,37,[2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 5, 7, 13]⟩,
⟨3077717,2,[2, 2, 769429]⟩,
⟨3135487,3,[2, 3, 263, 1987]⟩,
⟨3399961,13,[2, 2, 2, 3, 5, 29, 977]⟩,
⟨3411361,11,[2, 2, 2, 2, 2, 3, 3, 5, 23, 103]⟩,
⟨3448831,6,[2, 3, 5, 7, 11, 1493]⟩,
⟨3472771,7,[2, 3, 5, 7, 23, 719]⟩,
⟨4194271,6,[2, 3, 3, 5, 29, 1607]⟩,
⟨4460297,3,[2, 2, 2, 557537]⟩,
⟨4598161,11,[2, 2, 2, 2, 3, 5, 7, 7, 17, 23]⟩,
⟨4600447,5,[2, 3, 41, 18701]⟩,
⟨4609081,23,[2, 2, 2, 3, 3, 5, 7, 31, 59]⟩,
⟨4634281,13,[2, 2, 2, 3, 3, 3, 5, 7, 613]⟩,
⟨4636663,19,[2, 3, 23, 33599]⟩,
⟨5058733,2,[2, 2, 3, 7, 60223]⟩,
⟨5591041,37,[2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 5, 7, 13]⟩,
⟨6152191,11,[2, 3, 5, 11, 103, 181]⟩,
⟨6521561,6,[2, 2, 2, 5, 19, 8581]⟩,
⟨6782057,3,[2, 2, 2, 23, 29, 31, 41]⟩,
⟨7817869,6,[2, 2, 3, 3, 217163]⟩,
⟨9199543,5,[2, 3, 11, 139387]⟩,
⟨9233407,3,[2, 3, 3, 3, 7, 13, 1879]⟩,
⟨9814289,6,[2, 2, 2, 2, 11, 55763]⟩,
⟨10282417,5,[2, 2, 2, 2, 3, 17, 12601]⟩,
⟨11184127,6,[2, 3, 257, 7253]⟩,
⟨11258047,3,[2, 3, 3, 17, 36791]⟩,
⟨11538953,3,[2, 2, 2, 1031, 1399]⟩,
⟨12407047,6,[2, 3, 769, 2689]⟩,
⟨13424231,13,[2, 5, 1342423]⟩,
⟨15027697,5,[2, 2, 2, 2, 3, 3, 79, 1321]⟩,
⟨16777183,3,[2, 3, 223, 12539]⟩,
⟨18466303,3,[2, 3, 3077717]⟩,
⟨20564833,10,[2, 2, 2, 2, 2, 3, 17, 12601]⟩,
⟨22368223,3,[2, 3, 3, 29, 73, 587]⟩,
⟨22368253,2,[2, 2, 3, 257, 7253]⟩,
⟨24814093,2,[2, 2, 3, 769, 2689]⟩,
⟨25083391,3,[2, 3, 5, 41, 20393]⟩,
⟨26663183,5,[2, 7, 13, 43, 3407]⟩,
⟨27286201,7,[2, 2, 2, 3, 3, 3, 5, 5, 31, 163]⟩,
⟨31614559,3,[2, 3, 23, 193, 1187]⟩,
⟨32393873,3,[2, 2, 2, 2, 7, 223, 1297]⟩,
⟨33554167,3,[2, 3, 239, 23399]⟩,
⟨35272561,31,[2, 2, 2, 2, 3, 5, 47, 53, 59]⟩,
⟨37224163,3,[2, 3, 3, 59, 35051]⟩,
⟨45032189,2,[2, 2, 11258047]⟩,
⟨49209343,3,[2, 3, 7, 13, 90127]⟩,
⟨49217527,5,[2, 3, 3, 2734307]⟩,
⟨49451767,3,[2, 3, 7, 13, 13, 6967]⟩,
⟨49628191,6,[2, 3, 5, 19, 83, 1049]⟩,
⟨49632217,5,[2, 2, 2, 3, 59, 35051]⟩,
⟨54172633,5,[2, 2, 2, 3, 2257193]⟩,
⟨55181311,6,[2, 3, 5, 1839377]⟩,
⟨55220107,2,[2, 3, 59, 389, 401]⟩,
⟨67108351,6,[2, 3, 5, 5, 17, 26317]⟩,
⟨67412647,3,[2, 3, 3, 7, 19, 29, 971]⟩,
⟨68694211,3,[2, 3, 3, 3, 5, 13, 19571]⟩,
⟨73570591,6,[2, 3, 3, 5, 541, 1511]⟩,
⟨74148511,3,[2, 3, 5, 137, 18041]⟩,
⟨80939743,5,[2, 3, 13, 503, 2063]⟩,
⟨89456671,15,[2, 3, 3, 3, 5, 41, 8081]⟩,
⟨90166183,5,[2, 3, 15027697]⟩,
⟨97084271,7,[2, 5, 83, 116969]⟩,
⟨98435053,5,[2, 2, 3, 3, 2734307]⟩,
⟨100335583,21,[2, 3, 3, 67, 271, 307]⟩,
⟨109758463,3,[2, 3, 11, 67, 24821]⟩,
⟨127259749,2,[2, 2, 3, 3, 3, 3, 7, 11, 5101]⟩,
⟨130042153,7,[2, 2, 2, 3, 3, 3, 602047]⟩,
⟨148296991,3,[2, 3, 5, 71, 69623]⟩,
⟨196870111,6,[2, 3, 5, 23, 41, 6959]⟩,
⟨199102471,6,[2, 3, 5, 7, 17, 43, 1297]⟩,
⟨199340671,6,[2, 3, 5, 101, 65789]⟩,
⟨220725247,3,[2, 3, 7, 17, 97, 3187]⟩,
⟨288124583,5,[2, 1913, 75307]⟩,
⟨294428671,3,[2, 3, 5, 9814289]⟩,
⟨297758947,2,[2, 3, 163, 304457]⟩,
⟨297793303,3,[2, 3, 49632217]⟩,
⟨397025527,13,[2, 3, 197, 335893]⟩,
⟨529000447,6,[2, 3, 13, 6782057]⟩,
⟨529367317,2,[2, 2, 3, 2287, 19289]⟩,
⟨529367381,2,[2, 2, 5, 3049, 8681]⟩,
⟨532610821,6,[2, 2, 3, 3, 5, 7, 422707]⟩,
⟨536866807,3,[2, 3, 7, 47, 271969]⟩,
⟨590938111,3,[2, 3, 3, 5, 7, 61, 15377]⟩,
⟨593080321,17,[2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 5, 7, 7, 197]⟩,
⟨641065259,2,[2, 41, 7817869]⟩,
⟨642352537,5,[2, 2, 2, 3, 3, 7, 1274509]⟩,
⟨794056831,3,[2, 3, 5, 7, 23, 29, 5669]⟩,
⟨802668511,3,[2, 3, 3, 5, 7, 7, 182011]⟩,
⟨887343103,5,[2, 3, 3, 29, 37, 45943]⟩,
⟨971816191,6,[2, 3, 5, 32393873]⟩,
⟨979450111,3,[2, 3, 3, 3, 5, 1543, 2351]⟩,
⟨1049719261,2,[2, 2, 3, 5, 83, 101, 2087]⟩,
⟨1059584671,6,[2, 3, 3, 5, 17, 692539]⟩,
⟨1078411903,3,[2, 3, 23, 331, 23609]⟩,
⟨1315910377,5,[2, 2, 2, 3, 3, 11, 1661503]⟩,
⟨1436680171,2,[2, 3, 3, 5, 797, 20029]⟩,
⟨1574961151,3,[2, 3, 5, 5, 7, 1499963]⟩,
⟨1577046271,6,[2, 3, 5, 53, 811, 1223]⟩,
⟨1588102111,3,[2, 3, 3, 5, 7, 2520797]⟩,
⟨1760821471,3,[2, 3, 3, 3, 5, 6521561]⟩,
⟨2382060223,3,[2, 3, 3, 37, 1669, 2143]⟩,
⟨2735550757,2,[2, 2, 3, 3, 4783, 15887]⟩,
⟨2872883791,3,[2, 3, 3, 5, 7, 19, 240007]⟩,
⟨2885156863,5,[2, 3, 7, 68694211]⟩,
⟨3154092541,2,[2, 2, 3, 5, 53, 811, 1223]⟩,
⟨3154110403,2,[2, 3, 17, 41, 754211]⟩,
⟨3176203903,5,[2, 3, 529367317]⟩,
⟨3176204221,6,[2, 2, 3, 3, 5, 7, 2520797]⟩,
⟨3176204287,3,[2, 3, 529367381]⟩,
⟨3561913231,6,[2, 3, 5, 53, 2240197]⟩,
⟨3652880173,5,[2, 2, 3, 127, 2396903]⟩,
⟨4232707321,7,[2, 2, 2, 3, 5, 35272561]⟩,
⟨4727500831,3,[2, 3, 3, 5, 13, 29, 277, 503]⟩,
⟨6298784017,5,[2, 2, 2, 2, 3, 7, 853, 21977]⟩,
⟨6352408441,39,[2, 2, 2, 3, 3, 5, 7, 2520797]⟩,
⟨7835600887,3,[2, 3, 29, 45032189]⟩,
⟨8469878101,10,[2, 2, 3, 5, 5, 2081, 13567]⟩,
⟨9489285151,15,[2, 3, 5, 5, 43, 199, 7393]⟩,
⟨10360287103,3,[2, 3, 11, 2837, 55331]⟩,
⟨10450754791,3,[2, 3, 5, 7, 7, 167, 42571]⟩,
⟨11539174663,3,[2, 3, 3, 641065259]⟩,
⟨12597568033,10,[2, 2, 2, 2, 2, 3, 7, 853, 21977]⟩,
⟨12704816881,23,[2, 2, 2, 2, 3, 3, 5, 7, 2520797]⟩,
⟨18635385751,3,[2, 3, 5, 5, 5, 1373, 18097]⟩,
⟨20901509581,6,[2, 2, 3, 5, 7, 7, 167, 42571]⟩,
⟨25682160001,17,[2, 2, 2, 2, 2, 2, 2, 3, 5, 5, 5, 5, 7, 15287]⟩,
⟨33643653781,7,[2, 2, 3, 5, 11, 19, 37, 59, 1229]⟩,
⟨37270771501,6,[2, 2, 3, 5, 5, 5, 1373, 18097]⟩,
⟨50465480671,24,[2, 3, 3, 5, 11, 19, 37, 59, 1229]⟩,
⟨50677989463,3,[2, 3, 3, 29, 97084271]⟩,
⟨50819268607,3,[2, 3, 8469878101]⟩,
⟨51371835391,6,[2, 3, 3, 3, 3, 3, 3, 5, 17, 19, 21817]⟩,
⟨56497394053,5,[2, 2, 3, 3, 3, 3, 3, 11, 11, 37, 12983]⟩,
⟨74541543001,22,[2, 2, 2, 3, 5, 5, 5, 1373, 18097]⟩,
⟨75637981183,5,[2, 3, 19, 139, 1579, 3023]⟩,
⟨92324315263,3,[2, 3, 29, 19087, 27799]⟩,
⟨100784824831,6,[2, 3, 3, 3, 5, 59, 523, 12097]⟩,
⟨137422045183,3,[2, 3, 859, 26663183]⟩,
⟨151275673831,6,[2, 3, 5, 19, 23, 11538953]⟩,
⟨183240753151,3,[2, 3, 5, 5, 7, 13, 13424231]⟩,
⟨201569265151,3,[2, 3, 5, 5, 11, 223, 547817]⟩,
⟨201861922687,5,[2, 3, 33643653781]⟩,
⟨366368795581,2,[2, 2, 3, 5, 37, 37, 4460297]⟩,
⟨366481506301,6,[2, 2, 3, 5, 5, 7, 13, 13424231]⟩,
⟨552244404223,5,[2, 3, 3, 7, 419, 1447, 7229]⟩,
⟨602804052511,11,[2, 3, 5, 11, 14519, 125813]⟩,
⟨732961931263,5,[2, 3, 11, 11, 37, 27286201]⟩,
⟨738598704391,3,[2, 3, 3, 3, 5, 2735550757]⟩,
⟨1099376361463,3,[2, 3, 1409, 130042153]⟩,
⟨1210205318521,7,[2, 2, 2, 3, 5, 11, 29, 31614559]⟩,
⟨1210240212991,6,[2, 3, 5, 317, 127259749]⟩,
⟨2411216210047,3,[2, 3, 7, 31, 13723, 134951]⟩,
⟨2411602759711,3,[2, 3, 3, 3, 5, 31, 288124583]⟩,
⟨2931829638487,6,[2, 3, 7, 37, 433, 521, 8363]⟩,
⟨3616351371271,3,[2, 3, 3, 5, 11, 3652880173]⟩,
⟨4861880680471,6,[2, 3, 5, 11, 11, 1483, 903143]⟩]
def primePool := primeRows.map PrimeRow.p
def primeArray := primeRows.toArray
def primePoolCheck (i : Nat) : Bool := match primeArray[i]? with
  | none => false
  | some v => v.valid primePool

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem checkedPrimeRows (numbers : ∀i < primeRows.length,primePoolCheck i=true) :
    ∀q∈primePool,Nat.Prime q := by
  apply primeRows_sound
  apply List.all_eq_true.mpr
  intro v h
  obtain ⟨i,lt,eq⟩ := List.mem_iff_getElem.mp h
  have e : primeArray[i]?=some v := by
    simp only [primeArray,List.getElem?_toArray,List.getElem?_eq_getElem lt,eq]
  change v.valid primePool=true
  simpa only [primePoolCheck,e] using numbers i lt

def relationCheck (i : Nat) :=
  let key := cacheData.keys[i]?.getD 0
  (getNums cacheData.keys (cacheData.kids[i]?.getD 0)).all fun q =>
    decide (q∈primePool ∧ 3<q ∧ q∣key+1 ∧ q<key)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem checkedEdges (pr : ∀q∈primePool,Nat.Prime q)
    (v : ∀i < cacheData.keys.size,relationCheck i=true) :
    ∀i < cacheData.keys.size,∀q∈getNums cacheData.keys (cacheData.kids[i]?.getD 0),
      GoodEdge (cacheData.keys[i]?.getD 0) q ∧ q<cacheData.keys[i]?.getD 0 := by
  intro i hi q hq
  obtain ⟨found,large,div,low⟩ := of_decide_eq_true (List.all_eq_true.mp (v i hi) q hq)
  exact ⟨⟨large,pr q found,div⟩,low⟩
end OMA.CompactOdd.AllRoots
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
end Slim.Content.Shallow
end OMA.CompactOdd

namespace OMA.CompactOdd.Slim.Content.Shallow
open OMA.CompactOdd.AllRoots
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem primesCert : interval primePoolCheck 513 0=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edgesCert : interval relationCheck 701 0=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert0 : interval checkCache 96 0=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert96 : interval checkCache 96 96=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert192 : interval checkCache 96 192=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert288 : interval checkCache 96 288=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert384 : interval checkCache 96 384=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert480 : interval checkCache 96 480=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert576 : interval checkCache 96 576=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nodesCert672 : interval checkCache 29 672=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
theorem nodesCert : interval checkCache 701 0=true := (interval_join (interval_join (interval_join nodesCert0 nodesCert96) (interval_join nodesCert192 nodesCert288)) (interval_join (interval_join nodesCert384 nodesCert480) (interval_join nodesCert576 nodesCert672)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert0 : interval allowed 96 0=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert96 : interval allowed 96 96=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert192 : interval allowed 96 192=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert288 : interval allowed 96 288=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert384 : interval allowed 96 384=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert480 : interval allowed 96 480=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert576 : interval allowed 96 576=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert672 : interval allowed 96 672=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hintsCert768 : interval allowed 1 768=true := by
  all_goals decide +kernel
set_option maxRecDepth 100000 in
theorem hintsCert : interval allowed 769 0=true := (interval_join (interval_join (interval_join (interval_join hintsCert0 hintsCert96) (interval_join hintsCert192 hintsCert288)) (interval_join (interval_join hintsCert384 hintsCert480) (interval_join hintsCert576 hintsCert672))) hintsCert768)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert0 : interval data.covered 24 0=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert24 : interval data.covered 24 24=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert48 : interval data.covered 24 48=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert72 : interval data.covered 24 72=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert96 : interval data.covered 24 96=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert120 : interval data.covered 24 120=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert144 : interval data.covered 24 144=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert168 : interval data.covered 24 168=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert192 : interval data.covered 24 192=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert216 : interval data.covered 24 216=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert240 : interval data.covered 24 240=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert264 : interval data.covered 24 264=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert288 : interval data.covered 24 288=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert312 : interval data.covered 24 312=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverageCert336 : interval data.covered 12 336=true := by
  iterate 4 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
theorem coverageCert : interval data.covered 348 0=true := (interval_join (interval_join (interval_join (interval_join coverageCert0 coverageCert24) (interval_join coverageCert48 coverageCert72)) (interval_join (interval_join coverageCert96 coverageCert120) (interval_join coverageCert144 coverageCert168))) (interval_join (interval_join (interval_join coverageCert192 coverageCert216) (interval_join coverageCert240 coverageCert264)) (interval_join (interval_join coverageCert288 coverageCert312) coverageCert336)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shapeCert : interval form 348 0=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert0 : interval classifiedAt 32 0=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert32 : interval classifiedAt 32 32=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert64 : interval classifiedAt 32 64=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert96 : interval classifiedAt 32 96=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert128 : interval classifiedAt 32 128=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert160 : interval classifiedAt 32 160=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert192 : interval classifiedAt 32 192=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert224 : interval classifiedAt 32 224=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert256 : interval classifiedAt 32 256=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert288 : interval classifiedAt 32 288=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert320 : interval classifiedAt 32 320=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert352 : interval classifiedAt 32 352=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert384 : interval classifiedAt 32 384=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert416 : interval classifiedAt 32 416=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert448 : interval classifiedAt 32 448=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert480 : interval classifiedAt 32 480=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert512 : interval classifiedAt 32 512=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert544 : interval classifiedAt 32 544=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert576 : interval classifiedAt 32 576=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert608 : interval classifiedAt 32 608=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert640 : interval classifiedAt 32 640=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert672 : interval classifiedAt 32 672=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert704 : interval classifiedAt 32 704=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert736 : interval classifiedAt 32 736=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert768 : interval classifiedAt 32 768=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert800 : interval classifiedAt 32 800=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert832 : interval classifiedAt 32 832=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert864 : interval classifiedAt 32 864=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert896 : interval classifiedAt 32 896=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert928 : interval classifiedAt 32 928=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCert960 : interval classifiedAt 18 960=true := by
  iterate 5 all_goals apply interval_halves
  all_goals decide +kernel
set_option maxRecDepth 100000 in
theorem treeCert : interval classifiedAt 978 0=true := (interval_join (interval_join (interval_join (interval_join (interval_join treeCert0 treeCert32) (interval_join treeCert64 treeCert96)) (interval_join (interval_join treeCert128 treeCert160) (interval_join treeCert192 treeCert224))) (interval_join (interval_join (interval_join treeCert256 treeCert288) (interval_join treeCert320 treeCert352)) (interval_join (interval_join treeCert384 treeCert416) (interval_join treeCert448 treeCert480)))) (interval_join (interval_join (interval_join (interval_join treeCert512 treeCert544) (interval_join treeCert576 treeCert608)) (interval_join (interval_join treeCert640 treeCert672) (interval_join treeCert704 treeCert736))) (interval_join (interval_join (interval_join treeCert768 treeCert800) (interval_join treeCert832 treeCert864)) (interval_join (interval_join treeCert896 treeCert928) treeCert960))))
theorem completedRows : Finished :=
  from_finite_intervals primesCert edgesCert nodesCert hintsCert coverageCert shapeCert treeCert
end OMA.CompactOdd.Slim.Content.Shallow
theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H1_R2.H2 :=
  OMA.CompactOdd.finite_implies_registered OMA.CompactOdd.Slim.Content.Shallow.completedRows
