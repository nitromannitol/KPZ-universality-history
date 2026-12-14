module

public import LPP.CommonPrefix.Sample
public import LPP.CommonPrefix.Lists
public import LPP.TerminalRoute.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Fubini for uniqueness after full and hidden resampling -/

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

variable [IsProbabilityMeasure μ]

def Clean (p : Plan) (μ : Measure ℝ) [IsProbabilityMeasure μ] (V : View)
    (g : Grid) (ω : ArrayEnv) :=
  ∀ᵐ η ∂iid μ, UniqueData μ V.t₀ (p.sample V ω η) ∧
    ∀ d : Cell, g.box (d+g.locate (p.offset V.c)) ⊆ p.f.g.box V.c →
      ∀ᵐ ξ ∂iid μ, UniqueData μ V.t₀
        (resample (g.box (d+g.locate (p.offset V.c))) (p.sample V ω η)
          (translate (-(p.offset V.c)) ξ))

theorem clean_ae (p : Plan) (g : Grid) (h : typical μ V.t₀ (p.f.g.box V.c) V.z) :
    ∀ᵐ ω ∂iid μ, p.Clean μ V g ω := by
  have hp := Reference.assemble_preserving μ (p.offset V.c) (fresh (p.move V.c))
  have hh := (iid_translate μ (-(p.offset V.c))).quasiMeasurePreserving
  have hout : ∀ᵐ ω ∂iid μ, UniqueData μ V.t₀ (resample (p.f.g.box V.c) V.z ω) ∧
      ∀ d : Cell, g.box (d+g.locate (p.offset V.c)) ⊆ p.f.g.box V.c →
        ∀ᵐ ξ ∂iid μ, UniqueData μ V.t₀
          (resample (g.box (d+g.locate (p.offset V.c))) (resample (p.f.g.box V.c) V.z ω)
            (translate (-(p.offset V.c)) ξ)) := by
    refine h.and (ae_all_iff.mpr fun d => ae_all_iff.mpr fun hd => ?_)
    filter_upwards [h.hidden hd] with ω hω
    exact hh.ae hω
  exact Measure.ae_ae_of_ae_prod (hp.quasiMeasurePreserving.ae hout)

end Plan
end LPP.CommonPrefix
