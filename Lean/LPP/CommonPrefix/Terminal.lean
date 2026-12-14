module

public import LPP.CommonPrefix.Result
public import LPP.TerminalRoute.Scalar
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Equation (10.5) supplies the terminal decision for a fixed filling -/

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
variable {r : Targets.Frame} {z' : Data} {V : View} {L : Bool → ℤ → ℝ}
    {ZF ZG z₀ ℓ : ℝ}

theorem decision_of_two
    (h : TerminalRoute.Two p r μ o z z' V.t₀ P₀ ZF ZG V.k z₀ ℓ)
    (hl : TerminalRoute.Lists p μ o z' V.t₀ P₀ L) (hb : V.bin = Ico z₀ (z₀+ℓ)) :
    p.Decision μ o z' V P₀ (ℓ/p.f.A) (TerminalRoute.q p r z V.k z₀ L z'.2) := by
  refine ⟨by rw [hb]; exact (h.bin hl).1,?_⟩
  intro hm
  rw [hb] at hm
  have ht := h.left.times
  have ht' : V.t₀ ≤ 0 := by omega
  obtain ⟨π,hπ,h₁⟩ := exists_tight (μ := μ) (o := o) (z := z') le_rfl ht' 0
  obtain ⟨τ,hτ,h₂⟩ := exists_tight (μ := μ) (o := o) (z := z') le_rfl ht' V.k
  obtain ⟨h₃,h₄⟩ := h.strict hl hm hπ h₁ hτ h₂
  refine ⟨fun i => if i then τ else π,?_⟩
  intro i
  cases i
  · exact ⟨hπ,h₁,TerminalRoute.Uses.start (e := false) h₃ h.left.size⟩
  exact ⟨hτ,h₂,TerminalRoute.Uses.start (e := true) h₄ h.right.size⟩

end Plan
end LPP.CommonPrefix
