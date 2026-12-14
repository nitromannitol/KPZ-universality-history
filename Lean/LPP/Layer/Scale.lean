module

public import LPP.Layer.ScaleRatios
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Absorbing the logarithmic penalty for the time cover in (7.1) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Layer
open LowerTail Slab

/-- The spatial logarithm remains after spending an arbitrarily small
positive power of the number of intervals on the time logarithm. -/
theorem log_cover {ε r l x : ℝ} (hε : 0 < ε) (hr : 1 ≤ r) (hl : |l| ≤ |x|+1) :
    log ((2+|l|)^2*r) ≤ (4+1/(ε*log 2))*r^ε*log (2+|x|) := by
  have hr' := zero_lt_one.trans_le hr
  have h2 : 0 < log 2 := log_pos (by norm_num)
  have hx : log 2 ≤ log (2+|x|) :=
    log_le_log (by norm_num) (le_add_of_nonneg_right (abs_nonneg _))
  have hl' : log (2+|l|) ≤ log ((2+|x|)^2) :=
    log_le_log (by positivity) (by linarith only [hl,abs_nonneg x,sq_nonneg |x|])
  rw [log_pow] at hl'
  have hrt : ε * log r ≤ r^ε := by
    rw [← log_rpow hr']
    exact (log_le_sub_one_of_pos (by positivity)).trans (sub_le_self _ zero_le_one)
  rw [log_mul (by positivity) hr'.ne',log_pow,add_mul,add_mul]
  push_cast at hl' ⊢
  apply add_le_add
  · have hq := mul_le_mul_of_nonneg_right (one_le_rpow hr hε.le) (h2.trans_le hx).le
    linarith only [hl',hq]
  · calc
      _ ≤ r^ε / ε := (le_div_iff₀' hε).mpr hrt
      _ = 1/(ε*log 2)*r^ε*log 2 := by field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left hx (by positivity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Rescaling the simultaneous estimates at heights 3u to the record T.
The same exponent works for the duration penalty and for the gain in
the coefficient of the diameter. -/
theorem scale_log (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ c C : ℝ, 0 < θ ∧ 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ {u h : ℤ} (_hu : 0 < u), u ≤ h → h ≤ T → ∀ h3 : 0 < 3*u,
      ∀ l x : ℝ, |l| ≤ |x|+1 →
        costScale μ p h3 / costScale μ p hT * log ((2+|l|)^2*(T:ℝ)/u) ≤
          C*((h:ℝ)/T)^θ*log (2+|x|) ∧
        c*((T:ℝ)/h)^θ ≤ costScale μ p h3 * width μ p hT /
          (costScale μ p hT * width μ p h3) := by
  obtain ⟨θ,c,C,hθ,hc,hC,hs⟩ := scale_ratios hμ hp₀ hI hα hB
  have hε := half_pos hθ
  have h2 : 0 < log 2 := log_pos (by norm_num)
  let D := 4+1/(θ/2*log 2)
  have hD : 0 < D := by unfold D; positivity
  refine ⟨θ/2,c,C*D,hε,hc,by positivity,?_⟩
  intro p hp T hT hrec u h hu huh hht h3 l x hl
  have hu' : 0 < (u:ℝ) := Int.cast_pos.mpr hu
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have huh' : (u:ℝ) ≤ h := Int.cast_le.mpr huh
  have hh' := hu'.trans_le huh'
  have ht : 1 ≤ (T:ℝ)/h := (one_le_div hh').mpr (Int.cast_le.mpr hht)
  have hr := div_le_div_of_nonneg_left hT'.le hu' huh'
  have hlog := log_cover hε (ht.trans hr) hl
  have hx := log_pos (by linarith only [abs_nonneg x] : 1 < 2+|x|)
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have ha := costScale_pos hμ (hp₀.trans_le hp.1) h3
  obtain ⟨hhi,hlo⟩ := hs p hp hT hrec hu (huh.trans hht) h3
  constructor
  · rw [mul_div_assoc]
    calc
      _ ≤ costScale μ p h3 / costScale μ p hT * (D*((T:ℝ)/u)^(θ/2)*log (2+|x|)) :=
        mul_le_mul_of_nonneg_left hlog (by positivity)
      _ ≤ C*((u:ℝ)/T)^θ * (D*((T:ℝ)/u)^(θ/2)*log (2+|x|)) :=
        mul_le_mul_of_nonneg_right hhi (by positivity)
      _ = C*D*((u:ℝ)/T)^(θ/2)*log (2+|x|) := by
        have he : ((u:ℝ)/T)^θ * ((T:ℝ)/u)^(θ/2) = ((u:ℝ)/T)^(θ/2) := by
          rw [← inv_div (u:ℝ) T, inv_rpow (by positivity), ← div_eq_mul_inv,
            ← rpow_sub (by positivity), show θ - θ/2 = θ/2 by ring]
        rw [← he]
        ring
      _ ≤ _ := by gcongr
  · have he := rpow_le_rpow_of_exponent_le ht (half_le_self hθ.le)
    exact (mul_le_mul_of_nonneg_left
      (he.trans (rpow_le_rpow (by positivity) hr hθ.le)) hc.le).trans hlo

end LPP.Layer
