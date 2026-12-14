module

public import LPP.PrefixTests.Meeting
public import LPP.PrefixTests.Model
public import LPP.TerminalRoute.Boundary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The ordinary prefix heights and lists do not use the suffix -/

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

def prior (p : Plan) (V : View) (u : ArrayEnv) :=
  resample (box p) V.z u

def draw (p : Plan) (V : View) (u η : ArrayEnv) :=
  resample (box p) V.z (Reference.assemble 0 (fresh p) (u,η))

theorem early (p : Plan) (V : View) (u η : ArrayEnv) (x : Site) (hx : layer x ≤ p.s₁) :
    (prior p V u).2 x = (draw p V u η).2 x := by
  have hn : x ∉ fresh p := fun h => h.2.1.not_ge hx
  simp [prior,draw,resample,Reference.assemble,splice,translate,hn]

theorem early_row (p : Plan) (V : View) (u η : ArrayEnv) :
    row V.t₀ p.s₁ (prior p V u) = row V.t₀ p.s₁ (draw p V u η) := by
  funext i
  exact (Profile.Qs_ancestor_congr (fun n hn j _ =>
    early p V u η (site j (V.t₀+n+1)) (by rw [layer_site]; omega))
    (fun _ _ => rfl) (s := (p.s₁-V.t₀).toNat) (i := i)).1

theorem early_values (p : Plan) (μ : Measure ℝ) (V : View) (P₀ : ℝ) (u η : ArrayEnv) :
    p.m μ none (prior p V u) V.t₀ P₀ = p.m μ none (draw p V u η) V.t₀ P₀ ∧
    TerminalRoute.Lists p μ none (draw p V u η) V.t₀ P₀
      (p.rel μ none (prior p V u) V.t₀ P₀) := by
  constructor
  · simp only [Plan.m,Plan.U,Plan.height,P,BoundaryData.Z,profile,layer_site,early_row p V u η]
  intro e i _
  simp only [Plan.rel,Plan.U,Plan.height,P,BoundaryData.Z,profile,layer_site,early_row p V u η]

theorem draw_agrees (hp : p.Sized) :
    Agrees p.f.X p.f.l p.f.r p.f.g.D u (draw p V u η).2 := by
  intro a hl hr ha
  obtain ⟨_,_,_,_,_,h₁,h₂,_⟩ := hp.times
  rw [← early p V u η a (hr.trans (h₁.le.trans h₂.le))]
  have he := hp.good.times
  have hb : a ∈ box p := ⟨he.1.trans hl,hr.trans he.2.2.2.2,ha⟩
  simp [prior,resample,splice,hb]

theorem draw_qualified {E : Checks p} (hp : p.Sized) (h : Qualified E (prior p V u).2)
    (η : ArrayEnv) : Qualified E (draw p V u η).2 :=
  h.transfer hp fun x hx => early p V u η x hx.1.2

end LPP.PrefixTests
