module

public import LPP.Profile.MomentPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Using the unrestricted signed mean in the comparison on p. 57 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile

private theorem interpolate_good {y t : ℝ} (ht : 0 < t) (hy : 0 ≤ y) :
    y^2 ≤ t*y + y^4 / t^2 := by
  rcases le_total y t with h | h
  · exact le_add_of_le_of_nonneg (by nlinarith only [mul_le_mul_of_nonneg_right h hy])
      (by positivity)
  have he : y^2 ≤ y^4 / t^2 := by
    rw [le_div_iff₀ (by positivity : 0 < t^2)]
    nlinarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht.le h 2) (sq_nonneg y)]
  exact le_add_of_nonneg_of_le (by positivity) he

private theorem interpolate_bad {y z t b : ℝ} (ht : 0 < t) (hb : 0 < b) :
    z^2 ≤ t*y + y^4 / t^2 + z^4 / b + (t^2+b) := by
  have hz : z^2 ≤ z^4 / b + b := by
    rw [← sub_le_iff_le_add, le_div_iff₀ hb]
    nlinarith only [sq_nonneg (z^2 - b), mul_nonneg (sq_nonneg z) hb.le]
  have hy : 0 ≤ t*y + y^4 / t^2 + t^2 := by
    rcases le_total 0 y with h | h
    · positivity
    have he := interpolate_good ht (neg_nonneg.mpr h)
    rw [neg_sq, show (-y)^4 = y^4 by ring] at he
    nlinarith only [he, sq_nonneg (y+t)]
  linarith only [hy, hz]

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {G : Set Ω} {X Y Z : Ω → ℝ} {t b : ℝ}

/-- Keep the sign of Y outside G. The extra t² term pays for the negative
part there. The last two terms involving b control the coarse bound Z. -/
theorem interpolate_event (ht : 0 < t) (hb : 0 < b) (hG : MeasurableSet G)
    (hm : Measurable X) (hi : Integrable Y P)
    (hy : Integrable (fun ω => (Y ω)^4) P) (hz : Integrable (fun ω => (Z ω)^4) P)
    (hc : ∀ᵐ ω ∂P, (ω ∈ G → |X ω| ≤ Y ω) ∧ (ω ∉ G → |X ω| ≤ Z ω)) :
    Integrable (fun ω => (X ω)^2) P ∧
    (∫ ω, (X ω)^2 ∂P) ≤ t * (∫ ω, Y ω ∂P) + (∫ ω, (Y ω)^4 ∂P) / t^2 +
      (∫ ω, (Z ω)^4 ∂P) / b + P.real Gᶜ * (t^2+b) := by
  let W (ω : Ω) := t * Y ω + (Y ω)^4 / t^2 + (Z ω)^4 / b +
    (Gᶜ).indicator (fun _ => t^2+b) ω
  have hi₁ := hi.const_mul t
  have hi₂ := hy.div_const (t^2)
  have hi₃ := hz.div_const b
  have hi₄ := (integrable_const (μ := P) (t^2+b)).indicator hG.compl
  have hw : Integrable W P := ((hi₁.fun_add hi₂).fun_add hi₃).add hi₄
  have hx : ∀ᵐ ω ∂P, (X ω)^2 ≤ W ω := by
    filter_upwards [hc] with ω h
    unfold W
    by_cases hω : ω ∈ G
    · rw [indicator_of_notMem (notMem_compl_iff.mpr hω), add_zero]
      have h' := h.1 hω
      rw [← sq_abs]
      exact (pow_le_pow_left₀ (abs_nonneg _) h' 2).trans
        (le_add_of_le_of_nonneg (interpolate_good ht ((abs_nonneg _).trans h')) (by positivity))
    · rw [indicator_of_mem (show ω ∈ Gᶜ from hω), ← sq_abs]
      exact (pow_le_pow_left₀ (abs_nonneg _) (h.2 hω) 2).trans (interpolate_bad ht hb)

  have hX : Integrable (fun ω => (X ω)^2) P := hw.mono'
    (hm.pow_const 2).aestronglyMeasurable (hx.mono fun ω h => by
      simpa only [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg (X ω))] using h)
  refine ⟨hX,(integral_mono_ae hX hw hx).trans_eq ?_⟩
  unfold W
  rw [integral_add ((hi₁.fun_add hi₂).fun_add hi₃) hi₄, integral_add (hi₁.fun_add hi₂) hi₃,
    integral_add hi₁ hi₂, integral_const_mul, integral_div, integral_div,
    integral_indicator_const _ hG.compl, smul_eq_mul]

end LPP.Profile
