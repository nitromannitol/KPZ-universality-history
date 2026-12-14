module

public import LPP.Slab.Classes
public import LPP.Slab.Iteration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A bounded weighted sequence of class probabilities, p. 73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open Stationary Directional Shape Profile

namespace Parameters
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b p u χ K σ : ℝ} {n : ℕ}
  (d : Parameters μ a b p n u χ K) {ν : ProbabilityMeasure State}

theorem bounded_classes (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hν : RecoveringLaw (iidLaw μ) ν) {C : ℝ} (hmax : MaxBound μ p ν C) (hC : 0 < C)
    (hσ : |σ| = 1) (x : Site) :
    BddAbove (range fun j : ℕ => (3:ℝ)^j * (ν:Measure State).real (d.alarm σ x j)) := by
  have hL := Λ_pos hμ hp (n:ℝ)
  have hu := zero_lt_one.trans_le d.hu
  have hn := d.hn
  let t := u * Λ μ p n / n / 4
  have ht : 0 < t := by unfold t; positivity
  obtain ⟨B,hB,h⟩ := signedS_coarse hν hmax hC hσ ht
  refine ⟨max 1 B,?_⟩
  rintro _ ⟨j,rfl⟩
  dsimp only
  by_cases hj : j = 0
  · subst j
    rw [pow_zero, one_mul]
    exact measureReal_le_one.trans (le_max_left ..)
  let r := 2^j*n
  have hr : 0 < r := by unfold r; positivity
  have he : d.alarm σ x j ⊆
      {s | ∃ k : ℕ, r ≤ k ∧ k < 2*r ∧ k*t < signedS p σ x k s} := by
    intro s hs
    unfold alarm at hs
    split at hs
    · contradiction
    obtain ⟨k,hk,hk',hv⟩ := hs
    exact ⟨k,hk,hk',(mul_le_mul_of_nonneg_left (d.t_lower j) (Nat.cast_nonneg k)).trans_lt hv⟩
  have hpow : (3:ℝ)^j ≤ (r:ℝ)^2 := by
    have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
    have hl : (2:ℝ)^j ≤ (r:ℝ) := by
      simp only [r,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
      exact le_mul_of_one_le_right (by positivity) hn'
    refine le_trans ?_ (pow_le_pow_left₀ (by positivity) hl 2)
    rw [← pow_mul,Nat.mul_comm,pow_mul]
    exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
  refine le_trans ?_ (le_max_right ..)
  rw [← le_div_iff₀' (by positivity)]
  exact ((measureReal_mono he).trans (h x r hr)).trans
    (div_le_div_of_nonneg_left hB.le (by positivity) hpow)

theorem transition {c : ℝ} (hc : 0 < c) (hK : K = 4/c) (hμ : ConditionB μ)
    (ha : (∫ x, x ∂μ) < a) (j : ℕ) (hσ : |σ| = 1) :
    -c * (d.z j / Λ μ (p+σ*d.t (j+1)) (16*(((2^j*n:ℕ):ℝ)))) ≤
      -4 * (u^χ + j) := by
  have hL := Λ_pos hμ (ha.trans_le (d.label j σ hσ).1) (16*((2:ℝ)^j*n))
  rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat, neg_mul,neg_mul,neg_le_neg_iff,
    ← div_le_iff₀' hc,← div_mul_eq_mul_div, le_div_iff₀ hL, ← hK]
  exact d.z_lower j σ hσ

end Parameters

end LPP.Slab
