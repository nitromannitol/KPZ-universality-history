module

public import LPP.Layer.SpatialProbability
public import LPP.Layer.Output
public import LPP.Layer.UniformCommunication
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Spatial estimate in (7.2), pp. 90–91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Uniform spatial comparison for fixed input and output layers, simultaneously
over all communicating pairs in the window satisfying the prescribed gap. -/
theorem spatial (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ C P θ D c χ : ℝ, 1 ≤ C ∧ 1 ≤ P ∧ θ ∈ Ioc (0:ℝ) 1 ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ (s : ℤ) (c₀ : ℝ),
        (iid μ).real {ω | ¬ Spatial μ p hT s c₀ R θ (C*R^P) ω} ≤
          D*Real.exp (-c*R^χ) := by
  obtain ⟨C,P,c,θ,χ,hC,hP,hc,hθ,hχ,ho⟩ := output_tail_alpha hμ hp₀ hI hα hB
  obtain ⟨K,Q,_,_,hg⟩ := window_communicates hμ hp₀ hI
  let E := B / weightSpread μ
  let C' := max K (2*C+E)
  have hE : 0 ≤ E := div_nonneg (zero_le_one.trans hB) (weightSpread_pos hμ).le
  have hF : 2*C+E ≤ C' := le_max_right ..
  have hCC : C ≤ C' := by linarith only [hF,hC,hE]
  have hC' := zero_lt_one.trans_le (hC.trans hCC)
  have hP' := hP.trans (le_max_left P Q)
  refine ⟨C',max P Q,θ,4*C,c,χ,hC.trans hCC,hP',⟨hθ.1,hθ.2.trans hα.2.le⟩,
    by linarith only [hC],hc,hχ,?_⟩
  intro p hp T hT hrec R hR hlarge s c₀
  have hp' := hp₀.trans_le hp.1
  have hr : 1 ≤ R := by linarith
  have hr' := zero_lt_one.trans_le hr
  have hpow : R^P ≤ R^(max P Q) := Real.rpow_le_rpow_of_exponent_le hr (le_max_left ..)
  have hco : C*R^P ≤ (T:ℝ) :=
    (mul_le_mul hCC hpow (by positivity) hC'.le).trans hlarge
  have hcg : K*R^Q ≤ (T:ℝ) :=
    (mul_le_mul (show K ≤ C' from le_max_left ..)
      (Real.rpow_le_rpow_of_exponent_le hr (le_max_right ..)) (by positivity) hC'.le).trans hlarge
  have hM : 0 ≤ C*R^P := mul_nonneg (zero_le_one.trans hC) (by positivity)
  have hs := spatial_probability hμ hp' hrec hB hθ hM
    (hg p hp hT R hr hcg s c₀) (ho p hp hT hrec R hR hco)
  have he : 2*(C*R^P) + E ≤ C'*R^(max P Q) := by
    calc
      _ ≤ 2*(C*R^P) + E*R^P := add_le_add le_rfl
        (le_mul_of_one_le_right hE (Real.one_le_rpow hr (zero_le_one.trans hP)))
      _ = (2*C+E)*R^P := by ring
      _ ≤ _ := mul_le_mul hF hpow (by positivity) hC'.le
  rw [mul_assoc (4:ℝ)]
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _)) hs
  intro ω hω hbad
  exact hω (Spatial.mono hbad (costScale_pos hμ hp' hT).le he)

end LPP.Layer
