module

public import LPP.SelectedCoordinates.First
public import LPP.SelectedCoordinates.Tail
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Replacing both increments in the linear term by their means -/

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

namespace Controls
variable (h : Controls R d A)
include h

omit [DecidableEq ι] in
theorem term_avg {t : ℤ} (ht : |t| ≤ (n:ℤ)) (r : ι → ℤ) (l : ℤ)
    (hg : Continuous G) (hs : ∀ y, |G y| ≤ S) :
    avg n t (fun j => term R.ν n d r G j l) -
      d * avg n t (fun j => share j l) *
        (∫ σ, J l σ * sample n d r G σ ∂(R.ν:Measure State)) =
      (∫ σ, tail n d t l σ * J l σ * sample n d r G σ ∂(R.ν:Measure State)) / n := by
  unfold avg term
  rw [← mul_div_assoc, div_mul_eq_mul_div,← sub_div]
  congr 1
  simp_rw [← integral_const_mul]
  have hi (j : ℤ) (_ : j ∈ stations n) : Integrable (fun σ =>
      ψ t j * (share j l * (J j σ * J l σ * sample n d r G σ))) (R.ν:Measure State) :=
    ((h.product_int n r hg hs j l).const_mul _).const_mul _
  rw [← integral_finsetSum _ hi,← integral_sub (integrable_finsetSum _ hi)
      ((h.test_int n r hg hs l).const_mul _)]
  refine integral_congr_ae (ae_of_all _ fun σ => ?_)
  dsimp only
  rw [← signed_tail ht]
  simp only [Finset.mul_sum,Finset.sum_mul,← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun j _ => by ring

theorem term_bound {t : ℤ} (ht : |t| ≤ (n:ℤ)) (hn : 0 < n) (r : ι → ℤ) (l : ℤ)
    (hg : ContDiff ℝ 1 G) (hs : ∀ y, |G y| ≤ S)
    (hb : ∀ b y, |testPartial G b y| ≤ B) (hB : 0 ≤ B) :
    |avg n t (fun j => term R.ν n d r G j l) -
      d^2 * avg n t (fun j => share j l) *
        (∫ σ, sample n d r G σ ∂(R.ν:Measure State))| ≤
      2*A^2*S / Real.sqrt n + (2*A)*((4*A+2*A^2) * Fintype.card ι * B / Real.sqrt n) := by
  have he := h.term_avg ht r l hg.continuous hs
  have hm := (((h.tail_two ht l).mul (h.j_two l) one_pos).bounded
    (measurable_sample n d r hg.continuous) (fun _ => hs _)).integral
  refine (abs_sub_le _ (d * avg n t (fun j => share j l) *
    (∫ σ, J l σ * sample n d r G σ ∂(R.ν:Measure State))) _).trans (add_le_add ?_ ?_)
  · rw [he,abs_div,abs_of_nonneg (Nat.cast_nonneg n : (0:ℝ) ≤ n)]
    refine (div_le_div_of_nonneg_right hm (Nat.cast_nonneg _)).trans_eq ?_
    rw [div_eq_div_iff (by positivity) (by positivity)]
    linear_combination (2*A^2*S) * Real.sq_sqrt (Nat.cast_nonneg n)
  rw [show d^2 * avg n t (fun j => share j l) *
      (∫ σ, sample n d r G σ ∂(R.ν:Measure State)) =
      d * avg n t (fun j => share j l) *
        (d * ∫ σ, sample n d r G σ ∂(R.ν:Measure State)) by ring,← mul_sub,abs_mul,abs_mul]
  exact mul_le_mul ((mul_le_mul h.abs_d (avg_share hn t l) (abs_nonneg _) h.pos.le).trans_eq
    (mul_comm A 2)) (h.increment n r l hg hs hb hB) (abs_nonneg _) (by have := h.pos; positivity)

end Controls
end LPP.SelectedCoordinates
