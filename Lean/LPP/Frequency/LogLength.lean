module

public import LPP.Frequency.Expansion
public import LPP.Growth.WidthRatioGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Logarithmic estimates for the lengths of shape sublevels, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Frequency
open LowerTail Slab Real
open scoped Classical

open Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ a : ℝ}

def dyadicLength (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (i : ℕ) : ℝ :=
  sublevelLength μ p (scaleSlope μ p (dyadic_pos i))

def logRadius (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (i : ℕ) : ℝ :=
  log (W μ p i) - i*log 2

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

theorem log_length_comparison :
    ∃ K : ℝ, ∀ p ∈ Icc p₀ p₁, ∀ i : ℕ,
      0 < dyadicLength μ p i ∧ |log (dyadicLength μ p i) - logRadius μ p i| ≤ K := by
  obtain ⟨B,_,_,hB,_,_,h⟩ := Tube.contact_estimates hμ hp₀ hI
  refine ⟨log B,?_⟩
  intro p hp i
  have hw := W_pos hμ (hp₀.trans_le hp.1) i
  have h₁ : W μ p i ≤ B * ((((2:ℤ)^i:ℤ):ℝ) * dyadicLength μ p i) :=
    (h p hp (dyadic_pos i) le_rfl).1
  have h₂ : (((2:ℤ)^i:ℤ):ℝ) * dyadicLength μ p i ≤ B * W μ p i :=
    (h p hp (dyadic_pos i) le_rfl).2.1
  push_cast at h₁ h₂
  have hL := pos_of_mul_pos_right (pos_of_mul_pos_right
    (hw.trans_le h₁) hB.le) (by positivity)
  have hl := log_le_log hw h₁
  have hu := log_le_log (by positivity) h₂
  rw [log_mul hB.ne' (by positivity),log_mul (by positivity) hL.ne',log_pow] at hl
  rw [log_mul (by positivity) hL.ne',log_mul hB.ne' hw.ne',log_pow] at hu
  refine ⟨hL,?_⟩
  unfold logRadius
  rw [abs_le]
  constructor <;> linarith only [hl,hu]

theorem log_radius_upper :
    ∃ D : ℝ, ∀ p ∈ Icc p₀ p₁, ∀ m j : ℕ, m ≤ j →
      logRadius μ p j ≤ logRadius μ p m + D := by
  obtain ⟨C,hC,h⟩ := Growth.width_linear_growth hμ hp₀ hI
  refine ⟨log C,?_⟩
  intro p hp m j hm
  have hp' := hp₀.trans_le hp.1
  have hw : W μ p j ≤ C * ((((2:ℤ)^j:ℤ):ℝ) / ((2:ℤ)^m:ℤ)) * W μ p m :=
    h p hp (dyadic_pos m) (dyadic_pos j) (pow_le_pow_right₀ (by norm_num) hm)
  push_cast at hw
  have hl := log_le_log (W_pos hμ hp' j) hw
  rw [log_mul (by positivity) (W_pos hμ hp' m).ne',log_mul hC.ne' (by positivity),
    log_div (by positivity) (by positivity),log_pow,log_pow] at hl
  unfold logRadius
  linarith only [hl]

theorem log_length_step (ha : a ∈ Ioo (0:ℝ) 1) :
    ∃ (b : ℕ) (d : ℝ), 0 < b ∧ 0 < d ∧ ∀ p ∈ Icc p₀ p₁, ∀ m i : ℕ, m+b ≤ i →
      i ∈ records μ p a → log (dyadicLength μ p i) + d ≤ log (dyadicLength μ p m) := by
  obtain ⟨b,hb,h⟩ := dyadic_separation hμ hp₀ hI
  obtain ⟨c,i₀,hc,he⟩ := dyadic_expansion hμ hp₀ hI ha
  obtain ⟨_,hl⟩ := log_length_comparison hμ hp₀ hI
  refine ⟨b+i₀,log (1+c),by omega,log_pos (by linarith),?_⟩
  intro p hp m i hi hr
  have hp' := hp₀.trans_le hp.1
  have hi' : 2 * scaleSlope μ p (dyadic_pos i) ≤ scaleSlope μ p (dyadic_pos m) := by
    linarith only [h p hp m i (by omega),scaleSlope_pos hμ hp' (dyadic_pos m)]
  have hu : (1+c)*dyadicLength μ p i ≤ dyadicLength μ p m :=
    (he p hp i (by omega) hr).trans (sublevelLength_mono hμ hp' hi')
  have hi₀ := (hl p hp i).1
  rw [add_comm,← log_mul (by positivity) hi₀.ne']
  exact log_le_log (by positivity) hu

end LPP.Frequency
