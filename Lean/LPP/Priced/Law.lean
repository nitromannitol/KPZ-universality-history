module

public import LPP.Priced.Measurable
public import LPP.Priced.Shift
public import LPP.Layer.UniformCounted

/-! # Real-line part of the law and dependence on the counted layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer

namespace Prices

variable (D : Prices) (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ)
  (d q A : ℝ) {E : Set ℝ}

open scoped Classical in
/-- Restriction of the law of Y to the real line. Its total mass is
one if any pair communicates, and zero otherwise. -/
def law : Measure ℝ :=
  if D.Feasible s t then (iid μ).map (D.Yreal s t d q A) else 0

theorem law_apply (hE : MeasurableSet E) :
    D.law μ s t d q A E = iid μ (D.hit s t d q A E) := by
  by_cases h : D.Feasible s t
  · rw [law,ite_eq_left h,Measure.map_apply (D.measurable_Yreal ..) hE,
      hit_eq_preimage d q A h]
  · rw [law,ite_eq_right h,hit_eq_empty d q A h,measure_empty]
    rfl

theorem law_real_apply (hE : MeasurableSet E) :
    (D.law μ s t d q A).real E = (iid μ).real (D.hit s t d q A E) :=
  congrArg ENNReal.toReal (D.law_apply μ s t d q A hE)

instance : IsFiniteMeasure (D.law μ s t d q A) := by
  constructor
  rw [D.law_apply μ s t d q A MeasurableSet.univ]
  exact measure_lt_top _ _

theorem law_apply_le_one (hE : MeasurableSet E) : D.law μ s t d q A E ≤ 1 := by
  rw [D.law_apply μ s t d q A hE]
  exact prob_le_one

theorem law_zero (h : ¬ D.Feasible s t) : D.law μ s t d q A = 0 := by simp [law,h]

theorem law_eq_map (h : D.Feasible s t) :
    D.law μ s t d q A = (iid μ).map (D.Yreal s t d q A) := by simp [law,h]

theorem law_probability (h : D.Feasible s t) : IsProbabilityMeasure (D.law μ s t d q A) := by
  rw [D.law_eq_map μ s t d q A h]
  constructor
  rw [Measure.map_apply (D.measurable_Yreal ..) MeasurableSet.univ,preimage_univ,measure_univ]

@[simp] theorem shift_law (a b : ℝ) :
    (D.shift a b).law μ s t d q A = D.law μ s t d q A := by
  ext E hE
  rw [law_apply _ _ _ _ _ _ _ hE,law_apply _ _ _ _ _ _ _ hE,shift_hit]

theorem measurable_law (hE : MeasurableSet E) :
    Measurable (fun D : Prices => D.law μ s t d q A E) := by
  simp_rw [law_apply _ _ _ _ _ _ _ hE]
  have hm : MeasurableSet {z : Prices × (Site → ℝ) | z.2 ∈ z.1.hit s t d q A E} :=
    measurableSet_hit_of_layers s t d q A measurable_fst
      (fun v _ => (measurable_pi_apply v).comp measurable_snd) hE
  exact measurable_measure_prodMk_left (ν := iid μ) hm

theorem Vreal_congr {ω η : Site → ℝ}
    (h : ∀ i j : ℤ, ∀ π : Path (site i s) (site j t),
      π.centeredArrival ω d q = π.centeredArrival η d q) :
    D.Vreal s t d q ω = D.Vreal s t d q η := by
  have he : D.entry s t d q ω = D.entry s t d q η := by
    funext ⟨i,j⟩
    by_cases hij : site i s ≤ site j t
    · rw [entry_eq d q ω hij,entry_eq d q η hij,K_congr hij (h i j)]
    · simp [entry,hij]
  rw [Vreal,Vreal,he]

theorem scoreEvent_hit (hE : MeasurableSet E) : ScoreEvent s t (D.hit s t d q A E) := by
  refine ⟨D.measurableSet_hit s t d q A hE,?_⟩
  intro ω η h
  have he := D.Vreal_congr s t d q (ω := ω) (η := η) fun _ _ π =>
    h _ _ (by simp) (by simp) π d q
  simp only [hit,mem_ofPred_eq,Yreal,he]

theorem Yreal_congr {ω η : Site → ℝ}
    (h : ∀ a : Site, layer a ∈ Ioc s t → ω a = η a) :
    D.Yreal s t d q A ω = D.Yreal s t d q A η := by
  have he := D.Vreal_congr s t d q (ω := ω) (η := η) fun i j π => by
    rw [Path.centeredArrival,Path.centeredArrival,arrival_sum,arrival_sum]
    congr 2
    apply Finset.sum_congr rfl
    intro r hr
    exact h _ (by simpa only [layer_site,mem_Ioc] using
      (show s < r ∧ r ≤ t by simpa only [Finset.mem_Ioc,layer_site] using hr))
  rw [Yreal,Yreal,he]

end Prices
end LPP.Priced
