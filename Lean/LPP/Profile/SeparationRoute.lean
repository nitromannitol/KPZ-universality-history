module

public import LPP.Profile.SeparationOrigin
import Mathlib.Tactic.Linarith

/-! # Applying the origin estimate to the finite update process, pp. 56–57 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile
open Shape Landscape

/-- The three one-sided bounds used at one output in the proof of separation.
They need hold only on its backward cone. -/
structure RouteBounds (μ : Measure ℝ) [IsProbabilityMeasure μ] (C e : ℝ)
    (w : ℕ → Row) (n : ℕ) (h : Row) (i : ℤ) : Prop where
  lower : e * i + n * intercept (simplex μ) e - C * (n : ℝ) ^ (2 / 3 : ℝ) ≤ Qs w n h i
  input : ∀ l ∈ Icc (i - n) i, h l ≤ e * l + C * (n : ℝ) ^ (2 / 3 : ℝ)
  weight : ∀ l ∈ Icc (i - n) i, routeWeight w n i l ≤
    n * simplex μ (startFraction n i l) + (n : ℝ) ^ (2 / 3 : ℝ)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {w : ℕ → Row} {n : ℕ}
  {h : Row} {i l : ℤ} {C e : ℝ}

/-- Any maximizing origin qualifies, independently of the tie rule. -/
theorem RouteBounds.gap (hb : RouteBounds μ C e w n h i) (hn : 0 < n)
    (hl : l ∈ Icc (i - n) i) (he : routeWeight w n i l + h l = Qs w n h i) :
    slopeGap μ e (startFraction n i l) ≤ (2 * C + 1) * (n : ℝ) ^ (-1 / 3 : ℝ) := by
  apply slopeGap_le_of_route hn (F := 1) (A := C) (B := C) (by linarith only) hb.lower
    (hb.input l hl)
  linarith only [hb.weight l hl, he]

theorem RouteBounds.ancestor_gap (hb : RouteBounds μ C e w n h i) (hn : 0 < n) :
    slopeGap μ e (startFraction n i (ancestor w n h i)) ≤
      (2 * C + 1) * (n : ℝ) ^ (-1 / 3 : ℝ) :=
  hb.gap hn (ancestor_mem ..) (ancestor_attains ..)

theorem ancestor_separation (hμ : ConditionB μ) (e₀ e₁ : ℝ) (hC : 0 ≤ C) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop,
      ∀ e ∈ Icc e₀ e₁, ∀ e' ∈ Icc e₀ e₁, e + (n : ℝ) ^ (-1 / 12 : ℝ) ≤ e' →
      ∀ (w : ℕ → Row) (h g : Row) (i j : ℤ), i ≤ j + 1 →
      RouteBounds μ C e w n h i → RouteBounds μ C e' w n g j →
      c * (n : ℝ) ^ (5 / 6 : ℝ) ≤ ((ancestor w n g j - ancestor w n h i : ℤ) : ℝ) := by
  obtain ⟨c, hc, hsep⟩ := origin_separation hμ e₀ e₁ (show 0 < 2 * C + 1 by positivity)
  refine ⟨c, hc, ?_⟩
  filter_upwards [hsep, eventually_gt_atTop (0 : ℕ)] with n hn hn0
  intro e he e' he' hd w h g i j hij hh hg
  exact hn e he e' he' hd i j _ _ hij (ancestor_mem ..) (ancestor_mem ..)
    (hh.ancestor_gap hn0) (hg.ancestor_gap hn0)

end LPP.Profile
