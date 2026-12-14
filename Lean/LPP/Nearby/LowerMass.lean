module

public import LPP.Nearby.LowerMassHeight
public import LPP.Nearby.Measure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Lower mass of small label intervals near a record, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Shape LowerTail Growth Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B K : ℝ}

/-- Center and both reference scales taken at the same label. -/
theorem lower_mass (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ c P : ℝ, 0 < c ∧ 0 < P ∧
      ∀ z ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), IsRecord μ z hH α B →
      ∀ u ∈ Ioc (0:ℝ) 1, (∫ x, x ∂μ) < z - u*costPerWidth μ z hH →
        c*u^P*((width μ z hH:ℝ)/H) ≤ mass μ z (u*costPerWidth μ z hH) := by
  obtain ⟨c,P,hc,hP,h⟩ := lower_mass_level hμ hp₀ hI hα hB
  refine ⟨c,P,hc,hP,?_⟩
  intro z hz H hH hr u hu hleft
  obtain ⟨s,hs,hle,hlen⟩ := h z hz hH hr u hu
  have hz' := hp₀.trans_le hz.1
  have hd := sublevel_pos hμ hz' hs
  have ht := hleft.trans_le (sub_le_sub_left hle z)
  have hw : 0 ≤ 4*s/sublevelLength μ z s := by positivity
  refine hlen.trans (le_trans ?_ (mass_mono hμ hw hleft hle))
  rw [mass_eq hμ hw ht]
  exact sublevel_large_radius hμ hz' hs ht

/-- The radius and the width factor may instead be taken at a reference
label p, using the indicated one-sided comparisons. -/
theorem lower_mass_compare (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hK : 1 ≤ K) :
    ∃ c P : ℝ, 0 < c ∧ 0 < P ∧
      ∀ z ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), IsRecord μ z hH α B →
      ∀ p : ℝ, (width μ p hH:ℝ) ≤ K*width μ z hH →
      costPerWidth μ z hH ≤ K*costPerWidth μ p hH →
      ∀ u ∈ Ioc (0:ℝ) 1, (∫ x, x ∂μ) < z - u*costPerWidth μ p hH →
        c*u^P*((width μ p hH:ℝ)/H) ≤ mass μ z (u*costPerWidth μ p hH) := by
  obtain ⟨c,P,hc,hP,h⟩ := lower_mass hμ hp₀ hI hα hB
  have hk := zero_lt_one.trans_le hK
  refine ⟨c/(K*K^P),P,by positivity,hP,?_⟩
  intro z hz H hH hr p hw hd u hu hleft
  have hz' := hp₀.trans_le hz.1
  have ht : 0 < costPerWidth μ z hH := div_pos (costScale_pos hμ hz' hH)
    (Nat.cast_pos.mpr (widthAt_pos hμ hz' le_rfl))
  have hu' : u/K ∈ Ioc (0:ℝ) 1 :=
    ⟨div_pos hu.1 hk,(div_le_one hk).mpr (hu.2.trans hK)⟩
  have he : u/K * costPerWidth μ z hH ≤ u*costPerWidth μ p hH := by
    rw [div_mul_eq_mul_div,div_le_iff₀ hk]
    exact (mul_le_mul_of_nonneg_left hd hu.1.le).trans_eq (by ring)
  have hm := h z hz hH hr (u/K) hu' (hleft.trans_le (sub_le_sub_left he z))
  refine le_trans ?_ (hm.trans (mass_mono hμ (mul_pos hu'.1 ht).le hleft he))
  have hu₀ := hu.1
  calc
    _ ≤ c/(K*K^P)*u^P*((K * width μ z hH) / H) := by gcongr
    _ = _ := by
      rw [Real.div_rpow hu₀.le hk.le]
      field_simp

end LPP.Nearby
