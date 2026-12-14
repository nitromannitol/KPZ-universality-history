module

public import LPP.Density.MarkedBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Density comparison for the marked pair, p. 62

Both the distribution function and its complementary tail at the new
increment dominate the marked density with the same constant. The two
orders of the new pair therefore give the same lower bound for `KF`.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {τ θ R B a w w' u u' v v' : ℝ}

theorem marked_compare (hμ : ConditionB μ) (hτ : 0 < τ)
    (hθ : θ ∈ Ioc (0:ℝ) (1/8)) (hR : θ*R ≤ 1)
    (ha : a ∈ Ioc (0:ℝ) (1/4)) (hF : cdf μ a = Real.exp (-R)) (hB : B = θ/8)
    (hw : w ∈ Ioo (0:ℝ) (1+B))
    (hw' : w' ∈ Icc (τ/2) (1-τ/2) ∨ w' = (1-θ)*w + θ*a) :
    w' ∈ Ioo (0:ℝ) 1 ∧
      markedConstant μ τ * (cdf μ w - cdf μ (w-B)) ≤ cdf μ w' ∧
      markedConstant μ τ * (cdf μ w - cdf μ (w-B)) ≤ 1-cdf μ w' := by
  have hb : 0 ≤ B := hB.symm ▸ div_nonneg hθ.1.le (by norm_num)
  have hd := marked_diff_mem μ w hb
  have hc := (markedConstant_pos hμ hτ).le
  have hsmall := mul_le_of_le_one_right hc hd.2
  have hL := hsmall.trans (show markedConstant μ τ ≤ cdf μ (markedMargin τ) from
    (min_le_right ..).trans (min_le_left ..))
  have hU := hsmall.trans (show markedConstant μ τ ≤ 1-cdf μ (1-markedMargin τ) from
    (min_le_right ..).trans (min_le_right ..))
  refine ⟨marked_mem hτ hθ ha hB hw hw', ?_⟩
  rcases hw' with h | rfl
  · have hτ' : markedMargin τ ≤ τ/2 := min_le_left ..
    exact ⟨hL.trans (monotone_cdf μ (hτ'.trans h.1)),
      hU.trans (sub_le_sub_left (monotone_cdf μ (h.2.trans (sub_le_sub_left hτ' _))) _)⟩
  constructor
  · have hθ' : θ < 1 := hθ.2.trans_lt (by norm_num)
    have he : markedConstant μ τ ≤ Real.exp (-θ*R) :=
      (min_le_left ..).trans (Real.exp_le_exp.mpr (by linarith only [hR]))
    exact (mul_le_mul he (sub_le_self _ (cdf_nonneg ..)) hd.1 (Real.exp_pos _).le).trans
      (cdf_compression hμ hF hθ.1.le hθ')
  · rcases le_total w (1/2) with h | h
    · have hh : (1-θ)*w + θ*a ≤ 1-markedMargin τ :=
        (marked_compression_lower hθ ha h).trans
          (by linarith only [show markedMargin τ ≤ 1/2 from min_le_right ..])
      exact hU.trans (sub_le_sub_left (monotone_cdf μ hh) _)
    · have hh := monotone_cdf μ (marked_compression_upper hθ ha hB h)
      exact (mul_le_of_le_one_left hd.1 (markedConstant_le_one μ τ)).trans
        (sub_le_sub (cdf_le_one ..) hh)

theorem marked_KF (hμ : ConditionB μ) (hτ : 0 < τ)
    (hθ : θ ∈ Ioc (0:ℝ) (1/8)) (hR : θ*R ≤ 1)
    (ha : a ∈ Ioc (0:ℝ) (1/4)) (hF : cdf μ a = Real.exp (-R)) (hB : B = θ/8)
    (hu : u ∈ Ioo (0:ℝ) (1+B))
    (hu' : u' ∈ Icc (τ/2) (1-τ/2) ∨ u' = (1-θ)*u + θ*a)
    (hv : v ∈ Ioo (0:ℝ) (1+B))
    (hv' : v' ∈ Icc (τ/2) (1-τ/2) ∨ v' = (1-θ)*v + θ*a) :
    markedConstant μ τ ^ 2 * (cdf μ u - cdf μ (u-B)) * (cdf μ v - cdf μ (v-B)) ≤
      KF μ u' v' := by
  have hb : 0 ≤ B := hB.symm ▸ div_nonneg hθ.1.le (by norm_num)
  have hc := (markedConstant_pos hμ hτ).le
  have h₁ := marked_compare hμ hτ hθ hR ha hF hB hu hu'
  have h₂ := marked_compare hμ hτ hθ hR ha hF hB hv hv'
  rcases le_total u' v' with h | h
  · rw [KF, min_eq_left h, max_eq_right h]
    exact le_trans (le_of_eq (by ring)) (mul_le_mul h₁.2.1 h₂.2.2
      (mul_nonneg hc (marked_diff_mem μ v hb).1) (cdf_nonneg ..))
  · rw [KF, min_eq_right h, max_eq_left h]
    exact le_trans (le_of_eq (by ring)) (mul_le_mul h₂.2.1 h₁.2.2
      (mul_nonneg hc (marked_diff_mem μ u hb).1) (cdf_nonneg ..))

end LPP.Density
