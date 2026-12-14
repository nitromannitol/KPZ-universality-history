module

public import LPP.Growth.FlatSlope
import Mathlib.Tactic.Linarith

/-! # Vanishing relative variation of the two side lengths, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

namespace FlatSeq
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem center_mem (n : ℕ) :
    f.S 0 n ∈ Icc (f.slope n (2*f.r n)) (f.slope n 0) := by
  change f.slope n (f.idx 0 n) ∈ _
  rw [f.idx_zero]
  exact ⟨f.slope_anti hμ hp₀ (by omega) le_rfl, f.slope_anti hμ hp₀ (by omega) (by omega)⟩

theorem ratio_bounds {n : ℕ} {s : ℝ} (hs : s ∈ Icc (f.slope n (2*f.r n)) (f.slope n 0)) :
    lengthRatio μ (f.p n) (f.slope n 0) ≤ lengthRatio μ (f.p n) s ∧
    lengthRatio μ (f.p n) s ≤ lengthRatio μ (f.p n) (f.slope n (2*f.r n)) := by
  have ht := f.slope_pos hμ hp₀ n (2*f.r n)
  have hp := ht.trans_le hs.1
  have h := lengthRatio_antitoneOn hμ (f.label hp₀ n)
  exact ⟨h hp (f.slope_pos hμ hp₀ n 0) hs.2,h ht hp hs.1⟩

theorem variation (n : ℕ) :
    let l := lengthRatio μ (f.p n) (f.slope n 0)
    let u := lengthRatio μ (f.p n) (f.slope n (2*f.r n))
    l ≤ f.L n ∧ f.L n ≤ u ∧ u - l ≤ f.D / f.r n * l :=
  ⟨(f.ratio_bounds hμ hp₀ (f.center_mem hμ hp₀ n)).1,
   (f.ratio_bounds hμ hp₀ (f.center_mem hμ hp₀ n)).2,(f.b n).variation⟩

theorem rel_variation {n : ℕ} {s : ℝ} (hs : s ∈ Icc (f.slope n (2*f.r n)) (f.slope n 0)) :
    |lengthRatio μ (f.p n) s - f.L n| ≤ f.D / f.r n * f.L n := by
  obtain ⟨hl,hu,hv⟩ := f.variation hμ hp₀ n
  obtain ⟨hl',hu'⟩ := f.ratio_bounds hμ hp₀ hs
  have hb := hv.trans (mul_le_mul_of_nonneg_left hl
    (div_nonneg f.hD.le (Nat.cast_nonneg _)))
  exact abs_le.mpr ⟨by linarith only [hl',hu,hb],by linarith only [hl,hu',hb]⟩

theorem side_center {σ : ℝ} (hσ : |σ| = 1) :
    Tendsto (fun n => sideRatio μ (f.p n) (f.ρ n) σ (f.S 0 n) / f.L n)
      atTop (𝓝 (f.side σ)) := by
  have ht : Tendsto (fun n => sideRatio μ (f.p n) (f.ρ n) 1 (f.S 0 n) / f.L n)
      atTop (𝓝 f.a) := by
    simp only [L,S,height,idx_zero]
    exact f.ht
  rcases side_sign hσ with rfl|rfl
  · simpa only [side,ite_true] using ht
  · simp only [side, show (-1:ℝ) ≠ 1 by norm_num, ↓reduceIte]
    refine (tendsto_const_nhds.sub ht).congr' (Eventually.of_forall fun n => ?_)
    dsimp
    rw [sub_eq_iff_eq_add,← add_div,add_comm,sideRatio_add hμ (f.label hp₀ n)
      (f.hρ n) (f.Spos hμ hp₀ 0 n).le]
    exact (div_self (f.Lpos hμ hp₀ n).ne').symm

theorem side_limit (i : ℤ) {σ : ℝ} (hσ : |σ| = 1) (t : ℝ) (ht : 0 < t) :
    Tendsto (fun n => sideRatio μ (f.p n) (f.ρ n) σ (t * f.S i n) / f.L n)
      atTop (𝓝 (f.side σ)) := by
  have hD : Tendsto (fun n => f.D / f.r n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.comp f.hr)
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [f.inside hμ hp₀ i ht, hD.eventually (gt_mem_nhds (half_pos hε)),
    Metric.tendsto_nhds.mp (f.side_center hμ hp₀ hσ) _ (half_pos hε)] with n hn hd hc
  apply lt_of_le_of_lt (dist_triangle _ _ _) ((add_lt_add _ hc).trans_eq (add_halves ε))
  rw [Real.dist_eq,← sub_div,abs_div,abs_of_pos (f.Lpos hμ hp₀ n)]
  apply lt_of_le_of_lt _ hd
  rw [div_le_iff₀ (f.Lpos hμ hp₀ n)]
  exact (sideRatio_abs_sub_le hμ (f.label hp₀ n) (f.hρ n) hσ
    (mul_pos ht (f.Spos hμ hp₀ i n)) (f.Spos hμ hp₀ 0 n)).trans (f.rel_variation hμ hp₀ hn)

end FlatSeq
end LPP.Growth
