module

public import LPP.Profile.RowTailBasic
public import Mathlib.MeasureTheory.Function.LpSeminorm.ChebyshevMarkov
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Polynomial tails for the two rows, p. 56

Apply Markov at order `r ≥ max 1 (6D)` to the three maxima. The bound
is uniform over all laws and labels with the same constant in (4.3).
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped ENNReal

namespace LPP.Profile
open Stationary Directional Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C D r : ℝ} {n : ℕ}

/-- The ratio between the moment scale and half the row threshold. -/
private theorem row_threshold_ratio (hC : 0 < C) (hr : 1 ≤ r) (hD : 6 * D ≤ r)
    (hn : 0 < n) :
    (C*r*√(↑(2*n:ℕ):ℝ) / ((n:ℝ)^(2/3:ℝ)/2))^r ≤
      (2*C*r*√2)^r * (n:ℝ)^(-D) := by
  have hn₁ : (1:ℝ) ≤ n := by exact_mod_cast hn
  have hn₀ : (0:ℝ) < n := by positivity
  have he : C*r*√(↑(2*n:ℕ):ℝ) / ((n:ℝ)^(2/3:ℝ)/2) =
      (2*C*r*√2) * (n:ℝ)^((1:ℝ)/2 - 2/3) := by
    rw [Nat.cast_mul,Nat.cast_ofNat,Real.sqrt_mul (by norm_num),
      Real.sqrt_eq_rpow (n:ℝ),Real.rpow_sub hn₀]
    ring
  rw [he,Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul hn₀.le]
  exact mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le hn₁ (by linarith only [hD])) (by positivity)

theorem MaxBound.centeredMax_row_tail (hmax : MaxBound μ p ν C) (hC : 0 < C)
    (hr : 1 ≤ r) (hD : 6 * D ≤ r) (hn : 0 < n)
    (x u : Site) (hu : u = (1,0) ∨ u = (0,1) ∨ u = (1,-1)) :
    (ν : Measure State).real {σ | (n:ℝ)^(2/3:ℝ)/2 <
      centeredMax p (price μ p) x u (2*n) σ} ≤ (2*C*r*√2)^r * (n:ℝ)^(-D) := by
  let T := (n:ℝ)^(2/3:ℝ)/2
  have ht : 0 < T := by unfold T; positivity
  have hr₀ := zero_lt_one.trans_le hr
  have h := meas_ge_le_mul_pow_eLpNorm_eNorm (ν : Measure State)
    (f := centeredMax p (price μ p) x u (2*n)) (ENNReal.ofReal_pos.mpr hr₀).ne'
    ENNReal.ofReal_ne_top (ENNReal.ofReal_pos.mpr ht).ne'
    (fun he => (ENNReal.ofReal_ne_top he).elim)
  rw [ENNReal.toReal_ofReal hr₀.le, ← ENNReal.mul_rpow_of_nonneg _ _ hr₀.le] at h
  have hv := h.trans (ENNReal.rpow_le_rpow
    (mul_le_mul_right (hmax x u hu r hr (2*n)) _) hr₀.le)
  rw [mul_comm (ENNReal.ofReal T)⁻¹,← div_eq_mul_inv,← ENNReal.ofReal_div_of_pos ht,
    ENNReal.ofReal_rpow_of_nonneg (by positivity) hr₀.le] at hv
  refine le_trans ?_ (row_threshold_ratio hC hr hD hn)
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _))
    (ENNReal.toReal_le_of_le_ofReal (by positivity) hv)
  intro σ hσ
  rw [mem_ofPred, Real.eNorm_eq_ofReal_abs]
  exact ENNReal.ofReal_le_ofReal ((show T < _ from hσ).le.trans (le_abs_self _))

theorem rowGood_tail_bound (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
    (hC : 0 < C) (hr : 1 ≤ r) (hD : 6 * D ≤ r) (hn : 0 < n) :
    (ν : Measure State).real {σ | ¬ RowGood μ p n σ} ≤
      (3 * (2*C*r*√2)^r) * (n:ℝ)^(-D) := by
  let E (x u : Site) := {σ | (n:ℝ)^(2/3:ℝ)/2 < centeredMax p (price μ p) x u (2*n) σ}
  let x := -(site 0 (-(n:ℤ)))
  let y := -(site 0 0)
  have hm : (ν : Measure State).real {σ | ¬ RowGood μ p n σ} ≤
      (ν : Measure State).real (E x (1,-1) ∪ (E y (1,-1) ∪ E 0 (0,1))) := by
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono_ae
    filter_upwards [Qs_later_pinned hν] with σ hσ
    intro h
    simp only [mem_union,E,mem_ofPred]
    by_contra! he
    exact h (rowGood_of_maxima (hσ n) he.1 he.2.1 he.2.2)
  have ht := hmax.centeredMax_row_tail hC hr hD hn
  have hi := ht x (1,-1) (Or.inr (Or.inr rfl))
  have ho := ht y (1,-1) (Or.inr (Or.inr rfl))
  have hv := ht 0 (0,1) (Or.inr (Or.inl rfl))
  exact hm.trans ((measureReal_union_le _ _).trans ((add_le_add hi
    ((measureReal_union_le _ _).trans (add_le_add ho hv))).trans_eq (by ring)))

/-- All positive integer scales, uniformly for laws satisfying `MaxBound`
with the same constant. No additional assumptions on the label are needed. -/
theorem rowGood_tail (μ : Measure ℝ) [IsProbabilityMeasure μ] {C : ℝ}
    (hC : 0 < C) (D : ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ (ν : ProbabilityMeasure State) (p : ℝ),
      RecoveringLaw (iidLaw μ) ν → MaxBound μ p ν C → ∀ n : ℕ, 0 < n →
        (ν : Measure State).real {σ | ¬ RowGood μ p n σ} ≤ K * (n:ℝ)^(-D) := by
  let r := max 1 (6*D)
  have hr : 1 ≤ r := le_max_left _ _
  have hr₀ := zero_lt_one.trans_le hr
  refine ⟨3 * (2*C*r*√2)^r, by positivity, ?_⟩
  exact fun ν p hν hmax n hn => rowGood_tail_bound hν hmax hC hr (le_max_right _ _) hn

end LPP.Profile
