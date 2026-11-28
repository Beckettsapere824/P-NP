# Lemma B — complete proof (combinatorial)

**Statement.** Let $G$ be a bipartite graph with parts $L,R$ and edge set $E\subseteq L\times R$.
Assume $G$ is $C_4$-free: there do not exist distinct $p,p'\in L$ and distinct $\ell,\ell'\in R$ with
all four pairs $(p,\ell),(p,\ell'),(p',\ell),(p',\ell')$ in $E$.

Let $A\subseteq L$, $B\subseteq R$ be such that $\forall a\in A,\forall b\in B,\ (a,b)\in E$
(i.e. $A\cup B$ spans a complete biclique). Then $|A|\le 1$ or $|B|\le 1$.

**Proof.** Suppose not: $|A|\ge 2$ and $|B|\ge 2$. Pick $p\neq p'$ in $A$ and $\ell\neq\ell'$ in $B$.
By completeness of the biclique, the four edges exist, forming a $C_4$, contradiction. ∎

**Corollary.** Every complete biclique subgraph of a $C_4$-free bipartite graph is a star
$K_{1,n}$ or $K_{n,1}$ (or a single edge / empty).

**Relevance.** Monotone depth-2 terms of the form $(\lor A)\land(\lor B)$ accept exactly the
edges of the complete biclique $A\times B$ (intersected with $E$). On $C_4$-free incidence
graphs those terms are stars, costing at least as much as the star expansion of their edges.

**Lean shape (no Circuit API):**
```
theorem c4Free_biclique_is_star
  {P L : ℕ} {I : Fin P → Fin L → Prop} [DecidableRel I]
  (hC4 : ∀ p p' : Fin P, ∀ l l' : Fin L, p ≠ p' → l ≠ l' →
      ¬ (I p l ∧ I p l' ∧ I p' l ∧ I p' l'))
  (A : Finset (Fin P)) (B : Finset (Fin L))
  (hAB : ∀ p ∈ A, ∀ l ∈ B, I p l) :
  A.card ≤ 1 ∨ B.card ≤ 1 := by
  by_contra h
  push_neg at h
  -- obtain two distinct from A and from B via card ≥ 2
  -- apply hC4
  sorry -- tactical fill once desk offers this exact statement
```

Note: `sorry` only in sketch; real Outside forbids sorry.
