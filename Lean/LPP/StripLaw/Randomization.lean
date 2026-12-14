module

public import LPP.Directional.Fiber
public import Mathlib.Probability.Kernel.Representation
public import Mathlib.Probability.Independence.InfinitePi

/-! # Lifting a marginal to its original space using one independent uniform variable -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped ProbabilityTheory unitInterval

namespace LPP.StripLaw

section

variable {E F : Type*} [MeasurableSpace E] [MeasurableSpace F]
    [StandardBorelSpace E] [Nonempty E] [MeasurableEq F]
    {P : Measure E} [IsProbabilityMeasure P] {Q : Measure F} [IsProbabilityMeasure Q]
    {f : E → F}

/-- Sample the conditional law given the observed function. The original
observation is recovered almost surely. -/
theorem random_lift (hf : MeasurePreserving f P Q) :
    ∃ g : F × I → E, MeasurePreserving g (Q.prod volume) P ∧
      ∀ᵐ p ∂Q.prod (volume : Measure I), f (g p) = p.1 := by
  let κ := condDistrib id f P
  have hκ : κ ∘ₘ Q = P := by
    have h := condDistrib_comp_map hf.measurable.aemeasurable (aemeasurable_id (μ:=P))
    rwa [hf.map_eq,Measure.map_id] at h
  obtain ⟨g,hg,he⟩ := κ.exists_measurable_map_eq_unitInterval
  refine ⟨Function.uncurry g,⟨hg,?_⟩,?_⟩
  · have hm : Measure.map (Function.uncurry g) (Q.prod (volume : Measure I)) = κ ∘ₘ Q := by
      ext S hS
      rw [Measure.map_apply hg hS,Measure.prod_apply (hg hS),Measure.bind_apply hS κ.aemeasurable]
      refine lintegral_congr fun x => ?_
      have hx : Measurable (g x) := hg.comp measurable_prodMk_left
      rw [← he x,Measure.map_apply hx hS]
      rfl
    exact hm.trans hκ
  refine (Measure.ae_prod_iff_ae_ae
    (measurableSet_eq_fun (hf.measurable.comp hg) measurable_fst)).mpr ?_
  filter_upwards [Directional.fiber_full hf (ae_of_all _ (fun _ => trivial))] with x hx
  have hx' : ∀ᵐ a ∂κ x, f a = x := hx.mono fun _ ha => ha.1
  rw [← he x] at hx'
  exact ae_of_ae_map ((hg.comp measurable_prodMk_left).aemeasurable) hx'

end

section

variable {Ω Γ ι : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
    {P : Measure Ω} {Q : Measure Γ} {f : Ω → Γ}
    {E : ι → Type*} [∀ i, MeasurableSpace (E i)] {X : ∀ i, Γ → E i}

/-- Independence is unchanged by realizing a joint law on a different sample space. -/
theorem independent_transport (hf : MeasurePreserving f P Q)
    (hm : ∀ i, Measurable (X i)) (hi : iIndepFun (fun i => X i ∘ f) P) :
    iIndepFun X Q := by
  apply iIndepFun_iff_measure_inter_preimage_eq_mul.mpr
  intro S B hB
  have hs : MeasurableSet (⋂ i ∈ S, X i ⁻¹' B i) :=
    MeasurableSet.biInter S.countable_toSet fun i hi => hm i (hB i hi)
  rw [← hf.measure_preimage hs.nullMeasurableSet]
  simp only [preimage_iInter,← preimage_comp]
  rw [hi.measure_inter_preimage_eq_mul S hB]
  exact Finset.prod_congr rfl fun i h => hf.measure_preimage (hm i (hB i h)).nullMeasurableSet

/-- Group the independent uniforms using arbitrary disjoint subsets. -/
theorem independent_uniforms {κ : Type*} (G : ι → Set κ)
    (hd : Pairwise fun i j => Disjoint (G i) (G j)) :
    iIndepFun (fun i (u : Option κ → I) (y : G i) => u (some y.val))
      (Measure.infinitePi fun _ : Option κ => (volume : Measure I)) := by
  let P := fun i => Measure.infinitePi (fun _ : G i => (volume : Measure I))
  have inj : Function.Injective (fun u : Σ i, G i => some u.2.val) := by
    rintro ⟨i,x⟩ ⟨j,y⟩ h
    have he : x.val = y.val := Option.some.inj h
    have hij : i = j := by
      by_contra hn
      exact disjoint_left.mp (hd hn) x.property (he.symm ▸ y.property)
    subst j
    rw [show x = y from Subtype.ext he]
  have hp : MeasurePreserving
      (fun ω : Option κ → I => fun x : Σ i, G i => ω (some x.2.val))
      (Measure.infinitePi fun _ : Option κ => (volume : Measure I))
      (Measure.infinitePi fun _ : Σ i, G i => (volume : Measure I)) :=
    ⟨by fun_prop,Measure.map_infinitePi_infinitePi_of_inj
      (P:=fun _ : Option κ => (volume : Measure I)) inj⟩
  have hc : MeasurePreserving (MeasurableEquiv.piCurry (fun i (_ : G i) => I))
      (Measure.infinitePi fun _ : Σ i, G i => (volume : Measure I)) (Measure.infinitePi P) :=
    ⟨by fun_prop, Measure.infinitePi_map_piCurry (fun i (_ : G i) => (volume : Measure I))⟩
  have he : MeasurePreserving (fun ω : Option κ → I => fun i (y : G i) => ω (some y.val))
      (Measure.infinitePi fun _ : Option κ => (volume : Measure I)) (Measure.infinitePi P) :=
    hc.comp hp
  rw [iIndepFun_iff_map_fun_eq_infinitePi_map (by fun_prop)]
  exact he.map_eq.trans (congrArg Measure.infinitePi (funext fun i =>
    ((measurePreserving_eval_infinitePi P i).comp he).map_eq.symm))

end
end LPP.StripLaw
