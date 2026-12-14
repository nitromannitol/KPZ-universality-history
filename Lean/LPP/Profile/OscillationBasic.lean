module

public import LPP.Profile.TranslationFreeze
public import LPP.Profile.MomentRaw
import Mathlib.Tactic.Linarith

/-!
# A common bound along the translation, pp. 57–58

The same maximum of single steps bounds every translated output at
stations from `-n` to `n`, and hence controls the error in freezing a test.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Interval

namespace LPP.Profile
open Stationary

def stepRow (n : ℕ) (σ : State) : Row := fun i =>
  pinned (-(n:ℤ)) σ (i+1) - pinned (-(n:ℤ)) σ i

def stepWindow (n : ℕ) : Finset ℤ := Finset.Icc (-(2*(n:ℤ))) (2*(n:ℤ))

/-- The variable `U` on page 57. -/
def U (n : ℕ) (σ : State) : ℝ := 1 + rowMax (stepWindow n) (stepRow n σ)

@[fun_prop] theorem measurable_stepRow (n : ℕ) : Measurable (stepRow n) := by
  unfold stepRow
  fun_prop

@[fun_prop] theorem measurable_U (n : ℕ) : Measurable (U n) :=
  measurable_const.add ((measurable_rowMax _).comp (measurable_stepRow n))

theorem one_le_U (n : ℕ) (σ : State) : 1 ≤ U n σ :=
  le_add_of_nonneg_right (rowMax_nonneg ..)

theorem U_nonneg (n : ℕ) (σ : State) : 0 ≤ U n σ :=
  zero_le_one.trans (one_le_U n σ)

variable {n : ℕ} {j i : ℤ} {a z : ℝ}

theorem abs_step_le_U (hi : |i| ≤ 2*(n:ℤ)) (ha : |a| ≤ 1/8) (σ : State) :
    |pinned (-(n:ℤ)) σ (i+1) + a - pinned (-(n:ℤ)) σ i| ≤ U n σ := by
  rw [add_comm,add_sub_assoc]
  exact (abs_add_le ..).trans (add_le_add (ha.trans (by norm_num))
    (le_rowMax (Finset.mem_Icc.mpr (abs_le.mp hi)) (stepRow n σ)))

theorem abs_step_cone_le_U (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (σ : State)
    (i : ℤ) (hi : i ∈ Icc (j-n) j) :
    |pinned (-(n:ℤ)) σ (i+1) + a - pinned (-(n:ℤ)) σ i| ≤ U n σ := by
  rw [mem_Icc] at hi
  rw [abs_le] at hj
  exact abs_step_le_U (abs_le.mpr (by omega)) ha σ

theorem abs_Dstar_le_U (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (σ : State) :
    |Dstar j n a σ| ≤ U n σ :=
  abs_Qs_sub_le_of_cone _ _ _ (abs_step_cone_le_U hj ha σ)

theorem abs_Qs_segment_sub_le_U (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (σ : State)
    (x : ℤ) (hz : z ∈ [[pinned (-(n:ℤ)) σ x, pinned (-(n:ℤ)) σ (x+1) + a]]) :
    |Qs (later n σ) n (segment (pinned (-(n:ℤ)) σ) x a z) j -
      Qs (later n σ) n (pinned (-(n:ℤ)) σ) j| ≤ U n σ := by
  apply abs_Qs_sub_le_of_cone
  intro i hi
  have hb := abs_step_cone_le_U hj ha σ i hi
  rcases lt_trichotomy i x with h | rfl | h
  · rw [segment_left h]
    exact hb
  · rw [segment_at]
    exact (abs_sub_left_of_mem_uIcc hz).trans hb
  · rw [segment_right h, sub_self, abs_zero]
    exact U_nonneg n σ

theorem translationVariation_le_U (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (σ : State) :
    translationVariation (later n σ) (pinned (-(n:ℤ)) σ) j n a ≤ 4 * U n σ :=
  translationVariation_le _ _ _ _ _ (abs_step_cone_le_U hj ha σ)

theorem abs_translateIntegral_sub_le_U (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) (σ : State)
    {T : Row → ℝ} (ht : Continuous T) {E : ℝ} (hE : 0 ≤ E)
    (hT : let h := pinned (-(n:ℤ)) σ
          ∀ x ∈ Icc (j - n) j, ∀ z ∈ [[h x, h (x+1) + a]],
            |T (Qs (later n σ) n (segment h x a z)) - T (Qs (later n σ) n h)| ≤ E) :
    |translateIntegral j n a T σ -
      T (Qs (later n σ) n (pinned (-(n:ℤ)) σ)) * Dstar j n a σ| ≤ E * (4 * U n σ) :=
  abs_translateIntegral_sub_le j n a σ ht hE (abs_step_cone_le_U hj ha σ) hT

end LPP.Profile
