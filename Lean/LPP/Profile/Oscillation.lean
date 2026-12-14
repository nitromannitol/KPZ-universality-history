module

public import LPP.Profile.OscillationMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Logarithmic cost of translating the input, p. 57

Choose the auxiliary exponent `r + 3 log (2+n)`. There are only
`4*n+1` steps and this is at most the exponential of that exponent.
The resulting bound holds at every real moment order at least one.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped ENNReal

namespace LPP.Profile
open Stationary

def oscillationConstant (C D r : ℝ) : ℝ :=
  (1 + exp 1 * (C*r+D)) / Real.log 2 + exp 1 * C * 3

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C D r : ℝ}

theorem stepWindow_card (n : ℕ) : (stepWindow n).card = 4*n+1 := by
  rw [stepWindow,Int.card_Icc]
  omega

theorem stepWindow_card_le (n : ℕ) (hr : 1 ≤ r) :
    ((stepWindow n).card:ℝ) ≤ exp (r + 3 * Real.log (2+(n:ℝ))) := by
  rw [stepWindow_card, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one]
  refine le_trans ?_ (exp_le_exp.mpr (le_add_of_nonneg_left (zero_le_one.trans hr)))
  rw [show 3*Real.log (2+(n:ℝ)) = Real.log (2+(n:ℝ)) + Real.log (2+(n:ℝ)) +
    Real.log (2+(n:ℝ)) by ring, exp_add, exp_add, exp_log (by positivity)]
  nlinarith only [Nat.cast_nonneg (α := ℝ) n, sq_nonneg (n:ℝ),
    pow_nonneg (Nat.cast_nonneg (α := ℝ) n) 3]

theorem oscillationConstant_pos (hC : 0 ≤ C) (hD : 0 ≤ D) (hr : 1 ≤ r) :
    0 < oscillationConstant C D r := by
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hr₀ := zero_lt_one.trans_le hr
  unfold oscillationConstant
  positivity

theorem oscillationConstant_bound (hC : 0 ≤ C) (hD : 0 ≤ D) (n : ℕ) (hr : 1 ≤ r) :
    1 + exp 1 * (C*(r + 3*Real.log (2+(n:ℝ))) + D) ≤
      oscillationConstant C D r * Real.log (2+(n:ℝ)) := by
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hr₀ := zero_lt_one.trans_le hr
  have h := mul_le_mul_of_nonneg_left
    (Real.log_le_log (by norm_num : (0:ℝ) < 2) (le_add_of_nonneg_right (Nat.cast_nonneg n)))
    (show 0 ≤ (1 + exp 1 * (C*r+D)) / Real.log 2 by positivity)
  rw [div_mul_cancel₀ _ hl.ne'] at h
  unfold oscillationConstant
  linarith only [h]

theorem eLpNorm_U (hmax : MaxBound μ p ν C) (hC : 0 ≤ C) (hd : |Shape.slope μ p| ≤ D)
    (n : ℕ) (hr : 1 ≤ r) :
    eLpNorm (U n) (ENNReal.ofReal r) (ν : Measure State) ≤
      ENNReal.ofReal (oscillationConstant C D r * Real.log (2+(n:ℝ))) := by
  let s := r + 3 * Real.log (2+(n:ℝ))
  have hl : 0 ≤ Real.log (2+(n:ℝ)) := Real.log_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) n])
  have hrs : r ≤ s := le_add_of_nonneg_right (by positivity)
  have hs := hr.trans hrs
  have hs₀ := zero_lt_one.trans_le hs
  have hr' : 1 ≤ ENNReal.ofReal r := by simpa using ENNReal.ofReal_le_ofReal hr
  have hD := (abs_nonneg _).trans hd
  have hne : (stepWindow n).Nonempty := Finset.card_pos.mp (by rw [stepWindow_card]; omega)
  have hm := eLpNorm_rowMax_exp (measurable_stepRow n) hne hs₀ (stepWindow_card_le n hr)
    (fun i _ => eLpNorm_stepRow hmax hC hd n i hs)
  refine le_trans ?_ (ENNReal.ofReal_le_ofReal (oscillationConstant_bound hC hD n hr))
  change eLpNorm ((fun _ : State => (1:ℝ)) + (rowMax (stepWindow n) ∘ stepRow n))
    (ENNReal.ofReal r) (ν : Measure State) ≤ ENNReal.ofReal (1 + exp 1 * (C*s+D))
  rw [ENNReal.ofReal_add zero_le_one (by positivity)]
  refine (eLpNorm_add_le hr').trans (add_le_add ?_
    ((eLpNorm_le_eLpNorm_of_exponent_le (ENNReal.ofReal_le_ofReal hrs)).trans hm))
  rw [eLpNorm_const (1:ℝ) (one_pos.trans_le hr').ne' (IsProbabilityMeasure.ne_zero (ν : Measure State)),
    Real.eNorm_eq_ofReal_abs, abs_one, measure_univ, ENNReal.one_rpow, mul_one]

theorem MaxBound.mono (hmax : MaxBound μ p ν C) {B : ℝ} (h : C ≤ B) : MaxBound μ p ν B := by
  intro x u hu s hs k
  exact (hmax x u hu s hs k).trans (ENNReal.ofReal_le_ofReal
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h (zero_le_one.trans hs))
      (sqrt_nonneg _)))

theorem memLp_U (hmax : MaxBound μ p ν C) (n : ℕ) (hr : 1 ≤ r) :
    MemLp (U n) (ENNReal.ofReal r) (ν : Measure State) :=
  (eLpNorm_U (hmax.mono (le_abs_self _)) (abs_nonneg _) le_rfl n hr).trans_lt
    ENNReal.ofReal_lt_top

end LPP.Profile
