module

public import LPP.ProfileMeasure.Project
public import LPP.ProfileMeasure.Adjoint
public import LPP.ProfileMeasure.Spread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Reversal passes to limits through the law of centered pairs, p. 158 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

theorem reverse_spread (P : Measure Pair) :
    (spread P).map reverse = spread (P.map reverse) := by
  refine Measure.ext_of_lintegral _ fun G hG => ?_
  have hm : Measurable (fun p : Pair => ∫⁻ c : ℝ, G (lifts (p,c))) :=
    (hG.comp continuous_lifts.measurable).lintegral_prod_right'
  have hr : Measurable (fun p => G (reverse p)) := hG.comp continuous_reverse.measurable
  rw [lintegral_map hG continuous_reverse.measurable,lintegral_spread _ hr,
    lintegral_spread _ hG,lintegral_map hm continuous_reverse.measurable]
  refine lintegral_congr fun p => ?_
  have ha : Measurable (fun c : ℝ => G (lifts (reverse p,c))) :=
    hG.comp (continuous_lifts.measurable.comp (measurable_const.prodMk measurable_id))
  refine Eq.trans ?_ ((Measure.measurePreserving_neg volume).lintegral_comp ha)
  refine lintegral_congr fun c => congrArg G ?_
  ext x <;> simp [lifts,reverse,add_comm]

theorem reversal_iff {P : Measure Pair} :
    MeasurePreserving reverse (spread P) (spread P) ↔
      P.map (project ∘ reverse) = P.map project := by
  rw [← Measure.map_map continuous_project.measurable continuous_reverse.measurable,
    ← spread_eq_iff,← reverse_spread]
  exact ⟨fun h => h.map_eq,fun h => ⟨continuous_reverse.measurable,h⟩⟩

/-- Pin both members of each pair by the height of its first member at the
origin. This removes the common Lebesgue offset before passing to the limit. -/
theorem reversal_limit {P : ℕ → ProbabilityMeasure Pair} {Q : ProbabilityMeasure Pair}
    (ht : Tendsto P atTop (𝓝 Q))
    (hs : ∀ᶠ n in atTop, MeasurePreserving reverse (spread (P n)) (spread (P n))) :
    MeasurePreserving reverse (spread Q) (spread Q) := by
  have h₁ := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht
    (continuous_project.comp continuous_reverse)
  have h₂ := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht continuous_project
  apply reversal_iff.mpr
  refine congrArg ProbabilityMeasure.toMeasure (tendsto_nhds_unique_of_eventuallyEq h₁ h₂ ?_)
  filter_upwards [hs] with n hn
  exact ProbabilityMeasure.toMeasure_injective (reversal_iff.mp hn)

def pinnedProbability (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (h : ℝ) : ProbabilityMeasure Pair := ⟨pinnedLaw W ν h,inferInstance⟩

theorem symmetric_of_limit {P : ℕ → ProbabilityMeasure Pair} (hh : 0 < h)
    (hl : ∀ᵐ z ∂(W:Measure Curve).prod (ν:Measure Landscape.Field),
      Localized hh (input 0 z.1) z.2)
    (ht : Tendsto P atTop (𝓝 (pinnedProbability W ν h)))
    (hs : ∀ᶠ n in atTop, MeasurePreserving reverse (spread (P n)) (spread (P n))) :
    Symmetric W ν h := by
  rw [Symmetric,joint_eq_spread_of_localized hh hl]
  exact reversal_limit ht hs

end LPP.ProfileMeasure
