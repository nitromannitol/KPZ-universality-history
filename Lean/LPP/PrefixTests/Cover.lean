module

public import LPP.PrefixTests.Prepared
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The same reference law covers each passing exterior, p. 130 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

open BoundaryData Walk ReportMarks

variable {μ : Measure ℝ} {z : Data} {t₀ : ℤ} {P₀ C D σ δ : ℝ}
    {p : Plan} {π τ : Trace} {η : ArrayEnv} {w : Cuts} {X : Site → ℝ}

open Refinements (View Reference)
open TerminalRoute (fresh Refill freshQ)

variable {V : View} {u : ArrayEnv} {r : Targets.Frame} {sel : Option Site} {z₀ ℓ a : ℝ}

variable [IsProbabilityMeasure μ] {ρ m L : ℝ} {G₀ G₁ G₂ : Set ArrayEnv} {j : ℤ}
    {W : View} {r' : Targets.Frame} {g : Grid} {ν : Measure ArrayEnv}

namespace Level
variable {H : Level μ p r C ρ m L G₀ G₁ G₂}

def successful (H : Level μ p r C ρ m L G₀ G₁ G₂) (V W : View) : Set ArrayEnv :=
  full H.size.early C p.z₀ (checks μ H.size.early) (checks μ H.size.early)
    V.z.2 (exterior p W)

theorem origin (hv : H.passes V j ℓ a) (hν : ν ≤ iid μ)
    (hs : ∀ᵐ u ∂ν, u ∈ H.successful V W) :
    ∃ P₀, ∀ᵐ u ∂ν, p.Stable μ V.z V.t₀ P₀ u ∧
      (p.canonical μ V.t₀ V.z).meet u ∈ p.f.g.cell p.f.c := by
  obtain ⟨_,_,hb,_,_,_,hu⟩ := hv
  obtain ⟨sel,z,P₀,ho,hz,_⟩ := TerminalRoute.of_test H.size H.radius hb
  refine ⟨P₀,?_⟩
  filter_upwards [hs,ae_mono hν hu] with u hs huni
  have hp := H.size.early
  obtain ⟨h,_,haux⟩ := full_qualified hp hs
  have hst := stable (V:=V) (u:=u) hp h ho hz H.room H.sides
  have hr := hst.full.ordinary
  have ht := hp.times.2.2.2.2.2.2.2.le.trans ho.past.le
  exact ⟨hst,point_mem hp hr (hr.unique huni) ht haux (prior_agrees hp)
    H.bound H.span H.center H.small⟩

variable {q : Plan} {G₀' G₁' G₂' : Set ArrayEnv} {k : ℤ}
    {K : Level μ q r' C ρ m L G₀' G₁' G₂'}

def Transport (μ : Measure ℝ) (hp : p.Sized) :=
  ∀ (c : Cell) (hq : (p.move c).Sized) (ω : ArrayEnv),
    Qualified (checks μ hp) ω → Qualified (checks μ hq) (translate (-(p.offset c)) ω)

theorem cover (hμ : ConditionB μ) (hpr : p.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested p.f.g)
    (hs : ∀ x ∈ p.f.g.cell p.f.c, g.box (g.locate x) ⊆ p.f.small)
    (ht : Transport μ H.size.early)
    (hc : q = p.move W.c) (hw : K.passes W k ℓ a)
    (hℓ : ℓ ≤ p.f.A) (ha : 0 < a) (hν : ν ≤ iid μ)
    (hu : ∀ᵐ u ∂ν, p.Stable μ V.z V.t₀ P₀ u ∧
      (p.canonical μ V.t₀ V.z).meet u ∈ p.f.g.cell p.f.c)
    (he : ∀ᵐ u ∂ν, Qualified (checks μ H.size.early) (splice (box p) (exterior p W,u))) :
    ((p.canonical μ V.t₀ V.z).prefixLaw hμ g (ℓ/p.f.A) hν).Covers
      W μ p.f.g g (ℓ/p.f.A) (ENNReal.ofReal a) := by
  subst q
  obtain ⟨_,hb,hbnd,_,_,hf,htyp⟩ := hw
  obtain ⟨sel,z,P₀',ho,hz,hy⟩ := TerminalRoute.of_test K.size K.radius hbnd
  apply Plan.covers (P₀:=P₀) hμ hν hpr hg hn hs htyp ho hz hb hy hℓ ha hf
  filter_upwards [hu,he] with u hu he
  exact ⟨hu.1,prepared H.size.early hpr K.size.early (ht W.c K.size.early)
    he ho hz H.room H.sides,hu.2⟩

end Level
end LPP.PrefixTests
