module

public import LPP.Record.Test
public import LPP.Record.Sample

/-! # Reduction of a normalized difference to a single sample, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Record

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C : ℝ} {H : ℤ} {l q : ℕ}

/-- The refreshed score cancels against a centered test in an earlier
slab. What remains has the original one-sample law. -/
theorem integral_difference_mul_twinTest (r : SampleLaw μ p C) (hH : 0 < H)
    (hT : 0 < (q:ℤ)*H) (D F ρ R : ℝ) (hl : l < q) (i z : ℤ)
    (hi : Integrable (r.score hT i) (iid μ)) :
    (∫ w, r.difference hT i w * twinTest μ p hH D F ρ R l z w ∂(iid μ).prod (iid μ)) =
      ∫ ω, r.score hT i ω * test μ p hH D F ρ R l z ω ∂iid μ := by
  let P := (iid μ).prod (iid μ)
  have h₁ : MeasurePreserving Prod.fst P (iid μ) := measurePreserving_fst
  have h₂ := refresh_preserving μ ((q:ℤ)*H)
  have ht := (measurable_twinTest μ p hH D F ρ R l z).aestronglyMeasurable (μ := P)
  have hb : ∀ᵐ w ∂P, ‖twinTest μ p hH D F ρ R l z w‖ ≤ 1 :=
    ae_of_all P fun w => by rw [Real.norm_eq_abs]; exact abs_twinTest_le_one ..
  have ha := (h₁.integrable_comp_of_integrable hi).mul_bdd ht hb
  have hc := (h₂.integrable_comp_of_integrable hi).mul_bdd ht hb
  simp only [P,Function.comp_apply] at ha hc
  simp only [SampleLaw.difference,sub_mul]
  rw [integral_sub ha hc, integral_refresh_mul_twinTest μ p hH D F ρ R hl z hi,sub_zero]
  have hm : Measurable (fun ω => r.score hT i ω * test μ p hH D F ρ R l z ω) :=
    (r.measurable_score hT i).mul (measurable_test ..)
  have he := integral_map_of_stronglyMeasurable (μ := P) h₁.measurable hm.stronglyMeasurable
  rw [h₁.map_eq] at he
  exact he.symm

end LPP.Record

