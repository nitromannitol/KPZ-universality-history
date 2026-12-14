module

public import LPP.Slab.RecordLarge
public import LPP.Slab.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Height comparison for repeated slabs, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ K d : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- A small enough target width is first reached below H. A comparison
of widths then bounds the ratio of the heights from above. -/
theorem repeat_height :
    ∃ K₀ C : ℝ, 1 ≤ K₀ ∧ 1 ≤ C ∧ ∀ K ≥ K₀, ∀ p ∈ Icc p₀ p₁,
      ∀ {H : ℤ} (hH : 0 < H), ∀ r : ℕ, 0 < r → (r:ℝ) ≤ width μ p hH / K →
        r ≤ width μ p (height_pos μ p r) ∧
        (width μ p (height_pos μ p r):ℝ) ≤ C * r ∧
        height μ p r ≤ H ∧
        (height μ p r:ℝ) ≤ C * ((r:ℝ) / width μ p hH) * H := by
  obtain ⟨D,hD,hd⟩ := height_bounds hμ hp₀ hI
  obtain ⟨T,hT,ht⟩ := Growth.short_width_le hμ hp₀ hI
  obtain ⟨F,hF,hf⟩ := Growth.width_linear_growth hμ hp₀ hI
  have hD' := zero_lt_one.trans_le hD
  let C := max D (F*D)
  refine ⟨1+T*D,C,le_add_of_nonneg_right (by positivity),hD.trans (le_max_left ..),?_⟩
  intro K hK p hp H hH r hr hrw
  let m := height μ p r
  have hm : 0 < m := height_pos μ p r
  have hr' : 0 < (r:ℝ) := Nat.cast_pos.mpr hr
  have hK' : T*D < K := by linarith only [hK]
  have hKp : 0 < K := (mul_pos hT hD').trans hK'
  have hp' := hp₀.trans_le hp.1
  have hW : (0:ℝ) < width μ p hH := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  obtain ⟨_,hl,hu⟩ := hd p hp r (by exact_mod_cast (show 1 ≤ r from hr))
  have hle : m ≤ H := by
    by_contra! h
    have hg := (ht p hp hH hm h.le).trans (mul_le_mul_of_nonneg_left hu hT.le)
    rw [← mul_assoc] at hg
    exact (hg.trans_lt (mul_lt_mul_of_pos_right hK' hr')).not_ge
      ((le_div_iff₀' hKp).mp hrw)
  refine ⟨Nat.cast_le.mp hl,hu.trans (mul_le_mul_of_nonneg_right (le_max_left ..) hr'.le),
    hle,?_⟩
  have hm' : (0:ℝ) < m := Int.cast_pos.mpr hm
  have hH' : (0:ℝ) < H := Int.cast_pos.mpr hH
  have hg := (hf p hp hm hH hle).trans
    (mul_le_mul_of_nonneg_left hu (by positivity))
  rw [← mul_div_assoc,div_mul_eq_mul_div, le_div_iff₀ hm'] at hg
  rw [← mul_div_assoc, div_mul_eq_mul_div,le_div_iff₀ hW]
  calc
    _ = (width μ p hH:ℝ) * m := mul_comm ..
    _ ≤ F * H * (D*r) := hg
    _ = F*D*r*H := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_right ..) hr'.le) hH'.le

/-- A target which remains above a fixed fraction of W forces the new
height to diverge, uniformly over the labels. -/
theorem repeat_height_large (K : ℝ) (hd : 0 < d) (M : ℤ) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H →
      2*K ≤ (width μ p hH:ℝ) ∧
      ∀ r : ℕ, d * width μ p hH ≤ (r:ℝ) → M ≤ height μ p r := by
  obtain ⟨T,hT,ht⟩ := scales_linear hμ hp₀
  obtain ⟨H₀,hH₀,h⟩ := width_large hμ hp₀ hI (max (2*K) (T*M/d))
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH hh
  have hu := (h p hp hH hh).le
  refine ⟨(le_max_left ..).trans hu,?_⟩
  intro r hr
  have hc := (div_le_iff₀' hd).mp ((le_max_right ..).trans hu)
  have hl := ((hc.trans hr).trans (le_width_height hμ (hp₀.trans_le hp.1) r)).trans
    (ht p hp.1 (height_pos μ p r)).2
  exact Int.cast_le.mp (le_of_mul_le_mul_left hl hT)

end LPP.Slab
