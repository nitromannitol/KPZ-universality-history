module

public import LPP.Profile.ArrivalShape
public import LPP.Profile.MarkedEvent
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Simultaneous arrival bound over all backward cones, p. 56

We include all output stations of absolute value at most n. This larger
window has at most 3n outputs, each with at most 2n inputs for n positive.
The tail requires only the weight marginal of the stationary law.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Shape

/-- The arrival part of the good event on p. 56. -/
def ArrivalGood (μ : Measure ℝ) [IsProbabilityMeasure μ] (n : ℕ) (σ : State) : Prop :=
  ∀ i : ℤ, |i| ≤ (n:ℤ) → ∀ l ∈ Icc (i-n) i,
    routeWeight (later n σ) n i l ≤
      n * simplex μ (startFraction n i l) + (n:ℝ) ^ (2/3:ℝ)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {n : ℕ}

theorem measurableSet_arrivalGood (μ : Measure ℝ) [IsProbabilityMeasure μ] (n : ℕ) :
    MeasurableSet {σ | ArrivalGood μ n σ} := by
  simp only [ArrivalGood, ofPred_forall]
  refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun l => MeasurableSet.iInter fun _ => ?_
  exact measurableSet_le ((measurable_routeWeight n i l).comp (measurable_later n))
    measurable_const

private theorem arrival_exponent (u : ℝ) (hu : 0 < u) :
    -2 * (u ^ (2/3:ℝ)) ^ 2 / u = -2 * u ^ (1/3:ℝ) := by
  rw [div_eq_iff hu.ne', mul_assoc (-2), ← Real.rpow_add_one hu.ne',
    ← Real.rpow_mul_natCast hu.le]
  norm_num

theorem arrival_tail_exp (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hn : 0 < n) :
    (ν : Measure State).real {σ | ¬ ArrivalGood μ n σ} ≤
      12 * (n:ℝ)^2 * Real.exp (-2 * (n:ℝ)^(1/3:ℝ)) := by
  let t := (n:ℝ) ^ (2/3:ℝ)
  let B := 2 * Real.exp (-2 * (n:ℝ)^(1/3:ℝ))
  have hB : 0 < B := by unfold B; positivity
  let A (i l : ℤ) := {σ : State | n * simplex μ (startFraction n i l) + t <
    routeWeight (later n σ) n i l}
  let E (i : ℤ) := ⋃ l ∈ Finset.Icc (i - (n:ℤ)) i, A i l
  have hl (i l : ℤ) (hk : l ∈ Finset.Icc (i-n) i) : (ν : Measure State).real (A i l) ≤ B := by
    have ha := arrival_single hμ hν hn (l := l) (i := i) (Finset.mem_Icc.mp hk)
      (Real.rpow_nonneg (Nat.cast_nonneg n) (2/3:ℝ))
    rw [arrival_exponent _ (Nat.cast_pos.mpr hn)] at ha
    exact ha
  have hi (i : ℤ) : (ν : Measure State).real (E i) ≤ 2 * n * B := by
    refine (measureReal_biUnion_finset_le (Finset.Icc (i-(n:ℤ)) i) (A i)).trans ?_
    refine (Finset.sum_le_sum (fun l hk => hl i l hk)).trans ?_
    rw [Finset.sum_const,nsmul_eq_mul,Int.card_Icc]
    apply mul_le_mul_of_nonneg_right _ hB.le
    exact_mod_cast (show (i+1-(i-(n:ℤ))).toNat ≤ 2 * n by omega)
  have he : {σ | ¬ ArrivalGood μ n σ} ⊆ ⋃ i ∈ Finset.Icc (-(n:ℤ)) n, E i := by
    intro σ hs
    change ¬ArrivalGood μ n σ at hs
    unfold ArrivalGood at hs
    push Not at hs
    obtain ⟨i,hi,l,hl,h⟩ := hs
    exact mem_iUnion₂.mpr ⟨i,Finset.mem_Icc.mpr (abs_le.mp hi),
      mem_iUnion₂.mpr ⟨l,Finset.mem_Icc.mpr hl,h⟩⟩
  refine (measureReal_mono he (measure_ne_top _ _)).trans ((measureReal_biUnion_finset_le _ E).trans ?_)
  refine (Finset.sum_le_sum (fun i _ => hi i)).trans ?_
  rw [Finset.sum_const,nsmul_eq_mul,Int.card_Icc]
  have hc : (((n:ℤ)+1-(-(n:ℤ))).toNat : ℝ) ≤ 3*n := by
    exact_mod_cast (show ((n:ℤ)+1-(-(n:ℤ))).toNat ≤ 3 * n by omega)
  refine (mul_le_mul_of_nonneg_right hc (by positivity : 0 ≤ 2 * n * B)).trans_eq ?_
  unfold B
  ring

/-- A factorial bound for a polynomial times a stretched exponential.
There is no lower cutoff apart from positivity of the integer time. -/
private theorem arrival_polynomial (D : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ u : ℝ, 1 ≤ u →
      12 * u^2 * Real.exp (-2 * u^(1/3:ℝ)) ≤ C * u^(-D) := by
  obtain ⟨k,hk⟩ := exists_nat_gt (3 * (D+2))
  refine ⟨12 * k.factorial,by positivity,?_⟩
  intro u hu
  have hu' := zero_lt_one.trans_le hu
  let a := u ^ (1/3:ℝ)
  have ha : 0 ≤ a := by unfold a; positivity
  have hb : u ^ (D+2) ≤ a^k := by
    unfold a
    rw [← Real.rpow_mul_natCast hu'.le]
    exact Real.rpow_le_rpow_of_exponent_le hu (by linarith only [hk])
  have hc : u ^ (D+2) ≤ Real.exp (2*a) * k.factorial := by
    refine hb.trans ((div_le_iff₀ (by positivity : 0 < (k.factorial:ℝ))).mp ?_)
    exact (Real.pow_div_factorial_le_exp a ha k).trans
      (Real.exp_le_exp.mpr (by linarith only [ha]))
  rw [Real.rpow_neg hu'.le, ← div_eq_mul_inv, le_div_iff₀ (by positivity : 0 < u^D)]
  calc
    _ = 12 * (u^(D+2) / Real.exp (2*a)) := by
      rw [Real.rpow_add hu', Real.rpow_two, neg_mul, Real.exp_neg]
      unfold a
      ring
    _ ≤ 12 * k.factorial := mul_le_mul_of_nonneg_left
      ((div_le_iff₀ (Real.exp_pos _)).mpr (hc.trans_eq (mul_comm _ _))) (by norm_num)

theorem arrival_tail (hμ : ConditionB μ) (D : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      ∀ n : ℕ, 0 < n → (ν : Measure State).real {σ | ¬ ArrivalGood μ n σ} ≤
        C * (n:ℝ)^(-D) := by
  obtain ⟨C,hC,h⟩ := arrival_polynomial D
  refine ⟨C,hC,?_⟩
  intro ν hν n hn
  exact (arrival_tail_exp hμ hν hn).trans (h n (by exact_mod_cast hn))

end LPP.Profile
