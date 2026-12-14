module

public import LPP.Growth.ZeroMean
public import LPP.Growth.ConnectLimit
public import LPP.Directional.MinCost
import Mathlib.Tactic.Linarith

/-! # The zero-limit alternative in the scale obstruction, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Growth
open Directional LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

/-- The median crossing estimate forces a positive tail on an interval
of starts whenever the free absolute mean is small relative to the scale. -/
theorem scale_le_of_small_tail (hμ : ConditionB μ) {p u : ℝ}
    (hp : (∫ x, x ∂μ) < p) {m : ℤ} (hm : 0 < m) (hu : 0 ≤ u)
    (ht : (iid μ).real {ω | u <
      freeStartMax p (price μ p) hm (200000000 * width μ p hm) ω} ≤ 1/32) :
    costScale μ p hm ≤ 6145 * freeAbsMean μ p hm + 128 * u := by
  let d := freeAbsMean μ p hm
  let R := fun ω => endpointValue ω p (price μ p) hm (Int.natCast_nonneg (freeMedian μ p hm))
  let U := freeStartMax p (price μ p) hm (200000000 * width μ p hm)
  have h : 1/16 ≤ (iid μ).real {ω | -(16*d+u) ≤ R ω} + (iid μ).real {ω | u < U ω} := by
    refine (freeMedian_cross hμ hp hm).trans
      ((measureReal_mono ?_).trans (measureReal_union_le _ _))
    intro ω hω
    change -(16*d) ≤ R ω + U ω at hω
    rcases le_or_gt (U ω) u with hl | hl
    · exact Or.inl (show -(16*d+u) ≤ R ω by linarith only [hω,hl])
    · exact Or.inr hl
  change (iid μ).real {ω | u < U ω} ≤ _ at ht
  have he : 1/32 ≤ (iid μ).real {ω | -(16*d+u) ≤ R ω} := by linarith only [h,ht]
  have hd : 0 < d := freeAbsMean_pos hμ hp hm
  have hb := endpoint_cost_bound hμ hp hm (Int.natCast_nonneg (freeMedian μ p hm))
    (show 0 ≤ 16*d+u by positivity) (by norm_num : (0:ℝ) < 1/32) he
  have H := (minCost_le hμ hp hm (freeMedian μ p hm)).trans hb
  norm_num [div_eq_mul_inv] at H
  unfold costScale
  unfold d at H
  linarith only [H]

variable {p₀ p₁ c : ℝ} {p : ℕ → ℝ} {m h : ℕ → ℤ}

/-- A single fixed tolerance suffices in the case b = 0. -/
theorem zero_contradiction (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n) (hh : ∀ n, 0 < h n)
    (hcost : ∀ᶠ n in atTop, costScale μ (p n) (hh n) ≤ 1/10000 * costScale μ (p n) (hm n))
    (hc : 0 < c)
    (hw : ∀ᶠ n in atTop, c * width μ (p n) (hm n) ≤ (width μ (p n) (hh n) : ℝ))
    (hlim : TendstoInMeasure (iid μ) (fun n ω =>
      freeScore (p n) (price μ (p n)) (hm n) ω / costScale μ (p n) (hm n)) atTop (fun _ => 0))
    (ht : Tendsto (fun n => iid μ {ω | 1/10000 * costScale μ (p n) (hm n) <
      freeScore (p n) (price μ (p n)) (add_pos (hm n) (hh n)) ω}) atTop (𝓝 0)) :
    False := by
  let N (n : ℕ) := 200000000 * width μ (p n) (hm n)
  let u (n : ℕ) := 7/10000 * costScale μ (p n) (hm n)
  have hp' (n) := hp₀.trans_le (hp n).1
  have hw' : ∀ᶠ n in atTop, (N n:ℝ) ≤ 200000000/c * width μ (p n) (hh n) := by
    filter_upwards [hw] with n hn
    unfold N
    rw [Nat.cast_mul, Nat.cast_ofNat,div_mul_eq_mul_div,le_div_iff₀ hc]
    linarith only [hn]
  have hu : ∀ᶠ n in atTop, 1/10000 * costScale μ (p n) (hm n) +
      6 * costScale μ (p n) (hh n) ≤ u n := by
    filter_upwards [hcost] with n hn
    unfold u
    linarith only [hn]
  have hm' := freeStartMax_connection_tendsto hμ hp' hh hm hw' hu ht
  have hm'' : Tendsto (fun n => (iid μ).real {ω | u n <
      freeStartMax (p n) (price μ (p n)) (hm n) (N n) ω}) atTop (𝓝 0) :=
    (ENNReal.tendsto_toReal_zero_iff (fun _ => measure_ne_top _ _)).mpr hm'
  have hd := freeAbsMean_div_zero hμ hp₀ hI hp hm hlim
  obtain ⟨n,h₁,h₂⟩ := ((hm''.eventually (ge_mem_nhds (by norm_num : (0:ℝ) < 1/32))).and
    (hd.eventually (ge_mem_nhds (by norm_num : (0:ℝ) < 1/10000)))).exists
  have hA := costScale_pos hμ (hp' n) (hm n)
  have h₃ := scale_le_of_small_tail hμ (hp' n) (hm n) (show 0 ≤ u n by unfold u; positivity) h₁
  unfold u at h₃
  linarith only [hA,h₃,(div_le_iff₀ hA).mp h₂]

end LPP.Growth
