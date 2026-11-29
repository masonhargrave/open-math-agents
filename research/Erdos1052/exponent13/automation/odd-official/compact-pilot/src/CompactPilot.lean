import CompactWeights
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace OMA.CompactOdd
def actualRow : Row := ⟨[11, 43, 47, 53, 71, 127, 211, 283, 383, 1531, 3061, 39667, 524287, 579583, 699007, 1269343, 4636663],[11, 43, 47, 53, 71, 127, 211, 283, 383, 1531, 3061, 39667, 524287, 579583, 699007, 1269343, 4636663, 10154743, 16777183, 22368223, 593492863, 2147483647, 2863132543]⟩
theorem excludes_actual_row : checkUpper 10000000000 262 61 [3, 7, 23, 31, 127, 223, 431, 2351, 6361, 13367, 179951] actualRow = true := by decide +kernel
#print axioms excludes_actual_row
end OMA.CompactOdd
