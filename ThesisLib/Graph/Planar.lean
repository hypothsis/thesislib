/-
Copyright 2026 The Thesis Authors. Released under the MIT License.
-/
import Mathlib

/-!
# Planar graphs

Mathlib has no notion of a planar graph at the pinned revision. A graph is planar when it has a drawing in the plane: distinct points for its vertices, and for each edge a simple arc between its endpoints whose interior meets no vertex, the interiors of the arcs of different edges being disjoint. This is the topological definition; Kuratowski's and Wagner's theorems, which characterize it by forbidden subdivisions or minors, are theorems about it, not definitions.

Upstream: a candidate for Mathlib, which would likely state it for `SimpleGraph` with arcs as `Path`s in `EuclideanSpace ℝ (Fin 2)`.
-/

namespace ThesisLib

/-- `G` is planar: it has a drawing in the plane `ℝ²` in which the vertices are distinct points, each edge `uv` is a simple arc (a continuous injective map from `[0, 1]`) from the point of `u` to the point of `v` whose interior meets no vertex, and the interiors of the arcs of two different edges are disjoint. An arc is given for each ordered adjacent pair; the arcs `u v` and `v u` of one edge are not required to agree, since one arc per edge already gives a drawing. -/
def IsPlanar {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (p : V → EuclideanSpace ℝ (Fin 2)) (γ : V → V → unitInterval → EuclideanSpace ℝ (Fin 2)),
    Function.Injective p ∧
    ∀ u v, G.Adj u v →
      Continuous (γ u v) ∧ Function.Injective (γ u v) ∧ γ u v 0 = p u ∧ γ u v 1 = p v ∧
      (∀ t, t ≠ 0 → t ≠ 1 → ∀ w, γ u v t ≠ p w) ∧
      ∀ x y, G.Adj x y → s(u, v) ≠ s(x, y) →
        ∀ t r, t ≠ 0 → t ≠ 1 → r ≠ 0 → r ≠ 1 → γ u v t ≠ γ x y r

/-- The graph with no edges is planar: any injective placement of its vertices is a drawing. -/
theorem isPlanar_bot {V : Type*} [Finite V] : IsPlanar (⊥ : SimpleGraph V) := by
  classical
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin V
  refine ⟨fun v => EuclideanSpace.single 0 (e v : ℝ), fun _ _ _ => 0, ?_, fun u v h => absurd h (by simp)⟩
  intro a b h
  have := congrArg (fun x => x 0) h
  simp only [PiLp.single_apply, if_true, Nat.cast_inj] at this
  exact e.injective (Fin.ext this)

end ThesisLib
