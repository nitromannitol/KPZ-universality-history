module

public import LPP.ProfileRate.Lower
public import LPP.Density.Scales
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Removal of the logarithmic loss in the cost comparison, (11.3) -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

open LowerTail Density
variable {p₀ p₁ b : ℝ}

theorem sharp_split (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hb : 0 < b) :
    ∃ c : ℝ, 0 < c ∧ ∀ p ≥ p₀, ∀ {m : ℤ} (hm : 0 < m),
      (∀ {k : ℤ} (hk : 0 < k), k ≤ m → k.toNat + firstMin μ p hk < width μ p hm →
        b * Real.sqrt k ≤ 12 * costScale μ p hm + 2 * costScale μ p hk) →
      c * Real.sqrt (width μ p hm) ≤ costScale μ p hm := by
  obtain ⟨K,hK,hlin⟩ := scales_linear hμ hp₀
  let C := 12 + 2*(shortCost+2)
  have hC : 0 < C := by unfold C; linarith only [shortCost_one]
  have hu := weightSpread_pos hμ
  let c₁ := weightSpread μ / Real.sqrt (2*(K+2))
  let c₂ := b / (C * Real.sqrt (2*(K+2)))
  have hc₁ : 0 < c₁ := by unfold c₁; positivity
  have hc₂ : 0 < c₂ := by unfold c₂; positivity
  refine ⟨min c₁ c₂,lt_min hc₁ hc₂,?_⟩
  intro p hp m hm hsplit
  have hp' := hp₀.trans_le hp
  rcases le_total (width μ p hm : ℝ) (2*(K+2)) with hw | hw
  · refine le_trans ?_ (costScale_lower hμ hp' hm).2
    refine (mul_le_mul (min_le_left c₁ c₂) (Real.sqrt_le_sqrt hw)
      (Real.sqrt_nonneg _) hc₁.le).trans_eq ?_
    exact div_mul_cancel₀ _ (by positivity)
  obtain ⟨k,hk,hkm,hkw,hwk⟩ := choose_scale_height hK hm (hlin p hp hm).2 hw
  have hj : k.toNat + firstMin μ p hk < width μ p hm := by
    have hc : (k.toNat:ℝ) = k := by exact_mod_cast Int.toNat_of_nonneg hk.le
    have h : (k.toNat:ℝ) + firstMin μ p hk < (width μ p hm:ℝ) := by
      linarith only [hc,hkw,(hlin p hp hk).1]
    exact_mod_cast h
  have hA : b * Real.sqrt k ≤ C * costScale μ p hm := by
    unfold C
    linarith only [hsplit hk hkm hj,short_scale_le hμ hp' hm hk hkm]
  have hs := Real.sqrt_le_sqrt hwk
  rw [Real.sqrt_mul (by positivity : 0 ≤ 2*(K+2))] at hs
  refine (mul_le_mul (min_le_right c₁ c₂) hs (Real.sqrt_nonneg _) hc₂.le).trans ?_
  refine le_of_mul_le_mul_left (le_trans (le_of_eq ?_) hA) hC
  unfold c₂
  field_simp

theorem scale_bounds (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (h : ∀ R : ℝ, 0 ≤ R → LocalComparison μ R) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      c * Real.sqrt (width μ p hm) ≤ costScale μ p hm ∧
      costScale μ p hm ≤ C * Real.sqrt (width μ p hm) := by
  let R := max |slope μ p₀| |slope μ p₁|
  have hR : 0 ≤ R := (abs_nonneg _).trans (le_max_left _ _)
  obtain ⟨C,hC,hfamily⟩ := realization_family hμ hR
  obtain ⟨b,hb,hl⟩ := first_lower hμ hR (h R hR) hC
  obtain ⟨c,hc,hc'⟩ := sharp_split hμ hp₀ hb
  obtain ⟨A,hA,hu⟩ := scale_upper hμ hp₀ hI
  refine ⟨c,A,hc,hA,?_⟩
  intro p hp m hm
  have hp' := hp₀.trans_le hp.1
  have hmono := (strictMonoOn_slope hμ).monotoneOn
  have hd : |slope μ p| ≤ R := abs_le.mpr ⟨
    (neg_le.mpr ((neg_le_abs _).trans (le_max_left _ _))).trans (hmono hp₀ hp' hp.1),
    (hmono hp' (hp₀.trans_le hI) hp.2).trans ((le_abs_self _).trans (le_max_right _ _))⟩
  obtain ⟨v,r,hC',hr,he⟩ := hfamily (slope μ p) hd
  rw [label_slope hμ hp'] at hr
  refine ⟨hc' p hp.1 hm ?_,hu p hp hm⟩
  intro k hk _ hw
  have hs := split_Z r hμ hm hk
  rw [hr] at hs
  exact (hl r (he.symm ▸ hd) hC'.le k hk).trans (hs hw)

end LPP.ReportRatio
