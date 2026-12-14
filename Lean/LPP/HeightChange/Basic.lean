module

public import LPP.BrownianMax.Proposition
public import LPP.ParabolicBox.Maximum
public import LPP.Tube.JensenSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Quantitative parabolic control on a unit interval, (14.2) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

def Good (K : Sheet) (g : Curve) (u z : ℝ) : Prop :=
  ∀ y ∈ Icc u (u+1), -z ≤ K (y,y) ∧
    ∀ x : ℝ, g x - g y + K (x,y) ≤ z - (x-y)^2/2

def Lipschitz (l : ℝ) (f : Curve) : Prop :=
  ∀ x y, |f x - f y| ≤ l*|x-y|

def rect (u z : ℝ) (j : ℤ) (K : Sheet) : Prop :=
  ∃ x ∈ Icc (u+j) (u+j+1), ∃ y ∈ Icc u (u+1),
    z + |(j:ℝ)| + 1 < |K (x,y) + (x-y)^2|

def osc (u z : ℝ) (j : ℤ) : Set Curve :=
  {w | ∃ x ∈ Icc (u-|(j:ℝ)|) (u+|(j:ℝ)|+1), ∃ y ∈ Icc (u-|(j:ℝ)|) (u+|(j:ℝ)|+1),
    z + |(j:ℝ)| + 1 < |input 0 w x - input 0 w y|}

theorem control (hz : 0 ≤ z) (hf : Lipschitz l f)
    (hk : ∀ j : ℤ, ¬rect u z j K) (hw : ∀ j : ℤ, w ∉ osc u z j) :
    Good K (input 0 w + f) u (2*z+4+(l+2)^2) := by
  intro y hy
  constructor
  · have h : |K (y,y) + (y-y)^2| ≤ z + |((0:ℤ):ℝ)| + 1 := le_of_not_gt
      fun ht => hk 0 ⟨y,by simpa using hy,y,hy,ht⟩
    simp only [sub_self,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,add_zero,
      Int.cast_zero,abs_zero] at h
    linarith only [(abs_le.mp h).1,hz,sq_nonneg (l+2)]
  intro x
  let j := ⌊x-u⌋
  have hx : x ∈ Icc (u+j) (u+j+1) := by
    constructor <;> linarith only [Int.floor_le (x-u),Int.lt_floor_add_one (x-u)]
  have hK : |K (x,y) + (x-y)^2| ≤ z + |(j:ℝ)| + 1 := le_of_not_gt
    fun ht => hk j ⟨x,hx,y,hy,ht⟩
  have hv : |input 0 w x - input 0 w y| ≤ z + |(j:ℝ)| + 1 := by
    refine le_of_not_gt fun ht => hw j ⟨x,?_,y,?_,ht⟩
    · constructor <;> linarith only [hx.1,hx.2,neg_le_abs (j:ℝ),le_abs_self (j:ℝ)]
    constructor <;> linarith only [hy.1,hy.2,abs_nonneg (j:ℝ)]
  have hj : |(j:ℝ)| ≤ |x-y| + 1 := by
    rw [abs_le]
    constructor <;> linarith only [hx.1,hx.2,hy.1,hy.2,neg_le_abs (x-y),le_abs_self (x-y)]
  have hq := sq_nonneg (|x-y| - (l+2))
  rw [sub_sq,sq_abs] at hq
  simp only [ContinuousMap.add_apply]
  linarith only [(abs_le.mp hv).2,(abs_le.mp hK).2,hj,(abs_le.mp (hf x y)).2,hq,
    sq_nonneg (l+2)]

theorem osc_tail (hW : IsBrownian W) (u : ℝ) (hz : 0 ≤ z) (j : ℤ) :
    (W : Measure Curve).real (osc u z j) ≤
      4 * Real.exp (-(1/32) * (z + |(j:ℝ)| + 1)) := by
  have hb : u-|(j:ℝ)| < u+|(j:ℝ)|+1 := by linarith [abs_nonneg (j:ℝ)]
  refine (BrownianMax.oscillation hW hb
    (show 0 ≤ z + |(j:ℝ)| + 1 by positivity)).trans ?_
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  rw [Real.exp_le_exp,div_le_iff₀ (by have := sub_pos.mpr hb; positivity)]
  nlinarith [abs_nonneg (j:ℝ),mul_nonneg hz (abs_nonneg (j:ℝ))]

end LPP.HeightChange
