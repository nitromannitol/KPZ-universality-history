module

public import LPP.Slab.RowsSigned
public import LPP.Profile.RowTail
public import LPP.Directional.BarrierTail
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The terminal estimate in the iteration of Lemma 6.2, p. 73

The two-sided maximum in (4.3) covers every length in a dyadic block
and both choices of prescribed endpoint. Optimizing the order in Markov's
inequality gives an exponential bound for this maximum. The fourth term
of the exponential series suffices for the summable bound in the iteration.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped ENNReal

namespace LPP.Slab
open Stationary Directional Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {C p σ t : ℝ} {k r : ℕ}

theorem abs_signedS_le_centeredMax (p σ q : ℝ) (x : Site) (hk : k ≤ r) (s : State) :
    |signedS p σ x k s| ≤ centeredMax p q x (1,0) r s := by
  rw [signedS_eq p σ q]
  unfold movingEnd
  split <;> apply boundaryScore_le_centeredMax <;> simp <;> omega

/-- A maximal exponential tail with constants depending only on the
coefficient in (4.3). The sign can be chosen after seeing the field. -/
theorem signedS_max_exp (hmax : Profile.MaxBound μ p ν C) (hC : 0 < C)
    (ht : 0 ≤ t) (x : Site) (hk : 0 < k) :
    (ν : Measure State).real {s | ∃ (σ : ℝ) (j : ℕ), j ≤ k ∧
      t * √(k:ℝ) < |signedS p σ x j s|} ≤ exp 1 * exp (-(exp (-1) / C) * t) := by
  rw [← exp_add, neg_mul, ← sub_eq_add_neg]
  rcases ht.eq_or_lt with he | ht
  · subst t
    exact measureReal_le_one.trans (one_le_exp (by simp))
  refine (measureReal_mono (s₂ := {s | t * √(k:ℝ) < centeredMax p (price μ p) x (1,0) k s})
    ?_ (measure_ne_top _ _)).trans (probability_le_of_eLpNorm (by positivity) fun hr => ?_)
  · rintro s ⟨σ,j,hj,hs⟩
    exact hs.trans_le (abs_signedS_le_centeredMax p σ (price μ p) x hj s)
  · refine (hmax x (1,0) (Or.inl rfl) _ hr k).trans (ENNReal.ofReal_le_ofReal ?_)
    exact le_of_eq (by field_simp)

/-- The single-length bound used for large standardized thresholds. -/
theorem signedS_exp (hmax : Profile.MaxBound μ p ν C) (hC : 0 < C)
    (ht : 0 ≤ t) (σ : ℝ) (x : Site) (hk : 0 < k) :
    (ν : Measure State).real {s | t * √(k:ℝ) < signedS p σ x k s} ≤
      exp 1 * exp (-(exp (-1) / C) * t) := by
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (signedS_max_exp hmax hC ht x hk)
  intro s hs
  exact ⟨σ,k,le_rfl,lt_of_lt_of_le hs (le_abs_self _)⟩

/-- The residual dyadic block tends to zero uniformly in the endpoint. -/
theorem signedS_coarse (_hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : Profile.MaxBound μ p ν C) (hC : 0 < C) (_hσ : |σ| = 1) (ht : 0 < t) :
    ∃ B : ℝ, 0 < B ∧ ∀ (x : Site) (r : ℕ), 0 < r →
      (ν : Measure State).real {s | ∃ k : ℕ, r ≤ k ∧ k < 2*r ∧
        k*t < signedS p σ x k s} ≤ B / (r:ℝ)^2 := by
  let c := exp (-1) / C * (t / √2)
  have hc : 0 < c := by unfold c; positivity
  refine ⟨exp 1 * (Nat.factorial 4 : ℝ) / c^4, by positivity, fun x r hr => ?_⟩
  let u := t / √2 * √(r:ℝ)
  have hu : 0 < u := by unfold u; positivity
  have he : u * √(↑(2*r : ℕ):ℝ) = r*t := by
    unfold u
    rw [Nat.cast_mul, Nat.cast_ofNat, sqrt_mul (by norm_num),
      mul_mul_mul_comm, mul_self_sqrt (Nat.cast_nonneg _),
      div_mul_cancel₀ _ (by positivity), mul_comm]
  refine le_trans (le_trans (measureReal_mono ?_ (measure_ne_top _ _))
    (signedS_max_exp hmax hC hu.le x (show 0 < 2*r by omega))) ?_
  · rintro s ⟨k,hk,hk',hs⟩
    refine ⟨σ,k,hk'.le,?_⟩
    rw [he]
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right (by exact_mod_cast hk) ht.le)
      (hs.trans_le (le_abs_self _))
  · rw [neg_mul, show exp (-1) / C * u = c * √(r:ℝ) by unfold u c; ring, exp_neg,
      ← div_eq_mul_inv]
    have hl := pow_div_factorial_le_exp (c * √(r:ℝ)) (by positivity) 4
    refine (div_le_div_of_nonneg_left (exp_pos _).le (by positivity) hl).trans_eq ?_
    rw [mul_pow, show √(r:ℝ) ^ 4 = (r:ℝ)^2 by
      rw [show 4 = (2:ℕ)*2 by decide, pow_mul, sq_sqrt (Nat.cast_nonneg _)]]
    field_simp

end LPP.Slab
