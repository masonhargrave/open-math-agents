import Joint47Context
namespace OMA.Erdos1052.JointOddWindow.S991
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem window24 {m : ℕ} {P : Finset ℕ} (C : Ctx P m) :
    ∀ X, Inv P X 233905 131072 3 [398581] [(47563, 32768), (27647, 16384), (991, 512)] 3576421829938395575880146233589760 1788232072066102276269366625379465 → False := by
  apply chunk_sound C [] _ 727 233905 131072 3 [398581] [(47563, 32768), (27647, 16384), (991, 512)] 3576421829938395575880146233589760 1788232072066102276269366625379465 (by decide) (by decide +kernel)
  intro Pi N S PN fu F OQ hmem
  exact absurd hmem List.not_mem_nil
end OMA.Erdos1052.JointOddWindow.S991
