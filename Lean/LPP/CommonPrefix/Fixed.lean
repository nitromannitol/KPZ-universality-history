module

public import LPP.CommonPrefix.Sample
public import LPP.CommonPrefix.Lists
public import LPP.TerminalRoute.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The full terminal decision for a fixed common prefix and hidden filling -/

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

open Refinements (View Reference)
open ReportMarks (resample measurable_resample)
open TerminalRoute (fresh freshQ Refill)
variable {zₘ z' : Data} {V : View} {g : Grid} {d : Cell}
    {P₀' z₀ ℓ : ℝ} {r : Targets.Frame} {η : ArrayEnv}

open RewardTrial (test)

theorem Stable.compared (h : p.Stable μ z t₀ P₀ ω) (hg : p.f.g.Principal)
    (h' : p.Prepared μ V P₀' ω)
    (hₘ : TerminalRoute.Old (p.move V.c) r μ o zₘ V.t₀ P₀' V.k z₀ ℓ)
    (hz : Replacement p.f.g V.c V.z zₘ) (hb : V.bin = Ico z₀ (z₀+ℓ))
    (he : EqOn ω ξ p.f.smallᶜ)
    (hu : UniqueData μ V.t₀ (p.sample V ξ η))
    (hw : η ∈ test (fresh (p.move V.c)) V.z.2 r.S) :
    p.Compared (p.move V.c) μ (p.offset V.c) (p.source z ξ)
      (p.sample V ξ η) t₀ V P₀ P₀' (ℓ/p.f.A)
        (freshQ (p.move V.c) r V.z V.k z₀ (p.prices μ z t₀ P₀ V ω)
          (fresh (p.move V.c)) V.z.2 η) := by
  have h₁ := h.full.ordinary.tested.size
  have h₂ := hₘ.size.early.times.2.2.2.2.2.2.2
  refine (h ξ he).compare (h' ξ he η) (h₁.sample_same hg z V ξ η) hu
    (h₂.trans hₘ.past).le ?_
  intro a ha
  have hr : Refill (p.move V.c) V.z (p.sample V ξ η) η :=
    Refill.assemble (p.move V.c) V.z (p.offset V.c) ξ η
  have ht := h' ξ he η a ha
  exact hₘ.decision hz hr ht hw (h.full.prices hg he ht) hb

end Plan
end LPP.CommonPrefix
