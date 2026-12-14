module

public import LPP.BarrierTail.Global
public import LPP.Support.Energy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The admissible height bound has a uniform second moment -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

theorem W0_tail (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {u v δ : ℝ}, u ≤ t → v ≤ t → δ ≤ 1 →
      ∀ x : ℝ, 0 ≤ x → (law W P Q ν τ A).real {z | x < W0 u v δ z} ≤
        C * Real.exp (-c*x) := by
  obtain ⟨C,c,R,hC,hc,hR,h⟩ := linear_tail hW hν hτ hA hP hQ ht
  refine ⟨C+Real.exp (c*(R+1)),c/4,by positivity,by positivity,?_⟩
  intro u v δ hu hv hδ x _
  by_cases hx : 4*(R+1) ≤ x
  · refine (measureReal_mono ?_).trans ((h hu hv hδ (x/4) (by linarith)).trans ?_)
    · intro z hz hh
      exact not_lt_of_ge (hh.bound.trans (by linarith)) hz
    rw [show -c * (x/4) = -(c/4)*x by ring]
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (Real.exp_pos _).le)
      (Real.exp_pos _).le
  refine measureReal_le_one.trans ?_
  rw [add_mul,← Real.exp_add]
  refine le_add_of_nonneg_of_le (by positivity) (Real.one_le_exp_iff.mpr ?_)
  nlinarith only [mul_le_mul_of_nonneg_left (le_of_not_ge hx) hc.le]

theorem W0_second (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) :
    ∃ K : ℝ, 0 < K ∧ ∀ {u v δ : ℝ}, u ≤ t → v ≤ t → δ ≤ 1 →
      MemLp (W0 u v δ) 2 (law W P Q ν τ A) ∧
      (∫ z, W0 u v δ z ^ 2 ∂law W P Q ν τ A) ≤ K := by
  obtain ⟨C,c,hC,hc,h⟩ := W0_tail hW hν hτ hA hP hQ ht
  let d := c/2
  have hd : 0 < d := half_pos hc
  have hd' : d < c := half_lt_self hc
  have hcd := sub_pos.mpr hd'
  refine ⟨2/d^2 * (1 + C*d/(c-d)),by positivity,?_⟩
  intro u v δ hu hv hδ
  obtain ⟨hi,he⟩ := Rhone.Probability.integrable_exp_mul_of_tail (law W P Q ν τ A)
    (measurable_W0 u v δ) (.of_forall fun z => (W0_pos u v δ z).le) hd hd' hC.le
    (fun z hz => by rw [← neg_mul]; exact h hu hv hδ z hz.le)
  have hb (z : Sample) : W0 u v δ z ^ 2 ≤ 2/d^2 * Real.exp (d * W0 u v δ z) := by
    have hv := Real.pow_div_factorial_le_exp _ (mul_nonneg hd.le (W0_pos u v δ z).le) 2
    norm_num [Nat.factorial,mul_pow] at hv
    rw [div_mul_eq_mul_div,le_div_iff₀ (sq_pos_of_pos hd)]
    linarith
  have hi' : Integrable (fun z => W0 u v δ z ^ 2) (law W P Q ν τ A) := by
    refine (hi.const_mul (2/d^2)).mono' (by fun_prop) (ae_of_all _ fun z => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
    exact hb z
  refine ⟨(memLp_two_iff_integrable_sq (measurable_W0 u v δ).aestronglyMeasurable).mpr hi',?_⟩
  refine le_trans (integral_mono hi' (hi.const_mul _) hb) ?_
  rw [integral_const_mul]
  exact mul_le_mul_of_nonneg_left he (by positivity)

end LPP.BarrierLength
