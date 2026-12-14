module

public import LPP.PrefixFrequency.Basic
import Mathlib.Tactic.Linarith

/-! # Exterior probabilities for the six separated requirements -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.PrefixFrequency
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open RewardTrial PrefixTests TestLayers
open TerminalRoute (top fresh)
open LastRectangle (firstAdd last)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ Δ a : ℝ} {U G₀ G₁ G₂ E : Set ArrayEnv}
    {i : ℕ} {s t t₀ : ℤ} {z : Site} {ω : ArrayEnv}

/-- The tests certify an event common to all reports at this cell.
Their reward and route witnesses are chosen before observing an array. -/
structure Offer (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan)
    (L ρ m a : ℝ) (E : Set ArrayEnv) : Prop where
  size : p.Sized
  reads : Reads (strips p) E
  failure : (iid μ).real Eᶜ ≤ 6*ρ
  positive : 0 < m
  small : 2*p.α < p.z₀/8
  witness : ∃ (r : Targets.Frame) (G₀ G₁ G₂ U : Set ArrayEnv),
    PlanChoice.Suffix μ p (L+1) (ρ^2) a r ∧ RewardTests μ p (ρ^2) m G₀ G₁ G₂ ∧
    (∀ ω ∈ U, TerminalRoute.Tested μ r a (fresh p) ω) ∧ E = pass μ p G₀ G₁ G₂ U

theorem failure_tolerable {D F : Set Site} (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200)
    (he : Reads D E) (h : (iid μ).real Eᶜ ≤ ρ^2) :
    (iid μ).real (tolerable μ F (1/200) E)ᶜ ≤ ρ := by
  refine (measureReal_mono (compl_subset_compl.mpr ?_) (measure_ne_top _ _)).trans
    (exterior_failure hρ F he h)
  intro ω hω
  exact le_trans hω hρ'

theorem pass_failure (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200)
    (hr : RewardTests μ p (ρ^2) m G₀ G₁ G₂)
    (h₁ : (iid μ).real (firstAdd p)ᶜ ≤ ρ^2)
    (h₂ : (iid μ).real (last μ p)ᶜ ≤ ρ^2)
    (hu : (iid μ).real Uᶜ ≤ ρ^2) :
    (iid μ).real (pass μ p G₀ G₁ G₂ U)ᶜ ≤ 6*ρ := by
  have ha := failure_tolerable (F:=box p) hρ hρ' (LastRectangle.reads_firstAdd p) h₁
  have hb := failure_tolerable (F:=box p) hρ hρ' (LastRectangle.reads_last ..) h₂
  have hs : ρ^2 ≤ ρ := by rw [pow_two]; exact mul_le_of_le_one_right hρ.le (by linarith)
  have h {X Y : Set ArrayEnv} {x y : ℝ}
      (hx : (iid μ).real Xᶜ ≤ x) (hy : (iid μ).real Yᶜ ≤ y) :
      (iid μ).real (X ∩ Y)ᶜ ≤ x+y := by
    rw [compl_inter]
    exact (measureReal_union_le ..).trans (add_le_add hx hy)
  refine (h (h (h (h (h hr.first.rare hr.second.rare) hr.last.rare) ha) hb) hu).trans ?_
  linarith only [hs]

theorem offer (hc : PlanChoice.Chosen μ p σ (L+1) (ρ^2) m a)
    (hm : 0 < m) (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200) :
    ∃ E, Offer μ p L ρ m a E := by
  obtain ⟨r,hf⟩ := hc.suffix
  obtain ⟨U,hu,hu',ht⟩ := hf.exterior
  have hα := (lt_min_iff.mp hc.small).2
  have hα' : 2*p.α < p.z₀ := by linarith only [hα,hc.size.radius.1]
  obtain ⟨G₀,G₁,G₂,hr⟩ := reward_tests hc.size hc.rewards hm hα'
  exact ⟨_,hc.size,reads_pass hc.size hr hu,pass_failure hρ hρ' hr hc.first hc.last hu',
    hm,hα,r,G₀,G₁,G₂,U,hf,hr,ht,rfl⟩

end LPP.PrefixFrequency
