module

public import LPP.Profile.GreenMotionSum
public import LPP.Profile.RelabelLaw
import Mathlib.Tactic.Ring

/-!
# Pairing the two endpoint motions, p. 55

In the direct motion the last noise of one station equals the first
noise of the next. In the replacement the two noises retain distinct
indices. Oriented integrals handle overlaps and changes of sign.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

def firstPiece (direct : Bool) (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) (T : Row → ℝ)
    (h : Row) (V : ℕ → Row) (w : Row) : ℝ :=
  motion h V (motionNoise direct w r) j s r a T (base h r + w r) (base h r)

def lastPiece (direct : Bool) (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) (T : Row → ℝ)
    (h : Row) (V : ℕ → Row) (w : Row) : ℝ :=
  motion h V (motionNoise direct w r) j s r a T (base h (r+1) + a)
    (base h (r+1) + a + finalNoise direct w r)

def pairedEnds (direct : Bool) (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) (T : Row → ℝ)
    (h : Row) (V : ℕ → Row) (w : Row) : ℝ :=
  let Q := motionPair s x a h V (motionNoise direct w x)
  ends (T ∘ Q) (fun z => Q z j) (finalNoise direct w x,w (x+1))

variable (direct : Bool) (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) {T : Row → ℝ}
  (h : Row) (V : ℕ → Row) (w : Row)

theorem wholeMotion_split (ht : Continuous T) :
    wholeMotion direct h V w j s x a T =
      middle j s x a T h V (motionNoise direct w x) +
        (lastPiece direct j s x a T h V w + firstPiece direct j s x a T h V w) := by
  unfold wholeMotion middle lastPiece firstPiece
  rw [← add_assoc, motion_add _ _ _ _ _ _ _ ht, add_comm (motion ..), motion_add _ _ _ _ _ _ _ ht]

theorem marked_finish (t : ℝ) :
    marked h (motionNoise direct w x) x a (t+a) (w (x+1)) =
      motionRow h (motionNoise direct w x) x a (t + (base h (x+1)+a)) := by
  funext i
  by_cases he : i = x
  · subst i
    simp only [marked_left,motionRow,lt_self_iff_false,ite_false,ite_true]
    ring
  by_cases hi : i = x+1
  · subst i
    have hu : motionNoise direct w x (x+1) = w (x+1) := by
      cases direct <;> simp [motionNoise]
    simp [motionRow,hu]
  simp [motionRow,marked,he,hi]

theorem marked_start (t : ℝ) :
    marked h (motionNoise direct w x) x a (finalNoise direct w x+a) t =
      motionRow h (motionNoise direct w (x+1)) (x+1) a (t + base h (x+1)) := by
  funext i
  by_cases he : i = x
  · subst i
    have hu : motionNoise direct w (x+1) x = finalNoise direct w x := by
      cases direct <;> simp [motionNoise,finalNoise]
    simp only [marked_left,motionRow,lt_add_one,ite_true,hu]
    ring
  by_cases hi : i = x+1
  · subst i
    simp [motionRow,add_comm]
  have heq : motionNoise direct w x i = motionNoise direct w (x+1) i := by
    cases direct
    · rfl
    exact relabel_adjacent x w he
  simp only [marked,motionRow,heq,he,hi,ite_false,show i < x+1 ↔ i < x by omega]

theorem pairedEnds_eq (T : Row → ℝ) :
    pairedEnds direct j s x a T h V w =
      lastPiece direct j s x a T h V w + firstPiece direct j s (x+1) a T h V w := by
  simp only [pairedEnds,ends,horizontalLine,verticalLine,motionPair,Function.comp_apply,
    marked_finish,marked_start,lastPiece,firstPiece]
  rw [sub_eq_add_neg, motion_symm h V _ j s (x+1)]
  congr 1
  · have hshift := lineIntegral_shift
      (fun t => T (Qs V s (motionRow h (motionNoise direct w x) x a t)))
      (fun t => Qs V s (motionRow h (motionNoise direct w x) x a t) j)
      0 (finalNoise direct w x) (base h (x+1)+a)
    rw [zero_add,add_comm (finalNoise ..)] at hshift
    exact hshift
  · have hshift := lineIntegral_shift
      (fun t => T (Qs V s (motionRow h (motionNoise direct w (x+1)) (x+1) a t)))
      (fun t => Qs V s (motionRow h (motionNoise direct w (x+1)) (x+1) a t) j)
      0 (w (x+1)) (base h (x+1))
    rw [zero_add,add_comm (w (x+1))] at hshift
    exact congrArg Neg.neg hshift

def midPiece (direct : Bool) (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) (T : Row → ℝ)
    (h : Row) (V : ℕ → Row) (w : Row) : ℝ :=
  middle j s x a T h V (motionNoise direct w x)

theorem totalMotion_split (ht : Continuous T) (σ : State) :
    totalMotion direct j s a T σ =
      (∑ r ∈ Finset.Icc (j-s) j, atUpdate s (midPiece direct j s r a T) σ) +
      ∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j, atUpdate s (pairedEnds direct j s x a T) σ := by
  let h := pinned (-(s:ℤ)-1) σ
  let V := later s σ
  let w := W (-(s:ℤ)) σ
  let f (x : ℤ) := lastPiece direct j s x a T h V w
  let g (x : ℤ) := firstPiece direct j s x a T h V w
  have he (x : ℤ) : atUpdate s (pairedEnds direct j s x a T) σ = f x + g (x+1) :=
    pairedEnds_eq direct j s x a h V w T
  simp_rw [he]
  rw [regroup_motions j s f g (fun r hr => motion_outside _ _ _ _ _ _ _ hr _ _ _)
      (fun r hr => motion_outside _ _ _ _ _ _ _ hr _ _ _), ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun x _ => wholeMotion_split direct j s x a h V w ht

end LPP.Profile
