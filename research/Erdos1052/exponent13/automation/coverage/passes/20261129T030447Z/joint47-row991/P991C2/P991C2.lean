import Joint47Context
namespace OMA.Erdos1052.JointOddWindow.S991
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem window2 {m : ℕ} {P : Finset ℕ} (C : Ctx P m) :
    ∀ X, Inv P X 467809 262144 3 [] [(15227, 8192), (991, 512), (11, 8), (23, 16)] 41414222647816771892139786240 20707180793518618811013857255 → False := by
  apply chunk_sound C [] _ 659 467809 262144 3 [] [(15227, 8192), (991, 512), (11, 8), (23, 16)] 41414222647816771892139786240 20707180793518618811013857255 (by decide) (by decide +kernel)
  intro Pi N S PN fu F OQ hmem
  exact absurd hmem List.not_mem_nil
end OMA.Erdos1052.JointOddWindow.S991
