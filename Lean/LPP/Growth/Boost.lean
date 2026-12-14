module

public import LPP.Growth.BoostEstimate
import Mathlib.Tactic.Linarith

/-! # Vanishing probability of positive scores at the changed label, pp. 69–70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {u C : ℝ}
  {p A R V : ℕ → ℝ} {h l : ℕ → ℤ}

/-- The displacement width can eventually fit any fixed number of tests
at the prescribed radius. -/
theorem boost_width_of_tendsto {W w : ℕ → ℝ} {M : ℝ}
    (hW : ∀ᶠ n in atTop, 1 ≤ W n) (hR : ∀ᶠ n in atTop, R n ≤ M * W n)
    (ht : Tendsto (fun n => w n / W n) atTop atTop) (J : ℕ) :
    ∀ᶠ n in atTop, J * (2*R n + 2) ≤ w n := by
  filter_upwards [hW,hR,ht.eventually (eventually_ge_atTop (J*(2*M+2)))] with n hn hr hw
  have he := (le_div_iff₀ (zero_lt_one.trans_le hn)).mp hw
  rw [mul_assoc] at he
  refine (mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg J)).trans he
  linarith only [hn,hr]

/-- Under a sufficiently cheap connection which can reach an unbounded
number of disjoint tubes, the probability of a high path in any single
tube goes to zero. All scale, label and radius conditions are eventual. -/
theorem originTube_tendsto (hμ : ConditionB μ) (hu : 0 < u) (hC : 0 ≤ C)
    (hh : ∀ n, 0 < h n) (hl : ∀ n, 0 < l n)
    (hp : ∀ᶠ n in atTop, (∫ x, x ∂μ) < p n)
    (hR : ∀ᶠ n in atTop, 0 ≤ R n) (hA : ∀ᶠ n in atTop, 0 < A n)
    (hV : ∀ᶠ n in atTop, V n ≤ u * A n / 8)
    (hv : ∀ᶠ n in atTop, costScale μ (p n) (hh n) ≤ V n)
    (hw : ∀ J : ℕ, ∀ᶠ n in atTop, J * (2 * R n + 2) ≤ (widthAt μ (p n) (hh n) (V n) : ℝ))
    (hm : ∀ᶠ n in atTop, costScale μ (p n) (hl n) ≤ C * A n)
    (ρ : ℕ → ℝ) :
    Tendsto (fun n => iid μ (originTube (l n) (ρ n) (R n) (p n)
      (price μ (p n)) (u*A n/2))) atTop (𝓝 0) := by
  apply (ENNReal.tendsto_toReal_zero_iff (fun _ => measure_ne_top _ _)).mp
  apply Metric.tendsto_nhds.mpr
  intro c hc
  obtain ⟨J,_,hb⟩ := originTube_bound hC hu hc
  filter_upwards [hp,hR,hA,hV,hv,hw J,hm] with n hn hr ha hc' hv' hw' hm'
  rw [Real.dist_eq,sub_zero,abs_of_nonneg ENNReal.toReal_nonneg]
  exact hb hμ hn (hh n) (hl n) (ρ n) hr ha hc' hv' hw'
    ((freeAbsMean_le_scale hμ hn (hl n)).trans hm')

end LPP.Growth
