module

public import LPP.Record.EntranceSum
public import LPP.Slab.Localization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Lower tails of the sum of the recovered slab scores, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Record
open Stationary Directional LowerTail Shape Tube Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ C : ℝ} {H : ℤ}

/-- The one-sided estimate on the upper profile controls just the part
subtracted in the expression for the sum of scores. -/
theorem loss_of_localized {s : State} (hs : DirectedState μ p s) (hH : 0 < H)
    (q : ℕ) (j : ℤ) {ρ B b z A : ℝ} {w : ℕ} (hw : 0 < w) (hA : 0 < A)
    (hz : 1 ≤ z) (hB : 0 ≤ B) (hj : |(j:ℝ) - ((q:ℤ)*H:ℤ) * ρ| ≤ B*w)
    (hl : Localized p b ρ ((q:ℤ)*H) j A w z s)
    (ht : ∀ y : ℤ, centered p b (y,(q:ℤ)*H) (j,(q:ℤ)*H) s / A -
      1 * |(y:ℝ)-j| / w ≤ z) :
    (∑ l ∈ Finset.range q, R p b hH l s)⁻ / ((3+B)*A) ≤ z := by
  have hw' : 0 < (w : ℝ) := Nat.cast_pos.mpr hw
  obtain ⟨he,hlt⟩ := K_first hs hH q
  have hk := hl.2 _ (recovering_selected hs) rfl _ hlt
  rw [he] at hk
  have hd : |(K H q s : ℝ) - j| / w ≤ z + B := by
    have he' := abs_sub_le ((K H q s):ℝ) (ρ * ((q:ℤ)*H:ℤ)) (j:ℝ)
    rw [abs_sub_comm (ρ * ((q:ℤ)*H:ℤ)) (j:ℝ),mul_comm ρ] at he'
    rw [mul_comm ρ] at hk
    rw [div_le_iff₀ hw',add_mul]
    exact he'.trans (add_le_add ((div_le_iff₀ hw').mp hk) hj)
  have hu := ht (K H q s)
  rw [one_mul] at hu
  have hb := (div_le_iff₀ hA).mp
    (show centered p b (K H q s,(q:ℤ)*H) (j,(q:ℤ)*H) s / A ≤ z + (z+B) from
     (sub_le_iff_le_add.mp hu).trans (add_le_add le_rfl hd))
  have ha := (abs_le.mp ((div_le_iff₀ hA).mp hl.1)).1
  rw [sum_R hs hH b q j,negPart_def,div_le_iff₀ (by positivity),sup_le_iff]
  have hh := mul_le_mul_of_nonneg_right (le_mul_of_one_le_left hB hz) hA.le
  exact ⟨by linarith only [ha,hb,hh], by positivity⟩

theorem sum_R_loss_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) :
    ∃ K D c χ : ℝ, 0 < K ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {H : ℤ} (hH : 0 < H) (q : ℕ) (hT : 0 < (q:ℤ)*H), ∀ z : ℝ, 1 ≤ z →
        (ν : Measure State).real {s | z <
          (∑ l ∈ Finset.range q, R p (price μ p) hH l s)⁻ / (K * costScale μ p hT)} ≤
            D * exp (-c * z^χ) := by
  obtain ⟨B,_,_,hB,_,_,ht⟩ := contact_estimates hμ hp₀ hI
  obtain ⟨D,c,χ,hD,hc,hχ,hl⟩ := localization_firstMin hμ hp₀ hI hC
  obtain ⟨E,d,ξ,hE,hd,hξ,hs⟩ := shell_tail hμ hp₀ hI hC zero_lt_one
  refine ⟨3+B,D+E,min c d,min χ ξ,by positivity,by positivity,by positivity,
    by positivity,?_⟩
  intro p hp ν hν hdir hmax H hH q hT z hz
  have hp' := hp₀.trans_le hp.1
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  let j := (firstMin μ p hT : ℤ)
  have hj : |(j:ℝ) - ((q:ℤ)*H:ℤ) * ρ| ≤ B * width μ p hT := by
    simpa only [j,Int.cast_natCast,width] using ((ht p hp hT le_rfl).2.2 ρ hρ).1
  have h₁ := hl p hp hν hdir hmax hT ρ hρ z hz
  have h₂ := hs p hp hν hdir hmax hT j z hz
  rw [add_mul D E]
  refine (le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_))
    (measureReal_union_le _ _)).trans (add_le_add (h₁.trans ?_) (h₂.trans ?_))
  · filter_upwards [hdir] with s hs'
    intro hbad
    by_contra he
    obtain ⟨hl',hs''⟩ := not_or.mp he
    exact (not_lt.mpr (loss_of_localized hs' hH q j
      (widthAt_pos hμ hp' le_rfl) (costScale_pos hμ hp' hT) hz hB.le hj
      (not_not.mp hl') (fun y => le_of_not_gt fun hy => hs'' ⟨y,hy⟩))) hbad
  · exact mul_le_mul_of_nonneg_left
      (exp_power_mono (by positivity) (min_le_left ..) (min_le_left ..) hz) hD.le
  · exact mul_le_mul_of_nonneg_left
      (exp_power_mono (by positivity) (min_le_right ..) (min_le_right ..) hz) hE.le

end LPP.Record
