import Joint47Context
namespace OMA.Erdos1052.JointOddWindow.S991
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem window1 {m : ℕ} {P : Finset ℕ} (C : Ctx P m) :
    ∀ X, Inv P X 467809 262144 3 [] [(131071, 65536), (94207, 65536), (21383, 16384), (991, 512), (47, 32)] 718113848313730802433338339431777566720 359058366205771444562418303059519009315 → False := by
  apply chunk_sound C [] _ 722 467809 262144 3 [] [(131071, 65536), (94207, 65536), (21383, 16384), (991, 512), (47, 32)] 718113848313730802433338339431777566720 359058366205771444562418303059519009315 (by decide) (by decide +kernel)
  intro Pi N S PN fu F OQ hmem
  exact absurd hmem List.not_mem_nil
end OMA.Erdos1052.JointOddWindow.S991
