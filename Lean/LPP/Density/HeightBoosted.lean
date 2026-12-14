module

public import LPP.Density.HeightMarked
public import LPP.Density.FreshHeight
import Mathlib.Tactic.Ring

/-! # The boosted law in a finite height box, p. 60 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
    {ι : Type*} [Fintype ι] (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
    (hm : ∀ i, Measurable (base i))
    (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)

include hμ

theorem boostedHeight_density (a : ι → ℝ) :
    (Measure.pi (fun _ : ι => μ)).map (boostedHeight t base hm ht a) =
    volume.withDensity (fun y => ENNReal.ofReal (∏ i, f₀ μ (y i - base i y - a i))) := by
  let e := (MeasurableEquiv.addRight a).trans (triangularEquiv t base hm ht).symm
  have he : MeasurePreserving e volume volume :=
    (volume_preserving_triangularEquiv_symm t base hm ht).comp (measurePreserving_add_right volume a)
  have hf : Measurable (fun w : ι → ℝ => ENNReal.ofReal (∏ i, f₀ μ (w i))) :=
    (Finset.measurable_fun_prod _ (fun i _ =>
      (measurable_f₀ μ).comp (measurable_pi_apply i))).ennreal_ofReal
  have hu (y : ι → ℝ) (i : ι) : e.symm y i = y i - base i y - a i := by
    change triangularEquiv t base hm ht y i + -a i = _
    rw [triangularEquiv_apply,sub_eq_add_neg (y i - base i y)]
  rw [iid_density hμ, show boostedHeight t base hm ht a = ⇑e from rfl,
    density_under_equiv e he hf]
  simp_rw [hu]

variable [DecidableEq ι] {i j : ι} {B : ℝ}

/-- The two additions are integrated over the square before imposing
the ancestor condition. E is any measurable event in height space. -/
theorem boostedHeight_integral (hij : i ≠ j) (hB : 0 ≤ B)
    {E : Set (ι → ℝ)} (hE : MeasurableSet E) :
    (∫⁻ a, (Measure.pi (fun _ : ι => μ))
      (boostedHeight t base hm ht (additions i j a) ⁻¹' E) ∂liftSquare B) =
    ∫⁻ y in E, ENNReal.ofReal (boostedDensity μ i j B (fun k => y k - base k y)) := by
  let G (a : ℝ × ℝ) (y : ι → ℝ) :=
    ENNReal.ofReal (∏ k, f₀ μ (y k - base k y - additions i j a k))
  have hG : Measurable (Function.uncurry G) := by
    apply Measurable.ennreal_ofReal
    refine Finset.measurable_fun_prod _ fun k _ => (measurable_f₀ μ).comp ?_
    have h : Measurable (fun p : (ℝ × ℝ) × (ι → ℝ) => additions i j p.1 k) := by
      unfold additions
      split_ifs <;> fun_prop
    exact (((measurable_pi_apply k).comp measurable_snd).sub ((hm k).comp measurable_snd)).sub h
  simp_rw [← Measure.map_apply (measurable_boostedHeight t base hm ht _) hE,
    boostedHeight_density hμ, withDensity_apply _ hE]
  change (∫⁻ a, ∫⁻ y in E, G a y ∂volume ∂liftSquare B) = _
  rw [lintegral_lintegral_swap hG.aemeasurable]
  exact lintegral_congr fun y => lintegral_boostedDensity hμ hij hB _

end LPP.Density
