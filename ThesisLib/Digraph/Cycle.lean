/-
Copyright 2026 The Thesis Authors. Released under the MIT License.
-/
import Mathlib

/-!
# Directed cycles of an arc relation

A digraph is modeled by its arc relation `adj : V → V → Prop`. Mathlib's `Digraph` has no cycles
at the pinned revision, so statements about directed cycles use this definition.

Upstream: a candidate for Mathlib's `Combinatorics/Digraph`, phrased there for `Digraph`.
-/

namespace ThesisLib

/-- `c` lists the vertices of a directed cycle of length `k` in order: `k ≥ 1`, the vertices are
distinct, and each vertex has an arc to the next one, the last to the first. A pair of opposite
arcs is a cycle of length two; a loop is a cycle of length one. -/
def IsDirectedCycle {V : Type*} (adj : V → V → Prop) {k : ℕ} (c : Fin k → V) : Prop :=
  0 < k ∧ Function.Injective c ∧ ∀ i, adj (c i) (c (finRotate k i))

end ThesisLib
