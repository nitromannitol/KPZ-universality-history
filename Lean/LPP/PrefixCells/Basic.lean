module

public import LPP.PrefixFrequency.Checks
public import LPP.PrefixTests.Proposition
import Mathlib.Tactic.Linarith

/-! # Anchoring the three reward events at a common reference cell -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical ENNReal

namespace LPP.PrefixCells
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open PrefixTests PrefixFrequency
open TerminalRoute (top fresh)
open Refinements (View)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ a C ℓ : ℝ} {G₀ G₁ G₂ : Set ArrayEnv}
    {E : Cell → Set ArrayEnv} {c : Cell} {V W : View} {j k : ℤ} {g : Grid}

def shift (p : Plan) (c : Cell) (G : Set ArrayEnv) :=
  translate (p.offset c) ⁻¹' G

/-- A cell has its own suffix test, but its three reward tests are
translations of the three events at the fixed anchor. -/
structure Coherent (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan)
    (L ρ m a : ℝ) (E : Cell → Set ArrayEnv) : Prop where
  principal : p.f.g.Principal
  offer : ∀ c, Offer μ (p.move c) L ρ m a (E c)
  common_tests : ∃ G₀ G₁ G₂, RewardTests μ p (ρ^2) m G₀ G₁ G₂ ∧
    ∀ c, ∃ (r : Targets.Frame) (U : Set ArrayEnv),
      PlanChoice.Suffix μ (p.move c) (L+1) (ρ^2) a r ∧
      (∀ ω ∈ U, TerminalRoute.Tested μ r a (fresh (p.move c)) ω) ∧
      E c = pass μ (p.move c) (shift p c G₀) (shift p c G₁) (shift p c G₂) U

theorem coherent_of_tests (hp : p.f.g.Principal)
    (hc : ∀ c, PlanChoice.Chosen μ (p.move c) σ (L+1) (ρ^2) m a)
    (hm : 0 < m) (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200)
    (hr : RewardTests μ p (ρ^2) m G₀ G₁ G₂) :
    ∃ E, Coherent μ p L ρ m a E := by
  choose r hs using fun c => (hc c).suffix
  choose U hu hu' ht using fun c => (hs c).exterior
  let E := fun c => pass μ (p.move c) (shift p c G₀) (shift p c G₁) (shift p c G₂) (U c)
  refine ⟨E,hp,?_,G₀,G₁,G₂,hr,fun c => ⟨_,_,hs c,ht c,rfl⟩⟩
  intro c
  have h₁ : p.Sized := (hc p.f.c).size
  have h₂ := PrefixMove.reward_tests h₁ hp hr c
  have h₃ := hc c
  exact ⟨h₃.size,reads_pass h₃.size h₂ (hu c),pass_failure hρ hρ' h₂ h₃.first h₃.last (hu' c),
    hm,(lt_min_iff.mp h₃.small).2,r c,_,_,_,U c,hs c,h₂,ht c,rfl⟩

theorem coherent (hp : p.f.g.Principal)
    (hc : ∀ c, PlanChoice.Chosen μ (p.move c) σ (L+1) (ρ^2) m a)
    (hm : 0 < m) (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200) :
    ∃ E, Coherent μ p L ρ m a E := by
  have h : PlanChoice.Chosen μ p σ (L+1) (ρ^2) m a := hc p.f.c
  have hsep : 2*p.α < p.z₀ := by linarith only [(lt_min_iff.mp h.small).2,h.size.radius.1]
  obtain ⟨_,_,_,hr⟩ := reward_tests h.size h.rewards hm hsep
  exact coherent_of_tests hp hc hm hρ hρ' hr

end LPP.PrefixCells
