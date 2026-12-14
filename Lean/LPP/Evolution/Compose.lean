module

public import LPP.Evolution.Growth
import Mathlib.Tactic.Linarith

/-! # Interchanging the two variational maxima in a single field -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

variable {u v : ℝ}

theorem slice_shift (u : ℝ) (hv : 0 < v) (M : Landscape.Field) (z y : ℝ) :
    slice hv (FieldLimit.shift u 0 M) (z,y) =
      slice (show u < u+v from by linarith) M (z,y) := by
  change M (FieldLimit.shiftPoint u 0 (atTimes hv (z,y))) = M (atTimes _ (z,y))
  congr 1
  apply Subtype.ext
  simp [FieldLimit.shiftPoint,atTimes,add_comm]

theorem out_compose_of_localized (hc : Composition M) (hu : 0 < u) (hv : 0 < v)
    (h₁ : Localized hu f M)
    (h₂ : Localized hv (out hu f M) (FieldLimit.shift u 0 M))
    (h₃ : Localized (add_pos hu hv) f M) :
    out hv (out hu f M) (FieldLimit.shift u 0 M) = out (add_pos hu hv) f M := by
  ext y
  rw [h₂.out_apply,h₃.out_apply]
  have huv : u < u+v := by linarith
  obtain ⟨⟨z,hz⟩,hz'⟩ := h₂.exists_max y
  obtain ⟨⟨x,hx⟩,hx'⟩ := h₃.exists_max y
  apply le_antisymm
  · obtain ⟨⟨a,ha⟩,_⟩ := h₁.exists_max z
    have h := (hc hu huv a y).2 ⟨z,rfl⟩
    rw [← hz,score,slice_shift,h₁.out_apply,← ha,score]
    exact (add_assoc _ _ _).le.trans ((add_le_add le_rfl h).trans (hx' a))
  obtain ⟨b,hb⟩ := (hc hu huv x y).1
  have he : slice hu M (x,b) + slice huv M (b,y) = slice (add_pos hu hv) M (x,y) := hb
  rw [← hx,score,← he,← add_assoc]
  refine le_trans ?_ (hz' b)
  rw [score,slice_shift,h₁.out_apply]
  exact add_le_add ((h₁.exists_max b).2 x) le_rfl

theorem out_compose (hc : Composition M) (hu : 0 < u) (hv : 0 < v)
    (hf : LinearBound f) (h₁ : KernelGrowth hu M)
    (h₂ : KernelGrowth hv (FieldLimit.shift u 0 M))
    (h₃ : KernelGrowth (add_pos hu hv) M) :
    out hv (out hu f M) (FieldLimit.shift u 0 M) = out (add_pos hu hv) f M :=
  out_compose_of_localized hc hu hv (localized_of_growth hf.upper h₁)
    (localized_of_growth (hf.out h₁).upper h₂) (localized_of_growth hf.upper h₃)

end LPP.Evolution
