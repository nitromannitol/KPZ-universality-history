module

public import LPP.LandscapeBounds.Unit
public import LPP.LandscapeBounds.Exit
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # T2 for the reference landscape and the strip estimate of §14.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LandscapeBounds
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h s t u v x y z r a c C : ℝ} {hh : 0 < h}

open Real

theorem hit_subset (a : ℝ) :
    unit ⁻¹' hit 0 0 a ⊆ {M | ¬ corrected 1 (a / (log (2+1))^2) M} := by
  have hL : 0 < log (2+1) := log_pos (by norm_num)
  rintro M ⟨x,⟨hx,hx'⟩,y,⟨hy,hy'⟩,he⟩ hc
  have hb := hc 0 1 zero_lt_one le_rfl le_rfl x y
    (by rw [abs_of_nonneg hx]; linarith) (by rw [abs_of_nonneg hy]; linarith)
  rw [sub_zero,div_one,div_mul_cancel₀ _ (pow_ne_zero _ hL.ne')] at hb
  exact he.not_ge hb

theorem Bounds.t2 (hb : Bounds ν) : T2 ν := by
  obtain ⟨C,c,hC,hc,ht⟩ := exponential_corrected_tail hb
  have hL : 0 < log (2+1) := log_pos (by norm_num)
  refine ⟨C,c/(log (2+1))^2,hC,by positivity,?_⟩
  intro h hh u v a ha
  have ha' := zero_lt_one.trans_le ha
  change (ν : Measure Landscape.Field).real ((kh hh) ⁻¹' hit u v a) ≤ _
  rw [hb.hit_eq]
  refine (measureReal_mono (hit_subset a)).trans
    ((ht 1 le_rfl _ (by positivity)).trans_eq ?_)
  congr 2
  ring

theorem t2 {airy : ProbabilityMeasure Sheet} (_hL : IsLandscape airy ν)
    (_ht : T1 ν) (hb : Bounds ν) : T2 ν := hb.t2

end LPP.LandscapeBounds
