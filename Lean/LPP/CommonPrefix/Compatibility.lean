module

public import LPP.CommonPrefix.Matched
public import LPP.Refinements.Assembly
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A single reference object for the full and resampled comparisons -/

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
variable [IsProbabilityMeasure μ] {z' : Data}
    {P₀' δ q : ℝ} {V : View} {Z : ArrayEnv → Data} {g : Grid} {d : Cell}

def canonical (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) (z : Data) :=
  p.readout μ t₀ (measurable_resample (p.f.g.box p.f.c) z)

theorem Compared.compatible {η : ArrayEnv}
    (h : p.Compared (p.move V.c) μ (p.offset V.c) (Z ω)
      (resample (p.f.g.box V.c) V.z η) t₀ V P₀ P₀' δ q)
    (hZ : Measurable Z) (hg : g.Valid) (hr : g.Refines p.f.g)
    (hp : p.f.g.Principal) (hx : (p.readout μ t₀ hZ).meet ω ∈ p.f.g.cell p.f.c)
    (hd : g.locate ((p.readout μ t₀ hZ).meet ω) = d)
    (hh : ∀ᵐ ξ ∂iid μ,
      p.Compared (p.move V.c) μ (p.offset V.c) (Z (splice (g.box d) (ω,ξ)))
        (Reference.fill V p.f.g g d (p.offset V.c) η ξ) t₀ V P₀ P₀' δ q) :
    (p.readout μ t₀ hZ).Compatible V μ p.f.g g δ (p.offset V.c) ω η q := by
  have h₁ := (h.compares none (by simp [Candidate])).left.tested.size.good.grid
  have ha : g.ancestor p.f.g d = p.f.c := by
    rw [← hd,hr.locate hg h₁]
    exact hx
  unfold Reference.Compatible
  rw [hd]
  refine ⟨h.descendant hZ hg hr hp ha,?_⟩
  filter_upwards [hh] with ξ hξ
  exact hξ.descendant hZ hg hr hp ha

end Plan
end LPP.CommonPrefix
