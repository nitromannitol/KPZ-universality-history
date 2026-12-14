module

public import LPP.Layer.ChainNet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summing over all pairs of net representatives, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Real Filter
open scoped ENNReal

namespace LPP.Layer.Chain

private theorem decay {q b v : ℝ} (hq : 1 < q) (hb : 0 < b) (hv : 1 ≤ v)
    (k : ℕ) :
    exp (-b * (v * q^k)) ≤ exp (-b * v) * exp (-b * (q-1))^k := by
  have hi := one_add_mul_sub_le_pow (by linarith : -1 ≤ q) k
  have hm : v + k * (q-1) ≤ v * q^k := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hi (zero_le_one.trans hv))
    rw [mul_add,mul_one]
    exact add_le_add le_rfl (le_mul_of_one_le_left
      (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hq.le)) hv)
  rw [← exp_nat_mul, ← exp_add, exp_le_exp]
  linarith only [mul_le_mul_of_nonneg_left hm hb.le]

private theorem threshold {z d c ε δ : ℝ} (hd : 0 < d) (hz : 0 < z) (k : ℕ) :
    -c * (d*z*((2:ℝ)^k)^ε)^δ = -(c*d^δ) * (z^δ * ((2:ℝ)^(ε*δ))^k) := by
  rw [mul_rpow (by positivity) (by positivity),mul_rpow hd.le hz.le,
    ← rpow_mul (by positivity), ← rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 2),
    mul_comm (k:ℝ), rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)]
  ring

variable {Ω ι : Type*} [MeasurableSpace Ω] {c C ε δ : ℝ}

/-- The level multiplier is exponential in the level, so it suffices
to choose its prefactor once to dominate the number of comparisons. -/
theorem union (hε : 0 < ε) (hδ : 0 < δ) (hc : 0 < c) (hC : 0 < C) :
    ∃ d D b : ℝ, 1 ≤ d ∧ 0 < D ∧ 0 < b ∧
      ∀ (ξ : Measure Ω) [IsProbabilityMeasure ξ] (z : ℝ), 1 ≤ z →
      ∀ E : ℕ → Set Ω,
      (∀ k : ℕ, ξ.real (E k) ≤ 81 * 16^k * (C*exp (-c*(d*z*((2:ℝ)^k)^ε)^δ))) →
        ξ.real (⋃ k, E k) ≤ D*exp (-b*z^δ) := by
  let q := (2:ℝ)^(ε*δ)
  have hq : 1 < q := one_lt_rpow (by norm_num) (mul_pos hε hδ)
  have ht := (tendsto_rpow_atTop hδ).eventually (eventually_gt_atTop (log 16/(c*(q-1))))
  obtain ⟨d,hd,hg⟩ := ((eventually_ge_atTop 1).and ht).exists
  have hdp := zero_lt_one.trans_le hd
  let b := c*d^δ
  have hb : 0 < b := by unfold b; positivity
  let r := 16*exp (-b*(q-1))
  have hr : 0 < r := by unfold r; positivity
  have hr' : r < 1 := by
    have hu := (div_lt_iff₀ (mul_pos hc (sub_pos.mpr hq))).mp hg
    unfold r
    rw [← exp_log (by norm_num : (0:ℝ) < 16),← exp_add,exp_lt_one_iff]
    unfold b
    linarith only [hu]
  have hr₁ := sub_pos.mpr hr'
  refine ⟨d,81*C*(1-r)⁻¹,b,hd,by positivity,hb,?_⟩
  intro ξ _ z hz E he
  have hs := (hasSum_geometric_of_lt_one hr.le hr').mul_left (81*C*exp (-b*z^δ))
  have heq : 81*C*(1-r)⁻¹ * exp (-b*z^δ) =
      ∑' k : ℕ, 81*C*exp (-b*z^δ)*r^k := by rw [hs.tsum_eq]; ring
  apply (ENNReal.ofReal_le_ofReal_iff (by positivity :
    0 ≤ 81*C*(1-r)⁻¹*exp (-b*z^δ))).mp
  rw [ofReal_measureReal,heq,ENNReal.ofReal_tsum_of_nonneg (fun _ => by positivity) hs.summable]
  refine (measure_iUnion_le E).trans (tsum_le_tsum fun k => ?_)
  rw [← ofReal_measureReal (μ := ξ) (s := E k)]
  apply ENNReal.ofReal_le_ofReal
  refine (he k).trans ?_
  rw [threshold hdp (zero_lt_one.trans_le hz)]
  have hh := decay hq hb (one_le_rpow hz hδ.le) k
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hh hC.le)
    (by positivity : 0 ≤ 81*(16:ℝ)^k)).trans_eq ?_
  unfold r
  rw [mul_pow]
  ring

theorem pairs (ξ : Measure Ω) [IsProbabilityMeasure ξ] {T : Finset ι}
    {k : ℕ} (hc : (T.card:ℝ) ≤ 9*((2:ℝ)^k)^2) (E : ι → ι → Set Ω)
    {t : ℝ} (ht : 0 ≤ t) (he : ∀ i ∈ T, ∀ j ∈ T, ξ.real (E i j) ≤ t) :
    ξ.real (⋃ i ∈ T, ⋃ j ∈ T, E i j) ≤ 81*16^k*t := by
  refine (measureReal_biUnion_finset_le _ (fun i => ⋃ j ∈ T, E i j)).trans ?_
  refine (Finset.sum_le_sum (s := T) fun i hi =>
    (measureReal_biUnion_finset_le T (E i)).trans
      (Finset.sum_le_sum (s := T) (he i hi))).trans ?_
  rw [Finset.sum_const,Finset.sum_const,nsmul_eq_mul,nsmul_eq_mul,← mul_assoc]
  refine mul_le_mul_of_nonneg_right ((mul_le_mul hc hc (by positivity) (by positivity)).trans_eq ?_) ht
  rw [show (16:ℝ) = 2^4 by norm_num,← pow_mul (2:ℝ) 4 k, mul_comm 4 k, pow_mul]
  ring

end LPP.Layer.Chain
