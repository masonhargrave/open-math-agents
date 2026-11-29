import Joint47Context
namespace OMA.Erdos1052.JointOddWindow.S991
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem window5 {m : ℕ} {P : Finset ℕ} (C : Ctx P m) :
    ∀ X, Inv P X 116953 65536 3 [398581] [(111667, 65536), (991, 512), (23, 16)] 8478512926833406020027687024721920 4239359268921588229472889994194035 → False := by
  apply chunk_sound C [] _ 690 116953 65536 3 [398581] [(111667, 65536), (991, 512), (23, 16)] 8478512926833406020027687024721920 4239359268921588229472889994194035 (by decide) (by decide +kernel)
  intro Pi N S PN fu F OQ hmem
  exact absurd hmem List.not_mem_nil
end OMA.Erdos1052.JointOddWindow.S991
