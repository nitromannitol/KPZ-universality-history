module

public import LPP.Nearby.Measure
public import LPP.Nearby.Sublevel
public import LPP.Frequency.ScaleRatios
public import LPP.Density.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Sublevel mass bounds and a uniform upper bound at the reference label, pp. 85–86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Shape LowerTail Contact Growth Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p ε r s γ₀ δ : ℝ}

/-- Equation (6.26) for the pushforward measure. -/
theorem mass_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hε : 0 < ε) :
    ∃ s₀ : ℝ, 0 < s₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ s ∈ Ioc (0:ℝ) s₀,
      let D := sublevelLength μ p s
      0 < D ∧ 4*s/D ≤ ε ∧ (∫ x, x ∂μ) < p - 4*s/D ∧
      mass μ p (s/(2*D)) ≤ D ∧ D/4 ≤ mass μ p (4*s/D) := by
  obtain ⟨s₀,h₀,h⟩ := sublevel_bounds hμ hp₀ hI hε
  refine ⟨s₀,h₀,?_⟩
  intro p hp s hs D
  obtain ⟨hD,hr,hl,ha,hb⟩ := h p hp s hs
  have hs' := hs.1
  change 0 < D at hD
  have hle : s/(2*D) ≤ 4*s/D := by
    rw [div_le_div_iff₀ (by positivity) hD]
    linarith only [mul_pos hs' hD]
  refine ⟨hD,hr,hl,?_,?_⟩
  · rw [mass_eq hμ (by positivity) (hl.trans_le (sub_le_sub_left hle p))]
    exact ha
  · rw [mass_eq hμ (by positivity) hl]
    exact hb

/-- The small radius estimate needs only the left endpoint of the
actual interval to lie above the mean. It applies at every positive level. -/
theorem mass_upper_sublevel (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hs : 0 < s) (hr : 0 ≤ r) (hleft : (∫ x, x ∂μ) < p-r)
    (hsmall : r ≤ s/(2*sublevelLength μ p s)) :
    mass μ p r ≤ sublevelLength μ p s := by
  have hright := hp.trans_le (le_add_of_nonneg_right hr)
  rw [mass_eq hμ hr hleft]
  exact sub_le_sublevelLength hμ hp
    (contact_mem_sublevel hμ hp hright hs (by rwa [add_sub_cancel_left,abs_of_nonneg hr]))
    (contact_mem_sublevel hμ hp hleft hs
      (by rwa [sub_right_comm,sub_self,zero_sub,abs_neg,abs_of_nonneg hr]))

/-- Uniform control of Δ from (5.2) and positivity of the integer width. -/
theorem costPerWidth_bound (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      0 < costPerWidth μ p hH ∧ costPerWidth μ p hH ≤ K := by
  obtain ⟨_,K,_,hK,h⟩ := Density.width_scale_bounds hμ hp₀ hI
  refine ⟨K,hK,?_⟩
  intro p hp H hH
  have hp' := hp₀.trans_le hp.1
  have hW : 1 ≤ (width μ p hH:ℝ) := by
    exact_mod_cast widthAt_pos hμ hp' (hm := hH) le_rfl
  have hw := zero_lt_one.trans_le hW
  exact ⟨div_pos (costScale_pos hμ hp' hH) hw, (div_le_iff₀ hw).mpr
    ((h p hp hH).2.trans (mul_le_mul_of_nonneg_left
      (Real.sqrt_le_self_iff.mpr (Or.inr hW)) hK.le))⟩

/-- The reference-label interval has controlled mass for all heights,
including the small heights. The radius may be shrunk in advance. -/
theorem upper_mass (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hγ₀ : 0 < γ₀) (hδ : 0 < δ) (hmargin : (∫ t, t ∂μ) < p₀-δ) :
    ∃ γ C : ℝ, 0 < γ ∧ γ ≤ γ₀ ∧ γ ≤ 1 ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        10*γ*costPerWidth μ p hH ≤ δ ∧
        mass μ p (10*γ*costPerWidth μ p hH) ≤ C*((width μ p hH:ℝ)/H) := by
  obtain ⟨K,hK,hk⟩ := costPerWidth_bound hμ hp₀ hI
  obtain ⟨C,_,_,hC,_,_,hc⟩ := Tube.contact_estimates hμ hp₀ hI
  let γ := min (min γ₀ 1) (min (δ/(10*K)) (1/(20*C)))
  have hγ : 0 < γ := by unfold γ; positivity
  obtain ⟨hγ',hγ₁⟩ := le_min_iff.mp (show γ ≤ min γ₀ 1 from min_le_left ..)
  obtain ⟨ht,hu⟩ := le_min_iff.mp
    (show γ ≤ min (δ/(10*K)) (1/(20*C)) from min_le_right ..)
  rw [le_div_iff₀ (by positivity)] at ht hu
  refine ⟨γ,C,hγ,hγ',hγ₁,hC,?_⟩
  intro p hp H hH
  have hp' := hp₀.trans_le hp.1
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA := costScale_pos hμ hp' hH
  obtain ⟨hΔ,hΔ'⟩ := hk p hp hH
  have hr : 10*γ*costPerWidth μ p hH ≤ δ := by
    refine (mul_le_mul_of_nonneg_left hΔ' (by positivity : 0 ≤ 10*γ)).trans ?_
    linarith only [ht]
  let s := scaleSlope μ p hH
  let D := sublevelLength μ p s
  have hs : 0 < s := scaleSlope_pos hμ hp' hH
  have hD : 0 < D := sublevel_pos hμ hp' hs
  have hd : (H:ℝ)*D ≤ C * width μ p hH := (hc p hp hH le_rfl).2.1
  have hsmall : 10*γ*costPerWidth μ p hH ≤ s/(2*D) := by
    unfold costPerWidth s scaleSlope
    rw [← mul_div_assoc,div_div,div_le_div_iff₀ hW (by positivity)]
    linarith only [mul_le_mul_of_nonneg_left hd
      (show 0 ≤ 20*γ*costScale μ p hH by positivity),
      mul_le_mul_of_nonneg_right hu
        (show 0 ≤ costScale μ p hH * width μ p hH by positivity)]
  refine ⟨hr,(mass_upper_sublevel hμ hp' hs (by positivity)
    (hmargin.trans_le (sub_le_sub hp.1 hr)) hsmall).trans ?_⟩
  rwa [← mul_div_assoc,le_div_iff₀' hH']

end LPP.Nearby
