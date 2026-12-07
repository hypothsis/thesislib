/-
Copyright 2026 The Thesis Authors. Released under the MIT License.
-/
import Mathlib

/-!
# Clique minors

Mathlib has minors of matroids but not of graphs at the pinned revision. A clique minor is given
by its branch sets, the standard definition: contracting each branch set gives the complete graph.

Upstream: a candidate for Mathlib, best as a special case of a general graph-minor relation.
-/

namespace ThesisLib

/-- `G` has a $K_t$ minor: `t` pairwise disjoint vertex sets, each inducing a connected (so
nonempty) subgraph, with an edge of `G` between any two of them. -/
def HasCliqueMinor {V : Type*} (G : SimpleGraph V) (t : ℕ) : Prop :=
  ∃ B : Fin t → Set V, (∀ i, (G.induce (B i)).Connected) ∧
    (∀ i j, i ≠ j → Disjoint (B i) (B j)) ∧
    ∀ i j, i ≠ j → ∃ u ∈ B i, ∃ v ∈ B j, G.Adj u v

end ThesisLib
