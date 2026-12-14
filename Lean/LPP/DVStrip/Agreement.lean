module

public import LPP.DVStrip.Event

/-! # Simultaneous agreement at all starts of the inner half of the strip -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

theorem value_eq (hω : Stays (strip N (1/2) 1 h r y) ω a b)
    (hη : Stays (strip N (1/2) 1 h r y) η a b)
    (he : EqOn ω η (strip N (1/2) 1 h r y)) :
    value N 2 0 2 ω a b = value N 2 0 2 η a b := by
  by_cases hf : layer a < layer b ∧ Communicate (layer a) (layer b) a.1 b.1
  · have ha : a ≤ b := by simpa only [site_layer] using site_le_site_iff.mpr hf.2
    exact value_eq_of_stays ha hf.1 hω hη he
  unfold Communicate at hf
  simp only [value,Landscape.grid,dite_eq_right hf]

theorem agreement (hh : 0 < h) (hr : 1 ≤ r) (y : ℝ) :
    ∀ᶠ N : ℕ in atTop, ∀ ω ∈ (bad N h r y)ᶜ, ∀ η ∈ (bad N h r y)ᶜ,
      EqOn ω η (strip N (1/2) 1 h r y) → agree N (1/2) 2 1 0 2 h r y ω η := by
  filter_upwards [eventually_gt_atTop 0,endpoints_in_strip hh hr y] with N hN he
  intro ω hω η hη hag x hx
  exact value_eq (stays_of_not_bad hN hh hω hx rfl (he.2 x hx) he.1)
    (stays_of_not_bad hN hh hη hx rfl (he.2 x hx) he.1) hag

end LPP.DVStrip
