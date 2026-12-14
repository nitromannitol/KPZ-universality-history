module

public import LPP.SelectedCoordinates.Increment
public import LPP.SelectedCoordinates.Signed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Second moment of a partial oriented interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}
variable [Fintype ι] [DecidableEq ι] {F G : (ι → ℝ) → ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C K B : ℝ}
variable {R : Realization μ v} {A S : ℝ}

def clip (n : ℕ) (l t : ℤ) := max t (min (n:ℤ) l)

theorem clip_abs {t : ℤ} (ht : |t| ≤ (n:ℤ)) (l : ℤ) :
    |clip n l t| ≤ (n:ℤ) := by
  rw [abs_le] at *
  unfold clip
  omega

def endDiff (n : ℕ) (d : ℝ) (t l : ℤ) (σ : State) :=
  Z d (clip n l t) σ - Z d (clip n l 0) σ

def tail (n : ℕ) (d : ℝ) (t l : ℤ) (σ : State) :=
  (1/2:ℝ) * (endDiff n d t l σ + endDiff n d t (l+1) σ)

theorem signed_tail {t : ℤ} (ht : |t| ≤ (n:ℤ)) (d : ℝ) (l : ℤ) (σ : State) :
    ∑ j ∈ stations n, ψ t j * (share j l * (J j σ - d)) = tail n d t l σ := by
  have he (l : ℤ) :
      ∑ j ∈ stations n, ψ t j * ((if l ≤ j then (1:ℝ) else 0) * (J j σ - d)) =
        endDiff n d t l σ := by
    refine Eq.trans (Finset.sum_congr rfl ?_) (signed_sum ht (fun j => Z d (clip n l j) σ))
    intro j hj
    rw [Finset.mem_Ico] at hj
    by_cases h : l ≤ j
    · rw [ite_eq_left h,one_mul,step_centered,show clip n l (j+1) = j+1 by unfold clip; omega,
        show clip n l j = j by unfold clip; omega]
    rw [ite_eq_right h,zero_mul,show clip n l (j+1) = clip n l j by unfold clip; omega,sub_self]
  rw [tail,← he,← he,← Finset.sum_add_distrib,Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [share,show l+1 ≤ j ↔ l < j from by omega]
  ring

theorem Moment.sub {P : Measure State} {p : ℝ≥0∞} {f g : State → ℝ}
    (h : Moment P p f K) (h' : Moment P p g B) (hp : 1 ≤ p) :
    Moment P p (fun σ => f σ - g σ) (K+B) :=
  (h.absolute.add h'.absolute hp).major (h.meas.sub h'.meas) fun _ => abs_sub _ _

namespace Controls
variable (h : Controls R d A)
include h

theorem tail_two {t : ℤ} (ht : |t| ≤ (n:ℤ)) (l : ℤ) :
    Moment (R.ν : Measure State) 2 (tail n d t l) (2*A*Real.sqrt n) := by
  have he (l : ℤ) : Moment (R.ν : Measure State) 2 (endDiff n d t l)
      (A * Real.sqrt n + A * Real.sqrt n) :=
    (h.z_moment (clip_abs ht l)).sub
      (h.z_moment (clip_abs (by simp : |(0:ℤ)| ≤ (n:ℤ)) l)) (by norm_num)
  exact (((he l).add (he (l+1)) (by norm_num)).scale (by norm_num : (0:ℝ) ≤ 1/2)).mono
    (by exact le_of_eq (by ring))

end Controls
end LPP.SelectedCoordinates
