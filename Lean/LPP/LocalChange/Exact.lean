module

public import LPP.LocalChange.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Exact agreement under a parabolic bound, p. 159 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.LocalChange
open Landscape ParabolicBox Evolution HeightChange

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}


def Same (r : ℝ) (y : ℝ) (K L : Sheet) : Prop :=
  ∀ w : ℝ, |w| ≤ r/2 → K (y+w,y) = L (y+w,y)

theorem truncated_congr {g : Curve} {L : Sheet} (hs : Same r y K L)
    (hf : ∀ w : ℝ, |w| ≤ r/2 → f (y+w) - f y = g (y+w) - g y) :
    truncated r K f y = truncated r L g y := by
  have he : (fun w : StripLaw.Interval r => localScore K f y w) =
      (fun w : StripLaw.Interval r => localScore L g y w) := by
    funext w
    rw [localScore,localScore,hf w (abs_le.mpr w.property),hs w (abs_le.mpr w.property)]
  rw [truncated,he,truncated]

theorem exact_of_good (hr : 1 ≤ r) (hg : Good K f y (r/16)) :
    truncated r K f y = D K f y := by
  have hy : y ∈ Icc y (y+1) := ⟨le_rfl,(lt_add_one y).le⟩
  obtain ⟨hl,hu⟩ := hg y hy
  let L (w : StripLaw.Interval r) := localScore K f y w
  let b := sSup (range L)
  have hc : BddAbove (range L) := by
    refine ⟨r/16,?_⟩
    rintro _ ⟨w,rfl⟩
    exact (hu (y+w)).trans (sub_le_self _ (by positivity))
  have hc' : BddAbove (range fun x => f x + K (x,y)) := by
    refine ⟨f y + r/16,?_⟩
    rintro _ ⟨x,rfl⟩
    linarith only [hu x,sq_nonneg (x-y)]
  let w₀ : StripLaw.Interval r := ⟨0,by rw [mem_Icc]; constructor <;> linarith⟩
  have hb : K (y,y) ≤ b := by
    have h : L w₀ ≤ b := le_csSup hc (mem_range_self _)
    simpa only [L,localScore,w₀,add_zero,sub_self,zero_add] using h

  let _ : Nonempty (StripLaw.Interval r) := ⟨w₀⟩
  have heq : b = D K f y := by
    unfold D A
    refine le_antisymm (csSup_le (range_nonempty _) ?_) ?_
    · rintro _ ⟨w,rfl⟩
      have h := le_csSup hc' (mem_range_self (y+(w:ℝ)))
      unfold L localScore
      linarith only [h]
    rw [sub_le_iff_le_add]
    apply csSup_le (range_nonempty _)
    rintro _ ⟨x,rfl⟩
    rcases le_or_gt |x-y| (r/2) with hw|hw
    · let w : StripLaw.Interval r := ⟨x-y,abs_le.mp hw⟩
      have h : L w ≤ b := le_csSup hc (mem_range_self _)
      simp only [L,localScore,w,add_sub_cancel] at h
      linarith only [h]
    have hs := pow_le_pow_left₀ (show 0 ≤ r/2 by linarith) hw.le 2
    rw [sq_abs] at hs
    linarith only [hu x,hs,hl,hb,mul_le_mul_of_nonneg_left hr (show 0 ≤ r by linarith)]
  change max (-r) (min b r) = _
  rw [heq]
  have hd := abs_le.mp (hg.height hy)
  rw [min_eq_left (by linarith : D K f y ≤ r),max_eq_right (by linarith : -r ≤ D K f y)]

end LPP.LocalChange
