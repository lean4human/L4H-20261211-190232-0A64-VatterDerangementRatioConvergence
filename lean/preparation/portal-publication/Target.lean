import Mathlib.Combinatorics.Derangements.Basic
import Mathlib.Topology.Instances.Real.Lemmas

open scoped Classical
open Filter Topology

/-- An increasing choice of positions that preserves relative order. -/
def VatterDerangementRatio.Contains {k n : ℕ}
    (σ : Equiv.Perm (Fin k)) (π : Equiv.Perm (Fin n)) : Prop :=
  ∃ f : Fin k ↪o Fin n, ∀ i j, σ i < σ j ↔ π (f i) < π (f j)

/-- A family of length slices closed under taking patterns. -/
structure VatterDerangementRatio.PermClass where
  mem : (n : ℕ) → Set (Equiv.Perm (Fin n))
  downset : ∀ k n σ π, π ∈ mem n → VatterDerangementRatio.Contains σ π → σ ∈ mem k

/-- A derangement is a permutation with no fixed points. -/
def VatterDerangementRatio.IsDerangement {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  π ∈ derangements (Fin n)

/-- The real ratio of derangements to all members of a slice, with zero for an empty slice. -/
noncomputable def VatterDerangementRatio.ratio (C : VatterDerangementRatio.PermClass)
    (n : ℕ) : ℝ :=
  (Fintype.card {π : C.mem n // VatterDerangementRatio.IsDerangement π.val} : ℝ) /
    Fintype.card (C.mem n)

/-- The affirmative proposition in Vatter's arXiv version two, Question Four point Three. -/
def wishpool_target_prop : Prop :=
  ∀ C : VatterDerangementRatio.PermClass, ∃ L : ℝ,
    Tendsto (VatterDerangementRatio.ratio C) atTop (nhds L)
