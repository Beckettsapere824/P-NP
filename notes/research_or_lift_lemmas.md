# Lemma cuts toward L-meta-2584 / star lower bound

## Definitions (informal, matching PEqualNP.Defs names)

- `Circuit`: fan-in-2 gate list over AND/OR (AO2).
- `circuitFun n C z`: evaluation of C on assignment z : Fin n → Bool.
- Incidence function of bipartite I ⊆ P×L: true iff ∃ edge with both endpoints true.
- Wire w is **below f** if ∀z, (value of w on z = true) → (f(z) = true).

## Lemma A — OR-lift (size-preserving)

**Claim.** Let C be AO2 computing f. Suppose gate g = OR(w, u) and wire w is below f.
Let C' be C with g replaced by wire u (delete g, rewire consumers of g to u), and
let D = OR(output(C'), w) if w is not already implied — more carefully:

Desk sketch: move w to the top OR. Construction:
1. Remove gate g=OR(w,u); every use of g becomes use of u.
2. New output = OR(old_output_rewired, w) only if needed for correctness.

Actually if g was internal and w ≤ f, then OR(w,u) ≤ f already when computing f.
Standard absorption: if w ≤ f and f = C[OR(w,u)/…], then f = C[u/…] OR (w ∧ …) — need care.

**Safer discrete version used in synthesis notes:**
Iterate: while exists OR-gate g=OR(a,b) with a below f and a not reaching output only through g,
rewire. Termination: no wire below f feeds an OR inside a block.

**Size:** each step deletes one OR and may add at most one OR at the root → size non-increasing if root OR coalesced.

## Lemma B — C4-free biclique classification

**Claim.** G bipartite C4-free. Let A⊆L, B⊆R with every a∈A,b∈B edged (complete biclique).
Then |A|≤1 or |B|≤1.

**Proof.** If a≠a' in A and b≠b' in B, the four edges form C4. ∎

## Lemma C — support of a block

After OR-lift, each block B computes a function g ≤ f whose minterms are a subset S of edges.
If g is itself a single biclique term (AND of OR-left and OR-right), then by B it is a star,
cost ≥ |S| (OR of leaves + AND) for |S|≥1.

## Lemma D — assembly

OR of τ star-blocks covering all edges: size ≥ Σ |S_i| + (τ−1) ≥ |E| + τ − 1
when {S_i} partition E (overlap only increases cost under no CSE of ORs across).

## Gap status

- A is the main formalization debt (careful rewiring).
- B is short and Lean-friendly (Fin types, classical).
- C–D depend on A and on “block = biclique” which needs the full 2584 invariant.

**Suggested first Outside-scale bite:** formalize B only as a standalone lemma about simple graphs / Fin bipartite relations — may not match a live desk gap id until desk offers it.

## Concrete example (K_{1,3})

f = x0 ∧ (x1 ∨ x2 ∨ x3). Standard size 3.
Bloated: insert w=x0∧x1 (below f) and OR(w, OR(N)) before final AND → size 5, same f.
Lift: delete that OR and unused w → size 3 again.
Shows size non-increase and restoration of star shape.
