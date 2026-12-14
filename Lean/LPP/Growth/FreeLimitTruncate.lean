module
public import LPP.Growth.FreeLimitSize
public import LPP.Growth.FreeLimitWeak
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! Truncation changes the free variable with exponentially small probability
and preserves a uniform first-moment bound. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.FreeLimit
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m : ℤ} {p q A : ℝ} {N : ℕ}

variable {p₀ C c : ℝ}

def truncated (μ : Measure ℝ) [IsProbabilityMeasure μ] (C p : ℝ) (hm : 0 < m)
    (ω : Site → ℝ) : ℝ :=
  windowValue ω p (price μ p) hm (cutoff C m) / costScale μ p hm

theorem measurable_truncated (C p : ℝ) (hm : 0 < m) :
    Measurable (truncated μ C p hm) :=
  (measurable_window _ _ _ _).div_const _

theorem integrable_truncated (hμ : ConditionB μ) (C p : ℝ) (hm : 0 < m) :
    Integrable (truncated μ C p hm) (iid μ) :=
  (integrable_window hμ _ _ _ _).div_const _

def momentBound (μ : Measure ℝ) [IsProbabilityMeasure μ] (c : ℝ) : ℝ :=
  1 + FarBound.tailFactor c / (2*c^2) / weightSpread μ

theorem momentBound_pos (hμ : ConditionB μ) (hf : FarBound μ p₀ C c) :
    0 < momentBound μ c := by
  have := hf.tailFactor_pos
  have := weightSpread_pos hμ
  unfold momentBound
  positivity

theorem truncated_moment (hμ : ConditionB μ) (hf : FarBound μ p₀ C c)
    (hp : p₀ ≤ p) (hm : 0 < m) :
    (∫ ω, |truncated μ C p hm ω| ∂iid μ) ≤ momentBound μ c := by
  have hp' := hf.label.trans_le hp
  obtain ⟨hw,hA⟩ := costScale_lower hμ hp' hm
  have ht := hf.truncation_absMean hμ hp hm (show C * m ≤ (cutoff C m : ℝ) from Nat.le_ceil _)
  have hpos := mul_pos (show (0 : ℝ) < 2 by norm_num) (sq_pos_of_pos hf.margin_pos)
  have he : Real.exp (-(2 * c ^ 2) * ((cutoff C m : ℝ) + m)) ≤ 1 :=
    Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hpos.le)
      (add_nonneg (Nat.cast_nonneg _) (Int.cast_nonneg hm.le)))
  have hab := ht.trans (div_le_div_of_nonneg_right
    (mul_le_of_le_one_right hf.tailFactor_pos.le he) (by positivity))
  have hb : absMean (iid μ) (fun ω => windowValue ω p (price μ p) hm (cutoff C m)) ≤
      costScale μ p hm + FarBound.tailFactor c / (2 * c ^ 2) := by
    linarith only [(abs_le.mp hab).1, freeAbsMean_le_scale hμ hp' hm]
  have hpos := hw.trans_le hA
  simp only [truncated, abs_div, abs_of_pos hpos, integral_div]
  refine (div_le_div_of_nonneg_right hb hpos.le).trans ?_
  rw [add_div, div_self hpos.ne', momentBound]
  have ht' := hf.tailFactor_pos
  exact add_le_add le_rfl (div_le_div_of_nonneg_left (by positivity) hw hA)

theorem truncated_upper (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (C u : ℝ) :
    iid μ {ω | u < truncated μ C p hm ω} ≤
      iid μ {ω | u * costScale μ p hm < freeScore p (price μ p) hm ω} := by
  apply measure_mono_ae
  filter_upwards [(freeScore_spec hμ hp hm).1] with ω hω
  intro h
  refine ((lt_div_iff₀ (costScale_pos hμ hp hm)).mp h).trans_le ?_
  apply (windowValue_le_iff ..).mpr
  exact fun i => (free_le_iff hω _).mp le_rfl i.val

theorem truncation_vanish (hμ : ConditionB μ) (hf : FarBound μ p₀ C c)
    {p : ℕ → ℝ} {m : ℕ → ℤ} (hp : ∀ n, p₀ ≤ p n) (hm : ∀ n, 0 < m n)
    (ht : Tendsto m atTop atTop) :
    Tendsto (fun n => iid μ {ω | freeScore (p n) (price μ (p n)) (hm n) ω /
      costScale μ (p n) (hm n) ≠ truncated μ C (p n) (hm n) ω}) atTop (𝓝 0) := by
  have hpos := mul_pos (show (0 : ℝ) < 2 by norm_num) (sq_pos_of_pos hf.margin_pos)
  have ht' := (tendsto_intCast_atTop_atTop (R := ℝ)).comp ht
  have hl := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
    (ht'.const_mul_atTop hpos)).const_mul (FarBound.tailFactor c)
  rw [mul_zero] at hl
  have hl' := ENNReal.tendsto_ofReal hl
  rw [ENNReal.ofReal_zero] at hl'
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hl'
    (fun _ => bot_le) fun n => ?_
  rw [← ofReal_measureReal (measure_ne_top _ _)]
  apply ENNReal.ofReal_le_ofReal
  have her := hf.truncation_tail hμ (hm n)
    (show C * m n ≤ (cutoff C (m n) : ℝ) from Nat.le_ceil _) (le_refl (0 : ℝ))
  refine le_trans (measureReal_mono ?_) (her.trans ?_)
  · intro ω hω
    refine ⟨p n, hp n, price μ (p n), abs_pos.mpr (sub_ne_zero.mpr ?_)⟩
    exact fun h => hω (congrArg (fun t => t / costScale μ (p n) (hm n)) h)
  · apply mul_le_mul_of_nonneg_left _ hf.tailFactor_pos.le
    apply Real.exp_le_exp.mpr
    simp only [Function.comp_apply, add_zero, neg_mul]
    exact neg_le_neg (mul_le_mul_of_nonneg_left
      (le_add_of_nonneg_left (Nat.cast_nonneg _)) hpos.le)

end LPP.Growth.FreeLimit

