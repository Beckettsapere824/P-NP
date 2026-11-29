import PEqualNP.Defs.CircuitLowerBounds
import PEqualNP.Defs.MetaComplexityLgpMono
import PEqualNP.Defs.NestedCoverCircuit
import PEqualNP.Defs.Represents

/-!
L-meta-75931: side-six table 25124435001 size ≤20.
Witness size 19.
-/

namespace PEqualNP.Outside.L_meta_75931

open PEqualNP.CircuitLowerBounds
open PEqualNP.MetaComplexity
open PEqualNP.MetaComplexity.NestedCover
open PEqualNP.Represents

def C : Circuit :=
  { gates := [⟨GateOp.or, [6, 7]⟩, ⟨GateOp.or, [12, 8]⟩, ⟨GateOp.or, [6, 9]⟩, ⟨GateOp.or, [14, 10]⟩, ⟨GateOp.or, [9, 10]⟩, ⟨GateOp.or, [15, 11]⟩, ⟨GateOp.and, [0, 17]⟩, ⟨GateOp.and, [1, 10]⟩, ⟨GateOp.and, [2, 13]⟩, ⟨GateOp.or, [7, 11]⟩, ⟨GateOp.and, [3, 21]⟩, ⟨GateOp.and, [4, 15]⟩, ⟨GateOp.or, [13, 10]⟩, ⟨GateOp.and, [5, 24]⟩, ⟨GateOp.or, [18, 19]⟩, ⟨GateOp.or, [26, 20]⟩, ⟨GateOp.or, [27, 22]⟩, ⟨GateOp.or, [28, 23]⟩, ⟨GateOp.or, [29, 25]⟩], output := 30 }

theorem L_meta_75931 :
    ∃ C : Circuit,
      Monotone2 C ∧
      ReadsBack 12 C ∧
      C.size ≤ 20 ∧
      Represents (fun (i : Fin 6) (j : Fin 6) => Nat.testBit (25124435001 : ℕ) (6 * i.val + j.val)) C := by
  refine ⟨C, ?mono, ?rb, ?sz, ?rep⟩
  case mono =>
    intro g hg
    simp [C, List.mem_cons, List.not_mem_nil, or_false] at hg
    rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    <;> (constructor <;> decide)
  case rb =>
    decide
  case sz =>
    decide
  case rep =>
    decide

end PEqualNP.Outside.L_meta_75931
