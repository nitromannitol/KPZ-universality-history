module

public import LPP.Slab.MaximalBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Combining the three one-sided tails in Lemma 6.2, p. 73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Stationary

/-- The same threshold controls the two directions from zero and the
terminal increment. The three tests need not be independent. -/
theorem rowMaximum_tail_two {ν : ProbabilityMeasure State} {p L u M : ℝ} {n : ℕ}
    (hL : 0 < L) (hu : 0 ≤ u)
    (h : ∀ σ : ℝ, |σ| = 1 → ∀ x : Site,
      (ν : Measure State).real {s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p σ x k s} ≤ M) :
    (ν : Measure State).real {s | 2*u < |rowMaximum p n L s|} ≤ 3*M := by
  rw [show 3*M = M+(M+M) by ring]
  refine le_trans (measureReal_mono ?_) ((measureReal_union_le _ _).trans
    (add_le_add (h (-1) (by norm_num) 0) ((measureReal_union_le _ _).trans
      (add_le_add (h 1 (by norm_num) 0) (h 1 (by norm_num) (n,0))))))
  intro s hs
  by_contra hn
  simp only [mem_union,mem_ofPred_eq] at hn
  push Not at hn
  exact (not_lt.mpr (rowMaximum_le hL hu hn.1 hn.2.1 (hn.2.2 n le_rfl))) hs

/-- A uniform stretched-exponential estimate for (6.5), valid even below
the threshold one in (3.1). All constants depend only on D, c and χ. -/
theorem rowMaximum_tail {D c χ : ℝ} (hD : 0 < D) (hc : 0 < c) (hχ : 0 < χ) :
    ∃ c' C : ℝ, 0 < c' ∧ 0 < C ∧
      ∀ {ν : ProbabilityMeasure State} {p : ℝ} {n : ℕ} {L : ℝ}, 0 < L →
        (∀ σ : ℝ, |σ| = 1 → ∀ x : Site, ∀ u : ℝ, 1 ≤ u →
          (ν : Measure State).real {s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p σ x k s} ≤
            D * Real.exp (-c * u^χ)) →
        ∀ z : ℝ, 0 ≤ z → (ν : Measure State).real {s | z < |rowMaximum p n L s|} ≤
            C * Real.exp (-c' * z^χ) := by
  refine ⟨c / (2:ℝ)^χ, max (3*D) (Real.exp c), by positivity, by positivity, ?_⟩
  intro ν p n L hL h z hz
  have he : -(c / (2:ℝ)^χ) * z^χ = -c * (z/2)^χ := by
    rw [Real.div_rpow hz (by norm_num)]
    ring
  rw [he]
  rcases le_total 1 (z/2) with hu | hu
  · have ht := rowMaximum_tail_two (ν := ν) (p := p) (n := n) hL (by positivity : 0 ≤ z/2)
      (fun σ hσ x => h σ hσ x _ hu)
    rw [show 2*(z/2) = z by ring, ← mul_assoc] at ht
    exact ht.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (Real.exp_pos _).le)
  · refine measureReal_le_one.trans (le_trans ?_
      (mul_le_mul_of_nonneg_right (le_max_right ..) (Real.exp_pos _).le))
    rw [← Real.exp_add,Real.one_le_exp_iff]
    have hpow := Real.rpow_le_rpow (by positivity : 0 ≤ z/2) hu hχ.le
    rw [Real.one_rpow] at hpow
    linarith only [mul_le_mul_of_nonneg_left hpow hc.le]

end LPP.Slab
