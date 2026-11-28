# Offline certificate: Majority-7 size ≤ 21

**Status**: circuit found and verified offline; desk was holding unrelated edge-NOT gaps at time of write.

## Claim
There exists a fan-in-2 AND/OR circuit of size 21 computing
`majority₇(x) = 1 ↔ |x| ≥ 4`.

## Evidence
- Construction: `notes/maj7/maj7_size21.txt`
- Verification: exhaustive eval on `{0,1}^7` → 128/128
- Analysis: `notes/maj7/MAJ7_SIZE21.md`, `notes/maj7/MAJ7_ANALYSIS.md`

## How obtained
1. Thermometer / sort constructions → size 24 then 22
2. Local search on size 21 → 127/128 (single fail m=7)
3. Freeze first 12 gates; SAT on free tail of 9 gates → 128/128

## Lean path (when gap is leased)
```lean
def maj7_gates : List Gate := [...]
def maj7_circuit : Circuit := ⟨maj7_gates, 27⟩
example : ∀ x : Fin 7 → Bool,
  maj7_circuit.eval (List.ofFn x) = decide (List.count true (List.ofFn x) ≥ 4) := by
  decide
```
Submit Outside file + `lake build` + desk `reason=submitted`.

## Date
2026-11-28 / 2026-11-29 sandbox session
