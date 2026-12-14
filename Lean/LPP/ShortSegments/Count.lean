module

public import LPP.ShortSegments.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-! # Counting intervals with small jumps and two small deficits, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ShortSegments

/-- The jump and the combined deficits give a deterministic bound on
the number of intervals that must be discarded. -/
theorem count {M : ℕ} {D E : ℝ} (hD : 0 < D) (hE : 0 < E)
    (J L : Fin M → ℝ) (hj : ∀ i, 0 ≤ J i) (hl : ∀ i, 0 ≤ L i)
    (hJ : ∑ i, J i ≤ D*M) (hL : (∑ i, L i)/E ≤ (M:ℝ)/8) :
    ∃ S : Finset (Fin M), M ≤ 2*S.card ∧ ∀ i ∈ S, J i ≤ 8*D ∧ L i ≤ E := by
  classical
  let P (i : Fin M) := J i ≤ 8*D ∧ L i ≤ E
  let S := Finset.univ.filter P
  refine ⟨S,?_,fun _ hi => (Finset.mem_filter.mp hi).2⟩
  have hz : 0 < 8*D := by positivity
  have h (i : Fin M) : (1:ℝ) ≤ (if P i then 1 else 0) + J i/(8*D) + L i/E := by
    have h₁ := div_nonneg (hj i) hz.le
    have h₂ := div_nonneg (hl i) hE.le
    by_cases hi : P i
    · rw [ite_eq_left hi]
      linarith only [h₁,h₂]
    rw [ite_eq_right hi]
    by_cases hh : J i ≤ 8*D
    · have he := (one_le_div hE).mpr (le_of_not_ge (fun he => hi ⟨hh,he⟩))
      linarith only [he,h₁]
    have he := (one_le_div hz).mpr (le_of_not_ge hh)
    linarith only [he,h₂]
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun i _ => h i)
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,← Finset.sum_filter,
    Finset.sum_const,Finset.sum_const,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul,nsmul_eq_mul,mul_one,mul_one,← Finset.sum_div,← Finset.sum_div] at hs
  have h₀ : (∑ i, J i)/(8*D) ≤ (M:ℝ)/8 := by
    refine (div_le_div_of_nonneg_right hJ hz.le).trans_eq ?_
    field_simp
  have hcard : (M:ℝ) ≤ 2*(S.card:ℝ) := by
    unfold S
    linarith only [hs,hL,h₀]
  exact_mod_cast hcard

end LPP.ShortSegments
