module

public import LPP.NeighborWidth.Basic
public import LPP.Nearby.SeparationBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Bilipschitz estimates for the coordinate changes on a compact interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

theorem velocity_range (hμ : ConditionB μ) (d : ℝ) : velocity μ d ∈ Ioo (0:ℝ) 1 :=
  Directional.fraction_mem (ρ_pos hμ (mean_lt_label hμ d))

theorem label_bounds (hμ : ConditionB μ) {a : ℝ} (ha : a ≤ d) (hde : d ≤ e) :
    (1-velocity μ a)*(e-d) ≤ label μ e-label μ d ∧ label μ e-label μ d ≤ e-d := by
  have hv := (strictAnti_velocity hμ).antitone ha
  have ht := sub_nonneg.mpr hde
  unfold label
  exact ⟨by linarith only [intercept_increment hμ d e,mul_le_mul_of_nonneg_right hv ht],
    by linarith only [intercept_increment hμ e d,
      mul_nonneg (velocity_range hμ e).1.le ht]⟩

theorem label_dist (hμ : ConditionB μ) (d e : ℝ) : |label μ e-label μ d| ≤ |e-d| := by
  rcases le_total d e with h | h
  · rw [abs_of_nonneg (sub_nonneg.mpr ((strictMono_label hμ).monotone h)),
      abs_of_nonneg (sub_nonneg.mpr h)]
    exact (label_bounds hμ le_rfl h).2
  rw [abs_sub_comm,abs_sub_comm e,abs_of_nonneg (sub_nonneg.mpr ((strictMono_label hμ).monotone h)),
    abs_of_nonneg (sub_nonneg.mpr h)]
  exact (label_bounds hμ le_rfl h).2

theorem M_row_upper (hμ : ConditionB μ) (ht : 0 ≤ t)
    (hm : (∫ x,x ∂μ) < label μ d - t) :
    M μ d t ≤ ρ μ (label μ d-t) - ρ μ (label μ d+t) := by
  have hp := (label_bounds hμ le_rfl (sub_le_self d ht)).2
  have hq := (label_bounds hμ le_rfl (le_add_of_nonneg_right (a:=d) ht)).2
  have hs := (strictAntiOn_ρ hμ).antitoneOn
  have ha := mean_lt_label hμ (d-t)
  have hb := mean_lt_label hμ (d+t)
  have he : label μ d-t ≤ label μ (d-t) := by linarith only [hp]
  have hf : label μ (d+t) ≤ label μ d+t := by linarith only [hq]
  have hg : label μ (d-t) ≤ label μ (d+t) :=
    (strictMono_label hμ).monotone (by linarith only [ht])
  exact (Nearby.fraction_difference (ρ_pos hμ hb).le (hs ha hb hg) le_rfl).2.trans
    (sub_le_sub (hs hm ha he) (hs hb (hb.trans_le hf) hf))

theorem M_row_lower (hμ : ConditionB μ) {a : ℝ} (ha : a ≤ d-t) (ht : 0 ≤ t) :
    let z := (1-velocity μ a)*t
    (∫ x,x ∂μ) < label μ d-z ∧
    (ρ μ (label μ d-z) - ρ μ (label μ d+z))/(ρ μ (label μ a)+1)^2 ≤ M μ d t := by
  intro z
  have hp := (label_bounds hμ ha (sub_le_self d ht)).1
  have hq := (label_bounds hμ (ha.trans (sub_le_self d ht))
    (le_add_of_nonneg_right (a:=d) ht)).1
  have hs := (strictAntiOn_ρ hμ).antitoneOn
  have hb := mean_lt_label hμ (d-t)
  have hc := mean_lt_label hμ (d+t)
  have he : label μ (d-t) ≤ label μ d-z := by unfold z; linarith only [hp]
  have hf : label μ d+z ≤ label μ (d+t) := by unfold z; linarith only [hq]
  have hg : label μ (d-t) ≤ label μ (d+t) :=
    (strictMono_label hμ).monotone (by linarith only [ht])
  have hz : 0 ≤ z := mul_nonneg (sub_nonneg.mpr (velocity_range hμ a).2.le) ht
  refine ⟨hb.trans_le he,le_trans ?_ (Nearby.fraction_difference (ρ_pos hμ hc).le
    (hs hb hc hg) (hs (mean_lt_label hμ a) hb ((strictMono_label hμ).monotone ha))).1⟩
  exact div_le_div_of_nonneg_right (sub_le_sub (hs hb (hb.trans_le he) he)
    (hs ((mean_lt_label hμ d).trans_le (le_add_of_nonneg_right hz)) hc hf)) (sq_nonneg _)

end LPP.NeighborWidth
