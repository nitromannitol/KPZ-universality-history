module

public import LPP.PrefixTests.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A visible event with positive conditional mass in the hidden rectangle -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {U D : Set Site} {E : Set ArrayEnv}
    {ω ξ : ArrayEnv}

def visible (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site) (E : Set ArrayEnv) :=
  {ω | 0 < iid μ (test U ω E)}

theorem outside (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site)
    (he : MeasurableSet E) : Outside U (visible μ U E) := by
  have hm : Measurable fun ω => iid μ (test U ω E) :=
    measurable_measure_prodMk_left (he.preimage (splice_preserving μ U).measurable)
  refine ⟨measurableSet_lt measurable_const hm,?_⟩
  intro ω ξ h
  have heq : test U ω E = test U ξ E := by
    ext η
    change splice U (ω,η) ∈ E ↔ splice U (ξ,η) ∈ E
    have h' : splice U (ω,η) = splice U (ξ,η) := by
      ext v
      by_cases hv : v ∈ U <;> simp [splice,hv,h]
    rw [h']
  change 0 < iid μ (test U ω E) ↔ 0 < iid μ (test U ξ E)
  rw [heq]

theorem full_visible (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site)
    (he : MeasurableSet E) : ∀ᵐ ω ∂iid μ, ω ∈ E → ω ∈ visible μ U E := by
  have h := outside μ U he
  have hc : Outside U (visible μ U E)ᶜ :=
    ⟨h.1.compl,fun ω ξ h' => not_congr (h.2 ω ξ h')⟩
  have hz := splice_le (μ:=μ) (B:=0) hc he (fun _ hw => le_of_not_gt hw)
  rw [zero_mul] at hz
  have ha := ae_iff.mpr (show iid μ {ω | ¬ω ∉ (visible μ U E)ᶜ ∩ E} = 0 from by
    simpa only [not_not, ofPred_mem_eq] using le_antisymm hz zero_le)
  filter_upwards [ha] with ω hw ho
  exact of_not_not fun hh => hw ⟨hh,ho⟩

theorem visible_refill (he : MeasurableSet E) (hd : D ⊆ U)
    (hw : ω ∈ visible μ U E) (ξ : ArrayEnv) :
    splice D (ω,ξ) ∈ visible μ U E :=
  ((outside μ U he).2 _ _ fun _ ha => (ite_eq_right (mt (@hd _) ha)).symm).mp hw

theorem completion (hw : ω ∈ visible μ U E) :
    ∃ ξ ∈ E, ∀ a ∉ U, ξ a = ω a := by
  obtain ⟨ξ,hξ⟩ := nonempty_of_measure_ne_zero
    (show iid μ (test U ω E) ≠ 0 from (ne_of_lt hw).symm)
  exact ⟨splice U (ω,ξ),hξ,fun a ha => ite_eq_right ha⟩

end LPP.PrefixTests
