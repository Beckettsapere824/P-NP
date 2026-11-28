# Submit queue priorities

1. **Majority-7 size ≤21** (L-meta-18380 style) — concrete AON exhibit
2. **5x5 RepSizeAtMost AON ≤10** when mask has equal columns — SAT/random hard
3. **Two-lit Fin5 with bound ≥7** — we have size-7 for mask 8598 verified full forall
4. **Avoid**: one-NOT saves nothing prove (need general proof); optimistic two-lit bound-1

## Ready certificate offline
- mask 8598 size-7 AON, full ∀i j Fin5 verified
- 5x5 mask 7876468 AO size 15 verified (need ≤10 with NOT)

## Path
Lean Outside template L_meta_23621 → lake build → desk submitted / PR pequalnp-proofs
