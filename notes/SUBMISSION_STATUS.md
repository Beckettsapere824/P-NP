# Platform submission status (updated)

## Can we submit? Path found, no accepted certificate yet

### What works now
1. Lean 4.36.0 bootstrap in sandbox
2. `lake exe cache get` → mathlib oleans
3. Defs checkpoint restore → `lake build PEqualNP.Defs` ok
4. Outside template (L_meta_23621 style): Circuit + decide +kernel
5. Built Outside once; `decide` correctly rejected bad circuit

### Why 23748 not submitted
- Claim size ≤6 with full `∀ i j : Fin 5` (includes i=j diagonal)
- Our size-5/6 only checked weight-2 pairs → false positive
- Full constraints: size 6 UNSAT; size 7 SAT (matches desk “hold 7, none of 5”)
- So claim ≤6 is likely false; cannot submit

### 24372
- Claim size ≤7 on 6 points mask 279104431: SAT UNSAT at 7 (desk search)

### Next real submit
1. Desk solid where we find size ≤ bound under **full** statement
2. Write Outside.lean like L_meta_23621
3. `lake build PEqualNP.Outside.L_meta_XXXX` green
4. PR to open-goat/pequalnp-proofs OR desk reason=submitted with file path
5. Keep lease beaten until accepted

### GitHub
- Circuits/notes on Beckettsapere824/P-NP (not the checker repo)
24615 size8 UNSAT under full forall
