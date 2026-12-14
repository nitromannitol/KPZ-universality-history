module

public import LPP.CommonPrefix.Point
public import LPP.Refinements.Match
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Common measurable reference statistics for every hidden filling -/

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

theorem measurableSet_mark (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) (x : Site) :
    MeasurableSet {z | Mark (p.paths μ (some x) t₀ z) x} :=
  (measurableSet_eq_fun (p.measurable_paths μ (some x) t₀ false _) measurable_const).inter
    (measurableSet_eq_fun (p.measurable_paths μ (some x) t₀ true _) measurable_const)

theorem measurable_height (p : Plan) (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ)
    (P₀ : ℝ) (x : Site) : Measurable (fun z => p.height μ o z t₀ P₀ x) := by
  unfold height P BoundaryData.Z
  fun_prop

theorem measurable_m (p : Plan) (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ)
    (P₀ : ℝ) : Measurable (fun z => p.m μ o z t₀ P₀) :=
  (p.measurable_height μ o t₀ P₀ _).sub (p.measurable_height μ o t₀ P₀ _)

theorem m_zero (p : Plan) (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ)
    (P₀ : ℝ) (z : Data) :
    p.m μ o z t₀ 0 = p.m μ o z t₀ P₀ := by
  unfold Plan.m U height P
  ring

/-- The map Z inserts all prefix weights into the fixed first exterior.
The reference does not depend on a suffix draw or a threshold. -/
def readout (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) {Z : ArrayEnv → Data}
    (hZ : Measurable Z) : Refinements.Reference where
  meet ω := p.point μ t₀ (Z ω)
  hits x := {ω | Mark (p.paths μ (some x) t₀ (Z ω)) x}
  gap o ω := p.m μ o (Z ω) t₀ 0
  measurable_meet := (p.measurable_point μ t₀).comp hZ
  measurable_hits x := (p.measurableSet_mark μ t₀ x).preimage hZ
  measurable_gap o := (p.measurable_m μ o t₀ 0).comp hZ

theorem readout_meet {Z : ArrayEnv → Data} (hZ : Measurable Z)
    (hg : p.Sized) (hx : x ∈ p.f.g.cell p.f.c) :
    (p.readout μ t₀ hZ).meet ω = x ↔ p.Meet (p.paths μ none t₀ (Z ω)) x :=
  point_iff (hg.cell_time hx)

end Plan
end LPP.CommonPrefix
