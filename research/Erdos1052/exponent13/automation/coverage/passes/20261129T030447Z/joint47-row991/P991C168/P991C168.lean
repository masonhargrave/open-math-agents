import Joint47Context
namespace OMA.Erdos1052.JointOddWindow.S991
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem window168 {m : ℕ} {P : Finset ℕ} (C : Ctx P m) :
    ∀ X, Inv P X 935617 524288 3 [] [(94207, 65536), (17837, 16384), (47, 32), (11, 8)] 4570256651797485513471598862008320 2285133693647120707479190081314335 → False := by
  apply chunk_sound C [] _ 1045 935617 524288 3 [] [(94207, 65536), (17837, 16384), (47, 32), (11, 8)] 4570256651797485513471598862008320 2285133693647120707479190081314335 (by decide) (by decide +kernel)
  intro Pi N S PN fu F OQ hmem
  exact absurd hmem List.not_mem_nil
end OMA.Erdos1052.JointOddWindow.S991
