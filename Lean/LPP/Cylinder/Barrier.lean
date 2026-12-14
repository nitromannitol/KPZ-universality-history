module

public import LPP.Cylinder.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Peaked barriers for strict cylinder constraints, pp. 169–170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


open BrownianSupport

def rad (n : ℕ) : ℝ := 1 / ((n:ℝ)+2)

theorem rad_pos (n : ℕ) : 0 < rad n := by unfold rad; positivity

theorem rad_le (n : ℕ) : rad n ≤ 1/2 := by
  unfold rad
  exact one_div_le_one_div_of_le (by norm_num) (le_add_of_nonneg_left (by positivity))

theorem rad_zero : Tendsto rad atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop (tendsto_atTop_mono
    (fun _ => le_add_of_nonneg_right (by norm_num : (0:ℝ) ≤ 2)) tendsto_natCast_atTop_atTop)

def top (n : ℕ) (p : ℝ × ℝ) := p.2 + |p.1| + 2 * rad n * (1 + |p.1|)

def cap (A : Data) (n : ℕ) (x : ℝ) :=
  A.val.sup' A.property (fun p => top n p - n*|x-p.1|)

/-- A bounded continuous function before subtracting the absolute value. -/
def tent (A : Data) (n : ℕ) : Curve :=
  ⟨fun x => max (-(n:ℝ)) (cap A n x),
    continuous_const.max (Continuous.finset_sup'_apply A.property
      (f:=fun p => fun x => top n p - n*|x-p.1|) (fun _ _ => by fun_prop))⟩

def barrier (A : Data) (n : ℕ) : Curve :=
  ⟨fun x => tent A n x - |x|, (tent A n).continuous.sub continuous_abs⟩

theorem tent_sublinear (A : Data) (n : ℕ) : Sublinear (tent A n) := by
  let C := A.val.sup' A.property (top n)
  intro ε hε
  refine ⟨|C|+n,by positivity,fun x => abs_le.mpr ?_⟩
  have hu : cap A n x ≤ C := Finset.sup'_le A.property (fun p => top n p - n*|x-p.1|) fun p hp =>
    le_trans (sub_le_self _ (by positivity)) (Finset.le_sup' (top n) hp)
  change _ ≤ max (-(n:ℝ)) (cap A n x) ∧ max (-(n:ℝ)) (cap A n x) ≤ _
  refine ⟨le_trans ?_ (le_max_left ..),max_le ?_ ?_⟩ <;>
    linarith only [hu,le_abs_self C,abs_nonneg C,Nat.cast_nonneg (α:=ℝ) n,
      mul_nonneg hε.le (abs_nonneg x)]

theorem passes_of_ball {A : Data} {n : ℕ} {l f : Curve}
    (hl : l ∈ ball (barrier A n) (rad n)) (hf : l ≤ f) : passes A f := by
  intro p hp
  have hb : top n p ≤ tent A n p.1 := by
    have he := Finset.le_sup' (fun q : ℝ × ℝ => top n q - n*|p.1-q.1|) hp
    rw [sub_self,abs_zero,mul_zero,sub_zero] at he
    exact he.trans (le_max_right _ (cap A n p.1))
  have hc := (abs_le.mp (hl p.1)).1
  change _ ≤ l p.1 - (tent A n p.1 - |p.1|) at hc
  unfold top at hb
  refine lt_of_lt_of_le ?_ (hf p.1)
  have h₀ : 0 < rad n * (1 + |p.1|) := mul_pos (rad_pos n) (by positivity)
  change p.2 < l p.1
  linarith! only [hb,hc,h₀]

end LPP.Cylinder
