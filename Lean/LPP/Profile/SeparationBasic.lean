module

public import LPP.Directional.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Uniform interior localization for approximate contacts, pp. 56–57

For slopes in a compact interval, compare the shape with supporting lines
of slopes one unit above and below the interval. The contacts of those
two lines are interior, giving a common positive margin for every
sufficiently accurate approximate contact.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Shape Landscape Directional

/-- Height of the supporting line of slope `e` above the simplex section. -/
def slopeGap (μ : Measure ℝ) [IsProbabilityMeasure μ] (e v : ℝ) : ℝ :=
  intercept (simplex μ) e + e * v - simplex μ v

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {e v u : ℝ}

theorem simplex_le_support (hμ : ConditionB μ) (e : ℝ) (hv : v ∈ Icc (0 : ℝ) 1) :
    simplex μ v - e * v ≤ intercept (simplex μ) e :=
  (intercept_max hμ e).2 ⟨v, hv, rfl⟩

theorem slopeGap_nonneg (hμ : ConditionB μ) (e : ℝ) (hv : v ∈ Icc (0 : ℝ) 1) :
    0 ≤ slopeGap μ e v := by
  unfold slopeGap
  linarith only [simplex_le_support hμ e hv]

theorem slopeGap_contact_bound (hμ : ConditionB μ) (e : ℝ)
    (hv : v ∈ Icc (0 : ℝ) 1) {d : ℝ} (hu : u ∈ simplexContacts μ d) :
    (d - e) * (u - v) ≤ slopeGap μ e v := by
  have h := simplex_le_support hμ d hv
  rw [← hu.2] at h
  unfold slopeGap
  linarith only [h, simplex_le_support hμ e hu.1]

theorem slopeGap_deriv_bound (hμ : ConditionB μ) (e : ℝ)
    (hv : v ∈ Icc (0 : ℝ) 1) (hu : u ∈ Ioo (0 : ℝ) 1) :
    (deriv (simplex μ) u - e) * (u - v) ≤ slopeGap μ e v :=
  slopeGap_contact_bound hμ e hv (deriv_contact hμ hu ((simplex_regular hμ).1 u hu))

theorem interior_contact (hμ : ConditionB μ) (d : ℝ) :
    ∃ u ∈ Ioo (0 : ℝ) 1, u ∈ simplexContacts μ d := by
  obtain ⟨u, hu⟩ := simplex_contacts_nonempty hμ (mean_lt_label hμ d)
  exact ⟨u, simplex_contact_interior hμ (mean_lt_label hμ d) hu,
    by rwa [slope_label hμ] at hu⟩

/-- The smaller compact window leaves a margin of `δ` for comparing derivatives
on `[δ,1-δ]`. The threshold works even at coinciding endpoint slopes. -/
theorem slopeGap_interior (hμ : ConditionB μ) (e₀ e₁ : ℝ) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 / 4 ∧ ∀ e ∈ Icc e₀ e₁, ∀ v ∈ Icc (0 : ℝ) 1,
      slopeGap μ e v ≤ δ → v ∈ Icc (2 * δ) (1 - 2 * δ) := by
  obtain ⟨l, hl, hL⟩ := interior_contact hμ (e₁ + 1)
  obtain ⟨r, hr, hR⟩ := interior_contact hμ (e₀ - 1)
  let δ := min (1 / 4) (min (l / 3) ((1 - r) / 3))
  have hl' := hl.1
  have hr' := sub_pos.mpr hr.2
  have hδ : 0 < δ := by unfold δ; positivity
  have hδl : δ ≤ l / 3 := (min_le_right _ _).trans (min_le_left _ _)
  have hδr : δ ≤ (1 - r) / 3 := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨δ, hδ, min_le_left _ _, ?_⟩
  intro e he v hv hg
  constructor
  · rcases le_total v l with h | h
    · have hm := mul_nonneg (sub_nonneg.mpr he.2) (sub_nonneg.mpr h)
      linarith only [hδl, hm, (slopeGap_contact_bound hμ e hv hL).trans hg]
    · linarith only [hδ, hδl, h]
  · rcases le_total r v with h | h
    · have hm := mul_nonneg (sub_nonneg.mpr he.1) (sub_nonneg.mpr h)
      linarith only [hδr, hm, (slopeGap_contact_bound hμ e hv hR).trans hg]
    · linarith only [hδ, hδr, h]

end LPP.Profile
