module

public import LPP.Reports.Refinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The increasing report σ-fields of §9.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

/-- First coordinate true means flagged. The site label is discarded after
locating the cell, even on unflagged outcomes. -/
abbrev Raw := (Bool × Site × ℤ) × Data
abbrev Report := (Bool × Cell × ℤ) × Data

def observe (t₀ : ℤ) (g : Grid) (z : Raw) : Report :=
  if z.1.1 then ((true,0,0),expose t₀ ∅ z.2)
  else ((false,g.locate z.1.2.1,z.1.2.2),expose t₀ (g.box (g.locate z.1.2.1)) z.2)

def forget (t₀ : ℤ) (p g : Grid) (z : Report) : Report :=
  if z.1.1 then z
  else ((false,g.ancestor p z.1.2.1,z.1.2.2),
    expose t₀ (p.box (g.ancestor p z.1.2.1)) z.2)

theorem measurable_observe (t₀ : ℤ) (g : Grid) : Measurable (observe t₀ g) := by
  apply measurable_from_prod_countable_right
  rintro ⟨b,o,i⟩
  cases b <;> simp only [observe,Bool.false_eq_true,↓reduceIte] <;>
    exact measurable_const.prodMk (measurable_expose _ _)

theorem measurable_forget (t₀ : ℤ) (p g : Grid) : Measurable (forget t₀ p g) := by
  apply measurable_from_prod_countable_right
  rintro ⟨b,c,i⟩
  cases b <;> simp only [forget,Bool.false_eq_true,↓reduceIte]
  · exact measurable_const.prodMk (measurable_expose _ _)
  exact measurable_const.prodMk measurable_id

variable {p g : Grid} {Ω : Type*}

theorem forget_observe (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (t₀ : ℤ) (z : Raw) : forget t₀ p g (observe t₀ g z) = observe t₀ p z := by
  rcases z with ⟨⟨b,o,i⟩,y⟩
  cases b
  · simp [observe,forget,hn.toRefines.locate hg hp,coarsen (hn.box_locate hg hp o)]
  rfl

abbrev information (t₀ : ℤ) (w : Ω → Raw) (g : Grid) : MeasurableSpace Ω :=
  MeasurableSpace.comap (observe t₀ g ∘ w) inferInstance

theorem information_mono (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (t₀ : ℤ) (w : Ω → Raw) : information t₀ w p ≤ information t₀ w g := by
  have he : observe t₀ p ∘ w = forget t₀ p g ∘ (observe t₀ g ∘ w) :=
    funext fun _ => (forget_observe hn hg hp _ _).symm
  unfold information
  rw [he,← MeasurableSpace.comap_comp]
  exact MeasurableSpace.comap_mono (measurable_iff_comap_le.mp (measurable_forget ..))

theorem information_le [MeasurableSpace Ω] {w : Ω → Raw} (hw : Measurable w)
    (t₀ : ℤ) (g : Grid) : information t₀ w g ≤ ‹MeasurableSpace Ω› :=
  measurable_iff_comap_le.mp ((measurable_observe ..).comp hw)

end LPP.Reports
