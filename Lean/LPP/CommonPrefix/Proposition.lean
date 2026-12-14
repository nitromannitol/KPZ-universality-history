module

public import LPP.CommonPrefix.Offers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Shared reference and density comparison for one exterior -/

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
open TerminalRoute (fresh)
open scoped ENNReal
variable [IsProbabilityMeasure μ] {zₘ : Data} {V : View} {g : Grid}
    {P₀' z₀ ℓ a₀ : ℝ} {r : Targets.Frame} {ν : Measure ArrayEnv}

omit [IsProbabilityMeasure μ] in
theorem Stable.gap (h : p.Stable μ z t₀ P₀ ω) :
    |(p.canonical μ t₀ z).gap none ω| ≤ 2*p.B := by
  change |p.m μ none (p.source z ω) t₀ 0| ≤ _
  rw [p.m_zero μ none t₀ P₀]
  exact h.full.ordinary.abs_m

/-- The reference prefix law is independent of the choice of the tested
exterior. Its left input is kept fixed for both applications. -/
theorem covers (hμ : ConditionB μ) (hν : ν ≤ iid μ) (hp : p.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested p.f.g)
    (hs : ∀ x ∈ p.f.g.cell p.f.c, g.box (g.locate x) ⊆ p.f.small)
    (hu : typical μ V.t₀ (p.f.g.box V.c) V.z)
    (hₘ : TerminalRoute.Old (p.move V.c) r μ o zₘ V.t₀ P₀' V.k z₀ ℓ)
    (hz : Replacement p.f.g V.c V.z zₘ) (hb : V.bin = Ico z₀ (z₀+ℓ))
    (hy : response μ o zₘ V.t₀ V.k ∈ Ico z₀ (z₀+ℓ)) (hℓ : ℓ ≤ p.f.A)
    (ha : 0 < a₀)
    (ht : TerminalRoute.Tested μ r a₀ (fresh (p.move V.c)) V.z.2)
    (h : ∀ᵐ ω ∂ν, p.Stable μ z t₀ P₀ ω ∧ p.Prepared μ V P₀' ω ∧
      (p.canonical μ t₀ z).meet ω ∈ p.f.g.cell p.f.c) :
    ((p.canonical μ t₀ z).prefixLaw hμ g (ℓ/p.f.A) hν).Covers
      V μ p.f.g g (ℓ/p.f.A) (ENNReal.ofReal a₀) := by
  have hv : p.f.g.Valid := hₘ.size.early.good.grid
  have hA : 0 < p.f.A := hₘ.size.early.cost
  have hi : Reports.Inside V.t₀ p.f.g V.c := by
    intro a ha'
    have hh := hv.mem_sites.mp ha'
    exact ⟨hₘ.before.trans (hv.cell_after_bottom hh),
      ((hv.cell_before_top hh).trans hₘ.past).le⟩
  apply Reference.covers (B:=p.B) (D:=fresh (p.move V.c)) (c:=p.f.c)
    (w:=p.offset V.c) hμ hν hn hg hv hp hi rfl
    (by rw [div_le_iff₀ hA]; linarith only [hℓ,hA])
  filter_upwards [h,ae_mono hν (p.clean_ae g hu)] with ω hω hc
  obtain ⟨h₁,h₂,h₃⟩ := hω
  exact ⟨h₃,h₁.gap,h₁.offers hp hg hn h₃ (hs _ h₃) h₂ hc hₘ hz hb hy hℓ ha ht⟩

end Plan
end LPP.CommonPrefix
