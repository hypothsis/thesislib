/-
Copyright 2026 The Thesis Authors. Released under the MIT License.
-/
import Mathlib

/-!
# Cuts, bridges, and nowhere-zero flows of multigraphs

A finite multigraph is given by a vertex type `V`, an edge type `E`, and two maps
`src tgt : E → V`. Loops and parallel edges are allowed, which flow problems need and Mathlib's
`SimpleGraph` cannot express. The pair `(src, tgt)` is a reference orientation; whether a
nowhere-zero flow exists does not depend on it, since reversing an edge and negating its value
preserves a flow.

Upstream: a candidate for Mathlib once it has a multigraph type; until then these stay here.
-/

namespace ThesisLib.Multigraph

variable {V E : Type*}

/-- The edges with exactly one end in `S`. -/
def cut (src tgt : E → V) (S : Set V) : Set E :=
  {e | (src e ∈ S ∧ tgt e ∉ S) ∨ (src e ∉ S ∧ tgt e ∈ S)}

/-- A multigraph is bridgeless when no vertex set is left by exactly one edge. An edge `e` is a
bridge exactly when some vertex set `S` has `cut S = {e}`. -/
def Bridgeless (src tgt : E → V) : Prop :=
  ∀ S : Set V, (cut src tgt S).ncard ≠ 1

/-- `k`-edge-connected: every split of the vertices into two nonempty sides is crossed by at least
`k` edges. By Menger's theorem this is the usual notion (connected after deleting any `k - 1`
edges). -/
def EdgeConnected (src tgt : E → V) (k : ℕ) : Prop :=
  ∀ S : Set V, S.Nonempty → Sᶜ.Nonempty → k ≤ (cut src tgt S).ncard

/-- A nowhere-zero `k`-flow: an integer on every edge, nonzero and of absolute value less than
`k`, such that at every vertex the total on edges leaving equals the total on edges entering. -/
def HasNowhereZeroFlow [Fintype E] [DecidableEq V] (src tgt : E → V) (k : ℕ) : Prop :=
  ∃ f : E → ℤ, (∀ e, f e ≠ 0 ∧ |f e| < k) ∧
    ∀ v, ∑ e ∈ Finset.univ.filter (fun e => src e = v), f e =
      ∑ e ∈ Finset.univ.filter (fun e => tgt e = v), f e

end ThesisLib.Multigraph
