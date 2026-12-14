module

public import LPP.CommonPrefix.Family
public import LPP.CommonPrefix.Terminal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Common relative lists for all options and all hidden fillings -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes
namespace Plan
variable {p : Plan}

open ReportMarks (Data)
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

open Refinements (View)
variable {p' : Plan} {w : Site} {z' : Data} {o' : Option Site}
    {P₀' δ q : ℝ} {V : View} {Z : ArrayEnv → Data} {t₀' : ℤ}

/-- The output lists are evaluated using the ordinary reference filling.
Only values on the two cut windows are read by the terminal route. -/
def lists (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) (P₀ : ℝ) (w : Site) (z : Data) :=
  fun i n => p.rel μ none z t₀ P₀ i (n-w.1)

theorem measurable_lists (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) (P₀ : ℝ) (w : Site) :
    Measurable (p.lists μ t₀ P₀ w) := by
  exact Measurable.of_eval fun _ => Measurable.of_eval fun _ =>
    (p.measurable_height μ none t₀ P₀ _).sub (p.measurable_height μ none t₀ P₀ _)

theorem Ready.lists (h : p.Ready μ none z t₀ P₀) (h' : p'.Ready μ o' z' t₀' P₀')
    (ha : p.Aligned p' w) (hω : p.Same w z.2 z'.2 p.t₃ p.s₁)
    (hl : p.LastFlat μ z.2) :
    TerminalRoute.Lists p' μ o' z' t₀' P₀' (p.lists μ t₀ P₀ w z) := by
  intro e n hn
  obtain ⟨A,B,hm⟩ := hl e
  have h₁ := h.tested.size
  have hs := h₁.times
  have hm' := hm.relocate h₁ h'.tested.size ha ha.t₃ ha.s₁ hω h.tested.last h'.tested.last
    (by simpa using h.room) (by simpa using h'.room) (h₁.side_le e) (by omega)
    (fun _ _ hi hj => h.links.last e _ _ (layer_site ..) (layer_site ..) hi hj)
  have hn' : p.cut p.s₁ (p.side e) (n-w.1) := by
    rw [← ha.cut,sub_add_cancel,← ha.s₁,← ha.sides]
    exact hn
  rw [← ha.sides] at hm'
  rw [Plan.lists,h.rel_eq hm hn',h'.rel_eq hm' hn,ha.reference,add_sub_cancel_right]

end Plan
end LPP.CommonPrefix
