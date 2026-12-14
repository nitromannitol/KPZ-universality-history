module

public import LPP.Slab.MeanWidth
public import LPP.Slab.TiltCost
public import LPP.Slab.TiltInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Excluding a steep lower bound for every displacement, p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D ε : ℝ}

/-- First choose the tilt magnitude L, then the height threshold. At
that tilt a common lower bound of εLA/2 and growth of slope LA/W on
both sides of y are incompatible with the width and cost comparison. -/
theorem no_mean_cone (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (D : ℝ) (hε : 0 < ε) :
    ∃ (L : ℝ) (H₀ : ℤ), 1 ≤ L ∧ 2*(D+1) ≤ L*ε ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ b : ℝ, |p-b| = L * costScale μ p hH / width μ p hH →
      (∫ t, t ∂μ) < b ∧ ∀ y : ℕ, ¬ ∀ z : ℕ,
        ε / 2 * L * costScale μ p hH + |p-b| * |(z:ℝ)-y| ≤ endpointCost μ b hH z := by
  obtain ⟨q₀,q₁,r,hq₀,hJ,hr,hm⟩ := label_margin hp₀ hI
  obtain ⟨δ,C,hδ,_,hu⟩ := tilt_cost_linear hμ hq₀ hJ hα hB zero_lt_one
    (by norm_num : (0:ℝ) < 5)
  let L := max 1 (max (2*(D+1)/ε) (2*(C+1)/ε))
  have hL : 1 ≤ L := le_max_left ..
  have hL' := zero_lt_one.trans_le hL
  have hD : 2*(D+1) ≤ L*ε :=
    (div_le_iff₀ hε).mp (le_max_of_le_right (le_max_left ..))
  have hC : 2*(C+1) ≤ L*ε :=
    (div_le_iff₀ hε).mp (le_max_of_le_right (le_max_right ..))
  let t := min r (min δ (weightSpread μ))
  have ht : 0 < t := lt_min hr (lt_min hδ (weightSpread_pos hμ))
  obtain ⟨H₀,hH₀,hs⟩ := cost_width_small hμ hp₀ hI (div_pos ht hL')
  refine ⟨L,H₀,hL,hD,hH₀,?_⟩
  intro p hp H hH hl hrec b he
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hH
  have hW : (0:ℝ) < width μ p hH :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hsmall : |p-b| ≤ t := by
    rw [he, div_le_iff₀ hW]
    have hh := hs p hp hH hl
    rw [div_mul_eq_mul_div,lt_div_iff₀' hL'] at hh
    exact hh.le
  have hbt := (hm p hp).2 b (hsmall.trans (min_le_left ..))
  have hb := hq₀.trans_le hbt.1
  refine ⟨hb,?_⟩
  intro y hcone
  have hclose := hsmall.trans (show t ≤ min δ (weightSpread μ) from min_le_right ..)
  obtain ⟨hlo,hw⟩ := mean_cone_width hμ hb hH (by positivity)
    (hclose.trans (min_le_right ..)) hcone
  have hL₁ : 1 ≤ |p-b| * width μ p hH / costScale μ p hH := by
    rw [he,div_mul_cancel₀ _ hW.ne',mul_div_cancel_right₀ _ hA.ne']
    exact hL
  have hv := hu p (hm p hp).1 b hbt hH hrec (hclose.trans (min_le_left ..)) hL₁ hw
  have hc := le_of_mul_le_mul_right (hlo.trans hv) hA
  linarith only [hc,hC]

end LPP.Slab
