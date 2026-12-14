module

public import LPP.Profile.GreenRectangle
import Mathlib.Tactic.Linarith

/-!
# Folding a rectangle onto the triangular replacement region, pp. 53–54

On the part above the diagonal both outputs are independent of the first
variable. The remaining curl integrates over the required truncated triangle.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile

variable {L : ℝ≥0} {F J : ℝ × ℝ → ℝ} {l a u v : ℝ}

theorem du_fold_of_lt (F : ℝ × ℝ → ℝ) (h : u < v) :
    du (F ∘ foldTriangle) (u,v) = 0 := by
  have he : (fun t => F (max t v,v)) =ᶠ[𝓝 u] (fun _ => F (v,v)) := by
    filter_upwards [gt_mem_nhds h] with t ht
    rw [max_eq_right ht.le]
  exact he.deriv_eq.trans (deriv_const ..)

theorem curl_fold_of_lt (F J : ℝ × ℝ → ℝ) (h : u < v) :
    curl (F ∘ foldTriangle) (J ∘ foldTriangle) (u,v) = 0 := by
  rw [curl, du_fold_of_lt F h, du_fold_of_lt J h, zero_mul, mul_zero, sub_zero]

theorem curl_fold_of_gt (F J : ℝ × ℝ → ℝ) (h : v < u) :
    curl (F ∘ foldTriangle) (J ∘ foldTriangle) (u,v) = curl F J (u,v) := by
  have he (G : ℝ × ℝ → ℝ) : (fun t => G (max t v,v)) =ᶠ[𝓝 u] (fun t => G (t,v)) := by
    filter_upwards [lt_mem_nhds h] with t ht
    rw [max_eq_left ht.le]
  have he' (G : ℝ × ℝ → ℝ) : (fun t => G (max u t,t)) =ᶠ[𝓝 v] (fun t => G (u,t)) := by
    filter_upwards [gt_mem_nhds h] with t ht
    rw [max_eq_left ht.le]
  simp only [curl, du, dv, foldTriangle, Function.comp_apply, (he F).deriv_eq, (he J).deriv_eq,
    (he' F).deriv_eq, (he' J).deriv_eq]

/-- The left side first follows the lower edge to the right, then the
right edge upwards, then the curve from the lower left in reverse. -/
theorem green_triangle (hf : LipschitzWith L F) (hj : MaxOutput J)
    (hl : 0 ≤ l) (ha : l ≤ a) :
    horizontalLine F J l a 0 + verticalLine F J 0 a a -
      lineIntegral (fun t => F (max l t,t)) (fun t => J (max l t,t)) 0 a =
      ∫ u in l..a, ∫ v in (0:ℝ)..u, curl F J (u,v) := by
  have hf' := hf.comp lipschitz_foldTriangle
  have h₁ : horizontalLine (F ∘ foldTriangle) (J ∘ foldTriangle) l a 0 =
      horizontalLine F J l a 0 := by
    apply horizontalLine_congr ha <;> intro t ht <;>
      simp only [Function.comp_apply, foldTriangle, max_eq_left (hl.trans ht.1.le)]
  have h₂ : verticalLine (F ∘ foldTriangle) (J ∘ foldTriangle) 0 a a =
      verticalLine F J 0 a a := by
    apply verticalLine_congr (hl.trans ha) <;> intro t ht <;>
      simp only [Function.comp_apply, foldTriangle, max_eq_left ht.2.le]
  have h₃ : horizontalLine (F ∘ foldTriangle) (J ∘ foldTriangle) l a a = 0 := by
    refine (horizontalLine_congr (G := fun _ => F (a,a)) (K := fun _ => J (a,a))
      ha ?_ ?_).trans (lineIntegral_const _ _ _ _) <;> intro t ht <;>
      simp only [Function.comp_apply, foldTriangle, max_eq_right ht.2.le]
  have hg := green_rectangle hf' hj.fold ha (hl.trans ha)
  rw [h₁,h₂,h₃,sub_zero] at hg
  refine hg.trans (intervalIntegral.integral_congr_Ioo_of_le ha ?_)
  intro u hu
  have hu₀ := hl.trans hu.1.le
  have hi := intervalIntegrable_curl hf' hj.fold.lipschitz u
  dsimp only
  rw [← intervalIntegral.integral_add_adjacent_intervals (hi 0 u) (hi u a)]
  have hz : (∫ v in u..a, curl (F ∘ foldTriangle) (J ∘ foldTriangle) (u,v)) = 0 := by
    refine (intervalIntegral.integral_congr_Ioo_of_le hu.2.le
      (g := fun _ => (0:ℝ)) (fun _ hv => curl_fold_of_lt _ _ hv.1)).trans (by simp)
  rw [hz, add_zero]
  exact intervalIntegral.integral_congr_Ioo_of_le hu₀ (fun _ hv => curl_fold_of_gt _ _ hv.2)

end LPP.Profile
