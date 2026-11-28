# Size-23 Monotone2 for 20-edge incidence

## Baseline
Left-star construction: 5 × (3 OR + 1 AND) + 4 OR = **24** gates. Verified bit-exact on 64-point mask.

## Delete-1 rewire
Exhaustive delete one gate + remap consumers to any earlier wire: **no** size-23 circuit of that form.

## Shared 2-OR across left-stars
No two left vertices share the same unordered pair of right endpoints among their 4-neighbors
in this edge set → cannot share a 2-input OR between two stars without changing the function.

## Random / beam (this session)
- Random 23-gate DAG: 90s, 0 hits
- Beam on score-to-mask: stalled at 46/64 correct (not a solution)

## Implication
Posted bound 23 is either:
1. achievable by a **different** topology (not star + OR-reduce), or
2. tight in practice and the formal gap may need a different certificate, or
3. needs SAT/CP with full gate-library encoding beyond quick local search

Next synthesis: encode as CNF (gate choice + wiring) or ILP; or search dual right-star + hybrid covers.


## Structural addendum
- Right-star total cost **31** (worse).
- **Zero** 2-right pairs appear in ≥2 left neighborhoods → no CSE of 2-OR across stars.
- Hash-cons star still **24**; naive 20-AND+OR-tree **39**.
- No duplicate intermediate values in the 24-gate star wire list.

## Pair-CSE (2026-11-25 later)
Balanced bottom pairs across 5 stars: min unique 2-ORs over all pairings = **10**.
Then +5 top ORs +5 ANDs +4 product-ORs = **24**. Cannot reach 23 by pair sharing alone.
