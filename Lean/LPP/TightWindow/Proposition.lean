module

public import LPP.TightWindow.Uniform
public import LPP.TightWindow.Compact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Tightness of the actual LPP fields, p. 146 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.TightWindow
open Landscape TightGrid Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R θ B η δ ε : ℝ}
    {ω : Site → ℝ} {N : ℕ} {a z : Site} {p q : Domain} {K : Set Domain}

theorem field_tight (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (d : ℝ) :
    IsTightMeasureSet (range fun n => (fieldLaw μ (velocity μ d) α β d
      (intercept (simplex μ) d) n : Measure Field)) := by
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ε hε
  obtain ⟨δ,hδ0,hδ⟩ := ENNReal.exists_pos_sum_of_countable hε.ne' (ℕ × ℕ)
  choose A h hh hu using fun j : ℕ × ℕ => uniform hμ hα hβ d (windows.isCompact j.1)
    (show 0 < (δ j : ℝ) by exact_mod_cast hδ0 j) (tol_pos j.2)
  have hc := compact A hh
  refine ⟨_,hc,?_⟩
  rintro _ ⟨n,rfl⟩
  dsimp only
  rw [fieldLaw_eq,Measure.map_apply (continuous_interpolant ..).measurable
    hc.isClosed.measurableSet.compl]
  let F := interpolant n (velocity μ d) α β d (intercept (simplex μ) d)
  let E (j : ℕ × ℕ) := {ω | ¬Bounds (windows j.1) (A j) (h j) (tol j.2) (F ω)}
  have hsub : F ⁻¹' (family A h)ᶜ ⊆ ⋃ j, E j := by
    intro ω hω
    by_contra he
    exact hω (fun j => Classical.byContradiction fun hj => he (mem_iUnion.mpr ⟨j,hj⟩))
  refine (measure_mono hsub).trans ((measure_iUnion_le _).trans ((tsum_le_tsum ?_).trans hδ.le))
  intro j
  exact (ENNReal.toReal_le_toReal (measure_ne_top (iid μ) (E j)) ENNReal.coe_ne_top).mp
    (by rw [ENNReal.coe_toReal]; exact hu j n)

open ReportRatio (D)

theorem actual_tight (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    IsTightMeasureSet (range fun n => (actualFieldLaw μ (D μ) v n : Measure Field)) := by
  obtain ⟨hα,hβ⟩ := scales_pos hμ hv
  have h := field_tight hμ hα hβ (deriv (simplex μ) v)
  rw [Curvature.velocity_deriv_simplex hμ hv] at h
  exact h

theorem main_of_represented {airy : ProbabilityMeasure Sheet} {GUE : ProbabilityMeasure ℝ}
    (hμ : ConditionB μ) (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE)
    (hrep : ∀ v ∈ Ioo (0:ℝ) 1, RepresentedLimits airy (actualFieldLaw μ (D μ) v)) :
    MainConclusion μ hDOV.reference GUE :=
  main_of_field_inputs hμ hDOV hDV (fun _ hv => actual_tight hμ hv) hrep

end LPP.TightWindow
