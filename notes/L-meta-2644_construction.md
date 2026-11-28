# L-meta-2644 construction notes

## Boolean function (on constrained points)

OR of 20 edge-ANDs for edges:
`(0,5),(0,9),(0,14),(0,16),(1,5),(1,6),(1,10),(1,15),(2,6),(2,7),(2,11),(2,16),(3,5),(3,7),(3,8),(3,12),(4,6),(4,8),(4,9),(4,13)`

Verified: all 20 true masks are exactly these edges; all listed false masks contain no full edge.

## Size-24 left-factor circuit (Python-checked on all constraints)

For each left vertex `i in 0..4` with neighbors `a,b,c,d`:
- `o1 = OR(a,b)`, `o2 = OR(c,d)`, `o3 = OR(o1,o2)`, `p_i = AND(i, o3)`  (4 gates)
- Final: OR-tree of `p_0..p_4` (4 gates)
- **Total 24 gates**, Monotone2, ReadsBack(17) if gates listed in order.

## Size ≤ 23

- Minimum star-cover of the edge set has size 5 (bipartite vertex cover = 5).
- Standard binary-OR factoring yields **24**, not 23.
- No intermediate wire duplication on the constraint set to delete a gate.
- Random/genetic search size 23 did not reach 64/64 constraint match in 3000 generations.

So either a non-star 23-gate monotone circuit exists and is non-obvious, or the posted bound is tight-by-one relative to this factoring.

## Outcome this session

Did not submit. Prefer `missing_lemma` / `out_of_time` over a `sorry` PR.
