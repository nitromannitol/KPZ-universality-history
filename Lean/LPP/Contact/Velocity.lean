module

public import LPP.Contact.Basic
public import LPP.Directional.CostShape
public import LPP.Directional.BracketContacts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Direction of a supporting plane and the intercept secants, (6.23), p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Contact
open Directional Shape Landscape
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p d e : ℝ}

/-- The contact direction in simplex coordinates, parametrized by d. -/
def velocity (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) : ℝ :=
  fraction (ρ μ (label μ d))

variable (hμ : ConditionB μ)
include hμ

theorem strictAntiOn_ρ : StrictAntiOn (ρ μ) (Ioi (∫ x, x ∂μ)) := by
  intro p hp q hq hpq
  exact ordered_contacts hμ hp hpq _ (ρ_mem hμ hp) _ (ρ_mem hμ hq)

theorem velocity_mem (d : ℝ) : velocity μ d ∈ simplexContacts μ d := by
  have hp := mean_lt_label hμ d
  have hr := ρ_mem hμ hp
  have h := (fraction_contact_iff hμ hp hr.1).mpr hr
  rw [slope_label hμ] at h
  exact h

theorem strictAnti_velocity : StrictAnti (velocity μ) := by
  intro d e hde
  exact fraction_strict (ρ_pos hμ (mean_lt_label hμ e)).le
    (strictAntiOn_ρ hμ (mean_lt_label hμ d) (mean_lt_label hμ e) (strictMono_label hμ hde))

theorem intercept_increment (d e : ℝ) :
    -velocity μ d * (e-d) ≤ intercept (simplex μ) e - intercept (simplex μ) d := by
  have hv := velocity_mem hμ d
  have h : simplex μ (velocity μ d) - e*velocity μ d ≤ intercept (simplex μ) e :=
    (intercept_max hμ e).2 ⟨_,hv.1,rfl⟩
  linarith only [hv.2,h]

theorem intercept_secant (hne : e ≠ d) :
    _root_.slope (intercept (simplex μ)) d e ∈
      Icc (min (-velocity μ d) (-velocity μ e)) (max (-velocity μ d) (-velocity μ e)) := by
  rw [slope_def_field]
  have ha := intercept_increment hμ d e
  have hb := intercept_increment hμ e d
  rcases lt_or_gt_of_ne hne with h|h
  · have h' := sub_neg.mpr h
    refine ⟨le_trans (min_le_right ..) ((le_div_iff_of_neg h').mpr ?_),
      le_trans ((div_le_iff_of_neg h').mpr ?_) (le_max_left ..)⟩
    · linarith only [hb]
    · exact ha
  · have h' := sub_pos.mpr h
    refine ⟨le_trans (min_le_left ..) ((le_div_iff₀ h').mpr ha),
      le_trans ((div_le_iff₀ h').mpr ?_) (le_max_right ..)⟩
    linarith only [hb]

end LPP.Contact
