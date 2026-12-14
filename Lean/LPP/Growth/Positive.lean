module

public import LPP.Growth.PositiveTail
public import LPP.Growth.NoCollapse
import Mathlib.Tactic.Linarith

/-! # Excluding a strictly negative limit when a short connection is available, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ b c : ℝ}
  {p : ℕ → ℝ} {m h : ℕ → ℤ}

/-- The positive-b case of the contradiction following (5.5).
Only one choice of the shorter height is needed. The bound on h
and both scale comparisons may fail on any finite prefix. -/
theorem positive_contradiction (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hb : 0 < b) (hp : ∀ n, p n ∈ Icc p₀ p₁)
    (hm : ∀ n, 0 < m n) (hh : ∀ n, 0 < h n)
    (hhalf : ∀ᶠ n in atTop, 2*h n ≤ m n)
    (hcost : ∀ᶠ n in atTop, costScale μ (p n) (hh n) ≤ b/24 * costScale μ (p n) (hm n))
    (hc : 0 < c)
    (hw : ∀ᶠ n in atTop, c * width μ (p n) (hm n) ≤ (width μ (p n) (hh n) : ℝ))
    (hlim : TendstoInMeasure (iid μ) (fun n ω =>
      freeScore (p n) (price μ (p n)) (hm n) ω / costScale μ (p n) (hm n)) atTop (fun _ => -b)) :
    False := by
  let l (n : ℕ) := max 1 (m n - h n)
  have hl (n : ℕ) : 0 < l n := zero_lt_one.trans_le (le_max_left _ _)
  have he : ∀ᶠ n in atTop, l n + h n = m n := by
    filter_upwards [hhalf] with n hn
    have := hh n
    unfold l
    omega
  have hd : 0 < shortCost + 2 := by linarith only [shortCost_one]
  exact no_collapse hμ hp₀ hI (div_pos hb (mul_pos zero_lt_two hd)) hp hl
    (positive_max_tendsto hμ hp₀ hI hb hp hm hh hl he hcost hc hw hlim)

end LPP.Growth
