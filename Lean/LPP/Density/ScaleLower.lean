module

public import LPP.Density.ScaleLowerBasic
public import LPP.Density.VarianceLower
public import LPP.Density.Split
public import LPP.Profile.Proposition
import Mathlib.Tactic.Linarith

/-!
# The lower bound in (5.2) from the two-site measure, pp. 62–63

Apply the diagonal increment estimate at a separation comparable with
the width. The only input about the two-site measure is (5.1), uniform
over the required maximal constant and compact slope interval.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density
open LowerTail Profile Shape Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ b C : ℝ}

/-- The scalar implication of the splitting argument. No upper endpoint
for the label interval is needed once the moment estimate is available. -/
theorem scale_lower_of_split (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hb : 0 < b) :
    ∃ c : ℝ, 0 < c ∧ ∀ p ≥ p₀, ∀ {m : ℤ} (hm : 0 < m),
      (∀ {k : ℤ} (hk : 0 < k), k ≤ m → k.toNat + firstMin μ p hk < width μ p hm →
        b * Real.sqrt k / Real.log (2+(k:ℝ))^27 ≤
          12 * costScale μ p hm + 2 * costScale μ p hk) →
      c * Real.sqrt (width μ p hm) / Real.log (2+(m:ℝ))^27 ≤ costScale μ p hm := by
  obtain ⟨K,hK,hlin⟩ := scales_linear hμ hp₀
  let C := 12 + 2*(shortCost+2)
  have hC : 0 < C := by unfold C; linarith only [shortCost_one]
  have hu := weightSpread_pos hμ
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let c₁ := weightSpread μ * Real.log 2^27 / Real.sqrt (2*(K+2))
  let c₂ := b / (C * Real.sqrt (2*(K+2)))
  refine ⟨min c₁ c₂,lt_min (by unfold c₁; positivity) (by unfold c₂; positivity),?_⟩
  intro p hp m hm hsplit
  have hp' := hp₀.trans_le hp
  have hm' : 0 < (m:ℝ) := by exact_mod_cast hm
  have hl : 0 < Real.log (2+(m:ℝ)) := Real.log_pos (by linarith only [hm'])
  rcases le_total (width μ p hm : ℝ) (2*(K+2)) with hw | hw
  · refine le_trans ?_ (small_width_lower hm hK hu hw (costScale_lower hμ hp' hm).2)
    exact div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (min_le_left c₁ c₂) (Real.sqrt_nonneg _)) (pow_pos hl 27).le
  · obtain ⟨k,hk,hkm,hkw,hwk⟩ := choose_scale_height hK hm (hlin p hp hm).2 hw
    have hj : k.toNat + firstMin μ p hk < width μ p hm := by
      have hc : (k.toNat:ℝ) = k := by exact_mod_cast Int.toNat_of_nonneg hk.le
      have h : (k.toNat:ℝ) + firstMin μ p hk < (width μ p hm:ℝ) := by
        linarith only [hc,hkw,(hlin p hp hk).1]
      exact_mod_cast h
    have hA : b * Real.sqrt k / Real.log (2+(k:ℝ))^27 ≤ C * costScale μ p hm := by
      unfold C
      linarith only [hsplit hk hkm hj,short_scale_le hμ hp' hm hk hkm]
    refine le_trans ?_ (large_width_lower hk hkm hb hK hC hwk hA)
    exact div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (min_le_right c₁ c₂) (Real.sqrt_nonneg _)) (pow_pos hl 27).le

theorem scale_lower_of_mass (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hb : 0 < b) (hC : 0 < C) :
    ∃ c : ℝ, 0 < c ∧ ∀ {v : ℝ} (r : Realization μ v), p₀ ≤ r.p → r.C ≤ C →
      (∀ k : ℤ, 0 < k → b / Real.log (2+(k:ℝ))^18 ≤
        (Dij μ r.ν 0 k (fun _ => 1)).toReal) →
      ∀ {m : ℤ} (hm : 0 < m),
        c * Real.sqrt (width μ r.p hm) / Real.log (2+(m:ℝ))^27 ≤ costScale μ r.p hm := by
  obtain ⟨c,hc,h⟩ := scale_lower_of_split hμ hp₀
    (show 0 < Real.sqrt (2*b)^3 / (4*C)^2 by positivity)
  refine ⟨c,hc,?_⟩
  intro v r hp hr hq m hm
  refine h r.p hp hm ?_
  intro k hk _ hw
  exact (integral_abs_Z_lower r hμ hb hq hr hk).trans (split_Z r hμ hm hk hw)

/-- The compact-label form of the lower bound in (5.2) follows from the
compact-slope form of (5.1). -/
theorem scale_lower_of_log_bound (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁)
    (hlog : ∀ {C D : ℝ}, 0 < C → 0 ≤ D →
      ∃ b : ℝ, 0 < b ∧ ∀ {v : ℝ} (r : Realization μ v), r.C ≤ C →
        |deriv (simplex μ) v| ≤ D → ∀ k : ℤ, 0 < k →
          b / Real.log (2+(k:ℝ))^18 ≤ (Dij μ r.ν 0 k (fun _ => 1)).toReal) :
    ∃ c : ℝ, 0 < c ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      c * Real.sqrt (width μ p hm) / Real.log (2+(m:ℝ))^27 ≤ costScale μ p hm := by
  let D := max |slope μ p₀| |slope μ p₁|
  have hD : 0 ≤ D := (abs_nonneg _).trans (le_max_left _ _)
  obtain ⟨C,hC,hfamily⟩ := realization_family hμ hD
  obtain ⟨b,hb,hq⟩ := hlog hC hD
  obtain ⟨c,hc,h⟩ := scale_lower_of_mass hμ hp₀ hb hC
  refine ⟨c,hc,?_⟩
  intro p hp m hm
  have hp' := hp₀.trans_le hp.1
  have hmono := (strictMonoOn_slope hμ).monotoneOn
  have hd : |slope μ p| ≤ D := abs_le.mpr ⟨
    (neg_le.mpr ((neg_le_abs _).trans (le_max_left _ _))).trans (hmono hp₀ hp' hp.1),
    (hmono hp' (hp₀.trans_le hI) hp.2).trans ((le_abs_self _).trans (le_max_right _ _))⟩
  obtain ⟨v,r,hC',hr,he⟩ := hfamily (slope μ p) hd
  rw [label_slope hμ hp'] at hr
  have hq' := hq r hC'.le (he.symm ▸ hd)
  simpa only [hr] using h r (hp.1.trans_eq hr.symm) hC'.le hq' hm

end LPP.Density
