module

public import LPP.Profile.Common
public import LPP.Profile.Proposition

/-! # The law of a stationary state depends only on the slope -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Directional Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w R : ℝ}

def Realization.field (hμ : ConditionB μ) (r : Realization μ v) :
    SlopeField μ r.C (Shape.slope μ r.p) := by
  refine ⟨r.ν,r.B,r.law,?_,?_,?_⟩ <;> rw [label_slope hμ r.label_gt]
  · exact r.represents
  · exact r.maximal
  · exact r.mean

theorem Realization.law_eq (hμ : ConditionB μ) (r : Realization μ v)
    (s : Realization μ w) (he : deriv (simplex μ) v = deriv (simplex μ) w) : r.ν = s.ν := by
  have hc : v ∈ simplexContacts μ (Shape.slope μ s.p) := by
    rw [s.slope_eq,← he]
    exact deriv_contact hμ r.interior ((simplex_regular hμ).1 v r.interior)
  have hh := r.busemann.unique (s.represents.limit hc) r.interior
  have h : (r.ν : Measure State) = (s.ν : Measure State) := by
    refine (r.field hμ).state_preserving.map_eq.symm.trans
      ((Measure.map_congr ?_).trans (s.field hμ).state_preserving.map_eq)
    filter_upwards [hh] with ω hω
    change (fun x => (r.B ω x 0,ω x)) = (fun x => (s.B ω x 0,ω x))
    rw [hω]
  exact Subtype.ext h

/-- Compact uniformity can be used for any realization even if its
recorded maximal-inequality constant was chosen much too large. -/
theorem uniform_realizations (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ V : ℝ, 0 < V ∧ ∀ {v} (r : Realization μ v), |Shape.slope μ r.p| ≤ R →
      ∃ s : Realization μ v, s.ν = r.ν ∧ s.p = r.p ∧ s.C = V := by
  obtain ⟨V,hV,hf⟩ := realization_family hμ hR
  refine ⟨V,hV,?_⟩
  intro v r hr
  obtain ⟨w,s,hs,hp,he⟩ := hf _ hr
  have hl := Realization.law_eq hμ r s (r.slope_eq.symm.trans he.symm)
  rw [label_slope hμ r.label_gt] at hp
  have hm : MaxBound μ r.p r.ν V := by
    rw [hl,← hp,← hs]
    exact s.maximal
  exact ⟨{r with C := V, constant_pos := hV, maximal := hm},rfl,rfl,rfl⟩

end LPP.Profile
