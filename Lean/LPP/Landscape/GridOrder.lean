module

public import LPP.TightWindow.Modulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Eventual reachability of every corner used in (1.2), p. 3 -/

@[expose] public section
noncomputable section
open Set Filter Topology

namespace LPP.Landscape
open TightWindow TightGrid

variable {v β R : ℝ} {K : Set Domain}

private theorem spatial_margin (hv : v ∈ Ioo (0:ℝ) 1) (hR : 0 < R) (β : ℝ) :
    ∀ᶠ N : ℕ in atTop, 2*R*space N β ≤ min v (1-v) * ((N:ℝ)/R) := by
  have h : Tendsto (fun N : ℕ => 2*R*space N β / (N:ℝ)) atTop (𝓝 0) := by
    have hf := ((tendsto_rpow_neg_atTop (by norm_num : (0:ℝ)<1/3)).comp
      tendsto_natCast_atTop_atTop).const_mul (2*R*β)
    rw [mul_zero] at hf
    refine hf.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℕ)] with N hn
    simp only [Function.comp_apply, show -(1/3:ℝ) = 2/3 - 1 by norm_num,
      Real.rpow_sub_one (by positivity : (N:ℝ) ≠ 0), space, mul_div_assoc, mul_assoc]
  have hm : 0 < min v (1-v) := lt_min hv.1 (sub_pos.mpr hv.2)
  filter_upwards [h.eventually_lt_const (div_pos hm hR),
    eventually_gt_atTop (0:ℕ)] with N hn hN
  rw [← mul_div_assoc, mul_comm _ (N:ℝ), mul_div_assoc, mul_comm (N:ℝ)]
  exact (div_le_iff₀ (by positivity : (0:ℝ) < N)).mp hn.le

/-- Simultaneous in all four original lattice indices. Each index
may be anywhere within one unit of its unrounded value, which includes
both corners used in each of the four calls to `blend`. -/
theorem eventually_grid_ordered (hv : v ∈ Ioo (0:ℝ) 1) (hβ : 0 < β)
    (hK : IsCompact K) :
    ∀ᶠ N : ℕ in atTop, ∀ p ∈ K, ∀ l i k j : ℤ,
      |(l:ℝ)-N*p.val.1.1| ≤ 1 →
      |(i:ℝ)-(v*(N*p.val.1.1)+space N β*p.val.1.2)| ≤ 1 →
      |(k:ℝ)-N*p.val.2.1| ≤ 1 →
      |(j:ℝ)-(v*(N*p.val.2.1)+space N β*p.val.2.2)| ≤ 1 →
      l < k ∧ Communicate l k i j := by
  obtain ⟨R,hR⟩ := margin hK
  have hr := lt_of_lt_of_le (by norm_num : (0:ℝ)<2) hR.large
  filter_upwards [eventually_small v hβ hR.large zero_lt_one, spatial_margin hv hr β]
    with N hn hspace p hp l i k j hl hi hk hj
  obtain ⟨ha,hz,hgap⟩ := hn.toFine.pair hR hp (near_site hl hi) (near_site hk hj)
  have hs := space_pos hn.steps hβ
  have hleft := ha.2
  have hright := hz.2
  simp only [pos, Layer.x, layer_site, sub_zero, abs_div, abs_of_pos hs,
    div_le_iff₀ hs, abs_le] at hleft hright
  simp only [layer_site] at hgap
  have hg := (show (0:ℝ) < N/R from div_pos (by exact_mod_cast hn.steps) hr).trans_le hgap
  have hm := lt_min hv.1 (sub_pos.mpr hv.2)
  have hd := hspace.trans (mul_le_mul_of_nonneg_left hgap hm.le)
  have h₁ := hd.trans (mul_le_mul_of_nonneg_right (min_le_left ..) hg.le)
  have h₂ := hd.trans (mul_le_mul_of_nonneg_right (min_le_right ..) hg.le)
  change -_ ≤ (i:ℝ)-_ ∧ (i:ℝ)-_ ≤ _ at hleft
  change -_ ≤ (j:ℝ)-_ ∧ (j:ℝ)-_ ≤ _ at hright
  refine ⟨Int.cast_lt.mp (sub_pos.mp hg), ?_⟩
  have hu : 0 ≤ (j:ℝ)-i ∧ (j:ℝ)-i ≤ (k:ℝ)-l := by
    constructor <;> linarith only [hleft.1,hleft.2,hright.1,hright.2,h₁,h₂]
  unfold Communicate
  exact_mod_cast hu

end LPP.Landscape
