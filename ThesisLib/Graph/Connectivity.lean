/-
Copyright 2026 The Thesis Authors. Released under the MIT License.
-/
import Mathlib

/-!
# Vertex connectivity

Mathlib has `SimpleGraph.IsEdgeConnected` (connected after deleting fewer than `k` edges) but no
vertex connectivity at the pinned revision. This is the textbook definition.

Upstream: a candidate for Mathlib's `Combinatorics/SimpleGraph/Connectivity`. When Mathlib has
it, statements move to Mathlib's and this definition is deleted.
-/

namespace ThesisLib

/-- `G` is `k`-connected: it has more than `k` vertices and stays connected after deleting any
fewer than `k` vertices. -/
def IsKConnected {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  k < Nat.card V ∧ ∀ S : Finset V, S.card < k → (G.induce ((S : Set V)ᶜ)).Connected

end ThesisLib
