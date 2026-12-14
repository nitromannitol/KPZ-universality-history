module

public import LPP.Refinements.Assembly
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Lower bound for one ordinary report without refinement, p. 130 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace View

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {h : View} {p : Grid}
    {δ B m : ℝ} {ν : Measure ArrayEnv} {a : ℝ≥0∞}
    {D : Set Site} {w : Site} {E : Set ArrayEnv}

/-- The half-open bin produces an interval open on the other side for q. -/
theorem interval_mass (hδ : δ ≤ 2) (hm : |m| ≤ 2*B)
    {q : ArrayEnv → ℝ} {S : Set ArrayEnv} (hq : Measurable q)
    (hd : a • volume.restrict (Icc (-2*B-2) (2*B+2)) ≤ ((iid μ).restrict S).map q)
    (he : ∀ᵐ η ∂iid μ, η ∈ S → m ∈ Ico (q η) (q η + δ) → η ∈ E) :
    a * ENNReal.ofReal δ ≤ iid μ E := by
  let J := Ioc (m-δ) m
  have hJ : J ⊆ Icc (-2*B-2) (2*B+2) := by
    rintro t ⟨hl,hr⟩
    obtain ⟨hl',hr'⟩ := abs_le.mp hm
    constructor <;> linarith
  have hj : MeasurableSet J := measurableSet_Ioc
  have hh := hd J
  rw [smul_apply,smul_eq_mul,Measure.restrict_apply hj,inter_eq_left.mpr hJ,
    Measure.map_apply hq hj,Measure.restrict_apply (hj.preimage hq)] at hh
  have hv : volume J = ENNReal.ofReal δ := by unfold J; rw [Real.volume_Ioc,sub_sub_cancel]
  rw [hv] at hh
  refine hh.trans (measure_mono_ae ?_)
  filter_upwards [he] with η hη h'
  have hi : q η ∈ J := h'.1
  exact hη h'.2 ⟨hi.2,sub_lt_iff_lt_add.mp hi.1⟩

def wins (h : View) (p : Grid) :=
  resample (p.box h.c) h.z ⁻¹' ordinaryEvent h.t₀ h.k h.bin p h.c

theorem measurable_wins (h : View) (p : Grid) : MeasurableSet (h.wins p) := by
  have hm : MeasurableSet (ordinaryEvent h.t₀ h.k h.bin p h.c) :=
    MeasurableSet.iUnion fun o => MeasurableSet.iUnion fun _ => measurable_selection h.measurable _ _ o
  exact hm.preimage (measurable_resample ..)

theorem ordinary_lower (hν : ν ≤ iid μ) (hδ : δ ≤ 2)
    (hs : ∀ᵐ u ∂ν, ∃ (m : ℝ) (q : ArrayEnv → ℝ) (S : Set ArrayEnv),
      |m| ≤ 2*B ∧ Measurable q ∧
      a • volume.restrict (Icc (-2*B-2) (2*B+2)) ≤ ((iid μ).restrict S).map q ∧
      ∀ᵐ η ∂iid μ, η ∈ S → m ∈ Ico (q η) (q η + δ) →
        Reference.assemble w D (u,η) ∈ h.wins p) :
    a * ν univ * ENNReal.ofReal δ ≤ h.a μ p := by
  have ha := Reference.assemble_preserving μ w D
  have hw := h.measurable_wins p
  have he := Reference.assemble_le hν w D (h.wins p)
  rw [Measure.map_apply ha.measurable hw,Measure.prod_apply (hw.preimage ha.measurable)] at he
  rw [View.a,ordinary_density μ h.measurable]
  refine le_trans ?_ he
  rw [mul_right_comm,← lintegral_const]
  apply lintegral_mono_ae
  filter_upwards [hs] with u hu
  obtain ⟨m,q,S,hm,hq,hd,he⟩ := hu
  exact interval_mass hδ hm hq hd he

end View

end LPP.Refinements
