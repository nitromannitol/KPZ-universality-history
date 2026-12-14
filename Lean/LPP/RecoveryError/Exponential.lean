module

public import LPP.RecoveryError.Proposition
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Two simultaneous bounds on the retained tail, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.RecoveryError
open Stationary Profile SeparationLaw ReportGrid ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v K V L Q : ℝ}
    {P k n : ℕ} {g : Grid}

/-- The polynomial prefactor can be taken to be quadratic in the
window parameter, by raising the exponent used in the edge estimate. -/
theorem Ustar_exponential_tail (hμ : ConditionB μ) (hV : 0 < V) (hL : 0 ≤ L)
    (hK : 1 ≤ K) (hQ : 0 ≤ Q)
    (r : Realization μ v) (hr : r.C ≤ V) (hd : |Shape.slope μ r.p| ≤ L)
    (hg : g.Valid) (hT : 16*g.T ≤ (P:ℤ)) (hP : 2 ≤ P)
    (hn : P ≤ 2*n) (hq : ReportRatio.q r k ≤ Q) (u : ℝ) :
    let c := factor V L K
    let C := (Q+24)*Real.exp (1+1/c)
    (truncated μ r.ν g P k K).real {s | u < Ustar n s} ≤
      min Q (C*(2+(n:ℝ))^2*Real.exp (-u/c)) := by
  intro c C
  let ρ := truncated μ r.ν g P k K
  let := truncated_finite hμ r g P k K
  have hm : ρ.real {s | u < Ustar n s} ≤ Q := by
    refine (measureReal_mono (subset_univ _) (measure_ne_top _ _)).trans ?_
    exact (le_add_of_nonneg_right measureReal_nonneg).trans
      ((truncated_mass hμ r g P k K).le.trans hq)
  refine le_min hm ?_
  have hc : 0 < c := factor_pos hV hL hK
  let t := (u-cutoff c n)/c
  have he : C*(2+(n:ℝ))^2*Real.exp (-u/c) = (Q+24)*Real.exp (-t) := by
    have ht : -t = (1+1/c)+Real.log ((2+(n:ℝ))^2)+ -u/c := by
      rw [Real.log_pow]
      push_cast
      unfold t cutoff
      field_simp
      ring
    unfold C
    rw [ht,Real.exp_add _ (-u/c),Real.exp_add (1+1/c),Real.exp_log (by positivity)]
    ring
  rw [he]
  rcases le_total t 0 with ht|ht
  · exact hm.trans ((le_add_of_nonneg_right (by norm_num : (0:ℝ) ≤ 24)).trans
      (le_mul_of_one_le_right (by positivity) (Real.one_le_exp_iff.mpr (neg_nonneg.mpr ht))))
  have hh := Ustar_shifted_tail hμ hV hK r hr hd hg hT hP hn k t ht
  have hct : cutoff c n + c*t = u := by
    unfold t
    rw [mul_div_cancel₀ _ hc.ne']
    ring
  change ρ.real {s | cutoff c n + c*t < Ustar n s} ≤ _ at hh
  rw [hct] at hh
  exact hh.trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_left hQ) (by positivity))

end LPP.RecoveryError
