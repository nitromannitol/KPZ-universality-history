module

public import LPP.Profile.Gradient
public import LPP.Profile.GradientSum
public import LPP.Profile.AverageTkDisplacement
public import LPP.Profile.RemoteRateBasic
public import LPP.Profile.OscillationSquare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The three errors for the linear test on p. 59 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile
open Stationary Shape

/-- Absorb the freezing, displacement and averaging constants into one
constant independent of the distance between the two sites. -/
theorem combine_remote {C F R k L t z : ℝ} (hC : 0 ≤ C) (hF : 0 ≤ F) (hR : 0 ≤ R)
    (hk : 1 ≤ k) (hL : 0 ≤ L) (ht : 0 ≤ t) (hz : 0 ≤ z) :
    k * (R*t) * (4 * (F*z)) +
      (2*C*Real.sqrt k*(L*(R*t)) + (2*C*k/Real.sqrt L) * (F*z)) ≤
    (4*R*F + 2*C*R + 2*C*F)*k*(t*z + L*t + z / Real.sqrt L) := by
  have hk' := zero_le_one.trans hk
  have h₁ : Real.sqrt k ≤ k := by
    rw [Real.sqrt_le_iff]
    exact ⟨hk', by nlinarith only [mul_le_mul_of_nonneg_left hk hk']⟩
  let A := 4*R*F + 2*C*R + 2*C*F
  have ha : 4*R*F ≤ A := by
    unfold A
    exact le_add_of_le_of_nonneg (le_add_of_nonneg_right (by positivity)) (by positivity)
  have hb : 2*C*R ≤ A := by
    unfold A
    exact le_add_of_le_of_nonneg (le_add_of_nonneg_left (by positivity)) (by positivity)
  have hc : 2*C*F ≤ A := by unfold A; exact le_add_of_nonneg_left (by positivity)

  calc
    _ ≤ (4*R*F)*(k*(t*z)) + ((2*C*R)*(k*(L*t)) + (2*C*F)*(k*(z / Real.sqrt L))) := by
      refine add_le_add (le_of_eq (by ring)) (add_le_add ?_ (le_of_eq (by ring)))
      exact (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left h₁ (show 0 ≤ 2*C by positivity))
        (show 0 ≤ L*(R*t) by positivity)).trans_eq (by ring)
    _ ≤ A*(k*(t*z)) + (A*(k*(L*t)) + A*(k*(z / Real.sqrt L))) :=
      add_le_add (mul_le_mul_of_nonneg_right ha (by positivity))
        (add_le_add (mul_le_mul_of_nonneg_right hb (by positivity))
          (mul_le_mul_of_nonneg_right hc (by positivity)))
    _ = _ := by unfold A; ring

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p C D R a : ℝ} {k : ℤ} {n L : ℕ}

theorem linear_test_error (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : MaxBound μ p ν C) (hC : 0 ≤ C) (hd : |Shape.slope μ p| ≤ D)
    (hR : 0 ≤ R) (hc : GradientControl ν (Shape.slope μ p) n (R*(n:ℝ)^(-1/36:ℝ)))
    (hk : 0 < k) (hkn : 8*k ≤ (n:ℤ)) (ha : |a| ≤ 1/8)
    (hL : 1 ≤ L) (hLn : 8*L ≤ n) :
    |M ν k n a (Tk (Shape.slope μ p) k)| ≤
    (4*R*oscillationConstant C D 2 + 2*C*R + 2*C*oscillationConstant C D 2) *
      k * remoteError n L := by
  let t := (n:ℝ)^(-1/36:ℝ)
  have ht : 0 ≤ t := by unfold t; positivity
  have hj : |k| ≤ (n:ℤ) := by rw [abs_of_pos hk]; omega
  have hf := hc.Tk (mul_nonneg hR ht) hμ hν hmax hC hd hk.le hkn ha

  have hδ (r : ℕ) (hr : r < L) :
      Real.sqrt (∫ σ, (Dstar (k+r) n a σ - Dstar k n a σ)^2 ∂(ν : Measure State)) ≤
        L*(R*t) := by
    refine le_trans (hc.Dstar (mul_nonneg hR ht) ?_ ha)
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hr.le) (by positivity))
    intro i hi
    rw [mem_Ico] at hi
    rw [abs_of_nonneg (hk.le.trans hi.1)]
    omega
  have h := abs_integral_Tk_Dstar_le hν hmax hk.le hL (memLp_Dstar_two hmax hj ha) hδ
  rw [abs_of_nonneg hC] at h
  have hb := h.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (sqrt_integral_sq_Dstar_le hmax hC hd hj ha)
    (show 0 ≤ 2 * C * (k:ℝ) / Real.sqrt L by positivity)))
  have hF := oscillationConstant_pos hC ((abs_nonneg _).trans hd) (show 1 ≤ (2:ℝ) by norm_num)
  have hk' : 1 ≤ (k:ℝ) := by exact_mod_cast (show 1 ≤ k by omega)
  have hz : 0 ≤ Real.log (2+(n:ℝ)) := Real.log_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) n])
  refine le_trans ?_ (combine_remote hC hF.le hR hk' (Nat.cast_nonneg L) ht hz)
  refine le_trans ?_ (add_le_add hf hb)
  simpa only [sub_zero] using abs_sub_le (M ν k n a (Tk (Shape.slope μ p) k))
    (∫ σ, Tk (Shape.slope μ p) k (H 0 σ) * Dstar k n a σ ∂(ν : Measure State)) 0

end LPP.Profile
