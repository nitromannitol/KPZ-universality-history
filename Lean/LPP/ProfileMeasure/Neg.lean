module

public import LPP.ProfileMeasure.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Invariance under a change of sign -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

open BrownianGrid
open GaussianMax (normal)

private theorem neg_normal (n : ℕ) :
    MeasurePreserving Neg.neg (normal (Edge n)) (normal (Edge n)) := by
  have hp : MeasurePreserving Neg.neg (gaussianReal 0 1) (gaussianReal 0 1) := by
    refine ⟨measurable_neg,?_⟩
    simpa only [neg_zero] using gaussianReal_map_neg (μ:=0) (v:=1)
  exact measurePreserving_pi (fun _ : Edge n => gaussianReal 0 1) (fun _ => gaussianReal 0 1)
    (f:=fun _ => Neg.neg) (fun _ => hp)

theorem neg_brownian (hW : IsBrownian W) :
    MeasurePreserving Neg.neg (W : Measure Curve) (W : Measure Curve) := by
  suffices he : IsBrownian (W.map Neg.neg) from
    ⟨measurable_neg,congrArg ProbabilityMeasure.toMeasure (he.unique hW)⟩
  intro L hL n
  have he : grid L n ∘ Neg.neg = Neg.neg ∘ grid L n := rfl
  have hn : Neg.neg ∘ walk L n = walk L n ∘ Neg.neg := by
    funext x i
    simp [walk,BrownianGrid.W,neg_div]
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_map (measurable_grid ..) measurable_neg,he,
    ← Measure.map_map measurable_neg (measurable_grid ..),hW hL,
    Measure.map_map measurable_neg (measurable_walk ..),hn,
    ← Measure.map_map (measurable_walk ..) measurable_neg,(neg_normal n).map_eq]

theorem neg_preserving (hW : IsBrownian W) :
    MeasurePreserving Neg.neg (μ W) (μ W) := by
  have hv := Measure.measurePreserving_neg (volume : Measure ℝ)
  have hm : Measurable (Prod.map (Neg.neg : Curve → Curve) (Neg.neg : ℝ → ℝ)) :=
    measurable_neg.prodMap measurable_neg
  have he : Neg.neg ∘ sample = sample ∘ Prod.map Neg.neg Neg.neg := by
    funext z
    ext x
    simp [sample,add_comm]
  refine ⟨measurable_neg,?_⟩
  have hp := Measure.map_prod_map (W:Measure Curve) volume (neg_brownian hW).measurable
    hv.measurable
  rw [(neg_brownian hW).map_eq,hv.map_eq] at hp
  rw [μ,Measure.map_map measurable_neg measurable_sample,he,
    ← Measure.map_map measurable_sample hm,← hp]

theorem lintegral_R (hW : IsBrownian W) (hG : Measurable G) :
    (∫⁻ f, R G f ∂μ W) = ∫⁻ f, G f ∂μ W :=
  (neg_preserving hW).lintegral_comp hG

end LPP.ProfileMeasure
