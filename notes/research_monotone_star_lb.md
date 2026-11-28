# Research: monotone star lower bound for C4-free incidence

Date: 2026-11-25  
Scope: explain tight-by-one desk bounds (23 vs 24, 63 vs 64) and a path to Lean.

## Combinatorial identity

For a bipartite graph $G=(L\cup R,E)$, the **left-star circuit** has size

$$|E| + \tau_L - 1$$

when every left vertex in a minimum left vertex cover is expanded as
$\mathrm{OR}(N(v))$ ($d(v)-1$ ORs) AND $v$ (1 AND), then OR-reduce $\tau_L$ products ($\tau_L-1$ ORs).

Here $\tau_L$ is the left vertex-cover number. For our 20-edge instance $\tau_L=5$, size $20+5-1=24$.
For PG(2,3) incidence $\tau_L=13$, size $52+13-1=64$.

## Why CSE does not save a gate

Neighborhoods satisfy $|N(u)\cap N(v)|=1$ for $u\neq v$ (projective plane / linear space fragment).
No two stars share a 2-set of rights, so no common binary OR. Exhaustive pair-matching CSE still yields size 24 / 64.

## C4-free ⇒ bicliques are stars

If $G$ is $C_4$-free bipartite, every biclique is a star $K_{1,n}$ or $K_{n,1}$.
Proof: two+ two fully connected left-right vertices form a $C_4$.

Our 20-edge graph is $C_4$-free (verified count 0). PG(2,3) incidence is $C_4$-free.

## Link to L-meta-2584

Desk sketch for **L-meta-2584**: OR-lift wires below the function into a top OR; remaining blocks should cost at least a star cover of accepted edges.
If that program is completed in Lean, then every IsAO2 circuit for C4-free incidence has size $\ge |E|+\tau-1$, so

- $\exists$ size $\le 23$ for the 20-edge function is **false**
- $\exists$ size $\le 63$ for PG(2,3) is **false**

That would justify releasing Search gaps as `statement_seems_false` only after the lower bound is formalized — until then `missing_lemma` is honest.

## DP confirmation

Exact partition of 20 edges into left-star fragments: min fragment gate sum 20 with 5 fragments → total $20+5-1=24$. No better left-fragment partition.

## Challenge path (future Lean)

1. Formalize OR-lift (size-preserving).
2. Prove C4-free biclique classification.
3. Prove each lifted block support induces a star.
4. Sum sizes $\ge |E|+\tau-1$.

Items 1–4 match the cut proposed in L-meta-2584. This note is the offline synthesis of that cut with the tight Search gaps.

## König / matching (2026-11-25 cont.)
For the 20-edge instance, max matching = 5 = τ (König). So |E|+τ−1 is independent of left vs right cover choice for the *numeric* lower bound target, but right-star *construction* costs 31 because right degrees are uneven and τ_R side expansion differs.

Mutation search: 20k edits from star-24 → size 23: **0 hits** on 64-point mask (best score 19/20 true edges).
