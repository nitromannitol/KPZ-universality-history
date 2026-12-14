module

public import LPP.ReportMarks.Resample
public import LPP.ReportMarks.Congr
public import LPP.ReportGrid.Partition
public import LPP.Priced.StripBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The report exterior and independent interior weights, p. 114 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

/-- Encode the observable weights by zeroing both the hidden box and all
layers outside the input strip. The input row remains pinned. -/
def expose (t₀ : ℤ) (D : Set Site) (z : Data) : Data :=
  (z.1,splice (layers t₀ 0 \ D) (0,z.2))

theorem measurable_expose (t₀ : ℤ) (D : Set Site) : Measurable (expose t₀ D) := by
  refine measurable_fst.prodMk (Measurable.of_eval fun a => ?_)
  by_cases ha : a ∈ layers t₀ 0 \ D
  · simp only [splice,ha,ite_true]
    exact (measurable_pi_apply a).comp measurable_snd
  simp only [splice,ha,ite_false]
  exact measurable_const

theorem measurable_fill (D : Set Site) :
    Measurable (fun z : Data × ArrayEnv => resample D z.1 z.2) := by
  refine measurable_fst.fst.prodMk (Measurable.of_eval fun a => ?_)
  by_cases ha : a ∈ D
  · simp only [splice,ha,ite_true]
    exact (measurable_pi_apply a).comp measurable_snd
  simp only [splice,ha,ite_false]
  exact (measurable_pi_apply a).comp measurable_fst.snd

variable {D S : Set Site} {t₀ : ℤ}

@[simp] theorem expose_resample (t₀ : ℤ) (D : Set Site) (z : Data) (η : ArrayEnv) :
    expose t₀ D (resample D z η) = expose t₀ D z := by
  apply Prod.ext
  · rfl
  ext a
  by_cases h : a ∈ D <;> simp [expose,resample,splice,h]

theorem same_resample (t₀ : ℤ) (D : Set Site) (z : Data) (η : ArrayEnv) :
    Same t₀ (resample D (expose t₀ D z) η) (resample D z η) := by
  refine ⟨rfl,?_⟩
  intro a ha hb
  have ht : a ∈ layers t₀ 0 := ⟨ha,hb⟩
  by_cases h : a ∈ D <;> simp [expose,resample,splice,h,ht]

theorem coarsen (h : S ⊆ D) (t₀ : ℤ) (z : Data) :
    expose t₀ D (expose t₀ S z) = expose t₀ D z := by
  apply Prod.ext
  · rfl
  ext a
  by_cases ha : a ∈ D
  · simp [expose,splice,ha]
  have hs : a ∉ S := mt (@h a) ha
  by_cases ht : a ∈ layers t₀ 0 <;> simp [expose,splice,ha,hs,ht]

theorem resample_nested (h : S ⊆ D) (z : Data) (ω η : ArrayEnv) :
    resample S (resample D z ω) η = resample D z (splice S (ω,η)) := by
  apply Prod.ext
  · rfl
  ext a
  by_cases ha : a ∈ S
  · simp [resample,splice,ha,h ha]
  simp [resample,splice,ha]

/-- The extra weights read by the finer report lie in the difference of boxes. -/
theorem refine_eq (D S : Set Site) (t₀ : ℤ) (z : Data) (η : ArrayEnv) :
    expose t₀ S (resample D z η) =
      expose t₀ S (resample (D \ S) (expose t₀ D z) η) := by
  apply Prod.ext
  · rfl
  ext a
  by_cases ha : a ∈ S
  · simp [expose,resample,splice,ha]
  by_cases hb : a ∈ D <;> by_cases ht : a ∈ layers t₀ 0 <;>
    simp [expose,resample,splice,ha,hb,ht]

end LPP.Reports
