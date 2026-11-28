# Method: Freeze-prefix + SAT-tail (circuit size breakthrough)

Date: 2026-11-29  
Success case: Majority-7 fan-in-2 AO, size 21 (128/128)

## When to use
- Target size k is tight (heuristic / SA / random stuck at k−ε, e.g. 127/128)
- A strong partial circuit exists (score high, few residual fails)
- Full SAT on k gates is too large; local mutation cannot close last fails

## Pipeline
1. **Decompose lower bounds** on natural subproblems (threshold bundles, combine).
   - If sum of mins = current upper bound, pure split is optimal → need cross topology.
2. **Heuristic climb** (SA / multi-start) to maximize score on 2^n table.
   - Checkpoint every improvement as JSON.
3. **Diagnose residual fails** (which inputs, which wires fire).
4. **Freeze prefix**: keep first F gates fixed; SAT-search only the free tail (k−F gates)
   with inputs from the evaluated prefix wires + earlier free wires.
5. **Sweep F**: too large F → tail UNSAT (obstruction already in prefix);
   too small F → CNF huge. Binary / linear scan F (maj7: F=15 UNSAT, F=12 SAT).
6. **Full verify** independent eval on all 2^n inputs + DAG/fan-in checks.
7. **Persist** circuit + method note + push repo before session recycle.

## Why it worked on MAJ7
- Separated 3+4 sort proved min 22 → forced search for non-split structure.
- SA reached 127/128 with a single fail (m=7 pure-left weight 3).
- Prefix of 12 gates left enough freedom for SAT to rewire the mix of left/right
  intermediates; prefix of 15 had already committed to an unfixable bottleneck.

## Reuse checklist
- [ ] Subproblem exact mins (SAT) documented
- [ ] Best partial score + fail list saved
- [ ] Freeze-SAT tried at ≥3 freeze depths
- [ ] Winner re-verified offline and on GitHub
- [ ] Desk gap id noted for later Outside formalization

## Anti-patterns
- Only random/SA when one fail remains (use SAT on tail)
- Freezing almost all gates then declaring impossible
- Submitting without full ∀-table verify (diagonal / weight edge cases)
