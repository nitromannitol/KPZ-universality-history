module

public import LPP.Slab.TreeJoin
public import LPP.Density.ScaleUpper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summing failure probabilities down the connection tree, p. 78 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {J i : ℕ}

private theorem tree_exp_bound (d : ℕ) :
    exp (1/4) * exp (-(512*((d:ℝ)+1)/3)/16) ≤ (1/8)*(1/4)^d := by
  have h (x : ℝ) (hx : 0 < x) : exp (-x) ≤ 1/x := by
    rw [exp_neg,one_div]
    exact inv_anti₀ hx ((le_add_of_nonneg_right zero_le_one).trans (add_one_le_exp _))
  rw [← exp_add]
  refine le_trans (b := exp (-8 + (d:ℝ)*(-4))) (exp_le_exp.mpr ?_) ?_
  · linarith only [Nat.cast_nonneg (α := ℝ) d]
  rw [exp_add,exp_nat_mul]
  exact mul_le_mul (h 8 (by norm_num)) (pow_le_pow_left₀ (exp_pos _).le (h 4 (by norm_num)) _)
    (by positivity) (by positivity)

/-- One prescribed edge fails with a geometric probability in the
remaining number d of levels. The expectation bound uses only its
membership in the cost band. -/
theorem treeEdge_failure (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hi : i ∈ costBand μ p (treeHeight_pos μ p J) (treeCost μ p J)) (d : ℕ) (u : ℤ) :
    (iid μ).real (treeEdge μ p J d u i)ᶜ ≤ (1/8)*(1/4)^d := by
  let x : Site := (u + treeTarget μ p J,treeRows μ p J)
  let y : Site := (x.1+i,treeRows μ p (J+1)-1)
  let hm := treeHeight_pos μ p J
  let Y (ω : Site → ℝ) := endpointValue ω p (price μ p) hm (Int.natCast_nonneg i)
  have hmY : Measurable Y := measurable_rowValue_of_rows (W := id) p (price μ p) _
    (fun v _ _ => measurable_pi_apply v)
  have hY : absMean (iid μ) Y ≤ 3 * treeCost μ p J := by
    change endpointCost μ p hm i ≤ 2 * treeCost μ p J at hi
    have ht : freeAbsMean μ p hm ≤ treeCost μ p J := freeAbsMean_le_scale hμ hp hm
    refine (Density.endpoint_absMean_bounds hμ hp hm i).1.trans ?_
    linarith only [hi,ht]
  have ht := (endpoint_bounds hμ p (price μ p) hm (Int.natCast_nonneg i)).2
    (512*((d:ℝ)+1)/3)
  let E := {ω | Y ω ≤ -(512*((d:ℝ)+1)/3) * absMean (iid μ) Y}
  have he : MeasurableSet E := measurableSet_le hmY measurable_const
  change (iid μ).real E ≤ _ at ht
  rw [← (iid_translate μ x).measureReal_preimage he.nullMeasurableSet] at ht
  refine (measureReal_mono ?_).trans (ht.trans (tree_exp_bound d))
  intro ω hω
  have hy : y.2 = x.2 + treeHeight μ p J - 1 := by simp [x,y,treeRows,Finset.sum_range_succ]
  have hx : x.1 ≤ y.1 := le_add_of_nonneg_right (Int.natCast_nonneg _)
  change ¬ ω ∈ treeLink p (price μ p) x y (-(512 * (((d:ℝ)+1) * treeCost μ p J))) at hω
  rw [treeLink_endpoint hm hy hx] at hω
  have hl : Y (translate x ω) < -(512 * (((d:ℝ)+1) * treeCost μ p J)) := by
    simpa only [Y,y,add_sub_cancel_left] using lt_of_not_ge hω
  change Y (translate x ω) ≤ -(512*((d:ℝ)+1)/3) * absMean (iid μ) Y
  linarith only [hl,mul_le_mul_of_nonneg_left hY (by positivity : 0 ≤ 512*((d:ℝ)+1)/3)]

end LPP.Slab
