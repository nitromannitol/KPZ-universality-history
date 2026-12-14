module

public import LPP.HeightChange.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # An estimate at the natural space and height scales -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

variable {t : ℝ}

theorem scale_preserving (hW : IsBrownian W) (ν : ProbabilityMeasure Landscape.Field)
    {r : ℝ} (hr : 0 < r) :
    MeasurePreserving (Prod.map (scale r) id) (WK W ν) (WK W ν) := by
  have ht : MeasurePreserving (scale r) (W : Measure Curve) (W : Measure Curve) :=
    ⟨(continuous_scale r).measurable,congrArg ProbabilityMeasure.toMeasure (hW.scale_eq hr)⟩
  exact ht.prod (MeasurePreserving.id _)

theorem ae_loc (hW : IsBrownian W) (hT : T2 ν) (hh : 0 < h)
    (o : Bool) (hl : 0 ≤ l) (hf : Lipschitz l f) :
    ∀ᵐ p ∂WK W ν, Localized hh (input 0 p.1 + f) (orient o h p.2) := by
  filter_upwards [measurePreserving_fst.quasiMeasurePreserving.ae (ae_sublinear hW),
    measurePreserving_snd.quasiMeasurePreserving.ae (ae_kernelSublinear hT hh)] with p hw hk
  refine localized_of_growth (hf.growth hl hw) ?_
  cases o
  · exact hk.growth
  exact hk.transpose.growth

def fail (o : Bool) (h : ℝ) (f : Curve) (u s z d : ℝ) : Set (Curve × Landscape.Field) :=
  {p | ∃ y ∈ Icc u (u+s), ¬Fits h (input 0 p.1 + f) (orient o h p.2) y z d}

theorem physical_tail (hW : IsBrownian W) (hT : T2 ν) (t : ℝ) (hl : 0 ≤ l) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (o : Bool) {h : ℝ}, 0 < h → h ≤ t →
      ∀ {f : Curve}, Lipschitz l f → ∀ (u z : ℝ), 0 ≤ z →
      let r := h^(1/3:ℝ)
      (WK W ν).real (fail o h f u (r^2) (r*z) (r^2 * Real.sqrt z)) ≤
        C*Real.exp (-c*z) := by
  obtain ⟨C,c,hC,hc,ht⟩ := good_tail hW hT (l * t^(1/3:ℝ))
  refine ⟨C,c/4,hC,by positivity,?_⟩
  intro o h hh hht f hf u z hz
  let r := h^(1/3:ℝ)
  have hr : 0 < r := by unfold r; positivity
  have hv := ht o hh (u/r^2) (z/4) (by positivity)
    (hf.zoom hr (Real.rpow_le_rpow hh.le hht (by norm_num)) hl)
  rw [show -c*(z/4) = -(c/4)*z by ring] at hv
  refine le_trans ?_ ((real_preimage_le (scale_preserving hW ν (sq_pos_of_pos hr)) _).trans hv)
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [ae_loc hW hT hh o hl hf] with p hp
  rintro ⟨y,hy,hy'⟩ hg
  change Good (kh hh (orient o h p.2)) (input 0 (scale (r^2) p.1) + zoom r f)
    (u/r^2) (z/4) at hg
  rw [← zoom_add hr] at hg
  exact hy' (physical hr rfl hz hp hg hy)

end LPP.HeightChange
