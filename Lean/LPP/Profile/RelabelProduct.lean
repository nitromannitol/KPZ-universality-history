module

public import LPP.Profile.RelabelPair

/-!
# Relabeling with an independent background, p. 55

The background includes all fixed data for the comparison. The product
identities below require integrability only for the original two terms.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile

variable {Y : Type*} [MeasurableSpace Y] {ρ : Measure Y} {x : ℤ}
  {μ : Measure ℝ} [IsProbabilityMeasure μ] {T : Y → Row → ℝ}

theorem integrable_relabel_prod_iff (hm : Measurable (Function.uncurry T))
    (ho : ∀ y, OffSite x (T y)) :
    Integrable (fun z : Y × Row => T z.1 (relabel x z.2)) (ρ.prod (rowLaw μ)) ↔
      Integrable (Function.uncurry T) (ρ.prod (rowLaw μ)) := by
  have hm' : Measurable (fun z : Y × Row => T z.1 (relabel x z.2)) :=
    hm.comp (measurable_fst.prodMk ((measurable_relabel x).comp measurable_snd))
  have he (y : Y) : (∫ w, ‖T y (relabel x w)‖ ∂rowLaw μ) =
      ∫ w, ‖T y w‖ ∂rowLaw μ :=
    integral_relabel μ (T := fun w => ‖T y w‖) (r := x)
      (fun w w' h => congrArg _ (ho y w w' h))
  rw [integrable_prod_iff hm'.aestronglyMeasurable,integrable_prod_iff hm.aestronglyMeasurable]
  simp only [he,Function.uncurry,integrable_relabel_iff μ (ho _)]

theorem integral_relabel_prod [SFinite ρ] (hm : Measurable (Function.uncurry T))
    (ho : ∀ y, OffSite x (T y)) (hi : Integrable (Function.uncurry T) (ρ.prod (rowLaw μ))) :
    (∫ z : Y × Row, T z.1 (relabel x z.2) ∂ρ.prod (rowLaw μ)) =
      ∫ z, Function.uncurry T z ∂ρ.prod (rowLaw μ) := by
  rw [integral_prod _ ((integrable_relabel_prod_iff hm ho).mpr hi),integral_prod _ hi]
  exact integral_congr_ae (ae_of_all _ fun y => integral_relabel μ (ho y))

variable [SFinite ρ]

theorem resamplePair_prod_preserving (ρ : Measure Y) [SFinite ρ] (μ : Measure ℝ)
    [IsProbabilityMeasure μ] (x : ℤ) :
    MeasurePreserving (fun z : (Y × Row) × ℝ × ℝ => (z.1.1,resamplePair x (z.1.2,z.2)))
      ((ρ.prod (rowLaw μ)).prod (μ.prod μ)) (ρ.prod (rowLaw μ)) := by
  have hid : MeasurePreserving id ρ ρ := ⟨measurable_id,Measure.map_id⟩
  exact (hid.prod (resamplePair_preserving μ x)).comp
    (measurePreserving_prodAssoc ρ (rowLaw μ) (μ.prod μ))

theorem integral_resamplePair_prod {f : Y × Row → ℝ} (hf : Integrable f (ρ.prod (rowLaw μ)))
    (x : ℤ) : (∫ z, f z ∂ρ.prod (rowLaw μ)) =
      ∫ z, ∫ p, f (z.1,resamplePair x (z.2,p)) ∂μ.prod μ ∂ρ.prod (rowLaw μ) := by
  have hp := resamplePair_prod_preserving ρ μ x
  have hm := hf.aestronglyMeasurable
  rw [← hp.map_eq] at hm
  have he := integral_map hp.measurable.aemeasurable hm
  rw [hp.map_eq] at he
  exact he.trans (integral_prod _ (hp.integrable_comp_of_integrable hf))

theorem integral_relabel_gap_prod {G : Y → Row → ℝ × ℝ → ℝ}
    (hm : Measurable (fun z : (Y × Row) × ℝ × ℝ => G z.1.1 z.1.2 z.2))
    (ho : ∀ y, OffPair x (G y))
    (hd : Integrable (fun z : Y × Row => G z.1 (relabel x z.2) (z.2 (x+1),z.2 (x+1)))
      (ρ.prod (rowLaw μ)))
    (hi : Integrable (fun z : Y × Row => G z.1 z.2 (z.2 x,z.2 (x+1)))
      (ρ.prod (rowLaw μ))) :
    (∫ z : Y × Row, G z.1 (relabel x z.2) (z.2 (x+1),z.2 (x+1)) ∂ρ.prod (rowLaw μ)) -
      (∫ z : Y × Row, G z.1 z.2 (z.2 x,z.2 (x+1)) ∂ρ.prod (rowLaw μ)) =
    ∫ z : Y × Row, ∫ p : ℝ × ℝ, G z.1 z.2 (p.1,p.1) - G z.1 z.2 p
      ∂μ.prod μ ∂ρ.prod (rowLaw μ) := by
  have hp : Measurable (Function.uncurry (fun y w => G y w (w x,w x))) := by
    have he := (measurable_pi_apply x (X := fun _ : ℤ => ℝ)).comp
      (measurable_snd : Measurable (Prod.snd : Y × Row → Row))
    exact hm.comp (measurable_id.prodMk (he.prodMk he))
  have ha := integrable_relabel_prod_iff (μ := μ) (ρ := ρ) hp (fun y => (ho y).shared)
  simp only [relabel_left, ← (ho _).adjacent] at ha
  have hdiag := ha.mp hd
  have he := integral_relabel_prod hp (fun y => (ho y).shared) hdiag
  simp only [relabel_left, ← (ho _).adjacent] at he
  rw [he,← integral_sub hdiag hi]
  simpa only [Pi.sub_apply,Function.uncurry,(ho _).resampled,
    resamplePair_left,resamplePair_right] using integral_resamplePair_prod (hdiag.sub hi) x

end LPP.Profile
