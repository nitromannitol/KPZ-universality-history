module

public import LPP.SeparationLaw.Basic
public import LPP.Profile.TranslationLaw
public import LPP.Profile.TranslationVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing the ordinary and modified profiles, p. 110 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

theorem marked_error (h w : Row) (x i : ℤ) {B u z : ℝ}
    (hu : u ∈ Icc (0:ℝ) 1) (hz : z ∈ Icc (0:ℝ) 1) (hw : w i ∈ Icc (0:ℝ) 1)
    (hl : |h i - h (i-1)| ≤ B) (hr : |h (i+1) - h i| ≤ B) :
    |marked h w x 0 u z i - update w h i| ≤ 1+B := by
  have hb := (abs_nonneg _).trans hl
  have he : |base h (i+1) - base h i| ≤ B := by
    rw [base,base,add_sub_cancel_right]
    exact (abs_max_sub_max_le_max ..).trans (max_le hl hr)
  change |marked h w x 0 u z i - (w i + base h i)| ≤ _
  rw [marked,abs_le]
  split
  · constructor <;> linarith only [(abs_le.mp he).1,(abs_le.mp he).2]
  split
  · rename_i hi
    rw [← hi]
    constructor <;> linarith only [(abs_le.mp he).1,(abs_le.mp he).2,hu.1,hu.2,hw.1,hw.2]
  split
  · rename_i hi
    rw [← hi]
    constructor <;> linarith only [hb,hz.1,hz.2,hw.1,hw.2]
  constructor <;> linarith only [hb]

/-- Bounds on all the increments needed by one terminal. -/
def RowControl (s : ℕ) (i : ℤ) (B : ℝ) (σ : State) : Prop :=
  ∀ j ∈ Icc (i-(s:ℤ)-1) i,
    |H (-(s:ℤ)-1) σ (j+1) - H (-(s:ℤ)-1) σ j| ≤ B

def initial (o : Source) (σ : State) : Row :=
  update (W (-(o.1:ℤ)) σ) (pinned (-(o.1:ℤ)-1) σ)

def replacement (μ : Measure ℝ) (o : Source) (σ : State) : Row :=
  modified o.1 o.2 0 (marks μ o σ).1 (marks μ o σ).2 σ

variable {σ : State} {B : ℝ} {o : Source} {i : ℤ}

theorem replacement_error (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hw : ∀ a, weights σ a ∈ Icc (0:ℝ) 1) (hc : RowControl o.1 i B σ) :
    ∀ j ∈ Icc (i-(o.1:ℤ)) i, |replacement μ o σ j - initial o σ j| ≤ 1+B := by
  intro j hj
  obtain ⟨h₁,h₂⟩ := hj
  have hh (k : ℤ) (hk : k ∈ Icc (i-(o.1:ℤ)-1) i) :
      |pinned (-(o.1:ℤ)-1) σ (k+1) - pinned (-(o.1:ℤ)-1) σ k| ≤ B := by
    simpa only [pinned,pin,sub_sub_sub_cancel_right] using hc k hk
  have hl := hh (j-1) (by rw [mem_Icc]; omega)
  rw [sub_add_cancel] at hl
  exact marked_error _ _ _ _ ⟨cdf_nonneg ..,cdf_le_one ..⟩
    ⟨cdf_nonneg ..,cdf_le_one ..⟩ (hw _) hl (hh j (by rw [mem_Icc]; omega))

theorem initial_eq (hs : ∀ x, Update x σ) (o : Source) (i : ℤ) :
    initial o σ i = H (-(o.1:ℤ)) σ i - H (-(o.1:ℤ)-1) σ 0 := by
  rw [H_update_of_rule hs (-(o.1:ℤ))]
  simp only [initial,pinned,pin,update,max_sub_sub_right]
  ring

theorem ordinary_output (hs : ∀ x, Update x σ) (s : ℕ) :
    Qs (later s σ) s (H (-(s:ℤ)) σ) = H 0 σ := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [Qs_cons,(later_cons s σ).1,(later_cons s σ).2,
      show -((s+1:ℕ):ℤ) = -(s:ℤ)-1 by omega,← H_update_of_rule hs]
    exact ih

theorem initial_output (hs : ∀ x, Update x σ) (o : Source) (i : ℤ) :
    Qs (later o.1 σ) o.1 (initial o σ) i = H 0 σ i - H (-(o.1:ℤ)-1) σ 0 := by
  rw [show initial o σ = fun j => H (-(o.1:ℤ)) σ j + -H (-(o.1:ℤ)-1) σ 0 from
    funext (initial_eq hs o),Qs_add_const,ordinary_output hs]
  rfl

end LPP.SeparationLaw
