module

public import LPP.Density.VarianceLowerBasic
public import LPP.Density.VarianceLowerMoment
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# From the lower bound on the two-site measure to (5.2), pp. 62–63

The variance bound summed from (4.7) and the fourth-moment bound from
(4.3) give an explicit lower bound on the first absolute moment. The
constants are uniform once the constant in (5.1) and a common maximal
constant are fixed.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density
open Stationary Profile Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v b C : ℝ} {k : ℤ}

theorem integral_abs_Z_lower (r : Realization μ v) (hμ : ConditionB μ) (hb : 0 < b)
    (hq : ∀ j : ℤ, 0 < j → b / Real.log (2+(j:ℝ))^18 ≤
      (Dij μ r.ν 0 j (fun _ => 1)).toReal) (hr : r.C ≤ C) (hk : 0 < k) :
    Real.sqrt (2*b)^3 / (4*C)^2 * Real.sqrt k / Real.log (2+(k:ℝ))^27 ≤
      ∫ σ, |Z (deriv (simplex μ) v) k σ| ∂(r.ν : Measure State) := by
  have hC := r.constant_pos.trans_le hr
  have hk' : 0 < (k:ℝ) := Int.cast_pos.mpr hk
  have hl : 0 < Real.log (2+(k:ℝ)) := Real.log_pos (by linarith only [hk'])
  let s := Real.sqrt (2*b) * Real.sqrt k / Real.log (2+(k:ℝ))^9
  have hs : 0 < s := by unfold s; positivity
  have hs' : s^2 = 2*b*k / Real.log (2+(k:ℝ))^18 := by
    unfold s
    rw [div_pow,mul_pow,Real.sq_sqrt (by positivity),Real.sq_sqrt hk'.le,← pow_mul]
  have h₂ : s^2 ≤ V r.ν (deriv (simplex μ) v) k :=
    hs'.trans_le (variance_lower r hμ hb hq hk)
  have hi := memLp_Z_two r.maximal k
  rw [r.slope_eq] at hi
  obtain ⟨hi₄,h₄⟩ := integral_abs_Z_four r hr hk
  refine le_trans ?_ (integral_abs_lower_of_moments hs
    (show 0 < 4*C*Real.sqrt k by positivity) hi hi₄ h₂ h₄)
  unfold s
  apply le_of_eq
  field_simp

theorem variance_and_integral_lower (hμ : ConditionB μ) (hb : 0 < b) (hC : 0 < C) :
    ∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ {v : ℝ} (r : Realization μ v), r.C ≤ C →
      (∀ j : ℤ, 0 < j → b / Real.log (2+(j:ℝ))^18 ≤
        (Dij μ r.ν 0 j (fun _ => 1)).toReal) →
      ∀ k : ℤ, 0 < k →
        c*k / Real.log (2+(k:ℝ))^18 ≤ V r.ν (deriv (simplex μ) v) k ∧
        c' * Real.sqrt k / Real.log (2+(k:ℝ))^27 ≤
          ∫ σ, |Z (deriv (simplex μ) v) k σ| ∂(r.ν : Measure State) := by
  refine ⟨2*b,Real.sqrt (2*b)^3 / (4*C)^2,by positivity,by positivity,?_⟩
  intro v r hr hq k hk
  exact ⟨variance_lower r hμ hb hq hk,integral_abs_Z_lower r hμ hb hq hr hk⟩

end LPP.Density
