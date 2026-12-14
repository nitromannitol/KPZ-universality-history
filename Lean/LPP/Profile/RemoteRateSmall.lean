module

public import LPP.Profile.OscillationFreeze
public import LPP.Profile.AverageTkDisplacement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Uniform control of the finite initial time range, pp. 58–59

During the translation the linear test differs from its value at the
initial output by at most twice U. Together with the variation bound
this controls the integral in terms of two second moments.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Interval

namespace LPP.Profile
open Stationary Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C D a : ℝ} {k : ℤ} {n : ℕ}

theorem integral_sq_U_le (hmax : MaxBound μ p ν C) (hC : 0 ≤ C) (hd : |Shape.slope μ p| ≤ D)
    (n : ℕ) : (∫ σ, U n σ ^ 2 ∂(ν : Measure State)) ≤
      (oscillationConstant C D 2 * Real.log (2+(n:ℝ))) ^ 2 := by
  have hc := oscillationConstant_pos hC ((abs_nonneg _).trans hd) (show 1 ≤ (2:ℝ) by norm_num)
  have hl : 0 ≤ Real.log (2+(n:ℝ)) :=
    Real.log_nonneg (by linarith only [Nat.cast_nonneg (α := ℝ) n])
  have he := eLpNorm_U hmax hC hd n (show 1 ≤ (2:ℝ) by norm_num)
  rw [ENNReal.ofReal_ofNat] at he
  have h := pow_le_pow_left₀ zero_le he 2
  rw [eLpNorm_two_sq (measurable_U n), ← ENNReal.ofReal_pow (by positivity)] at h
  simp only [sq_abs] at h
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ fun _ => sq_nonneg _)
    ((measurable_U n).pow_const 2).aestronglyMeasurable]
  exact ENNReal.toReal_le_of_le_ofReal (by positivity) h

theorem ae_abs_translateIntegral_Tk_le (hν : RecoveringLaw (iidLaw μ) ν)
    (hk : |k| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (d : ℝ) :
    ∀ᵐ σ ∂(ν : Measure State), |translateIntegral k n a (Tk d k) σ| ≤
      9 * U n σ ^ 2 + Tk d k (H 0 σ) ^ 2 := by
  have ht : Continuous (Tk d k) := by unfold Tk; fun_prop
  have hb : ∀ᵐ σ ∂(ν : Measure State), let h := pinned (-(n:ℤ)) σ
      ∀ x ∈ Icc (k-n) k, ∀ z ∈ [[h x, h (x+1) + a]],
        |Tk d k (Qs (later n σ) n (segment h x a z)) - Tk d k (Qs (later n σ) n h)| ≤
          2 * U n σ := by
    refine ae_of_all _ fun σ => ?_
    intro h x _ z hz
    simp only [Tk,add_sub_add_right_eq_sub]
    rw [sub_sub_sub_comm, two_mul]
    exact (abs_sub ..).trans (add_le_add
      (abs_Qs_segment_sub_le_U (by simp : |(0:ℤ)| ≤ (n:ℤ)) ha σ x hz)
      (abs_Qs_segment_sub_le_U hk ha σ x hz))
  have he := ae_translateIntegral_sub_mul_H_le hν hk ha ht (Tk_add_const d k)
    (E := fun σ => 2 * U n σ) hb
  filter_upwards [he] with σ hσ
  have htri (x y : ℝ) : |x| ≤ |x-y| + |y| := by simpa only [sub_zero] using abs_sub_le x y 0
  refine (htri _ _).trans ((add_le_add hσ le_rfl).trans ?_)
  rw [abs_mul]
  refine (add_le_add le_rfl (mul_le_mul_of_nonneg_left (abs_Dstar_le_U hk ha σ)
    (abs_nonneg _))).trans ?_
  nlinarith only [sq_nonneg (|Tk d k (H 0 σ)| - U n σ),sq_abs (Tk d k (H 0 σ)),
    sq_nonneg (Tk d k (H 0 σ)),sq_nonneg (U n σ)]


theorem abs_M_Tk_basic (hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : MaxBound μ p ν C) (hC : 0 ≤ C) (hd : |Shape.slope μ p| ≤ D)
    (hk : 0 < k) (hkn : k ≤ (n:ℤ)) (ha : |a| ≤ 1/8) :
    |M ν k n a (Tk (Shape.slope μ p) k)| ≤
      9 * (oscillationConstant C D 2 * Real.log (2+(n:ℝ))) ^ 2 + 4 * C^2 * k := by
  have hu : MemLp (U n) 2 (ν : Measure State) := by
    simpa using memLp_U hmax n (show (1:ℝ) ≤ 2 by norm_num)
  have ht := memLp_Tk hmax k
  have hb := ae_abs_translateIntegral_Tk_le hν (k := k)
     (show |k| ≤ (n:ℤ) by rwa [abs_of_pos hk]) ha (Shape.slope μ p)
  have hs : (∫ σ, Tk (Shape.slope μ p) k (H 0 σ) ^ 2 ∂(ν : Measure State)) ≤
      4 * C^2 * k := by
    simpa only [shiftTk, add_zero, abs_of_pos (Int.cast_pos.mpr hk)] using
      integral_sq_shiftTk_le hν hmax k 0
  unfold M
  rw [← Real.norm_eq_abs]
  refine (norm_integral_le_integral_norm _).trans ?_
  simp only [Real.norm_eq_abs]
  refine (integral_mono_of_nonneg (ae_of_all _ fun _ => abs_nonneg _)
    ((hu.integrable_sq.const_mul 9).fun_add ht.integrable_sq) hb).trans ?_
  rw [integral_add (hu.integrable_sq.const_mul 9) ht.integrable_sq,integral_const_mul]
  exact add_le_add (mul_le_mul_of_nonneg_left (integral_sq_U_le hmax hC hd n) (by norm_num)) hs

end LPP.Profile
