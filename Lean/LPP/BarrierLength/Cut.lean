module

public import LPP.BarrierLength.Net
public import LPP.BarrierTail.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Translation and truncation of the initial height, p. 168 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

def shifted (u v δ : ℝ) (z : Sample) : Set ℝ :=
  {c | z.2 ∈ check δ (L u z.1) (U v z.1) c}

def truncated (u v δ : ℝ) (z : Sample) :=
  (volume.restrict (block δ)) (shifted u v δ z)

def retained (u v δ : ℝ) := (Prod.fst : Sample → Barriers) ⁻¹' keep u v δ

theorem measurable_shifted (u v δ : ℝ) (z : Sample) : MeasurableSet (shifted u v δ z) :=
  measurable_heights _ measurable_const measurable_const measurable_const measurable_const
    (measurable_id.sub measurable_const)

theorem measurable_truncated (u v δ : ℝ) : Measurable (truncated u v δ) :=
  measurable_measure_prodMk_left (measurable_heights _
    ((measurable_L _).comp (measurable_fst.comp measurable_fst))
    ((measurable_U _).comp (measurable_fst.comp measurable_fst))
    (measurable_B.comp (measurable_snd.comp measurable_fst))
    ((measurable_output _).comp (measurable_snd.comp measurable_fst))
    (measurable_snd.sub ((continuous_eval_const _).measurable.comp
      (measurable_B.comp (measurable_snd.comp measurable_fst)))))

theorem measurable_retained (u v δ : ℝ) : MeasurableSet (retained u v δ) :=
  (measurable_keep ..).preimage measurable_fst

theorem volume_shifted (u v δ : ℝ) (z : Sample) :
    volume (shifted u v δ z) = value (net δ) u v δ z := by
  unfold value length
  rw [← measure_preimage_add_right volume (-B z.2 (star δ))
    (heights (net δ) (L u z.1) (U v z.1) (B z.2) (output δ z.2))]
  rfl

theorem truncated_le (u v δ : ℝ) (z : Sample) :
    truncated u v δ z ≤ value (net δ) u v δ z :=
  (Measure.restrict_le_self _).trans_eq (volume_shifted ..)

theorem truncated_eq {z : Sample} (hz : B z.2 0 = 0)
    (hh : W0 u v δ z + |B z.2 (star δ)| ≤ δ⁻¹) :
    truncated u v δ z = value (net δ) u v δ z := by
  have he : shifted u v δ z ⊆ block δ := by
    intro c hc
    have hn : (0:ℝ) ∈ (net δ : Set ℝ) := (grid_contains ..).2.2
    have hb := abs_height_le_W0 (u:=u) (v:=v) (δ:=δ) (c:=c-B z.2 (star δ)) hz hn hc
    have hm := (abs_sub_le c (B z.2 (star δ)) 0)
    rw [sub_zero,sub_zero] at hm
    exact abs_le.mp (hm.trans ((add_le_add hb le_rfl).trans hh))
  rw [truncated,Measure.restrict_apply (measurable_shifted ..),inter_eq_self_of_subset_left he,
    volume_shifted]

theorem reduced_eq (W P Q : ProbabilityMeasure Curve) (ν τ A : ProbabilityMeasure Landscape.Field)
    (u v δ : ℝ) : reduced W P Q ν τ A u v δ =
      ∫⁻ z, (retained u v δ).indicator (truncated u v δ) z ∂law W P Q ν τ A := by
  rw [reduced,← lintegral_indicator (measurable_keep u v δ),
    lintegral_prod _ ((measurable_truncated ..).indicator (measurable_retained ..)).aemeasurable]
  refine lintegral_congr fun y => ?_
  by_cases hy : y ∈ keep u v δ
  · have he : ∀ w : Noise, (y,w) ∈ retained u v δ := fun _ => hy
    simp only [indicator_of_mem hy,indicator_of_mem (he _)]
    let E := {z : Noise × ℝ | z.1 ∈ check δ (L u y) (U v y) z.2}
    have hm : MeasurableSet E := measurable_heights _ measurable_const measurable_const
      (measurable_B.comp measurable_fst) ((measurable_output _).comp measurable_fst)
      (measurable_snd.sub ((continuous_eval_const _).measurable.comp
        (measurable_B.comp measurable_fst)))
    exact (Measure.prod_apply_symm (μ:=WK W A) (ν:=volume.restrict (block δ)) hm).symm.trans
      (Measure.prod_apply hm)
  have he : ∀ w : Noise, (y,w) ∉ retained u v δ := fun _ => hy
  simp only [indicator_of_notMem hy,indicator_of_notMem (he _),lintegral_zero]

end LPP.BarrierLength

