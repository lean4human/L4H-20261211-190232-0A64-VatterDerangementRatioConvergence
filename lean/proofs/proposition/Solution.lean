-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.Patterns.DerangementRatioNonconvergence

open Filter Topology
open D5.S1.Words.Patterns.DerangementRatioNonconvergence

/-- The decreasing class in the paragraph preceding Question 4.3 in arXiv version 4
has a member at every length and a nonconvergent derangement ratio. -/
theorem decreasing_class_has_nonconvergent_derangement_ratio :
    (∀ n : ℕ, (Av12.mem n).Nonempty) ∧
      ¬ ∃ L : ℝ, Tendsto (ratio Av12) atTop (nhds L) := by
  refine ⟨?_, vatter_question_4_3_answer_no⟩
  intro n
  exact ⟨Fin.revPerm, (av12_mem_iff _).mpr rfl⟩

/-- The decreasing class refutes the affirmative v2 proposition. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  intro h
  let C : VatterDerangementRatio.PermClass :=
    { mem := Av12.mem
      downset := fun k n σ π hπ hcontains => Av12.downset k n σ π hπ hcontains }
  have hlimit := h C
  change (∃ L : ℝ, Tendsto (ratio Av12) atTop (nhds L)) at hlimit
  exact decreasing_class_has_nonconvergent_derangement_ratio.2 hlimit
