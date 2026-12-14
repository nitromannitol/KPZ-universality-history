module

public import LPP.Evolution.Brownian
public import LPP.Evolution.Kernel

/-! # Measurable evolution of two-sided Brownian initial data -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open ParabolicBox TwoSided

theorem localized_all (hT : T2 ν) (hW : IsBrownian W) (hh : 0 < h) :
    ∀ᵐ z ∂(W : Measure Curve).prod (ν : Measure Landscape.Field),
      ∀ m : ℝ, Localized hh (input m z.1) z.2 := by
  filter_upwards [measurePreserving_fst.quasiMeasurePreserving.ae (ae_sublinear hW),
    measurePreserving_snd.quasiMeasurePreserving.ae (ae_growth hT hh)] with z hw hg
  exact fun m => localized_of_growth (hw.input m) hg

theorem localized (hT : T2 ν) (hW : IsBrownian W) (hh : 0 < h) (m : ℝ) :
    ∀ᵐ z ∂(W : Measure Curve).prod (ν : Measure Landscape.Field),
      Localized hh (input m z.1) z.2 :=
  (localized_all hT hW hh).mono fun _ hz => hz m

theorem measurable_out_input (hh : 0 < h) (m : ℝ) :
    Measurable (fun z : Curve × Landscape.Field => out hh (input m z.1) z.2) :=
  (measurable_out hh).comp (((continuous_input m).measurable.comp measurable_fst).prodMk
    measurable_snd)

theorem localized_map (hT : T2 ν) (hW : IsBrownian W) (hh : 0 < h) (m : ℝ) :
    ∀ᵐ z ∂(W.map (input m) : Measure Curve).prod (ν : Measure Landscape.Field),
      Localized hh z.1 z.2 := by
  have he := Measure.map_prod_map (W : Measure Curve) (ν : Measure Landscape.Field)
    (continuous_input m).measurable measurable_id
  rw [Measure.map_id] at he
  rw [ProbabilityMeasure.toMeasure_map,he]
  refine (ae_map_iff ?_ (measurableSet_localized hh)).mpr (localized hT hW hh m)
  exact ((continuous_input m).measurable.prodMap measurable_id).aemeasurable

end LPP.Evolution
