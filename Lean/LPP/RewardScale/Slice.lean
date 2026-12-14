module

public import LPP.RewardScale.Interval
public import LPP.Reward.Slices
public import LPP.Layer.Counted
import Mathlib.Tactic.Linarith

/-! # The short-slice event used under the conditioning, p. 104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardScale
open Layer Reward Directional Shape Contact LowerTail Slab

theorem scoreEvent_slice (s H : ℤ) (v c W d q A C B γ : ℝ) :
    ScoreEvent s (s+H) {ω | SliceBound ω s H v c W d q A C B γ} := by
  constructor
  · simp only [SliceBound,ofPred_forall]
    repeat' (apply MeasurableSet.iInter; intro)
    exact measurableSet_le (((Path.measurable_arrival _).sub measurable_const).sub
      measurable_const |>.div_const _) measurable_const
  · intro ω η he
    constructor
    · intro h a b π ha hb
      rw [← he _ _ ha hb π d q]
      exact h π ha hb
    · intro h a b π ha hb
      rw [he _ _ ha hb π d q]
      exact h π ha hb

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B α' B' : ℝ}

/-- Exponential tail at fixed deterministic multiplier, with constants
independent of the penalty, the slice and the moving origin. -/
theorem slice_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hα' : α' ∈ Ioo (0:ℝ) 1) (hB' : 1 ≤ B') :
    ∃ C d D c : ℝ, 1 ≤ C ∧ 0 < d ∧ 0 < D ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ {s : ℤ} (hs : 0 < s), s ≤ T → IsRecord μ p hs α' B' →
      ∀ (s₀ : ℤ) (c₀ : ℝ), ∀ γ ∈ Ioc (0:ℝ) 1, ∀ z : ℝ, 0 ≤ z →
        let A := costScale μ p hT
        let F := costScale μ p hs
        let W := (width μ p hT:ℝ)
        let u := (width μ p hs:ℝ)
        let N := (T:ℝ)/s
        (iid μ).real {ω | ¬ SliceBound ω s₀ s (fraction (ρ μ p)) c₀ W (Shape.slope μ p)
          (price μ p) A (C*(F/A)*(z+1+Real.log N+|Real.log γ|)^2)
          (d*(F*W/(A*u))) γ} ≤ D*Real.exp (-c*z) := by
  obtain ⟨C,d,D,c,hC,hd,hD,hc,h⟩ := changed_variable hμ hp₀ hI hα hB hα' hB'
  refine ⟨C,d,D,c,hC,hd,hD,hc,?_⟩
  intro p hp T hT hr s hs hst hr' s₀ c₀ γ hγ z hz A F W u N
  obtain ⟨X,_,hX,hu,ht⟩ := h p hp hT hr hs hst hr' s₀ c₀
  have hN : 1 ≤ N := (one_le_div (Int.cast_pos.mpr hs)).mpr (Int.cast_le.mpr hst)
  have hA : 0 < A := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hF : 0 < F := costScale_pos hμ (hp₀.trans_le hp.1) hs
  refine le_trans ?_ (ht z hz)
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hu] with ω he
  intro hbad
  by_contra! hle
  apply hbad
  intro a b π ha hb
  have h₁ : 0 ≤ X ω+1+Real.log N+|Real.log γ| := by
    linarith only [hX ω,Real.log_nonneg hN,abs_nonneg (Real.log γ)]
  have h₂ : X ω+1+Real.log N+|Real.log γ| ≤ z+1+Real.log N+|Real.log γ| := by
    linarith only [hle]
  exact (he γ hγ π ha hb a (.inl rfl)).trans (add_le_add
    (sub_le_sub (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h₁ h₂ 2)
      (mul_nonneg (zero_le_one.trans hC) (div_pos hF hA).le)) le_rfl) le_rfl)

end LPP.RewardScale
