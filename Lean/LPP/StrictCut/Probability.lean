module

public import LPP.StrictCut.Single
public import LPP.StrictCut.Choices
public import LPP.SeparationLaw.Transfer
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Polynomial exceptional mass simultaneously for all height bins, (9.9) -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw


variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {ν : ProbabilityMeasure State} {v C α : ℝ}

theorem separated_tail (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (hC : 0 < C) (hb : SmallBall μ C α)
    {ℓ : ℝ} (hℓ : 0 < ℓ) (k H : ℕ) :
    (ν : Measure State).real {σ | ¬ Separated μ k H ℓ σ} ≤
      16*((H:ℝ)+1)^5*(C*ℓ^α) := by
  rw [not_separated]
  refine (measureReal_biUnion_finset_le _ _).trans ?_
  have hu (x : Choice) : (ν : Measure State).real (Bad μ ℓ x) ≤ C*ℓ^α := by
    by_cases h : After x.1 x.2.1 ∧ x.2.2.1 ≠ x.2.2.2.1
    · exact le_trans (measureReal_mono (fun _ he => he.2.2) (measure_ne_top _ _))
        (score_tail hν hv hlim hC hb h.1 h.2 hℓ x.2.2.2.2)
    have he : Bad μ ℓ x = ∅ := eq_empty_of_forall_notMem fun _ h' => h ⟨h'.1,h'.2.1⟩
    rw [he,measureReal_empty]
    positivity
  refine (Finset.sum_le_sum (s := choices k H) (fun x _ => hu x)).trans ?_
  rw [Finset.sum_const,nsmul_eq_mul]
  refine mul_le_mul_of_nonneg_right ?_ (by positivity)
  exact_mod_cast card_choices k H

theorem separated_power (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (hC : 0 < C) (hb : SmallBall μ C α)
    {n K P D : ℝ} (hn : 1 ≤ n) (hK : 0 ≤ K) (hP : D+7*K ≤ P*α) (k : ℕ) :
    (ν : Measure State).real {σ | ¬ Separated μ k ⌊n^K⌋₊ (n^(-P)) σ} ≤
      512*C*n^(-(D+2*K)) := by
  have hn' := zero_lt_one.trans_le hn
  have hu : (⌊n^K⌋₊:ℝ) + 1 ≤ 2*n^K :=
    (add_le_add (Nat.floor_le (by positivity)) (Real.one_le_rpow hn hK)).trans_eq (two_mul _).symm
  refine (separated_tail hν hv hlim hC hb (by positivity) k ⌊n^K⌋₊).trans ?_
  calc
    _ ≤ 16*(2*n^K)^5*(C*(n^(-P))^α) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (by positivity) hu 5) (by positivity)) (by positivity)
    _ = 512*C*((n^K)^5*(n^(-P))^α) := by ring
    _ ≤ _ := by
      rw [← Real.rpow_mul_natCast hn'.le,← Real.rpow_mul hn'.le,← Real.rpow_add hn']
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      apply Real.rpow_le_rpow_of_exponent_le hn
      norm_num
      linarith

theorem both_separated (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (hC : 0 < C) (hb : SmallBall μ C α)
    {n K P D : ℝ} (hn : 1 ≤ n) (hK : 0 ≤ K) (hP : D+7*K ≤ P*α) (k : ℕ) :
    let E := {σ | ¬ Separated μ k ⌊n^K⌋₊ (n^(-P)) σ}
    (ν : Measure State).real E ≤ 512*C*n^(-D) ∧
      (displaced μ ν k).real {r | (r.1.1:ℝ) ≤ n^K ∧ r.2 ∈ E} ≤ 2048*C*n^(-D) := by
  intro E
  have hh := separated_power hν hv hlim hC hb hn hK hP k
  exact ⟨hh.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le hn (by linarith only [hK])) (by positivity)),
    (age_pow_bound μ ν k hn hK hh).trans_eq (by ring)⟩

end LPP.StrictCut
