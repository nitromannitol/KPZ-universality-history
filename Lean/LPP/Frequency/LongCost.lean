module

public import LPP.Frequency.LongCostGeometry
public import LPP.Frequency.PieceCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cost of a long displacement at any height below a record, (6.25) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open LowerTail Shape Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Uniform over the starting label, contact, and all displacements.
The exponent can be taken one larger than the one used in (6.24). -/
theorem long_cost (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ P C : ℝ, 1 ≤ P ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ∀ {H h : ℤ} (hH : 0 < H) (hh : 0 < h), h ≤ H → IsRecord μ p hH α B → ∀ y : ℕ,
        endpointCost μ p hh y ≤ C * costScale μ p hH *
          (((H:ℝ)/h) * (1 + |(y:ℝ)-ρ*h|/width μ p hH))^P := by
  obtain ⟨P,hP,hsel⟩ := select_height hμ hp₀ hI hα hB
  obtain ⟨D,C,N,hD,hC,hN,hpiece⟩ := piece_cost hμ hp₀ hI hα
  obtain ⟨U,hU,hlin⟩ := cost_linear hμ hp₀ hI
  obtain ⟨K,hK,hk⟩ := scales_of_height_le hμ hp₀ hI 1
  have hD' : 0 < D := by linarith only [hD]
  have hN' : 1 ≤ (N:ℝ) := by exact_mod_cast hN
  have hK' := zero_lt_one.trans_le hK
  have hs := weightSpread_pos hμ
  let V := max (2*(C*K)) (U*N*2/weightSpread μ)
  have hV : 0 < V := by unfold V; positivity
  refine ⟨P+1,V*D^(P+1),le_add_of_nonneg_left hP.le,by positivity,?_⟩
  intro p hp ρ hρ H h hH hh hle hrec y
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hH
  have hw : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  let t := longFactor H h y ρ (width μ p hH)
  let L := D * t
  obtain ⟨_,ht,hd⟩ := longFactor_ge hh hle hw y ρ
  have hL : 2 ≤ L := hD.trans (le_mul_of_one_le_right hD'.le ht)
  have hL₁ : 1 ≤ L := by linarith only [hL]
  have hL' := zero_lt_one.trans_le hL₁
  have ht' : 0 < t := zero_lt_one.trans_le ht
  have he : V*D^(P+1)*costScale μ p hH*t^(P+1) =
      V*costScale μ p hH*L^(P+1) := by
    unfold L
    rw [Real.mul_rpow hD'.le ht'.le]
    ring
  refine le_trans ?_ he.ge
  have hpow : 0 < 2*L^P := by positivity
  rcases le_total (H:ℝ) (N*(2*L^P)) with hsmall | hlarge
  · have hx := hlin p hp ρ hρ hH hh hle y hL₁ (hd.trans
      (le_mul_of_one_le_left ht'.le (by linarith only [hD] : 1 ≤ D)))
    refine (short_power hL' hs hU (zero_lt_one.trans_le hN')
      (costScale_lower hμ hp' hH).2 hsmall hx).trans ?_
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_right ..) hA.le) (by positivity)
  obtain ⟨l,hl,hl₁,hl₂,hw'⟩ := hsel p hp hH hrec L hL
    ((le_mul_of_one_le_left hpow.le hN').trans hlarge)
  have hnl : N ≤ (2:ℤ)^l := by
    have hn := ((le_div_iff₀ hpow).mpr hlarge).trans hl₁
    exact_mod_cast hn
  refine (cost_at_selection hμ hh hH hle hw (mul_pos hC hK') hD hA
    (show L = D * longFactor H h y ρ (width μ p hH) from rfl) hL₁ hl₁ hl₂ hw' ?_).trans ?_
  · intro r hr h₁ h₂ h₃ z hz
    have hu := (hk p hp hH hr (by rw [one_mul];exact_mod_cast h₃.trans hle)).2
    rw [mul_assoc]
    exact (hpiece p hp ρ hρ hl hnl hr h₁ h₂ z hz).trans
      (mul_le_mul_of_nonneg_left hu hC.le)
  · exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_left ..) hA.le) (by positivity)

end LPP.Frequency
