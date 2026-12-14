module

public import LPP.ProfileRate.Moments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A truncation estimate for the change of variance with the slope -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

open Directional
variable {w : ℝ} {s : Realization μ w} {r : Realization μ v}

theorem square_truncation (x y t : ℝ) (ht : 0 < t) :
    x^2-y^2 ≤ 2*t*|x-y| + |x|^4 / t^2 := by
  rcases le_total |x| t with hx | hx
  · have h : x*(x-y) ≤ t*|x-y| := by
      refine (le_abs_self _).trans ?_
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_right hx (abs_nonneg _)
    have hl : 0 ≤ |x|^4/t^2 := by positivity
    linarith only [sq_nonneg (x-y),hl,h]
  have h : x^2 ≤ |x|^4/t^2 := by
    rw [le_div_iff₀ (sq_pos_of_pos ht),show 4=2*2 by norm_num,pow_mul,sq_abs,pow_two (x^2)]
    refine mul_le_mul_of_nonneg_left ?_ (sq_nonneg _)
    simpa [sq_abs] using pow_le_pow_left₀ ht.le hx 2
  linarith only [h,sq_nonneg y,show 0 ≤ 2*t*|x-y| by positivity]

theorem variance_change (r : Realization μ v) (s : Realization μ w)
    (hr : r.C ≤ C) {k : ℕ} (hk : 1 ≤ k) {e : ℝ}
    (hd : (∫ ω, |common r k ω - common s k ω| ∂iid μ) ≤ 2*e*(k:ℝ)) :
    horizontalVariance μ r.B k / (k:ℝ) - horizontalVariance μ s.B k / (k:ℝ) ≤
      4*e*(k:ℝ) + (4*C)^4 / (k:ℝ) := by
  have hk' : 0 < (k:ℝ) := Nat.cast_pos.mpr hk
  have hf := memLp_common r k
  have hg := memLp_common s k
  have hi : Integrable (fun ω => |common r k ω - common s k ω|) (iid μ) :=
    ((hf.sub hg).integrable (by norm_num)).abs
  obtain ⟨hj,h₄⟩ := fourth_common r hr hk
  have hl : (∫ ω, common r k ω^2 - common s k ω^2 ∂iid μ) ≤
      ∫ ω, 2*(k:ℝ)*|common r k ω-common s k ω| + |common r k ω|^4 / (k:ℝ)^2 ∂iid μ :=
    integral_mono (hf.integrable_sq.sub hg.integrable_sq)
      ((hi.const_mul (2*(k:ℝ))).add (hj.div_const _)) (fun ω => square_truncation _ _ _ hk')
  rw [integral_sub hf.integrable_sq hg.integrable_sq, square_common, square_common,
    integral_add (hi.const_mul (2*(k:ℝ))) (hj.div_const _), integral_const_mul, integral_div] at hl
  rw [← sub_div,div_le_iff₀ hk']
  refine hl.trans ((add_le_add (mul_le_mul_of_nonneg_left hd (by positivity))
    (div_le_div_of_nonneg_right h₄ (sq_nonneg (k:ℝ)))).trans_eq ?_)
  field_simp
  ring

theorem variance_difference (hμ : ConditionB μ) (r : Realization μ v) (s : Realization μ w)
    (hr : r.C ≤ C) (hs : s.C ≤ C)
    (hd : deriv (simplex μ) v < deriv (simplex μ) w) {k : ℕ} (hk : 1 ≤ k) :
    |horizontalVariance μ r.B k / (k:ℝ) - horizontalVariance μ s.B k / (k:ℝ)| ≤
      4*(deriv (simplex μ) w - deriv (simplex μ) v)*(k:ℝ) + (4*C)^4 / (k:ℝ) := by
  have he := common_diff hμ r s hd k
  refine abs_sub_le_iff.mpr ⟨variance_change r s hr hk he, variance_change s r hs hk ?_⟩
  simpa only [abs_sub_comm] using he


end LPP.ReportRatio
