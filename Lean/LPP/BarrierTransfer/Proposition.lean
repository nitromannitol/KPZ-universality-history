module

public import LPP.BarrierTransfer.Raw
public import Mathlib.Analysis.MeanInequalitiesPow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Replacement of the two evolved barriers by Brownian increments, (14.6) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierTransfer

open Evolution TwoSided Landscape ParabolicBox Cylinder HeightChange BrownianTilt

variable {W P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}
    {h t v u x a c d : ℝ} {M : Landscape.Field} {w f g : Curve}
    {Ω : Type*} [MeasurableSpace Ω]

open Real

private theorem combine {C e r : ℝ} (hC : 0 < C) (he : 0 < e) (hr : 0 ≤ r) (a : ℝ) :
    C * exp (-e*a^2) + exp (5*a) * (r + C * exp (-e*a^2)) ^ (5/6:ℝ) ≤
      (C + C ^ (5/6:ℝ) * exp (25/e) + 1) *
        (exp (-(e/2)*a^2) + exp (5*a) * r ^ (5/6:ℝ)) := by
  have hh := Real.rpow_add_le_add_rpow hr
    (mul_nonneg hC.le (exp_pos (-e*a^2)).le) (by norm_num : (0:ℝ) ≤ 5/6) (by norm_num)
  have h₁ : exp (-e*a^2) ≤ exp (-(e/2)*a^2) := exp_le_exp.mpr
    (by linarith only [mul_nonneg he.le (sq_nonneg a)])
  have h₂ : exp (5*a) * (C * exp (-e*a^2)) ^ (5/6:ℝ) ≤
      C ^ (5/6:ℝ) * exp (25/e) * exp (-(e/2)*a^2) := by
    rw [Real.mul_rpow hC.le (exp_pos _).le,← Real.exp_mul,mul_left_comm,
      mul_assoc (C ^ (5/6:ℝ)),← exp_add,← exp_add]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    rw [exp_le_exp,← sub_le_iff_le_add,le_div_iff₀ he]
    linarith only [sq_nonneg (e*a-10),sq_nonneg (e*a)]
  refine (add_le_add (mul_le_mul_of_nonneg_left h₁ hC.le)
    (mul_le_mul_of_nonneg_left hh (exp_pos _).le)).trans ?_
  rw [mul_add]
  let K := C + C ^ (5/6:ℝ) * exp (25/e)
  have hK : 0 < K := by unfold K; positivity
  have ht : (1:ℝ) ≤ K+1 := by linarith
  refine le_trans (b:=K * exp (-(e/2)*a^2) + exp (5*a) * r ^ (5/6:ℝ)) ?_ ?_
  · unfold K
    linarith only [h₂]
  rw [mul_add (K+1)]
  exact add_le_add (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
    (exp_pos _).le) (le_mul_of_one_le_left (by positivity) ht)

theorem replacement (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (h₁ : T3 ν) (h₂ : T3 τ) (ht : 0 < t) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ {u v : ℝ}, u ≤ t → v ≤ t → ∀ (x a : ℝ), 2 ≤ a →
      ∀ {Ω : Type*} [MeasurableSpace Ω] (H : Measure Ω) [IsProbabilityMeasure H]
      {E : Set ((Curve × Curve) × Ω)}, Local x E →
      (trials P Q ν τ H).real (observe u v ⁻¹' E) ≤
        C * (Real.exp (-c*a^2) + Real.exp (5*a) * ((reference W H).real E) ^ (5/6:ℝ)) := by
  obtain ⟨D,C,e,hD,hC,he,h⟩ := raw hW hP hQ hν hτ h₁ h₂ ht
  refine ⟨D*(C+C^(5/6:ℝ)*exp (25/e)+1),e/2,by positivity,by positivity,?_⟩
  intro u v hu hv x a ha Ω m H hH E hE
  rw [mul_assoc D]
  exact (h hu hv x a ha H hE).trans
    (mul_le_mul_of_nonneg_left (combine hC he measureReal_nonneg a) hD.le)

end LPP.BarrierTransfer
