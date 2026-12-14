module

public import LPP.BrownianTilt.Single
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Piecewise constant slopes on disjoint intervals -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianTilt

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b c d : ℝ}

theorem scaled (hW : IsBrownian W) (hab : a ≤ b) (k : ℝ) :
    Tilt (W : Measure Curve) (move (k • ramp a b)) (fun w => k * increment a b w)
      (k^2 * (b-a)) := by
  have he := (single hW hab).scale k
  unfold move at he ⊢
  simpa only [smul_smul] using he

theorem move_add {g u : Curve} {X Y : Curve → ℝ} {D E : ℝ}
    (h : Tilt (W : Measure Curve) (move g) X D) (h' : Tilt (W : Measure Curve) (move u) Y E)
    (hi : ∀ q w, Y (move g q w) = Y w) :
    Tilt (W : Measure Curve) (move (g+u)) (fun w => X w + Y w) (D+E) := by
  have he (q : ℝ) (w : Curve) : move (g+u) q w = move g q (move u q w) := by
    rw [move,move,move,add_comm g u,smul_add,add_assoc]
  rw [show move (g+u) = (fun q w => move g q (move u q w)) from funext fun q => funext (he q)]
  exact h.compose h' hi

theorem increment_fixed (hcd : c ≤ d) (hs : b ≤ c ∨ d ≤ a)
    (k q : ℝ) (w : Curve) : increment c d (move (k • ramp a b) q w) = increment c d w := by
  have he : clip a b c = clip a b d := by
    rcases hs with hs|hs
    · rw [clip,clip,min_eq_left (hs.trans (le_max_right _ _)),
        min_eq_left ((hs.trans hcd).trans (le_max_right _ _))]
    rw [clip,clip,max_eq_left (hcd.trans hs),max_eq_left hs]
  simp only [increment,move,ContinuousMap.add_apply,ContinuousMap.smul_apply,
    smul_eq_mul,ramp_apply,he]
  ring

theorem piecewise {ι : Type*} (hW : IsBrownian W) (s : Finset ι) (a b k : ι → ℝ)
    (ht : ∀ i ∈ s, a i ≤ b i)
    (hd : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → b i ≤ a j ∨ b j ≤ a i) :
    Tilt (W : Measure Curve) (move (∑ i ∈ s, k i • ramp (a i) (b i)))
      (fun w => ∑ i ∈ s, k i * increment (a i) (b i) w)
      (∑ i ∈ s, k i ^ 2 * (b i - a i)) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    unfold move
    simp only [Finset.sum_empty,smul_zero,add_zero]
    exact Tilt.id (W : Measure Curve)
  | @insert i s hi ih =>
    have hs (j : ι) (hj : j ∈ s) : j ∈ insert i s := Finset.mem_insert_of_mem hj
    have hii := Finset.mem_insert_self i s
    simp only [Finset.sum_insert hi]
    refine move_add (scaled hW (ht i hii) (k i)) (ih
      (fun j hj => ht j (hs j hj)) (fun j hj l hl => hd j (hs j hj) l (hs l hl))) ?_
    intro q w
    apply Finset.sum_congr rfl
    intro j hj
    rw [increment_fixed (ht j (hs j hj))
      (hd i hii j (hs j hj) (by rintro rfl; contradiction))]

end LPP.BrownianTilt
