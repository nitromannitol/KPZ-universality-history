module

public import LPP.Density.HeightDensity
import Mathlib.Tactic.Ring

/-! # Integrating one term with a missing density, p. 92 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity
open Density

variable {k : ℕ} {g : ℝ → ℝ} {E : Set ℝ}

/-- Replace coordinate i by the sum of all coordinates. Its coefficient
is one and the remaining coordinates are unchanged. -/
theorem sum_slice (i : Fin k) (hg : Integrable g volume) (hn : ∀ x, 0 ≤ g x)
    (hE : MeasurableSet E) (hfin : volume E ≠ ⊤) :
    (∫⁻ y : Fin k → ℝ in {y | (∑ j, y j) ∈ E},
      ENNReal.ofReal (∏ j ∈ Finset.univ.erase i, g (y j))) =
      ENNReal.ofReal ((∫ x, g x)^(k-1)) * volume E := by
  let b := fun y : Fin k → ℝ => -(∑ j ∈ Finset.univ.erase i, y j)
  have hb : Measurable b := by unfold b; fun_prop
  obtain ⟨e,he,heq⟩ := exists_coordinate_subtraction i b hb
    (fun y z h => congrArg Neg.neg (Finset.sum_congr rfl fun j hj =>
      h j (Finset.mem_erase.mp hj).1))
  let f : Fin k → ℝ → ℝ := fun j => if j = i then E.indicator 1 else g
  have hi (j : Fin k) : Integrable (f j) volume := by
    by_cases h : j = i
    · rw [show f j = E.indicator 1 from ite_eq_left h,integrable_indicator_iff hE]
      exact integrableOn_const hfin
    · exact (show f j = g from ite_eq_right h).symm ▸ hg
  have hfi : Integrable (fun y : Fin k → ℝ => ∏ j, f j (y j)) volume := by
    rw [volume_pi]
    exact Integrable.fintype_prod (f := f) (μ := fun _ => volume) hi
  have hfn (j : Fin k) (x : ℝ) : 0 ≤ f j x := by
    by_cases h : j = i
    · rw [show f j = E.indicator 1 from ite_eq_left h]
      exact indicator_nonneg (fun _ _ => zero_le_one) x
    rw [show f j = g from ite_eq_right h]
    exact hn x
  have hse : MeasurableSet {y : Fin k → ℝ | (∑ j, y j) ∈ E} :=
    hE.preimage (by fun_prop : Measurable (fun y : Fin k → ℝ => ∑ j, y j))
  rw [← lintegral_indicator hse]
  refine Eq.trans ?_ ((he.lintegral_comp_emb e.measurableEmbedding
    (fun y => ENNReal.ofReal (∏ j, f j (y j)))).trans ?_)
  · apply lintegral_congr
    intro y
    rw [← Finset.mul_prod_erase Finset.univ (fun j => f j (e y j)) (Finset.mem_univ i)]
    have hey : e y i = ∑ j, y j := by
      rw [heq,ite_eq_left rfl]
      unfold b
      rw [sub_neg_eq_add,Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    have hp : (∏ j ∈ Finset.univ.erase i, f j (e y j)) =
        ∏ j ∈ Finset.univ.erase i, g (y j) := by
      refine Finset.prod_congr rfl fun j hj => ?_
      have hj' := (Finset.mem_erase.mp hj).1
      rw [heq,ite_eq_right hj',show f j = g from ite_eq_right hj']
    rw [hey,hp,show f i = E.indicator 1 from ite_eq_left rfl]
    by_cases h : (∑ j, y j) ∈ E <;> simp [h]
  rw [← ofReal_integral_eq_lintegral_ofReal hfi
    (.of_forall fun y => Finset.prod_nonneg fun j _ => hfn j (y j))]
  rw [volume_pi,integral_fintype_prod_eq_prod f,
    ← Finset.mul_prod_erase Finset.univ (fun j => ∫ x, f j x) (Finset.mem_univ i)]
  have hp : (∏ j ∈ Finset.univ.erase i, ∫ x, f j x) = (∫ x, g x)^(k-1) := by
    refine Eq.trans (b := ∏ _j ∈ Finset.univ.erase i, ∫ x, g x) ?_ (by simp)
    refine Finset.prod_congr rfl fun j hj => ?_
    rw [show f j = g from ite_eq_right (Finset.mem_erase.mp hj).1]
  rw [hp,show f i = E.indicator 1 from ite_eq_left rfl,integral_indicator_one hE,
    ENNReal.ofReal_mul measureReal_nonneg,Measure.real,ENNReal.ofReal_toReal hfin,mul_comm]

end LPP.BlockDensity
