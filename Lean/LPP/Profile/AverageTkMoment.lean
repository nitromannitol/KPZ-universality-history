module

public import LPP.Profile.AverageTkBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The second moment of a spatial average of the linear test, p. 59

The estimates use (4.3) and stationarity. They require no independence
between translations and are uniform in the slope when the maximal
moment constant is uniform.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {p C : ℝ}
  (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)

theorem integral_sq_shiftTk (hν : RecoveringLaw (iidLaw μ) ν) (d : ℝ) (k r : ℤ) :
    (∫ σ, shiftTk d k r (H 0 σ) ^ 2 ∂(ν : Measure State)) = V ν d k := by
  have he := integral_sq_Z_sub hν d (k+r) r
  rw [add_sub_cancel_right] at he
  simp_rw [shiftTk_eq_Z_sub, ← neg_sub (Z d (k+r) _) (Z d r _), neg_sq]
  exact he

include hmax

theorem memLp_shiftTk (k r : ℤ) :
    MemLp (fun σ => shiftTk (Shape.slope μ p) k r (H 0 σ)) 2 (ν : Measure State) := by
  simp only [shiftTk_eq_Z_sub]
  exact (memLp_Z_two hmax r).sub (memLp_Z_two hmax (k+r))

theorem memLp_averageTk (k : ℤ) (L : ℕ) :
    MemLp (fun σ => averageTk (Shape.slope μ p) k L (H 0 σ)) 2 (ν : Measure State) := by
  simp only [averageTk,div_eq_mul_inv]
  exact (memLp_finsetSum (Finset.range L)
    (f := fun r σ => shiftTk (Shape.slope μ p) k r (H 0 σ))
    (fun r _ => memLp_shiftTk hmax k r)).mul_const _

include hν

theorem integral_shiftTk (k r : ℤ) :
    (∫ σ, shiftTk (Shape.slope μ p) k r (H 0 σ) ∂(ν : Measure State)) = 0 := by
  simp_rw [shiftTk_eq_Z_sub]
  rw [integral_sub ((memLp_Z_two hmax r).integrable (by norm_num))
    ((memLp_Z_two hmax (k+r)).integrable (by norm_num)),
    integral_Z_of_maxBound hmax hν, integral_Z_of_maxBound hmax hν, sub_zero]

theorem integral_averageTk (k : ℤ) (L : ℕ) :
    (∫ σ, averageTk (Shape.slope μ p) k L (H 0 σ) ∂(ν : Measure State)) = 0 := by
  unfold averageTk
  rw [integral_div, integral_finsetSum (Finset.range L)
    (f := fun r σ => shiftTk (Shape.slope μ p) k r (H 0 σ)) (fun r _ =>
    (memLp_shiftTk hmax k r).integrable (by norm_num))]
  simp only [integral_shiftTk hν hmax, Finset.sum_const_zero, zero_div]

theorem integral_sq_shiftTk_le (k r : ℤ) :
    (∫ σ, shiftTk (Shape.slope μ p) k r (H 0 σ) ^ 2 ∂(ν : Measure State)) ≤
      4 * C^2 * |(k:ℝ)| := by
  rw [integral_sq_shiftTk hν]
  exact V_le hmax _

theorem integral_sq_averageTk_le {k : ℤ} (hk : 0 ≤ k) (L : ℕ) :
    (∫ σ, averageTk (Shape.slope μ p) k L (H 0 σ) ^ 2 ∂(ν : Measure State)) ≤
      4 * C^2 * (k:ℝ)^2 / L := by
  rcases L.eq_zero_or_pos with rfl | hL
  · simp [averageTk]
  let A (i : ℕ) (σ : State) := shiftTk (Shape.slope μ p) L i (H 0 σ)
  let S := Finset.range k.toNat
  have hk' : (S.card : ℝ) = k := by
    simp only [S,Finset.card_range]
    exact_mod_cast Int.toNat_of_nonneg hk
  have hi (i : ℕ) (_ : i ∈ S) : Integrable (fun σ => A i σ ^ 2) (ν : Measure State) :=
    (memLp_shiftTk hmax L i).integrable_sq
  have hb (σ : State) : averageTk (Shape.slope μ p) k L (H 0 σ) ^ 2 ≤
      (k:ℝ) * (∑ i ∈ S, A i σ ^ 2) / (L:ℝ)^2 := by
    rw [averageTk_exchange _ hk,div_pow]
    refine div_le_div_of_nonneg_right ?_ (sq_nonneg _)
    have hc := Finset.sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => A i σ)
    simpa only [one_mul,one_pow,Finset.sum_const,nsmul_eq_mul,mul_one,hk'] using hc
  have hi' := ((integrable_finsetSum S hi).const_mul (k:ℝ)).div_const ((L:ℝ)^2)
  refine (integral_mono (memLp_averageTk hmax k L).integrable_sq hi' hb).trans ?_
  rw [integral_div,integral_const_mul,integral_finsetSum S hi]
  have ha (i : ℕ) : (∫ σ, A i σ ^ 2 ∂(ν : Measure State)) ≤ 4 * C^2 * L := by
    simpa only [A,Int.cast_natCast,Nat.abs_cast] using integral_sq_shiftTk_le hν hmax L i
  have hs := Finset.sum_le_sum (s := S) (fun i _ => ha i)
  rw [Finset.sum_const,nsmul_eq_mul,hk'] at hs
  refine (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left hs (Int.cast_nonneg hk)) (sq_nonneg (L:ℝ))).trans_eq ?_
  have hL' : 0 < (L:ℝ) := Nat.cast_pos.mpr hL
  field_simp

theorem sqrt_integral_sq_averageTk_le {k : ℤ} (hk : 0 ≤ k) (L : ℕ) :
    Real.sqrt (∫ σ, averageTk (Shape.slope μ p) k L (H 0 σ) ^ 2 ∂(ν : Measure State)) ≤
      2 * |C| * k / Real.sqrt L := by
  refine (Real.sqrt_le_sqrt (integral_sq_averageTk_le hν hmax hk L)).trans_eq ?_
  rw [Real.sqrt_div (by positivity), show (4:ℝ) * C^2 * (k:ℝ)^2 = (2*C*k)^2 by ring,
    Real.sqrt_sq_eq_abs,abs_mul, abs_mul, abs_of_nonneg (Int.cast_nonneg hk)]
  norm_num

end LPP.Profile
