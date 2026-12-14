module

public import LPP.ReportRatio.Decompose

/-! # The integrated supermartingale inequality for all observable events -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

namespace Model

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {g p : Grid}
    {A B : Set Report} {y : Report} {M ε : ℝ}

theorem forget_obs (hg : g.Valid) (hp : p.Valid) (hn : g.Nested p) :
    forget x.t₀ p g ∘ x.obs g = x.obs p :=
  funext fun _ => forget_observe hn hg hp _ _

theorem forget_alt (hg : g.Valid) (hp : p.Valid) (hn : g.Nested p) :
    forget x.t₀ p g ∘ x.alt g = x.alt p :=
  funext fun r => forget_observe hn hg hp x.t₀ (shifted μ x.t₀ x.k x.ℓ r)

theorem map_P (hg : g.Valid) (hp : p.Valid) (hn : g.Nested p) :
    (x.P g).map (forget x.t₀ p g) = x.P p := by
  rw [P,Measure.map_map (measurable_forget ..) (x.measurable_obs g),x.forget_obs hg hp hn]
  rfl

theorem map_Q (hg : g.Valid) (hp : p.Valid) (hn : g.Nested p) :
    (x.Q g).map (forget x.t₀ p g) = x.Q p := by
  rw [Q,Measure.map_map (measurable_forget ..) (x.measurable_alt g),x.forget_alt hg hp hn]
  rfl

theorem forget_singular (hg : g.Valid) (hp : x.Ready p) (hn : g.Nested p) :
    ∀ᵐ y ∂x.P g, forget x.t₀ p g y ∉ x.singular p := by
  have he := x.P_singular hp
  rw [← x.map_P hg hp.1 hn,Measure.map_apply (measurable_forget ..) (x.measurable_singular p)]
    at he
  apply ae_iff.mpr
  simp only [not_not]
  exact he

theorem supermartingale (hg : x.Ready g) (hp : x.Ready p) (hn : g.Nested p)
    (hA : MeasurableSet A) :
    ∫ y in forget x.t₀ p g ⁻¹' A, x.Y g y ∂x.P g ≤ ∫ y in A, x.Y p y ∂x.P p := by
  have he : forget x.t₀ p g ⁻¹' A =ᵐ[x.P g] forget x.t₀ p g ⁻¹' (A \ x.singular p) := by
    filter_upwards [x.forget_singular hg.1 hp hn] with y hy
    exact ⟨fun h => ⟨h,hy⟩,fun h => h.1⟩
  have ha := hA.diff (x.measurable_singular p)
  rw [Measure.restrict_congr_set he,x.integral_Y hp hA]
  refine (x.integral_le hg (ha.preimage (measurable_forget ..))).trans_eq ?_
  rw [← x.map_Q hg.1 hp.1 hn,Measure.real_def,Measure.real_def,
    Measure.map_apply (measurable_forget ..) ha]

theorem super_obs (hg : x.Ready g) (hp : x.Ready p) (hn : g.Nested p)
    (hA : MeasurableSet A) :
    ∫ s in x.obs p ⁻¹' A, x.Y g (x.obs g s) ∂(x.r.ν : Measure State) ≤
      ∫ s in x.obs p ⁻¹' A, x.Y p (x.obs p s) ∂(x.r.ν : Measure State) := by
  have h := x.supermartingale hg hp hn hA
  rw [P,P,setIntegral_map (hA.preimage (measurable_forget ..))
    (x.measurable_Y g).aestronglyMeasurable (x.measurable_obs g).aemeasurable,
    setIntegral_map hA (x.measurable_Y p).aestronglyMeasurable (x.measurable_obs p).aemeasurable,
    ← preimage_comp,x.forget_obs hg.1 hp.1 hn] at h
  exact h

theorem mean_mono (hg : x.Ready g) (hp : x.Ready p) (hn : g.Nested p) :
    ∫ y, x.Y g y ∂x.P g ≤ ∫ y, x.Y p y ∂x.P p := by
  simpa using x.supermartingale hg hp hn MeasurableSet.univ

end Model
end LPP.ReportRatio
