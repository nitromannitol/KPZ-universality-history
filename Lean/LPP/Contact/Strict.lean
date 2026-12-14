module

public import LPP.Contact.Velocity
public import LPP.Contact.Unique
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Inverse derivative and strict concavity of the two sections, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Contact
open Directional Shape Landscape
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p x : ℝ}
  (hμ : ConditionB μ)
include hμ

theorem deriv_ρ (hp : (∫ t, t ∂μ) < p) : deriv (crossSection μ) (ρ μ p) = p :=
  ((mem_contacts_iff_deriv hμ (sublevel_estimates hμ) hp).mp (ρ_mem hμ hp)).2

theorem ρ_deriv (hx : 0 < x) : ρ μ (deriv (crossSection μ) x) = x :=
  (eq_ρ hμ (mean_lt_deriv_crossSection hμ (sublevel_estimates hμ) hx)
    ((deriv_crossSection_supports hμ (sublevel_estimates hμ) hx).contact hx.le)).symm

theorem strictAntiOn_deriv_crossSection : StrictAntiOn (deriv (crossSection μ)) (Ioi 0) := by
  intro x hx y hy hxy
  by_contra! h
  have h' := (strictAntiOn_ρ hμ).antitoneOn
    (mean_lt_deriv_crossSection hμ (sublevel_estimates hμ) hx)
    (mean_lt_deriv_crossSection hμ (sublevel_estimates hμ) hy) h
  rw [ρ_deriv hμ hx,ρ_deriv hμ hy] at h'
  exact hxy.not_ge h'

theorem strictConcaveOn_crossSection : StrictConcaveOn ℝ (Ici 0) (crossSection μ) := by
  apply StrictAntiOn.strictConcaveOn_of_deriv (convex_Ici _) (continuousOn_crossSection hμ)
  rw [interior_Ici]
  exact strictAntiOn_deriv_crossSection hμ

theorem strictAntiOn_deriv_simplex : StrictAntiOn (deriv (simplex μ)) (Ioo 0 1) := by
  intro x hx y hy hxy
  have hs : SublevelLower μ := sublevel_estimates hμ
  rw [deriv_simplex hμ hs hx,deriv_simplex hμ hs hy]
  have hx' := div_pos hx.1 (sub_pos.mpr hx.2)
  have hy' := div_pos hy.1 (sub_pos.mpr hy.2)
  apply strictMonoOn_slope hμ (mean_lt_deriv_crossSection hμ hs hy')
    (mean_lt_deriv_crossSection hμ hs hx')
  apply strictAntiOn_deriv_crossSection hμ hx' hy'
  rw [div_lt_div_iff₀ (sub_pos.mpr hx.2) (sub_pos.mpr hy.2)]
  linarith only [hxy]

theorem strictConcaveOn_simplex : StrictConcaveOn ℝ (Icc 0 1) (simplex μ) := by
  apply StrictAntiOn.strictConcaveOn_of_deriv (convex_Icc _ _) (continuousOn_simplex hμ)
  rw [interior_Icc]
  exact strictAntiOn_deriv_simplex hμ

theorem simplexContacts_eq (d : ℝ) : simplexContacts μ d = {velocity μ d} := by
  have h := simplex_contacts_image hμ (mean_lt_label hμ d)
  rw [slope_label hμ,contacts_eq hμ (mean_lt_label hμ d),image_singleton] at h
  exact h

end LPP.Contact
