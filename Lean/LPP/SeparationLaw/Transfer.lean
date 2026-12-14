module

public import LPP.SeparationLaw.Bounds
public import LPP.SeparationLaw.Dij
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Polynomial exceptional mass up to a polynomial age, Lemma 9.1 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State) (k : ℕ)

theorem age_pow_bound {n K D C : ℝ} (hn : 1 ≤ n) (hK : 0 ≤ K)
    {E : Set State} (hE : (ν : Measure State).real E ≤ C*n^(-(D+2*K))) :
    (displaced μ ν k).real {r | (r.1.1:ℝ) ≤ n^K ∧ r.2 ∈ E} ≤ 4*C*n^(-D) := by
  have hn' := zero_lt_one.trans_le hn
  have hpow := Real.one_le_rpow hn hK
  have hle := Nat.floor_le (show 0 ≤ n^K by positivity)
  have he : {r : Sample | (r.1.1:ℝ) ≤ n^K ∧ r.2 ∈ E} =
      {r | r.1.1 ≤ ⌊n^K⌋₊ ∧ r.2 ∈ E} := by
    ext r
    simp only [mem_ofPred,Nat.le_floor_iff (show 0 ≤ n^K by positivity)]
  rw [he]
  refine (age_real_bound μ ν k ⌊n^K⌋₊ E).trans ?_
  have hu : (⌊n^K⌋₊:ℝ) + 1 ≤ 2*n^K :=
    (add_le_add hle hpow).trans_eq (two_mul _).symm
  refine (mul_le_mul (pow_le_pow_left₀ (by positivity) hu 2) hE
    measureReal_nonneg (by positivity)).trans_eq ?_
  calc
    _ = 4*C*(n^K*n^K*n^(-(D+2*K))) := by ring
    _ = _ := by rw [← Real.rpow_add hn',← Real.rpow_add hn',
      show K+K+-(D+2*K) = -D by ring]

end LPP.SeparationLaw
