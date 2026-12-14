module

public import LPP.HeightChange.Physical
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Covering physical windows by intervals at the natural spatial scale -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

variable {r t a : ℝ}

theorem cover {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (B : Ω → ℝ → Prop) (hr : 0 < r) (hC : 0 ≤ C)
    (hb : ∀ u, P.real {p | ∃ y ∈ Icc u (u+r^2), B p y} ≤ C) (x : ℝ) :
    P.real {p | ∃ y ∈ Icc (x-1) (x+1), B p y} ≤ (2/r^2+1)*C := by
  let n := ⌊2/r^2⌋₊+1
  let u (i : ℕ) := x-1+i*r^2
  let E (i : ℕ) := {p | ∃ y ∈ Icc (u i) (u i+r^2), B p y}
  have hd : 0 < r^2 := by positivity
  have hh : {p | ∃ y ∈ Icc (x-1) (x+1), B p y} ⊆ ⋃ i ∈ Finset.range n, E i := by
    rintro p ⟨y,⟨hy,hy'⟩,he⟩
    let j := ⌊(y-(x-1))/r^2⌋₊
    have hj : j ≤ ⌊2/r^2⌋₊ := Nat.floor_mono
      (div_le_div_of_nonneg_right (by linarith) hd.le)
    have hl : (j:ℝ)*r^2 ≤ y-(x-1) := (le_div_iff₀ hd).mp
      (Nat.floor_le (div_nonneg (sub_nonneg.mpr hy) hd.le))
    have hu : y-(x-1) < ((j:ℝ)+1)*r^2 := (div_lt_iff₀ hd).mp (Nat.lt_floor_add_one _)
    refine mem_iUnion₂.mpr ⟨j,Finset.mem_range.mpr (Nat.lt_succ_of_le hj),y,?_,he⟩
    unfold u
    constructor <;> linarith
  refine (measureReal_mono hh (measure_ne_top _ _)).trans ((measureReal_biUnion_finset_le _ _).trans
    ((Finset.sum_le_sum (fun i _ => hb (u i))).trans ?_))
  rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  unfold n
  rw [Nat.cast_add,Nat.cast_one]
  exact mul_le_mul_of_nonneg_right (add_le_add (Nat.floor_le (by positivity)) le_rfl) hC

theorem cover_tail (hW : IsBrownian W) (hT : T2 ν) (t : ℝ) (hl : 0 ≤ l) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (o : Bool) {h : ℝ}, 0 < h → h ≤ t →
      ∀ {f : Curve}, Lipschitz l f → ∀ (x z : ℝ), 0 ≤ z →
      let r := h^(1/3:ℝ)
      (WK W ν).real (fail o h f (x-1) 2 (r*z) (r^2 * Real.sqrt z)) ≤
        (2/r^2+1)*(C*Real.exp (-c*z)) := by
  obtain ⟨C,c,hC,hc,ht⟩ := physical_tail hW hT t hl
  refine ⟨C,c,hC,hc,?_⟩
  intro o h hh hht f hf x z hz
  let r := h^(1/3:ℝ)
  have hr : 0 < r := by unfold r; positivity
  unfold fail
  rw [show x-1+2 = x+1 by ring]
  exact cover (WK W ν)
    (fun p y => ¬Fits h (input 0 p.1+f) (orient o h p.2) y (r*z) (r^2*Real.sqrt z))
    hr (by positivity) (fun u => ht o hh hht hf u z hz) x

end LPP.HeightChange
