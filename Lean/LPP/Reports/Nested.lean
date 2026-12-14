module

public import LPP.Reports.Payoff
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Integrating over a refinement with the coarse report fixed, (9.8) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p g : Grid} {c d : Cell}
    {D S : Set Site} {F T : Data → ℝ≥0∞} {I : Set ℝ} {t₀ : ℤ}

/-- Keep the test outside the child box and integrate over exactly
the new weights between the two boundaries. -/
theorem nested_test (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (h : S ⊆ D) (hf : Measurable F) (ht : Measurable T)
    (hl : ∀ z z', Same t₀ z z' → F z = F z') (z : Data) :
    mass μ D (fun y => T (expose t₀ S y)*F y) z =
      ∫⁻ η, let y := expose t₀ S (resample (D \ S) (expose t₀ D z) η)
            T y * mass μ S F y ∂iid μ := by
  have hm : Measurable (fun y => T (expose t₀ S y)*F y) :=
    (ht.comp (measurable_expose t₀ S)).mul hf
  rw [nested μ h hm]
  refine lintegral_congr fun η => ?_
  dsimp only
  rw [mass_test μ _ _ _ _ hf,← refine_eq D S,mass_expose μ S hl]

theorem child_box (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hd : d ∈ g.descendants p c) : g.box d ⊆ p.box c := by
  rw [← (hn.toRefines.mem_descendants hg hp).mp hd]
  exact hn.box_subset hg hp d

theorem child_inside (hn : g.Refines p) (hg : g.Valid) (hp : p.Valid)
    (hd : d ∈ g.descendants p c) (hc : Inside t₀ p c) : Inside t₀ g d := by
  intro o ho
  apply hc
  rw [← hn.partition hg hp c]
  exact Finset.mem_biUnion.mpr ⟨d,hd,ho⟩

def finer (t₀ : ℤ) (p g : Grid) (c d : Cell) (z : Data) (η : ArrayEnv) :=
  expose t₀ (g.box d) (resample (p.box c \ g.box d) (expose t₀ (p.box c) z) η)

theorem measurable_finer (t₀ : ℤ) (p g : Grid) (c d : Cell) (z : Data) :
    Measurable (finer t₀ p g c d z) :=
  (measurable_expose t₀ _).comp (measurable_resample ..)

theorem finer_exposes (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hd : d ∈ g.descendants p c) (t₀ : ℤ) (z : Data) (η : ArrayEnv) :
    expose t₀ (p.box c) (finer t₀ p g c d z η) = expose t₀ (p.box c) z := by
  unfold finer
  rw [← refine_eq,coarsen (child_box hn hg hp hd),expose_resample]

end LPP.Reports
