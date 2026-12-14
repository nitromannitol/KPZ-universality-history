module

public import LPP.Evolution.Basic
import Mathlib.Tactic.Linarith

/-! # The continuous output profile and its measurability -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

theorem Localized.exists_max (hl : Localized hh f M) (y : ℝ) :
    (∃ x, score hh f M x y = value hh f M y) ∧ ∀ x, score hh f M x y ≤ value hh f M y := by
  obtain ⟨_,_,h⟩ := hl.attainment |y|
  obtain ⟨⟨x,_,hx⟩,hu,_⟩ := h y le_rfl
  exact ⟨⟨x,hx⟩,hu⟩

theorem Localized.continuous (hl : Localized hh f M) : Continuous (value hh f M) := by
  rw [continuous_iff_continuousAt]
  intro y
  obtain ⟨L,_,h⟩ := hl.attainment (|y|+1)
  obtain ⟨⟨x,_,hx⟩,hu,_⟩ := h y (lt_add_one _).le
  apply tendsto_order.2
  constructor
  · intro a ha
    have hc : Continuous (score hh f M x) :=
      continuous_score hh continuous_const continuous_const continuous_const continuous_id
    filter_upwards [hc.continuousAt.eventually (lt_mem_nhds (ha.trans_eq hx.symm))] with z hz
    exact hz.trans_le ((hl.exists_max z).2 x)
  intro a ha
  have hb : ∀ᶠ z in 𝓝 y, ∀ x ∈ Icc (-L) L, score hh f M x z < a := by
    refine isCompact_Icc.eventually_forall_of_forall_eventually ?_
    intro w _
    have hc : Continuous (fun p : ℝ × ℝ => score hh f M p.2 p.1) := by fun_prop
    exact hc.continuousAt.eventually (gt_mem_nhds ((hu w).trans_lt ha))
  filter_upwards [hb,continuous_abs.continuousAt.eventually (gt_mem_nhds (lt_add_one |y|))]
    with z hz hz'
  obtain ⟨i,hi,he⟩ := (h z hz'.le).1
  exact he.symm.trans_lt (hz i hi)

open scoped Classical in
def out (hh : 0 < h) (f : Curve) (M : Landscape.Field) : Curve :=
  if hl : Localized hh f M then ⟨value hh f M,hl.continuous⟩ else 0

theorem Localized.out_apply (hl : Localized hh f M) (y : ℝ) :
    out hh f M y = value hh f M y := by
  rw [out,dite_eq_left hl]
  rfl

theorem measurableSet_localized (hh : 0 < h) :
    MeasurableSet {p : Curve × Landscape.Field | Localized hh p.1 p.2} := by
  simp only [Localized,ofPred_forall,ofPred_exists]
  refine MeasurableSet.iInter fun n => MeasurableSet.iUnion fun l => IsClosed.measurableSet ?_
  repeat' (apply isClosed_iInter; intro)
  exact isClosed_le (by fun_prop) (by fun_prop)

theorem measurable_out (hh : 0 < h) :
    Measurable (fun p : Curve × Landscape.Field => out hh p.1 p.2) := by
  rw [ContinuousMap.measurable_iff_eval]
  intro y
  apply measurable_of_Ioi
  intro b
  let E := {p : Curve × Landscape.Field | Localized hh p.1 p.2}
  let V := {p : Curve × Landscape.Field | ∃ x, b < score hh p.1 p.2 x y}
  have ho : IsOpen V := by
    simp only [V,ofPred_exists]
    exact isOpen_iUnion fun _ => isOpen_lt continuous_const (by fun_prop)
  have he : (fun p : Curve × Landscape.Field => out hh p.1 p.2 y) ⁻¹' Ioi b =
      (E ∩ V) ∪ (Eᶜ ∩ { _p : Curve × Landscape.Field | b < 0}) := by
    ext p
    by_cases hp : Localized hh p.1 p.2
    · have hmem : p ∈ E := hp
      simp [hp.out_apply,hmem]
      obtain ⟨⟨x,hx⟩,hu⟩ := hp.exists_max y
      exact ⟨fun ht => ⟨x,ht.trans_eq hx.symm⟩,fun ⟨i,hi⟩ => hi.trans_le (hu i)⟩
    have hmem : p ∉ E := hp
    simp [out,hp,hmem]
  rw [he]
  exact ((measurableSet_localized hh).inter ho.measurableSet).union
    ((measurableSet_localized hh).compl.inter isClosed_const.measurableSet)

end LPP.Evolution
