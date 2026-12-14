module

public import LPP.LocalChange.Exact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Exponential tails and the truncation error, p. 159 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.LocalChange
open Landscape ParabolicBox Evolution HeightChange

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

theorem abs_truncated_of_good (hr : 0 ≤ r) (hg : Good K f y z) :
    |truncated r K f y| ≤ z := by
  have hy : y ∈ Icc y (y+1) := ⟨le_rfl,(lt_add_one y).le⟩
  obtain ⟨hl,hu⟩ := hg y hy
  let L (w : StripLaw.Interval r) := localScore K f y w
  let w₀ : StripLaw.Interval r := ⟨0,by rw [mem_Icc]; constructor <;> linarith⟩
  have hm : z ∈ upperBounds (range L) := by
    rintro _ ⟨w,rfl⟩
    exact (hu (y+w)).trans (sub_le_self _ (by positivity))
  have hlo : -z ≤ sSup (range L) := by
    refine le_trans ?_ (le_csSup ⟨z,hm⟩ (mem_range_self w₀))
    simpa only [L,localScore,w₀,add_zero,sub_self,zero_add] using hl
  have hh := (abs_nonneg _).trans (hg.height hy)
  change |max (-r) (min (sSup (range L)) r)| ≤ z
  refine abs_le.mpr ⟨le_max_of_le_right (le_min hlo (by linarith)),max_le (by linarith) ?_⟩
  exact min_le_of_left_le (csSup_le ⟨_,mem_range_self w₀⟩ hm)

/-- The same constants work for all durations, positions, truncations and
deterministic input drifts of Lipschitz constant at most l. -/
structure Tails (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (l C c : ℝ) : Prop where
  pos : 0 < C
  rate : 0 < c
  full : ∀ {h : ℝ} (hh : 0 < h) {f : Curve}, Lipschitz l f → ∀ (y z : ℝ), 0 ≤ z →
    (WK W ν).real {p | z < |D (kh hh p.2) (input 0 p.1 + f) y|} ≤ C * Real.exp (-c*z)
  clip : ∀ {h : ℝ} (hh : 0 < h) {f : Curve}, Lipschitz l f → ∀ (y z : ℝ), 0 ≤ z →
    ∀ {r : ℝ}, 0 ≤ r →
    (WK W ν).real {p | z < |truncated r (kh hh p.2) (input 0 p.1 + f) y|} ≤ C * Real.exp (-c*z)
  error : ∀ {h : ℝ} (hh : 0 < h) {f : Curve}, Lipschitz l f → ∀ (y : ℝ) {r : ℝ}, 1 ≤ r →
    (WK W ν).real {p | truncated r (kh hh p.2) (input 0 p.1 + f) y ≠
      D (kh hh p.2) (input 0 p.1 + f) y} ≤ C * Real.exp (-c*r)

theorem tails (hW : TwoSided.IsBrownian W) (hT : T2 ν) (l : ℝ) :
    ∃ C c : ℝ, Tails W ν l C c := by
  obtain ⟨C,c,hC,hc,ht⟩ := good_tail hW hT l
  have he (z : ℝ) (hz : 0 ≤ z) : C * Real.exp (-c*z) ≤ C * Real.exp (-(c/16)*z) :=
    mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
      (mul_le_mul_of_nonneg_right (by linarith only [hc]) hz)) hC.le
  refine ⟨C,c/16,hC,by positivity,?_,?_,?_⟩
  · intro h hh f hf y z hz
    refine (measureReal_mono ?_).trans ((ht false hh y z hz hf).trans (he z hz))
    intro p hp hg
    exact not_lt_of_ge (hg.height ⟨le_rfl,(lt_add_one y).le⟩) hp
  · intro h hh f hf y z hz r hr
    refine (measureReal_mono ?_).trans ((ht false hh y z hz hf).trans (he z hz))
    intro p hp hg
    exact not_lt_of_ge (abs_truncated_of_good hr hg) hp
  intro h hh f hf y r hr
  rw [show -(c/16)*r = -c*(r/16) by ring]
  refine (measureReal_mono ?_).trans (ht false hh y (r/16) (by linarith) hf)
  intro p hp hg
  exact hp (exact_of_good hr hg)

end LPP.LocalChange
