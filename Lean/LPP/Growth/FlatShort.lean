module

public import LPP.Growth.FlatLimits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Earlier heights for the obstruction after (5.5), p. 70 -/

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

theorem earlier_width (i : ℕ) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n in atTop, c * width μ (f.p n) (f.mpos n) ≤
      (width μ (f.p n) (f.hpos (-(i:ℤ)) n) : ℝ) := by
  obtain ⟨B,hB,hb⟩ := widthRatio_length hμ hp₀ f.hI
  let D := B * ((1+f.D) * B)
  have hd := f.hD
  have hD : 0 < D := by unfold D; positivity
  have hk := zero_lt_one.trans f.hK
  refine ⟨(D * (4 * f.K^i))⁻¹, by positivity, ?_⟩
  filter_upwards [f.earlier hμ hp₀ i, f.inside hμ hp₀ (-(i:ℤ)) one_pos] with n hn hs
  rw [one_mul] at hs
  have hhi := (f.ratio_bounds hμ hp₀ hs).1
  have hhh := f.hpos (-(i:ℤ)) n
  have hq : widthRatio μ (f.p n) (f.mpos n) ≤ D * widthRatio μ (f.p n) hhh := by
    refine (hb _ (f.hp n) (f.mpos n)).1.trans ?_
    unfold D
    rw [mul_assoc,mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hB.le
    exact (f.center_length_bound hμ hp₀ n).trans (mul_le_mul_of_nonneg_left
      (hhi.trans (hb _ (f.hp n) hhh).2) (by positivity))
  have ha := costScale_pos hμ (f.label hp₀ n) hhh
  have hm := costScale_pos hμ (f.label hp₀ n) (f.mpos n)
  rw [inv_mul_le_iff₀ (by positivity)]
  have h₁ := mul_le_mul hq hn.2.2.2 hm.le
    (mul_pos hD (widthRatio_pos hμ (f.label hp₀ n) hhh)).le
  change widthRatio μ (f.p n) (f.mpos n) * costScale μ (f.p n) (f.mpos n) ≤ _ at h₁
  rw [mul_mul_mul_comm, widthRatio, div_mul_cancel₀ _ hm.ne',
    widthRatio, div_mul_cancel₀ _ ha.ne'] at h₁
  exact h₁

theorem earlier_short {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, (∀ᶠ n in atTop, 2 * f.height (-(i:ℤ)) n ≤ f.m n) ∧
      (∀ᶠ n in atTop, costScale μ (f.p n) (f.hpos (-(i:ℤ)) n) ≤ ε * f.A n) := by
  obtain ⟨i,hi⟩ := pow_unbounded_of_one_lt (max (4 / ε) (8 * slopeFactor)) f.hK
  refine ⟨i,?_,?_⟩
  · filter_upwards [f.earlier hμ hp₀ i] with n hn
    by_contra! h
    have hh := f.hpos (-(i:ℤ)) n
    have hm := f.mpos n
    have hle : (f.m n:ℝ) / f.height (-(i:ℤ)) n ≤ 2 :=
      (div_le_iff₀ (Int.cast_pos.mpr hh)).mpr (by exact_mod_cast h.le)
    have hA := costScale_pos hμ (f.label hp₀ n) hh
    have hu : f.A n ≤ slopeFactor * 2 * costScale μ (f.p n) hh :=
      (costScale_le_of_le_twice hμ (f.label hp₀ n) hh hm (hn.1.trans (by omega))).trans
        (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hle slopeFactor_pos.le) hA.le)
    have hlo := mul_lt_mul_of_pos_right ((le_max_right ..).trans_lt hi) hA
    linarith only [hu,hlo,hn.2.2.1]
  · have hi' := (div_lt_iff₀ hε).mp ((le_max_left ..).trans_lt hi)
    filter_upwards [f.earlier hμ hp₀ i] with n hn
    have ha := costScale_pos hμ (f.label hp₀ n) (f.hpos (-(i:ℤ)) n)
    have h := mul_le_mul_of_nonneg_right hi'.le ha.le
    have h' := mul_le_mul_of_nonneg_left hn.2.2.1 hε.le
    linarith only [h,h']

end FlatSeq
end LPP.Growth
