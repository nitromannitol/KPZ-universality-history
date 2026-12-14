module

public import LPP.CommonPrefix.Readout
public import LPP.CommonPrefix.Both
public import LPP.CommonPrefix.Exterior
public import LPP.BoundaryData.Simultaneous
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # One terminal decision and its reference interpretation -/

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
variable {p' : Plan} {w : Site} {o' : Option Site} {z' : Data}
    {P₀' δ q : ℝ} {V : View} {Z : ArrayEnv → Data}

/-- Equation (10.5), together with the consequence that bin acceptance
forces the two designated sides at the last prefix cut. -/
structure Decision (p : Plan) (μ : Measure ℝ) (o : Option Site)
    (z : Data) (V : View) (P₀ δ q : ℝ) : Prop where
  bin : response μ o z V.t₀ V.k ∈ V.bin ↔ p.m μ o z V.t₀ P₀ ∈ Ico q (q+δ)
  use : response μ o z V.t₀ V.k ∈ V.bin → ∃ τ, p.Uses μ o z V.t₀ V.k τ

theorem Coupled.accepts (h : p.Coupled p' μ w o o' (Z ω) z' t₀ V.t₀ P₀ P₀')
    (hZ : Measurable Z) (hd : p'.Decision μ o' z' V P₀' δ q) :
    response μ o' z' V.t₀ V.k ∈ V.bin ↔ (ω,q) ∈ (p.readout μ t₀ hZ).accepts δ o := by
  change _ ↔ p.m μ o (Z ω) t₀ 0 ∈ Ico q (q+δ)
  rw [m_zero p μ o t₀ P₀,h.same_m,hd.bin]

/-- A translated exterior has the same reference readout for every
candidate. Only that exterior needs uniqueness. -/
structure Compared (p p' : Plan) (μ : Measure ℝ) (w : Site) (z z' : Data)
    (t₀ : ℤ) (V : View) (P₀ P₀' δ q : ℝ) : Prop where
  unique : UniqueData μ V.t₀ z'
  last : p'.LastFlat μ z'.2
  past : p'.s₁ ≤ 0
  sides : 2*p'.α < p'.z₀
  compares : ∀ o, Candidate p.f.g p.f.c o →
    p.Coupled p' μ w o (moved w o) z z' t₀ V.t₀ P₀ P₀'
  decides : ∀ o, Candidate p.f.g p.f.c o →
    p'.Decision μ (moved w o) z' V P₀' δ q

theorem Ready.unique (h : p.Ready μ o z t₀ P₀) (hu : UniqueData μ t₀ z) :
    Unique μ o z t₀ :=
  hu o (h.tested.candidate.begins h.tested.size.good.grid h.input.before.le)

theorem Compared.ordinary (h : p.Compared p' μ w z z' t₀ V P₀ P₀' δ q)
    (hb : ReportMarks.ordinaryDiff V.t₀ V.k z' ∈ V.bin) (hx : x ∈ p.f.g.cell p.f.c)
    (hy : x+w ∈ p'.f.g.cell p'.f.c) :
    ReportMarks.meeting V.t₀ V.k (x+w) z' ↔ p.point μ t₀ z = x := by
  have hc : Candidate p.f.g p.f.c none := by simp [Candidate]
  have he := h.compares none hc
  obtain ⟨τ,hτ⟩ := (h.decides none hc).use hb
  rw [point_iff (he.left.tested.size.cell_time hx)]
  exact he.meeting (he.right.unique h.unique) h.past hτ h.last h.sides hx hy

theorem Compared.success (h : p.Compared p' μ w z z' t₀ V P₀ P₀' δ q)
    (hb : ReportMarks.markedDiff μ V.t₀ V.k (x+w) z' ∈ V.bin)
    (hx : x ∈ p.f.g.cell p.f.c) (hy : x+w ∈ p'.f.g.cell p'.f.c) :
    ReportMarks.success μ V.t₀ V.k (x+w) z' ↔ Mark (p.paths μ (some x) t₀ z) x := by
  have hc : Candidate p.f.g p.f.c (some x) := by simpa [Candidate] using hx
  have he := h.compares (some x) hc
  obtain ⟨τ,hτ⟩ := (h.decides (some x) hc).use hb
  exact he.success (he.right.unique h.unique) h.past hτ h.last hx hy

end Plan
end LPP.CommonPrefix
