module

public import LPP.ProfileRate.Monotone
public import LPP.Density.VarianceLowerBasic
import Mathlib.Tactic.Linarith

/-! # Moments and the common-environment comparison of layer increments -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

open Directional
variable {w : ℝ} {s : Realization μ w} {r : Realization μ v}

theorem memLp_common (r : Realization μ v) (k : ℕ) :
    MemLp (common r k) 2 (iid μ) := by
  have hi := memLp_Z_two r.maximal k
  rw [r.slope_eq] at hi
  exact (law_common r k).symm.memLp_snd hi

theorem mean_common (r : Realization μ v) (k : ℕ) :
    (∫ ω, common r k ω ∂iid μ) = 0 := by
  have hi := integral_Z_of_maxBound r.maximal r.law k
  rw [r.slope_eq] at hi
  exact (law_common r k).integral_eq.trans hi

theorem square_common (r : Realization μ v) (k : ℕ) :
    (∫ ω, common r k ω ^ 2 ∂iid μ) = horizontalVariance μ r.B k := by
  rw [r.variance_eq]
  exact ((law_common r k).comp (show Measurable (fun x : ℝ => x ^ 2) by fun_prop)).integral_eq

theorem fourth_common (r : Realization μ v) (hr : r.C ≤ C) {k : ℕ} (hk : 1 ≤ k) :
    Integrable (fun ω => |common r k ω|^4) (iid μ) ∧
    (∫ ω, |common r k ω|^4 ∂iid μ) ≤ (4*C)^4 * (k:ℝ)^2 := by
  have h := (law_common r k).comp (show Measurable (fun x : ℝ => |x|^4) by fun_prop)
  obtain ⟨hi,h₄⟩ := Density.integral_abs_Z_four r hr (show 0 < (k:ℤ) by omega)
  refine ⟨h.symm.integrable_snd hi,h.integral_eq.trans_le (h₄.trans_eq ?_)⟩
  rw [Int.cast_natCast,mul_pow,show Real.sqrt (k:ℝ)^4 = (k:ℝ)^2 by
    rw [show 4 = 2*2 by norm_num,pow_mul,Real.sq_sqrt (Nat.cast_nonneg _)]]

theorem common_diff (hμ : ConditionB μ) (r : Realization μ v) (s : Realization μ w)
    (hd : deriv (simplex μ) v < deriv (simplex μ) w) (k : ℕ) :
    (∫ ω, |common r k ω - common s k ω| ∂iid μ) ≤
      2*(deriv (simplex μ) w - deriv (simplex μ) v)*(k:ℝ) := by
  let t := 2*(deriv (simplex μ) w - deriv (simplex μ) v)*(k:ℝ)
  have ht : 0 ≤ t := mul_nonneg (mul_nonneg zero_le_two (sub_nonneg.mpr hd.le)) (Nat.cast_nonneg _)
  have hf := (memLp_common r k).integrable (by norm_num)
  have hg := (memLp_common s k).integrable (by norm_num)
  have h : ∀ᵐ ω ∂iid μ, |common r k ω - common s k ω| ≤ common s k ω - common r k ω + t := by
    filter_upwards [B_mono hμ r s hd (show Northwest (-(site k 0)) 0 by simp [Northwest,site])]
      with ω hB
    refine abs_le.mpr ⟨by linarith only [ht],?_⟩
    unfold common t
    linarith only [hB]
  refine (integral_mono_ae (hf.sub hg).abs ((hg.sub hf).add (integrable_const t)) h).trans_eq ?_
  simp only [Pi.add_apply, Pi.sub_apply]
  rw [integral_add (f := fun ω => common s k ω - common r k ω) (hg.sub hf)
    (integrable_const t), integral_sub hg hf, mean_common,
    mean_common, integral_const, probReal_univ, one_smul, sub_self, zero_add]


end LPP.ReportRatio
