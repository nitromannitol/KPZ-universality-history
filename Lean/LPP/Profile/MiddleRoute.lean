module

public import LPP.Profile.MiddleBasic
public import LPP.Profile.RowTailBasic
public import LPP.Profile.Arrival
public import LPP.Profile.SeparationRoute
import Mathlib.Tactic.Linarith

/-! # Uniform bounds over middle inputs on the good event, p. 56 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {σ τ : State} {n : ℕ}
  {d a D C : ℝ} {i : ℤ} {m : Row}

theorem later_eq_of_weights (n : ℕ) (he : weights τ = weights σ) :
    later n τ = later n σ := by
  funext k i
  rw [later, later, W, W, he]

theorem ArrivalGood.of_later_eq (hg : ArrivalGood μ n σ) (he : later n τ = later n σ) :
    ArrivalGood μ n τ := by
  unfold ArrivalGood at *
  rwa [he]

theorem RowGood.label_bounds (hr : RowGood μ (label μ d) n σ)
    (hμ : ConditionB μ) (hi : |i| ≤ 2*(n:ℤ)) :
    |pinned (-(n:ℤ)) σ i - d * i| ≤ (n:ℝ)^(2/3:ℝ) ∧
    |Qs (later n σ) n (pinned (-(n:ℤ)) σ) i -
      (d * i + (n:ℝ) * intercept (simplex μ) d)| ≤ (n:ℝ)^(2/3:ℝ) := by
  simpa only [slope_label hμ, price_label hμ] using hr i hi

private theorem cone_bounds {l : ℤ} (hi : |i| ≤ (n:ℤ)) (hl : l ∈ Icc (i-n) i) :
    |l| ≤ 2*(n:ℤ) := by
  rw [abs_le] at hi ⊢
  rw [mem_Icc] at hl
  omega

/-- Either outer slope. The arrival bound can be transported from the
middle profile without imposing any further good event. -/
theorem RowGood.routeBounds (hr : RowGood μ (label μ d) n σ) (hμ : ConditionB μ)
    (hg : ArrivalGood μ n σ) (hi : |i| ≤ (n:ℤ)) (hC : 1 ≤ C) :
    RouteBounds μ C d (later n σ) n (pinned (-(n:ℤ)) σ) i := by
  have hb := le_mul_of_one_le_left (show 0 ≤ (n:ℝ)^(2/3:ℝ) by positivity) hC
  refine ⟨?_, ?_, hg i hi⟩
  · have h := (hr.label_bounds hμ (i := i) (by omega)).2
    linarith only [hb, abs_le.mp h]
  · intro l hl
    have h := (hr.label_bounds hμ (cone_bounds hi hl)).1
    linarith only [hb, abs_le.mp h]

theorem Middle.cone_close (hm : Middle d a (pinned (-(n:ℤ)) σ) m)
    (hμ : ConditionB μ) (hr : RowGood μ (label μ d) n σ) (hn : 0 < n)
    (hd : |d| ≤ D) (ha : |a| ≤ 1/8) (hi : |i| ≤ (n:ℤ))
    {l : ℤ} (hl : l ∈ Icc (i-n) i) :
    |m l - d*l| ≤ (D + 2) * (n:ℝ)^(2/3:ℝ) := by
  have hl' := cone_bounds hi hl
  have hs : |l + 1| ≤ 2*(n:ℤ) := by
    rw [abs_le] at hi ⊢
    rw [mem_Icc] at hl
    omega
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  exact hm.input_close hd ha (Real.one_le_rpow hn' (by norm_num))
    (hr.label_bounds hμ hl').1 (hr.label_bounds hμ hs).1

/-- Comparing with the stationary output only costs the largest change
of an input inside the backward cone. -/
theorem Middle.output_close (hm : Middle d a (pinned (-(n:ℤ)) σ) m)
    (hμ : ConditionB μ) (hr : RowGood μ (label μ d) n σ) (hn : 0 < n)
    (hd : |d| ≤ D) (ha : |a| ≤ 1/8) (hi : |i| ≤ (n:ℤ)) :
    |Qs (later n σ) n m i - (d * i + n * intercept (simplex μ) d)| ≤
      (D + 4) * (n:ℝ)^(2/3:ℝ) := by
  have hc : |Qs (later n σ) n m i - Qs (later n σ) n (pinned (-(n:ℤ)) σ) i| ≤
      (D + 3) * (n:ℝ)^(2/3:ℝ) := by
    apply abs_Qs_sub_le_of_cone
    intro l hl
    have h₁ := hm.cone_close hμ hr hn hd ha hi hl
    have h₂ := (hr.label_bounds hμ (cone_bounds hi hl)).1
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp h₁, abs_le.mp h₂]
  have h := (hr.label_bounds hμ (i := i) (by omega)).2
  rw [abs_le]
  constructor <;> linarith only [abs_le.mp hc, abs_le.mp h]

/-- All middle inputs qualify for the same deterministic separation
estimate, with a constant depending only on the slope window. -/
theorem Middle.routeBounds (hm : Middle d a (pinned (-(n:ℤ)) σ) m)
    (hμ : ConditionB μ) (hr : RowGood μ (label μ d) n σ)
    (hg : ArrivalGood μ n σ) (hn : 0 < n)
    (hd : |d| ≤ D) (ha : |a| ≤ 1/8) (hi : |i| ≤ (n:ℤ)) :
    RouteBounds μ (D + 4) d (later n σ) n m i := by
  refine ⟨?_, ?_, hg i hi⟩
  · linarith only [abs_le.mp (hm.output_close hμ hr hn hd ha hi)]
  · intro l hl
    have hb : 0 ≤ (n:ℝ)^(2/3:ℝ) := by positivity
    linarith only [abs_le.mp (hm.cone_close hμ hr hn hd ha hi hl), hb]

end LPP.Profile
