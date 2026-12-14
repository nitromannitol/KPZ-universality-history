module

public import LPP.PrefixCells.Basic
import Mathlib.Tactic.Linarith

/-! # No additional exceptional cost for uniqueness of completions -/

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

open Reports ReportLaw ReportAges Stationary
open SeparationLaw (Source Sample point)
variable {ν : ProbabilityMeasure State} {v K : ℝ} {t₀ : ℤ}

def typicalReport (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (g : Grid) : Set Report :=
  {y | y.1.1 = false → typical μ t₀ (g.box y.1.2.1) y.2}

theorem measurableSet_typicalReport (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (t₀ : ℤ) (g : Grid) : MeasurableSet (typicalReport μ t₀ g) := by
  rw [typicalReport,measurableSet_setOfPred]
  apply measurable_from_prod_countable_right
  rintro ⟨b,c,j⟩
  apply measurableSet_setOfPred.mp
  cases b
  · simpa only [true_implies] using measurableSet_typical μ t₀ (g.box c)
  simp

theorem typical_observe {w : Raw} {s : State}
    (he : w.2 = actual t₀ s)
    (h : ∀ c, typical μ t₀ (g.box c) (report t₀ g c s)) :
    observe t₀ g w ∈ typicalReport μ t₀ g := by
  rw [observe,he,typicalReport]
  split
  · simp
  exact fun _ => h _

theorem typical_both (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : Profile.DirectionalLimit ν v)
    (t₀ : ℤ) (G : ℕ → Grid) (g : Grid) (n k : ℕ) (K ℓ : ℝ) :
    (∀ᵐ s ∂(ν : Measure State), ∀ i,
      observe t₀ (G i) (usual t₀ g n k K ℓ s) ∈ typicalReport μ t₀ (G i)) ∧
    (∀ᵐ b ∂truncated μ ν g n k K, ∀ i,
      observe t₀ (G i) (Reports.shifted μ t₀ k ℓ b) ∈ typicalReport μ t₀ (G i)) := by
  obtain ⟨h₁,h₂⟩ := typical_samples hμ hν hv hlim t₀ G k
  refine ⟨?_,?_⟩
  · filter_upwards [h₁] with s hs
    exact fun i => typical_observe rfl (hs i)
  apply ae_restrict_of_ae
  filter_upwards [h₂] with b hb
  exact fun i => typical_observe rfl (hb i)

/-- The same full-measure assertion after mapping the two laws to raw data. -/
theorem typical_raw (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : Profile.DirectionalLimit ν v)
    (t₀ : ℤ) (G : ℕ → Grid) (g : Grid) (n k : ℕ) (K ℓ : ℝ) :
    (∀ᵐ w ∂(ν : Measure State).map (usual t₀ g n k K ℓ), ∀ i,
      observe t₀ (G i) w ∈ typicalReport μ t₀ (G i)) ∧
    (∀ᵐ w ∂(truncated μ ν g n k K).map (Reports.shifted μ t₀ k ℓ), ∀ i,
      observe t₀ (G i) w ∈ typicalReport μ t₀ (G i)) := by
  have hm : MeasurableSet {w | ∀ i, observe t₀ (G i) w ∈ typicalReport μ t₀ (G i)} := by
    rw [ofPred_forall]
    exact MeasurableSet.iInter fun i =>
      (measurableSet_typicalReport μ t₀ (G i)).preimage (measurable_observe ..)
  rw [ae_map_iff (measurable_usual ..).aemeasurable hm,
    ae_map_iff (measurable_shifted ..).aemeasurable hm]
  exact typical_both hμ hν hv hlim t₀ G g n k K ℓ

end LPP.PrefixCells
