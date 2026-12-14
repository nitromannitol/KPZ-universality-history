module

public import LPP.Growth.FlatLimits
public import LPP.LowerTail.ScaleBounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Endpoint costs on a side of vanishing relative length, p. 69

An endpoint with cost at most a fixed multiple of the central scale belongs to
a shape sublevel. Its distance into the chosen side is bounded by that side's
length times the path height. This estimate holds simultaneously at comparable
heights and needs no limit for the ratio of the two heights.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p ρ σ δ T : ℝ}

private theorem side_distance_le {l : ℤ} (hμ : ConditionB μ)
    (hp : (∫ x, x ∂μ) < p) (hρ : ρ ∈ contacts μ p)
    (hσ : |σ| = 1) (hl : 0 < l) (j : ℕ) {s : ℝ} (hs : 0 ≤ s)
    (hc : endpointCost μ p hl j ≤ (l:ℝ) * s) :
    σ * ((j:ℝ) - ρ * l) ≤ (l:ℝ) * sideLength μ p ρ σ s := by
  have hl' : (0:ℝ) < l := Int.cast_pos.mpr hl
  have h := (cost_deficit hμ hp hl (Int.natCast_nonneg j)).2.trans hc
  rw [Int.cast_natCast] at h
  have hd := le_of_mul_le_mul_left h hl'
  let t := σ * ((j:ℝ)/l - ρ)
  have ht : t ≤ sideLength μ p ρ σ s := by
    rcases le_total t 0 with ht | ht
    · exact ht.trans (sideLength_nonneg ..)
    rw [← mem_sublevel_iff_le_sideLength hμ hp hρ hσ hs ht]
    have he : ρ + σ * t = (j:ℝ)/l := by
      unfold t
      rcases side_sign hσ with rfl | rfl <;> ring
    rw [he]
    exact ⟨by positivity,hd⟩
  calc
    _ = (l:ℝ) * t := by unfold t; field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left ht hl'.le

namespace FlatSeq

variable {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁) (hμ : ConditionB μ)
  (hp₀ : (∫ x, x ∂μ) < p₀)

include hμ hp₀

/-- On a side of limiting length zero, costs at distance more than `δ W`
exceed every fixed multiple of the central scale. -/
theorem empty_side_cost (hσ : |σ| = 1) (hzero : f.side σ = 0) (hδ : 0 < δ)
    (hT : 0 < T) : ∀ᶠ n in atTop, ∀ {l : ℤ} (hl : 0 < l),
      f.m n ≤ l → l ≤ 2 * f.m n → ∀ j : ℕ,
        δ * f.W n < σ * ((j:ℝ) - f.ρ n * l) →
        T * f.A n < endpointCost μ (f.p n) hl j := by
  have hlim := f.side_limit hμ hp₀ 0 hσ T hT
  rw [hzero] at hlim
  filter_upwards [hlim.eventually (gt_mem_nhds (show 0 < δ / (2*T) by positivity))]
    with n hn
  intro l hl hml hlm j hj
  have hL := f.Lpos hμ hp₀ n
  have hs := f.Spos hμ hp₀ 0 n
  have hm : (0:ℝ) < f.m n := Int.cast_pos.mpr (f.mpos n)
  have he : f.S 0 n = f.A n / (f.m n : ℝ) := rfl
  let B := sideLength μ (f.p n) (f.ρ n) σ (T * f.S 0 n)
  have hb : B < δ / (2*T) * f.L n * (T * f.S 0 n) :=
    (div_lt_iff₀ (mul_pos hT hs)).mp ((div_lt_iff₀ hL).mp hn)
  by_contra! hc
  have hc' : endpointCost μ (f.p n) hl j ≤ (l:ℝ) * (T * f.S 0 n) := by
    refine hc.trans ?_
    calc
      _ = (f.m n:ℝ) * (T * f.S 0 n) := by rw [he]; field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hml) (mul_pos hT hs).le
  apply hj.not_ge
  calc
    _ ≤ (l:ℝ) * B := side_distance_le hμ (f.label hp₀ n) (f.hρ n) hσ hl j
      (mul_pos hT hs).le hc'
    _ ≤ 2 * (f.m n:ℝ) * B := mul_le_mul_of_nonneg_right (by exact_mod_cast hlm)
      (sideLength_nonneg ..)
    _ ≤ 2 * (f.m n:ℝ) * (δ / (2*T) * f.L n * (T * f.S 0 n)) :=
      mul_le_mul_of_nonneg_left hb.le (by positivity)
    _ = δ * f.W n := by rw [he, W]; field_simp

end FlatSeq
end LPP.Growth
