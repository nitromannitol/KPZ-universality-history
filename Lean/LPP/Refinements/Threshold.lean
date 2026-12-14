module

public import LPP.RouteScale.Final
public import LPP.Refinements.Assembly
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The scalar threshold law (10.6), p. 128 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

open Targets RewardTrial

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {r : Frame} {P Q : ℤ → ℝ}
    {z B a : ℝ} {U : Set Site} {ω : ArrayEnv}

def threshold (r : Frame) (P Q : ℤ → ℝ) (z : ℝ) (U : Set Site) (ω η : ArrayEnv) :=
  z - r.difference P Q (splice U (ω,η))

theorem measurable_fresh (U : Set Site) (ω : ArrayEnv) :
    Measurable (fun η => splice U (ω,η)) :=
  measurable_snd.comp (measurable_resample U (0,ω))

theorem measurable_threshold (r : Frame) (P Q : ℤ → ℝ) (z : ℝ) (U : Set Site) (ω : ArrayEnv) :
    Measurable (threshold r P Q z U ω) :=
  measurable_const.sub ((r.measurable_difference P Q).comp
    (measurable_fresh U ω))

theorem threshold_law (ha : 0 < a) (hz : |z|+2*B+2 ≤ 4*r.B)
    (hr : ∀ I : Set ℝ, MeasurableSet I → I ⊆ Icc (-4*r.B) (4*r.B) →
      a*volume.real I ≤ (iid μ).real (test U ω (r.S ∩ r.difference P Q ⁻¹' I))) :
    ENNReal.ofReal a • volume.restrict (Icc (-2*B-2) (2*B+2)) ≤
      ((iid μ).restrict (test U ω r.S)).map (threshold r P Q z U ω) := by
  refine Measure.le_iff.mpr fun A hA => ?_
  let J := Icc (-2*B-2) (2*B+2)
  let I := (fun x : ℝ => z - x) ⁻¹' (A ∩ J)
  have hJ : MeasurableSet (A ∩ J) := hA.inter measurableSet_Icc
  have hf : MeasurePreserving (fun x : ℝ => z-x) volume volume :=
    volume.measurePreserving_sub_left z
  have he : volume I = volume (A ∩ J) := hf.measure_preimage hJ.nullMeasurableSet
  have hi : I ⊆ Icc (-4*r.B) (4*r.B) := by
    intro t ht
    have hh : z-t ∈ J := ht.2
    constructor <;> linarith only [hh.1,hh.2,hz,neg_le_abs z,le_abs_self z]
  have ht := hr I (hJ.preimage hf.measurable) hi
  have hfin : volume I ≠ ∞ :=
    ne_top_of_le_ne_top measure_Icc_lt_top.ne (measure_mono hi)
  have hm := measurable_threshold r P Q z U ω
  rw [smul_apply,smul_eq_mul,Measure.restrict_apply hA,← he,Measure.map_apply hm hA,
    Measure.restrict_apply (hA.preimage hm)]
  apply le_trans _ (measure_mono (s:=test U ω (r.S ∩ r.difference P Q ⁻¹' I)) ?_)
  · have hh := ENNReal.ofReal_le_ofReal ht
    simpa only [measureReal_def,ENNReal.ofReal_mul ha.le,ENNReal.ofReal_toReal hfin,
      ENNReal.ofReal_toReal (measure_ne_top (iid μ) _)] using hh
  exact fun _ h => ⟨h.2.1,h.1⟩

end LPP.Refinements
