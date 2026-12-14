module

public import LPP.Profile.MarkedEvent
public import Mathlib.MeasureTheory.Integral.Prod

/-! # The boosted probability in (4.9) and the lift comparison, pp. 53–54 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

/-- The probability Pₛₓ(α,β) on p. 53. -/
def boostProb (ν : ProbabilityMeasure State) (s : ℕ) (x k : ℤ) (α β : ℝ) : ℝ :=
  (ν : Measure State).real {σ | Boost s x 0 k 0 α β σ}

variable (ν : ProbabilityMeasure State) (s : ℕ) (x k : ℤ)

theorem measurable_boostProb :
    Measurable (fun z : ℝ × ℝ => boostProb ν s x k z.1 z.2) := by
  have h : MeasurableSet {p : State × ℝ × ℝ | Boost s x 0 k 0 p.2.1 p.2.2 p.1} :=
    measurableSet_boost s x 0 k measurable_fst measurable_const
      measurable_snd.fst measurable_snd.snd
  exact (measurable_measure_prodMk_right (μ := (ν : Measure State)) h).ennreal_toReal

theorem boostProb_range (α β : ℝ) : boostProb ν s x k α β ∈ Icc (0:ℝ) 1 :=
  ⟨measureReal_nonneg, (measureReal_mono (subset_univ _)).trans_eq probReal_univ⟩

theorem boostProb_eq_zero (h : x ∉ Icc (-(s:ℤ)) 0 ∨ k ≤ 0 ∨ (s:ℤ)+1 < k)
    (α β : ℝ) : boostProb ν s x k α β = 0 := by
  have he : {σ | Boost s x 0 k 0 α β σ} = ∅ := by
    apply eq_empty_of_forall_notMem
    intro σ hs
    change Boost s x 0 k 0 α β σ at hs
    unfold Boost at hs
    have hx := hs.range.1
    have hk := hs.dist
    simp only [mem_Icc] at hx h
    omega
  rw [boostProb,he,measureReal_empty]

/-- The event with lifted competitors on the restricted triangle is
contained in the boosted event throughout the full triangle. -/
theorem lift_prob_le (α β : ℝ) {a : ℝ} (ha : 0 ≤ a) (E : Set State) :
    (ν : Measure State).real (E ∩ {σ | Boost s x 0 k a α β σ}) ≤ boostProb ν s x k α β := by
  refine measureReal_mono ?_
  rintro σ ⟨_,hs⟩
  exact MarkedPair.lower hs ha

theorem boostProb_integrable {ρ : Measure (ℝ × ℝ)} [IsFiniteMeasure ρ] :
    Integrable (fun z : ℝ × ℝ => boostProb ν s x k z.1 z.2) ρ := by
  refine Integrable.mono' (integrable_const (1:ℝ))
    (measurable_boostProb ν s x k).aestronglyMeasurable (ae_of_all _ fun z => ?_)
  obtain ⟨hl,hu⟩ := boostProb_range ν s x k z.1 z.2
  simpa only [Real.norm_eq_abs, abs_of_nonneg hl] using hu

end LPP.Profile
