module

public import LPP.PrefixTests.Lower
public import LPP.CommonPrefix.Proposition
public import LPP.PrefixMove.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Stability and transport of a successful common draw, pp. 130–131 -/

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

theorem stable (hp : p.Sized) (h : Qualified (checks μ hp) (prior p V u).2)
    (ho : TerminalRoute.Old p r μ sel z V.t₀ P₀ V.k z₀ ℓ)
    (hz : Replacement p.f.g p.f.c V.z z)
    (hr : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)) (hs : 2*p.α < p.z₀) :
    p.Stable μ V.z V.t₀ P₀ u := by
  intro ξ he
  have hq : Qualified (checks μ hp) (prior p V ξ).2 := by
    apply h.transfer hp
    intro x hx
    simp only [prior,resample,splice,he hx.2]
  refine from_old hp hq ho ⟨hz.input.symm,?_⟩ hr hs
  intro x hx
  rw [hz.outside x hx]
  exact ite_eq_right hx

theorem prior_agrees (hp : p.Sized) :
    Agrees p.f.X p.f.l p.f.r p.f.g.D u (prior p V u).2 := by
  intro a hl hr ha
  have he := hp.good.times
  have hb : a ∈ box p := ⟨he.1.trans hl,hr.trans he.2.2.2.2,ha⟩
  simp [prior,resample,splice,hb]

theorem recentered_candidate (hp : p.Sized) (hpr : p.f.g.Principal)
    {o : Option Site} (h : Candidate p.f.g p.f.c o) (c : Cell) :
    Candidate p.f.g c (moved (p.offset c) o) := by
  cases o with
  | none => simp [moved,Candidate]
  | some x =>
    have hv := hp.good.grid
    have he := ((hpr.period hv p.f.c c).cell hv p.f.c x).mpr (h _ rfl)
    rw [hpr.shift hv] at he
    simpa [moved,Candidate,Plan.offset] using he

def exterior (p : Plan) (V : View) := translate (p.offset V.c) V.z.2

theorem recentered_prior (hp : p.Sized) (hpr : p.f.g.Principal) (V : View) (ξ : ArrayEnv) :
    translate (-(p.offset V.c)) (splice (box p) (exterior p V,ξ)) =
      (prior (p.move V.c) V (translate (-(p.offset V.c)) ξ)).2 := by
  funext x
  have he := PrefixMove.box hp hpr V.c (x+ -p.offset V.c)
  rw [neg_add_cancel_right] at he
  change (if x+ -p.offset V.c ∈ p.f.g.box p.f.c then ξ (x+ -p.offset V.c)
          else V.z.2 (x+ -p.offset V.c+p.offset V.c)) =
    if x ∈ p.f.g.box V.c then ξ (x+ -p.offset V.c) else V.z.2 x
  rw [he,neg_add_cancel_right]

theorem prepared (hp : p.Sized) (hpr : p.f.g.Principal)
    (hq : (p.move V.c).Sized)
    (hm : ∀ ω, Qualified (checks μ hp) ω →
      Qualified (checks μ hq) (translate (-(p.offset V.c)) ω))
    (h : Qualified (checks μ hp) (splice (box p) (exterior p V,u)))
    (ho : TerminalRoute.Old (p.move V.c) r μ sel z V.t₀ P₀ V.k z₀ ℓ)
    (hz : Replacement p.f.g V.c V.z z)
    (hr : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)) (hs : 2*p.α < p.z₀) :
    p.Prepared μ V P₀ u := by
  intro ξ he η o hc
  have hξ := hm (splice (box p) (exterior p V,ξ)) (h.transfer hp (by
    intro x hx
    simp only [splice,he hx.2]))
  rw [recentered_prior hp hpr V ξ] at hξ
  have hd : draw (p.move V.c) V (translate (-(p.offset V.c)) ξ) η = p.sample V ξ η := by
    have h₀ (ω : ArrayEnv) : translate 0 ω = ω := by funext x; simp [translate]
    simp only [draw,Plan.sample,Reference.assemble,neg_zero,h₀]
    rfl
  have h' := draw_qualified hq hξ η
  rw [hd] at h'
  have hf : Refill (p.move V.c) V.z (p.sample V ξ η) η := Refill.assemble ..
  exact (from_old hq h' ho (hf.from_old hz) hr hs).ready _ (recentered_candidate hp hpr hc V.c)

end LPP.PrefixTests
