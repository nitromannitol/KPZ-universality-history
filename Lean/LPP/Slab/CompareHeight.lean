module

public import LPP.Slab.CompareHeightPowers
public import LPP.Slab.CompareHeightDyadic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous comparison at two labels, (6.12) on p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

private theorem reverse_power {w W A a F β : ℝ}
    (hw : 0 < w) (hW : 0 < W) (hA : 0 < A) (hF : 0 < F)
    (h : A ≤ F * (W/w)^β * a) : F⁻¹ * (w/W)^β ≤ a/A := by
  rw [Real.div_rpow hW.le hw.le] at h
  rw [Real.div_rpow hw.le hW.le]
  field_simp at h ⊢
  linarith only [h]

private theorem label_ratios {w W A a δ ε T : ℝ}
    (hW : 0 < W) (hA : 0 < A) (hε : 0 < ε)
    (hl : δ*w ≤ ε*a) (hu : a ≤ T*(δ*w)) :
    ε⁻¹ * (δ*W/A*(w/W)) ≤ a/A ∧ a/A ≤ T * (δ*W/A*(w/W)) := by
  rw [show δ*W/A*(w/W) = δ*w/A by field_simp,
    ← mul_div_assoc, ← mul_div_assoc, div_le_div_iff_of_pos_right hA,
    div_le_div_iff_of_pos_right hA, inv_mul_le_iff₀ hε]
  exact ⟨hl,hu⟩

private theorem transfer_width {w W v V U D r s : ℝ}
    (hW : 0 < W) (hU : 0 < U) (hD : 0 < D)
    (hl : r*s ≤ w/W) (h₁ : w ≤ U*v) (h₂ : v ≤ D*V) :
    r/(U*D)*s ≤ V/W := by
  have ht := h₁.trans (mul_le_mul_of_nonneg_left h₂ hU.le)
  rw [div_mul_eq_mul_div, div_le_iff₀' (mul_pos hU hD), ← mul_div_assoc]
  exact hl.trans (div_le_div_of_nonneg_right (ht.trans_eq (by ring)) hW.le)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B c₀ : ℝ}

/-- Select the dyadic height and compare the two labels there. Both
applications of the width power in (5.4) use the same exponent. -/
theorem compare_height (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hc₀ : 0 < c₀) :
    ∃ ε c C β : ℝ, 0 < ε ∧ 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        IsRecord μ p hH α B → |p-b| ≤ ε →
        c₀ ≤ |p-b| * width μ p hH / costScale μ p hH →
        ∃ h : ℤ, ∃ hh : 0 < h, CompareHeight μ p b hH hh α β c C := by
  obtain ⟨ε,U,hε,hU,hnear⟩ := nearby_labels hμ hp₀ hI
  obtain ⟨e,T,he,hT,hdy⟩ := dyadic_comparison hμ hp₀ hI hε hc₀
  obtain ⟨F,β,hF,hβ,hpow⟩ := Growth.width_power hμ hp₀ hI
  obtain ⟨D,hD,hd⟩ := scales_of_height_le hμ hp₀ hI 1
  obtain ⟨R,hR,hrec⟩ := record_scale_le hμ hp₀ hI hα.1.le hB hD
  have hD' := zero_lt_one.trans_le hD
  have hR' := zero_lt_one.trans_le hR
  obtain ⟨k,G,hk,hG,hpowers⟩ := compare_height_powers hα hβ.2 (inv_pos.mpr hF)
    hR' (inv_pos.mpr hε) hT hc₀
  let c := min (min F⁻¹ ε⁻¹) (min k (k/(U*D)))
  let C := 4 + U + T + T*U + F + R + G
  have hC : 1 ≤ C := by unfold C; linarith [mul_pos hT hU]
  refine ⟨e,c,C,β,he,by unfold c; positivity,hC,hβ,?_⟩
  intro p hp b hb H hH hr hδ hL
  obtain ⟨h,hh,hle,hdyad,hgood,hbad⟩ := hdy p hp hH _ (abs_nonneg _) hδ hL
  have hp' := hp₀.trans_le hp.1
  have hb' := hp₀.trans_le hb.1
  have hA := costScale_pos hμ hp' hH
  have ha := costScale_pos hμ hp' hh
  have hab := costScale_pos hμ hb' hh
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw : 0 < (width μ p hh:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hwb : 0 < (width μ b hh:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hb' le_rfl)
  have hle' : (h:ℝ) ≤ 1 * H := by rw [one_mul]; exact_mod_cast hle
  obtain ⟨h₁,h₂,h₃,h₄⟩ := hnear p hp b hb hh (by rwa [abs_sub_comm])
  have h₅ := hbad.trans (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left h₄ (abs_nonneg _)) hT.le)
  rw [mul_left_comm |p-b| U _, ← mul_assoc] at h₅
  have hrl := reverse_power hw hW hA hF (hpow p hp hh hH hle)
  have hru := hrec p hp hH hh hr (hd p hp hH hh hle').1
  obtain ⟨hll,hlu⟩ := label_ratios hW hA hε hgood hbad
  obtain ⟨hs,hg⟩ := hpowers (div_pos hw hW) hL hrl hru hll hlu
  have htr := transfer_width hW hU hD' hs h₄ (hd b hb hH hh hle').1
  have hTU := mul_pos hT hU
  have h4C : 4 ≤ C := by unfold C; linarith
  have hUC : U ≤ C := by unfold C; linarith
  have hFC : F ≤ C := by unfold C; linarith
  have hTC : T ≤ C := by unfold C; linarith
  have hGC : G ≤ C := by unfold C; linarith
  have hRC : R ≤ C := by unfold C; linarith
  have hTUC : T*U ≤ C := by unfold C; linarith
  have hc₁ : c ≤ min F⁻¹ ε⁻¹ := min_le_left ..
  have hc₂ : c ≤ min k (k/(U*D)) := min_le_right ..
  refine ⟨h,hh,hle,hdyad,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · exact h₁.trans (mul_le_mul_of_nonneg_right h4C ha.le)
  · exact h₂.trans (mul_le_mul_of_nonneg_right h4C hab.le)
  · exact h₃.trans (mul_le_mul_of_nonneg_right hUC hw.le)
  · exact h₄.trans (mul_le_mul_of_nonneg_right hUC hwb.le)
  · exact h₅.trans (mul_le_mul_of_nonneg_right hTUC (by positivity))
  · exact (hpow b hb hh hH hle).trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right hFC (by positivity)) hab.le)
  · exact (mul_le_mul_of_nonneg_right (hc₁.trans (min_le_left ..)) (by positivity)).trans hrl
  · exact hru.trans (mul_le_mul_of_nonneg_right hRC (by positivity))
  · exact (mul_le_mul_of_nonneg_right (hc₁.trans (min_le_right ..)) (by positivity)).trans hll
  · exact hlu.trans (mul_le_mul_of_nonneg_right hTC (by positivity))
  · exact (mul_le_mul_of_nonneg_right (hc₂.trans (min_le_left ..)) (by positivity)).trans hs
  · exact (mul_le_mul_of_nonneg_right (hc₂.trans (min_le_right ..)) (by positivity)).trans htr
  · exact hg.trans (mul_le_mul_of_nonneg_right hGC (by positivity))

end LPP.Slab
