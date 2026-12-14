module

public import LPP.Profile.LinearLimit
public import LPP.Profile.GeneralLimit

/-!
# Proposition 4.2, pp. 53–59

Use `Realization.variance_recurrence` for (4.7), `Realization.translation_identity`
for (4.8), and `Realization.tail_and_lift` for the mass tail and (4.9).
The constants apply to the entire family below.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped NNReal ENNReal

namespace LPP.Profile
open Stationary Shape Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v D : ℝ}

/-- A common maximal constant for the whole slope interval, with no
uniqueness assumption about contacts. -/
theorem realization_family (hμ : ConditionB μ) (hD : 0 ≤ D) :
    ∃ C : ℝ, 0 < C ∧ ∀ d : ℝ, |d| ≤ D →
      ∃ v : ℝ, ∃ r : Realization μ v, r.C = C ∧ r.p = label μ d ∧ deriv (simplex μ) v = d := by
  have hm := (strictMono_label hμ).monotone
  obtain ⟨C,hC,h⟩ := directional_field hμ (mean_lt_label hμ _) (hm (neg_le_self hD))
  refine ⟨C,hC,?_⟩
  intro d hd
  obtain ⟨h₁,h₂⟩ := abs_le.mp hd
  obtain ⟨ν,B,hν,_,hi,he,_,hl,hr,hmax⟩ := h _ ⟨hm h₁,hm h₂⟩
  have hp := mean_lt_label hμ d
  obtain ⟨v,hv⟩ := simplex_contacts_nonempty hμ hp
  have hv' := simplex_contact_interior hμ hp hv
  have hd' := deriv_simplex_contact hμ hp hv ((simplex_regular hμ).1 v hv')
  exact ⟨v,⟨label μ d,C,ν,B,hv',hp,hd'.symm,hC,hν,hi,he,
    hl.mono fun _ hs => hs v hv,hr,hr.limit hv,hmax⟩,rfl,rfl,hd'.trans (slope_label hμ d)⟩

theorem signedD_reverse (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    {i j : ℤ} (h : j ≤ i) (U : Row → ℝ) : signedD μ ν i j U = 0 := by
  have he := Dij_reverse μ ν h
  rw [Dij_one] at he
  rw [signedD, Measure.measure_univ_eq_zero.mp he, integral_zero_measure]

namespace Realization

variable (r : Realization μ v) (hμ : ConditionB μ)
    {ι : Type*} [Fintype ι] [DecidableEq ι] {T : (ι → ℝ) → ℝ}
include hμ

/-- (4.8) in the two separate sums of the paper. Repeated sites
represent the separate summands in the chain rule. -/
theorem translation_identity
    (j : ℤ) (i : ι → ℤ) (ht : ContDiff ℝ 1 T)
    (C : ι → ℝ≥0) (hb : ∀ h l, |testPartial T l h| ≤ C l)
    (hi : ∀ (u : ι → ℝ) (c : ℝ), T (fun k => u k + c) = T u) :
    M r.ν j 0 0 (fun h => T (fun l => h (i l))) -
        deriv (simplex μ) v * (∫ σ, T (fun l => H 0 σ (i l)) ∂(r.ν : Measure State)) =
      (∑ l with j < i l, signedD μ r.ν j (i l) (rowPartial i T l)) -
        ∑ l with i l < j, signedD μ r.ν (i l) j (rowPartial i T l) := by
  have hl := general_tendsto hμ r.label_gt r.law r.maximal r.constant_pos
    r.interior r.limit j i (test_lipschitz_of_partials (ht.differentiable one_ne_zero) C hb) hi
    (a := 0) (by norm_num)
  simp only [stationaryTest, add_zero, r.slope_eq] at hl

  rw [r.translation_identity_of_limits hμ (r.linear_zero hμ) j i ht C hb hi hl,
    Finset.sum_filter, Finset.sum_filter, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun l _ => ?_
  congr 1
  · split
    · rfl
    · exact signedD_reverse μ r.ν (le_of_not_gt ‹_›) _
  · split
    · rfl
    · exact signedD_reverse μ r.ν (le_of_not_gt ‹_›) _

end Realization
end LPP.Profile
