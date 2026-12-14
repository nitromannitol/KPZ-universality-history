module

public import LPP.Record.Raise
public import LPP.Record.TailOrder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing scores on an increasing event, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T : ℤ}
  {E A B : Set Environment} {P : Environment → Prop}

/-- If the event A forces B after increasing the lower weights to reach
E, then P(E)P(A) ≤ P(E ∩ B). Work on any prescribed full-measure set.
Compact inner approximation makes the increasing hull measurable. -/
theorem raise_comparison (hE : MeasurableSet E) (hu : IsUpperSet E)
    (he : ∀ ω η, (∀ v : Site, v.2 < T → ω v = η v) → ω ∈ E → η ∈ E)
    (hA : MeasurableSet A) (hP : ∀ᵐ ω ∂iid μ, P ω)
    (h : ∀ ω η, P ω → P η → Raise T ω η → ω ∈ A → η ∈ E → η ∈ B) :
    (iid μ).real E * (iid μ).real A ≤ (iid μ).real (E ∩ B) := by
  let U := (toMeasurable (iid μ) {ω | ¬ P ω})ᶜ
  have hu' : MeasurableSet U := (measurableSet_toMeasurable _ _).compl
  have hp : ∀ᵐ ω ∂iid μ, ω ∈ U := by
    rw [ae_iff]
    change iid μ Uᶜ = 0
    unfold U
    rw [compl_compl,measure_toMeasurable]
    exact ae_iff.mp hP
  have hU {ω} (hω : ω ∈ U) : P ω :=
    not_not.mp fun h' => hω (subset_toMeasurable _ _ (show ω ∈ {w | ¬ P w} from h'))
  have ha : iid μ A = iid μ (A ∩ U) := by
    apply measure_congr
    filter_upwards [hp] with ω hω using (show ω ∈ A ↔ ω ∈ A ∩ U from
      ⟨fun hw => ⟨hw,hω⟩,fun hw => hw.1⟩)
  rw [measureReal_def,measureReal_def,measureReal_def,← ENNReal.toReal_mul]
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  rw [ha,(hA.inter hu').measure_eq_iSup_isCompact_of_ne_top (measure_ne_top _ _)]
  simp only [ENNReal.mul_iSup,iSup_le_iff]
  intro K hk hK
  have hsub : K ⊆ raised T K := fun ω hw => ⟨ω,hw,le_rfl,fun _ _ => rfl⟩
  have hmon : ∀ ω η, Raise T ω η → ω ∈ raised T K → η ∈ raised T K := by
    rintro ω η hr ⟨ξ,hξ,h'⟩
    exact ⟨ξ,hξ,h'.1.trans hr.1,fun v hv => (h'.2 v hv).trans (hr.2 v hv)⟩
  refine (mul_le_mul_right (measure_mono hsub) (iid μ E)).trans
    ((harris_below μ hE (raised_closed hK T).measurableSet hu he hmon).trans ?_)
  apply measure_mono_ae
  filter_upwards [hP] with η hη
  rintro ⟨he',ω,hw,hr⟩
  exact ⟨he',h ω η (hU (hk hw).2) hη hr (hk hw).1 he'⟩

end LPP.Record
