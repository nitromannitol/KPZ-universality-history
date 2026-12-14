module

public import LPP.Profile.GreenMotionBasic
import Mathlib.Tactic.Ring

/-!
# Grouping neighboring segments into single-station motions, pp. 54–55

There are two cones. A direct motion at r contributes only inside the
backward cone of j at age s. Pairing sites x and x+1 adds one station on
the left. The discarded boundary motions have constant output j.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

variable (j : ℤ) (s : ℕ)

theorem regroup_motions (f g : ℤ → ℝ) (hf : ∀ x ∉ Finset.Icc (j-s) j, f x = 0)
    (hg : ∀ x ∉ Finset.Icc (j-s) j, g x = 0) :
    (∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j, (f x + g (x+1))) =
      ∑ x ∈ Finset.Icc (j-s) j, (f x + g x) := by
  have h₁ : ∑ x ∈ Finset.Icc (j-s) j, f x = ∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j, f x :=
    Finset.sum_subset (by intro x; simp only [Finset.mem_Icc]; omega) (fun x _ => hf x)
  have h₂ : ∑ x ∈ Finset.Icc (j-s) j, g x = ∑ x ∈ Finset.Icc (j-s) (j+1), g x :=
    Finset.sum_subset (by intro x; simp only [Finset.mem_Icc]; omega) (fun x _ => hg x)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, h₁, h₂]
  congr 1
  exact Finset.sum_bij' (fun x _ => x+1) (fun x _ => x-1)
    (by intro x; simp only [Finset.mem_Icc]; omega)
    (by intro x; simp only [Finset.mem_Icc]; omega)
    (fun _ _ => add_sub_cancel_right ..) (fun _ _ => sub_add_cancel ..) (fun _ _ => rfl)

variable (h w : Row) (x : ℤ) (a : ℝ)

theorem pairInput_horizontal (u : ℝ) :
    pairInput h w x a u (base h (x+1)) = motionRow h w x a (u+w x) := by
  funext i
  by_cases he : i = x
  · subst i
    simp [pairInput,motionRow,add_comm]
  by_cases hh : i = x+1
  · subst i
    simp [pairInput,motionRow,add_comm]
  simp [pairInput,motionRow,he,hh]

theorem pairInput_vertical (v : ℝ) :
    pairInput h w x a (base h (x+1)+a) v = motionRow h w (x+1) a (v+w (x+1)) := by
  funext i
  by_cases he : i = x
  · subst i
    simp only [pairInput,motionRow,lt_self_iff_false,lt_add_one,ite_false,ite_true]
    ring
  by_cases hh : i = x+1
  · subst i
    simp [pairInput,motionRow,add_comm]
  simp only [pairInput,motionRow,he,hh,ite_false,show i < x+1 ↔ i < x by omega]

def horizontalMotion (h : Row) (V : ℕ → Row) (w : Row) (j : ℤ) (s : ℕ)
    (x : ℤ) (a : ℝ) (T : Row → ℝ) : ℝ :=
  motion h V w j s x a T (h x+a+w x) (base h (x+1)+a+w x)

def verticalMotion (h : Row) (V : ℕ → Row) (w : Row) (j : ℤ) (s : ℕ)
    (x : ℤ) (a : ℝ) (T : Row → ℝ) : ℝ :=
  motion h V w j s x a T (base h x+w x) (h x+a+w x)

theorem replacement_motion (V : ℕ → Row) (T : Row → ℝ) :
    let Q := fun z : ℝ × ℝ => Qs V s (pairInput h w x a z.1 z.2)
    replacementLine (T ∘ Q) (fun z => Q z j) (h x) (h (x+1)) a =
      horizontalMotion h V w j s x a T + verticalMotion h V w j s (x+1) a T := by
  intro Q
  rw [replacementLine,show max (h x) (h (x+1)) = base h (x+1) by simp [base]]
  simp only [horizontalLine,verticalLine,Q,Function.comp_apply,pairInput_horizontal,
    pairInput_vertical]
  unfold horizontalMotion verticalMotion motion
  congr 1
  · exact lineIntegral_shift (fun z => T (Qs V s (motionRow h w x a z)))
      (fun z => Qs V s (motionRow h w x a z) j) _ _ _
  · exact lineIntegral_shift (fun z => T (Qs V s (motionRow h w (x+1) a z)))
      (fun z => Qs V s (motionRow h w (x+1) a z) j) _ _ _

def totalMotion (direct : Bool) (j : ℤ) (s : ℕ) (a : ℝ) (T : Row → ℝ) (σ : State) : ℝ :=
  ∑ x ∈ Finset.Icc (j-s) j, wholeMotion direct (pinned (-(s:ℤ)-1) σ) (later s σ)
    (W (-(s:ℤ)) σ) j s x a T

variable {T : Row → ℝ}

theorem replacedIntegral_motion (ht : Continuous T) (σ : State) :
    replacedIntegral j s a T σ = totalMotion false j s a T σ := by
  let h := pinned (-(s:ℤ)-1) σ
  let V := later s σ
  let w := W (-(s:ℤ)) σ
  let f (x : ℤ) := horizontalMotion h V w j s x a T
  let g (x : ℤ) := verticalMotion h V w j s x a T
  have hh (x : ℤ) : replacedSegment j s x a T σ = f x + g (x+1) :=
    replacement_motion j s h w x a V T
  unfold replacedIntegral
  simp_rw [hh]
  rw [regroup_motions j s f g (fun r hr => motion_outside _ _ _ _ _ _ _ hr _ _ _)
    (fun r hr => motion_outside _ _ _ _ _ _ _ hr _ _ _)]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [add_comm]
  exact motion_add h V w j s r a ht _ _ _

theorem ae_translateIntegral_motion {ν : ProbabilityMeasure State} {π : ProbabilityMeasure Environment}
    (hν : RecoveringLaw π ν) (ht : ∀ (f : Row) (c : ℝ), T (fun i => f i+c) = T f) :
    ∀ᵐ σ ∂(ν : Measure State), translateIntegral j s a T σ = totalMotion true j s a T σ := by
  filter_upwards [pinned_update hν] with σ hs
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [hs (-(s:ℤ)),segmentIntegral_pin _ _ _ _ _ _ ht,directMotion]

end LPP.Profile
