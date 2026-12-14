module

public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.Data.Finset.Max

/-!
# Revealing one fresh weight in a finite product, p. 61

Resample the selected coordinate independently. The events already checked
do not depend on that coordinate, so Fubini bounds the intersection by
their probability times a uniform bound for the fresh section.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density

variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [MeasurableSpace α]
  (μ : Measure α) [IsProbabilityMeasure μ]

theorem preserving_fresh_update (i : ι) :
    MeasurePreserving (fun z : (ι → α) × α => Function.update z.1 i z.2)
      ((Measure.pi (fun _ : ι => μ)).prod μ) (Measure.pi (fun _ : ι => μ)) := by
  let f := fun z : (ι → α) × α => Function.update z.1 i z.2
  have hm : Measurable f := by
    refine Measurable.of_eval fun j => ?_
    by_cases hj : j = i
    · subst j
      simp only [f, Function.update_self]
      exact measurable_snd
    · simp only [f, Function.update_of_ne hj]
      exact (measurable_pi_apply j).comp measurable_fst
  refine ⟨hm, (Measure.pi_eq ?_).symm⟩
  intro t ht
  have he : f ⁻¹' univ.pi t =
      ((Finset.univ.erase i : Finset ι) : Set ι).pi t ×ˢ t i := by
    ext z
    simp only [mem_preimage, mem_pi, Finset.mem_coe, mem_prod, Finset.mem_erase,
      Finset.mem_univ, and_true, mem_univ, forall_true_left]
    constructor
    · intro h
      exact ⟨fun j hj => by simpa only [f, Function.update_of_ne hj] using h j,
        by simpa only [f, Function.update_self] using h i⟩
    · rintro ⟨h, h'⟩ j
      by_cases hj : j = i
      · subst j
        simpa only [f, Function.update_self] using h'
      · simpa only [f, Function.update_of_ne hj] using h j hj
  rw [Measure.map_apply hm (MeasurableSet.pi countable_univ (fun j _ => ht j)), he,
    Measure.prod_prod, Measure.pi_pi_finset]
  exact Finset.univ.prod_erase_mul (fun j => μ (t j)) (Finset.mem_univ i)

theorem fresh_update_le (i : ι) {A E : Set (ι → α)} {p : ℝ}
    (ha : MeasurableSet A) (he : MeasurableSet E)
    (hA : ∀ w u, Function.update w i u ∈ A → w ∈ A)
    (hp : ∀ w, μ.real {u | Function.update w i u ∈ E} ≤ p) :
    (Measure.pi (fun _ : ι => μ)).real (A ∩ E) ≤
      p * (Measure.pi (fun _ : ι => μ)).real A := by
  let ρ := Measure.pi (fun _ : ι => μ)
  let f := fun z : (ι → α) × α => Function.update z.1 i z.2
  have hf : MeasurePreserving f (ρ.prod μ) ρ := preserving_fresh_update μ i
  have h0 : 0 ≤ p :=
    ENNReal.toReal_nonneg.trans (hp (fun _ => Classical.choice (nonempty_of_isProbabilityMeasure μ)))
  change ρ.real (A ∩ E) ≤ p * ρ.real A
  apply ENNReal.toReal_le_of_le_ofReal (mul_nonneg h0 ENNReal.toReal_nonneg)
  rw [← hf.measure_preimage (ha.inter he).nullMeasurableSet,
    Measure.prod_apply ((ha.inter he).preimage hf.measurable), ENNReal.ofReal_mul h0,
    ENNReal.ofReal_toReal (measure_ne_top ρ A),
    ← setLIntegral_const, ← lintegral_indicator ha]
  refine lintegral_mono fun w => ?_
  by_cases hw : w ∈ A
  · rw [indicator_of_mem hw]
    exact (measure_mono (show Prod.mk w ⁻¹' (f ⁻¹' (A ∩ E)) ⊆
      {u | Function.update w i u ∈ E} from fun _ h => h.2)).trans
        ((ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) h0).mpr (hp w))
  · have hz : Prod.mk w ⁻¹' (f ⁻¹' (A ∩ E)) = ∅ :=
      eq_empty_of_forall_notMem fun u h => hw (hA w u h.1)
    rw [indicator_of_notMem hw, hz, measure_empty]

end LPP.Density
