module

public import LPP.CloseLists.Basic

/-! # Integrating the second-array bound without selecting a measurable net -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.CloseLists
open BlockDensity

/-- Only a pointwise estimate on each good section is required. The
exceptional set on the first array need not itself be measurable. -/
theorem prod_le_of_sections {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
    (P : Measure Ω) (Q : Measure Ξ) [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    {E : Set (Ω × Ξ)} {Bad : Set Ω} {q₀ : ℝ}
    (hE : MeasurableSet E) (hq : 0 ≤ q₀)
    (hf : ∀ ω ∉ Bad, Q.real {η | (ω,η) ∈ E} ≤ q₀) :
    (P.prod Q).real E ≤ P.real Bad + q₀ := by
  let G := toMeasurable P Bad
  have hg : MeasurableSet G := measurableSet_toMeasurable ..
  have hi : Integrable (E.indicator (fun _ => (1:ℝ))) (P.prod Q) :=
    (integrable_const _).indicator hE
  have he (ω : Ω) : (∫ η, E.indicator (fun _ => (1:ℝ)) (ω,η) ∂Q) =
      Q.real (Prod.mk ω ⁻¹' E) := by
    have hh (η : Ξ) : E.indicator (fun _ => (1:ℝ)) (ω,η) =
        (Prod.mk ω ⁻¹' E).indicator (fun _ => (1:ℝ)) η :=
      (indicator_comp_right (Prod.mk ω) (s := E) (g := fun _ => (1:ℝ)) (x := η)).symm
    simp_rw [hh]
    rw [integral_indicator_const _ (hE.preimage measurable_prodMk_left),smul_eq_mul,mul_one]
  have h₁ : Integrable (G.indicator (fun _ => (1:ℝ))) P := (integrable_const _).indicator hg
  calc
    _ = ∫ ω, ∫ η, E.indicator (fun _ => (1:ℝ)) (ω,η) ∂Q ∂P := by
      rw [← integral_prod _ hi,integral_indicator_const _ hE,smul_eq_mul,mul_one]
    _ ≤ ∫ ω, G.indicator (fun _ => (1:ℝ)) ω + q₀ ∂P := by
      refine integral_mono hi.integral_prod_left (h₁.fun_add (integrable_const _)) fun ω => ?_
      rw [he]
      by_cases hω : ω ∈ G
      · rw [indicator_of_mem hω]
        exact measureReal_le_one.trans (le_add_of_nonneg_right hq)
      · rw [indicator_of_notMem hω,zero_add]
        exact hf ω (fun h => hω (subset_toMeasurable P Bad h))
    _ = _ := by
      rw [integral_add h₁ (integrable_const _),integral_indicator_const _ hg,smul_eq_mul,mul_one,
        integral_const,probReal_univ,one_smul]
      simp only [G,measureReal_def,measure_toMeasurable]

theorem closeHit_le (μ : Measure ℝ) [IsProbabilityMeasure μ] {Bad : Set ArrayEnv}
    {T : ℤ} {d q A v c W D ε δ q₀ : ℝ} (hq : 0 ≤ q₀)
    (hf : ∀ ω ∉ Bad, (iid μ).real {η | (ω,η) ∈ closeHit T d q A v c W D ε δ} ≤ q₀) :
    ((iid μ).prod (iid μ)).real (closeHit T d q A v c W D ε δ) ≤ (iid μ).real Bad + q₀ :=
  prod_le_of_sections _ _ (measurableSet_closeHit ..) hq hf

end LPP.CloseLists
