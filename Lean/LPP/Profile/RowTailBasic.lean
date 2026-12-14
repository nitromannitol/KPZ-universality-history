module

public import LPP.Profile.MomentBasic
public import LPP.Profile.TranslationLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Uniform input and output estimates at one slope, p. 56

The input is pinned at layer `-n`. For the output at layer zero, split
off the increment between the two layer origins. The two row deviations
and this vertical increment use only three maxima in (4.3).
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Directional Shape

def RowGood (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (n : ℕ) (σ : State) : Prop :=
  ∀ i : ℤ, |i| ≤ 2*(n:ℤ) →
    |pinned (-(n:ℤ)) σ i - slope μ p * i| ≤ (n:ℝ)^(2/3:ℝ) ∧
    |Qs (later n σ) n (pinned (-(n:ℤ)) σ) i - (slope μ p * i + (n:ℝ) * price μ p)| ≤
      (n:ℝ)^(2/3:ℝ)

theorem measurableSet_rowGood (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (n : ℕ) :
    MeasurableSet {σ | RowGood μ p n σ} := by
  unfold RowGood
  rw [ofPred_forall]
  refine MeasurableSet.iInter fun i => ?_
  rw [ofPred_forall]
  refine MeasurableSet.iInter fun _ => ?_
  have hi := (continuous_apply i).comp (continuous_pinned (-(n:ℤ)))
  have ho := (continuous_apply i).comp (continuous_Qs_comp
    (continuous_later n) (continuous_pinned (-(n:ℤ))) n)
  exact (measurableSet_le (continuous_abs.measurable.comp (hi.measurable.sub measurable_const)) measurable_const).inter
    (measurableSet_le (continuous_abs.measurable.comp (ho.measurable.sub measurable_const)) measurable_const)

theorem pinned_abs_le_rowMaximal (p q : ℝ) (t : ℤ) {n : ℕ} {i : ℤ}
    (hi : |i| ≤ 2*(n:ℤ)) (σ : State) :
    |pinned t σ i - (p-q) * i| ≤ centeredMax p q (-(site 0 t)) (1,-1) (2*n) σ := by
  have hi' : |i-0| ≤ ((2*n:ℕ):ℤ) := by simpa using hi
  simpa using pinned_sub_le_centeredMax p q t 0 hi' σ

theorem pin_shift_le_verticalMax (p q : ℝ) (n : ℕ) (σ : State) :
    |H 0 σ 0 - H (-(n:ℤ)) σ 0 - (n:ℝ)*q| ≤ centeredMax p q 0 (0,1) (2*n) σ := by
  have hn : |(n:ℤ)| ≤ ((2*n:ℕ):ℤ) := by rw [abs_of_nonneg (by positivity)]; omega
  have h := le_centeredMax p q 0 (0,1) hn σ
  have he : (0:Site) + (n:ℤ) • ((0,1):Site) = -(site 0 (-(n:ℤ))) := by
    ext <;> simp [site]
  rw [he,centered] at h
  rw [H_sub_H]
  simpa [site, show ((0,0):Site) = 0 by rfl, mul_comm] using h

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p : ℝ} {n : ℕ} {σ : State}

/-- Sufficient deterministic conditions on the incoming row and two
increment maxima based at the origin. -/
theorem rowGood_of_maxima
    (hq : ∀ i : ℤ, Qs (later n σ) n (pinned (-(n:ℤ)) σ) i = H 0 σ i - H (-(n:ℤ)) σ 0)
    (hi : centeredMax p (price μ p) (-(site 0 (-(n:ℤ)))) (1,-1) (2*n) σ ≤ (n:ℝ)^(2/3:ℝ)/2)
    (ho : centeredMax p (price μ p) (-(site 0 0)) (1,-1) (2*n) σ ≤ (n:ℝ)^(2/3:ℝ)/2)
    (hv : centeredMax p (price μ p) 0 (0,1) (2*n) σ ≤ (n:ℝ)^(2/3:ℝ)/2) :
    RowGood μ p n σ := by
  intro i h
  constructor
  · exact (pinned_abs_le_rowMaximal p (price μ p) (-(n:ℤ)) h σ).trans
      (hi.trans (half_le_self (by positivity)))
  · have h₁ := (pinned_abs_le_rowMaximal p (price μ p) 0 h σ).trans ho
    have h₂ := (pin_shift_le_verticalMax p (price μ p) n σ).trans hv
    rw [hq, Shape.slope]
    rw [pinned,pin] at h₁
    rw [abs_le] at h₁ h₂ ⊢
    constructor <;> linarith only [h₁,h₂]

end LPP.Profile
