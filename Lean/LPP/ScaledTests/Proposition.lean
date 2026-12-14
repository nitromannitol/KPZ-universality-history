module

public import LPP.ScaledTests.Finite
public import LPP.BarrierLength.Estimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The one-step comparison for positive durations, p. 168 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ScaledTests
open Landscape ParabolicBox Evolution HeightChange TwoSided BarrierLength

variable {W P Q : ProbabilityMeasure Curve} {ν τ M : ProbabilityMeasure Landscape.Field}
    {δ ε r c u v t : ℝ} {l g : Curve}

theorem lengths :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, lo δ < hi δ ∧ hi δ - lo δ ≤ δ^(-12:ℝ) ∧
      ((sites δ).card:ℝ) ≤ δ^(-12:ℝ) ∧ ∀ x ∈ sites δ, x ∈ Icc (lo δ) (hi δ) := by
  filter_upwards [radius_eventually,net_info,
    radius_small (by norm_num : (0:ℝ) < 12-2/3) (by norm_num : (0:ℝ) < 1/2) 1]
    with δ hd hn he
  obtain ⟨hd,_,hr,hρ,_⟩ := hd
  refine ⟨(div_lt_div_iff_of_pos_right (sq_pos_of_pos hρ)).mpr (by linarith),
    ?_,(Nat.cast_le.mpr Finset.card_image_le).trans hn.2.2,sites_sub hρ hn.2.1⟩
  unfold hi lo
  rw [← sub_div,div_le_iff₀ (sq_pos_of_pos hρ),rho,← Real.rpow_mul_natCast hd.le,
    ← Real.rpow_add hd]
  rw [pow_one] at he
  rw [show (-12:ℝ)+(1/3)*(↑(2:ℕ)) = -(12-2/3) by norm_num]
  linarith only [he]

theorem compare_check (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ)
    (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ l g : Curve, Apart δ l g → coarse δ l → coarse δ g →
      ∀ c : ℝ, |(WK W ν).real (check δ l g c) - (WK W τ).real (check δ l g c)| ≤ δ^N := by
  filter_upwards [radius_eventually,lengths,lemma14_3 hW ht hu (by norm_num : (0:ℝ) ≤ 12) N]
    with δ hd hn he
  intro l g ha hl hg c
  obtain ⟨hd,_,_,hr,_⟩ := hd
  obtain ⟨hab,hb,hO,hs⟩ := hn
  rw [measureReal_def,measureReal_def,check_prob hW ht.t3 hd,check_prob hW hu.t3 hd]
  refine he hd hab hb hO hs (L:=zoom (rho δ) l) (U:=zoom (rho δ) g) ?_ ?_ (c/rho δ)
  · intro x hx
    linarith only [show 20*(r0 δ/2) ≤ _ from gap hr ha x hx]
  intro x hx y hy hxy
  have hu : |x-y| ≤ 8*size δ := by unfold size; linarith
  simpa only [size,mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)] using
    And.intro (osc hr hl hx hy hu) (osc hr hg hx hy hu)

theorem replacement (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ)
    (hP : Cylinder.Admissible W P) (hQ : Cylinder.Admissible W Q) (htime : 0 < t) :
    Replacement.Estimate W ν τ (Cylinder.test P) (ProfileMeasure.R (Cylinder.test Q)) t := by
  apply BarrierLength.estimate hW hP hQ hu.t2 ht.t2 hu.t3 ht.t3 htime
  filter_upwards [compare_check hW ht hu 3,self_mem_nhdsWithin] with δ he hd
  intro u _ v _ z hz c _
  have h := he _ _ hz.1 hz.2.1 hz.2.2 c
  rw [Real.rpow_ofNat] at h
  change 0 < δ at hd
  obtain ⟨hl,hr⟩ := abs_le.mp h
  have hx (M : ProbabilityMeasure Landscape.Field) :=
    ofReal_measureReal (measure_ne_top (WK W M) (check δ (L u z) (U v z) c))
  unfold Replacement.Close
  rw [← hx ν,← hx τ,← ENNReal.ofReal_add measureReal_nonneg (by positivity),
    ← ENNReal.ofReal_add measureReal_nonneg (by positivity)]
  exact ⟨ENNReal.ofReal_le_ofReal (by linarith),ENNReal.ofReal_le_ofReal (by linarith)⟩

end LPP.ScaledTests
