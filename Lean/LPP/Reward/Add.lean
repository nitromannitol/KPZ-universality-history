module

public import LPP.Alternation.Basic
public import LPP.Deficit.ListBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Adding path estimates at successive cuts, (8.1), p. 102 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit
open scoped Classical


/-- Algebraic form of (8.1). The penalty may use either diameters or
absolute displacements, provided the anchor gives the displayed bound
on the starting coordinates. -/
theorem sum_estimates {ι : Type*} (I : Finset ι) (e x₀ a C b γ : ι → ℝ)
    (D : ℝ) (hg : ∀ i ∈ I, 0 ≤ γ i)
    (hs : ∀ i ∈ I, e i ≤ C i - b i*a i + γ i*|x₀ i|)
    (hx : ∀ i ∈ I, |x₀ i| ≤ D + ∑ j ∈ I, a j) :
    let Γ := ∑ i ∈ I, γ i
    ∑ i ∈ I, e i ≤ (∑ i ∈ I, C i) + D*Γ - ∑ i ∈ I, (b i-Γ)*a i := by
  intro Γ
  refine (Finset.sum_le_sum (s:=I) fun i hi => (hs i hi).trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left (hx i hi) (hg i hi)))).trans_eq ?_
  simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,sub_mul,
    ← Finset.sum_mul,← Finset.mul_sum]
  unfold Γ
  ring

variable {a b z w : Site}

theorem diam_append (v W : ℝ) (π : Path a z) (τ : Path z b) :
    diam v W (π.append τ) ≤ diam v W π + diam v W τ := by
  apply diam_le v 0 W
  intro u hu t ht
  rcases visits_append_iff.mp hu with h|h <;> rcases visits_append_iff.mp ht with k|k
  · exact (abs_sub_le_diam v 0 W π h k).trans (le_add_of_nonneg_right (diam_nonneg ..))
  · exact (abs_sub_le _ (x v 0 W z) _).trans (add_le_add
      (abs_sub_le_diam v 0 W π h π.visits_end)
      (abs_sub_le_diam v 0 W τ τ.visits_start k))
  · rw [abs_sub_comm]
    exact (abs_sub_le _ (x v 0 W z) _).trans (add_le_add
      (abs_sub_le_diam v 0 W π k π.visits_end)
      (abs_sub_le_diam v 0 W τ τ.visits_start h))
  · exact (abs_sub_le_diam v 0 W τ h k).trans (le_add_of_nonneg_left (diam_nonneg ..))

theorem near_anchor {v W c D : ℝ} {π : Path a b} (hw : π.Visits w)
    (hd : |x v c W w| ≤ D) {u : Site} (hu : π.Visits u) :
    |x v c W u| ≤ D + diam v W π := by
  linarith only [abs_sub_abs_le_abs_sub (x v c W u) (x v c W w),
    abs_sub_le_diam v c W π hu hw,hd]

end LPP.Reward
