module

public import LPP.LimitCut.Transfer
import Mathlib.Tactic.Linarith

/-! # Passing a variational identity to the limit with tight maximizers, pp. 151–152 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped ENNReal Classical
namespace LPP.Drift

variable {Ω Γ X Z : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
  [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
  [FirstCountableTopology X] [HasOuterApproxClosed X]
  [MetricSpace Z] [MeasurableSpace Z] [BorelSpace Z]

/-- The probability spaces and observations may both vary. The comparison only
uses deterministic sequences for which all maximizers lie in a common compact. -/
theorem transfer {P : ℕ → ProbabilityMeasure Ω} {Q : ProbabilityMeasure Γ}
    {f : ℕ → Ω → X} {g : ℕ → Ω → Z} {F : Γ → X} {G : Γ → Z}
    (hf : ∀ n, Measurable (f n)) (hg : ∀ n, Measurable (g n))
    (hF : Measurable F) (hG : Measurable G)
    (ht : Tendsto (fun n => (P n).map (f n)) atTop (𝓝 (Q.map F)))
    (good : ∀ ε : ℝ, 0 < ε → ∃ H : ℕ → Ω → Prop,
      (∀ᶠ n in atTop, (P n : Measure Ω).real {ω | ¬ H n ω} ≤ ε) ∧
      ∀ᵐ γ ∂(Q : Measure Γ), ∀ (j : ℕ → ℕ) (w : ℕ → Ω),
        Tendsto j atTop atTop → (∀ n, H (j n) (w n)) →
        Tendsto (fun n => f (j n) (w n)) atTop (𝓝 (F γ)) →
        Tendsto (fun n => g (j n) (w n)) atTop (𝓝 (G γ))) :
    Tendsto (fun n => (P n).map (g n)) atTop (𝓝 (Q.map G)) := by
  refine tendsto_of_forall_isClosed_limsup_le' fun S hS => ?_
  refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
  obtain ⟨H,hH,hl⟩ := good ε (by exact_mod_cast hε)
  let A (k : ℕ) := closure {x : X | ∃ n ≥ k, ∃ ω, (H n ω ∧ g n ω ∈ S) ∧ f n ω = x}
  have ha (k) : IsClosed (A k) := isClosed_closure
  have hm : Antitone A := by
    intro i j hij
    exact closure_mono (fun _ ⟨t,ht,h⟩ => ⟨t,hij.trans ht,h⟩)
  have hsub : (Q.map F : Measure X) (⋂ k, A k) ≤ (Q.map G : Measure Z) S := by
    rw [ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map,
      Measure.map_apply hF (MeasurableSet.iInter fun k => (ha k).measurableSet),
      Measure.map_apply hG hS.measurableSet]
    refine measure_mono_ae ?_
    filter_upwards [hl] with γ hγ
    intro h
    obtain ⟨j,w,hj,hw,hh⟩ := LimitCut.sequence_of_closures (g:=f)
      (G:=fun n ω => H n ω ∧ g n ω ∈ S) (mem_iInter.mp (show F γ ∈ ⋂ k, A k from h))
    exact hS.mem_of_tendsto (hγ j w hj (fun n => (hw n).1) hh)
      (Eventually.of_forall fun n => (hw n).2)
  have hlim := tendsto_measure_iInter_atTop (μ:=(Q.map F : Measure X))
    (fun k => (ha k).measurableSet.nullMeasurableSet) hm ⟨0,measure_ne_top _ _⟩
  refine le_trans ?_ (add_le_add hsub le_rfl)
  refine ge_of_tendsto (hlim.add_const (ε:ℝ≥0∞)) (Eventually.of_forall fun k => ?_)
  refine le_trans ?_ (add_le_add
    (ProbabilityMeasure.limsup_measure_closed_le_of_tendsto ht (ha k)) le_rfl)
  rw [← limsup_add_const _ _ _ (by isBoundedDefault) (by isBoundedDefault)]
  refine limsup_le_limsup ?_
  filter_upwards [hH,eventually_ge_atTop k] with n hn hnk
  simp only [ProbabilityMeasure.toMeasure_map,Measure.map_apply (hf n) (ha k).measurableSet,
    Measure.map_apply (hg n) hS.measurableSet]
  have hb : (P n : Measure Ω) {ω | ¬ H n ω} ≤ (ε:ℝ≥0∞) :=
    (ENNReal.toReal_le_toReal (measure_ne_top _ _) ENNReal.coe_ne_top).mp
      (by rw [ENNReal.coe_toReal]; exact hn)
  refine le_trans ?_ ((measure_union_le _ _).trans (add_le_add le_rfl hb))
  refine measure_mono fun ω hω => ?_
  by_cases h : H n ω
  · exact Or.inl (subset_closure (s:={x | ∃ j ≥ k, ∃ w, (H j w ∧ g j w ∈ S) ∧ f j w = x})
      ⟨n,hnk,ω,⟨h,hω⟩,rfl⟩)
  exact Or.inr h

end LPP.Drift
