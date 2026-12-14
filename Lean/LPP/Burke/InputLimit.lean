module

public import LPP.Burke.ClockLimit
public import LPP.Wedge.Laws
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Functional convergence of the pinned exponential walk -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile Filter TwoSided
open Evolution (Curve)
open scoped Topology

variable {W : ProbabilityMeasure Curve}

def seeds : ProbabilityMeasure Seeds := ⟨noise.prod noise,inferInstance⟩

def coupled (W : ProbabilityMeasure Curve) : ProbabilityMeasure ClockSample :=
  ⟨noise.prod (W : Measure Curve),inferInstance⟩

theorem observed_law (hW : IsBrownian W) {n : ℕ} (hn : 0 < n) :
    (coupled W).map (observed n) = seeds.map (H n (1/2)) := by
  apply ProbabilityMeasure.toMeasure_injective
  have he := (ticks_preserving hW hn).map_eq.trans
    (unitSteps_preserving symmetric_rate).map_eq.symm
  have hf : Measurable (fun x => profile n (walk x)) :=
    (measurable_profile n).comp measurable_walk
  have ht := congrArg (Measure.map (fun x => profile n (walk x))) he
  rw [Measure.map_map hf (measurable_ticks n),
    Measure.map_map hf (measurable_unitSteps _)] at ht
  rw [ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map]
  exact ht

theorem input_limit (hW : IsBrownian W) :
    Tendsto (fun n => seeds.map (H n (1/2))) atTop (𝓝 (W.map (Evolution.input 0))) := by
  let Y (z : ClockSample) := Evolution.input 0 z.2
  have hy : Measurable Y := (Evolution.continuous_input 0).measurable.comp measurable_snd
  have hl : ∀ᵐ z ∂(coupled W : Measure ClockSample),
      Tendsto (fun n => observed n z) atTop (𝓝 (Y z)) := by
    filter_upwards [measurePreserving_fst.quasiMeasurePreserving.ae goodClock_ae,
      measurePreserving_snd.quasiMeasurePreserving.ae (ProfileMeasure.brownian_zero hW)]
      with z hz hw
    exact observed_limit hz hw
  have he : (coupled W).map Y = W.map (Evolution.input 0) := by
    apply ProbabilityMeasure.toMeasure_injective
    have hp : MeasurePreserving Prod.snd (coupled W : Measure ClockSample)
        (W : Measure Curve) := measurePreserving_snd
    rw [ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map,
      ← hp.map_eq,Measure.map_map (Evolution.continuous_input 0).measurable measurable_snd]
    rfl
  rw [← he]
  refine (Wedge.map_limit measurable_observed hy hl).congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  exact observed_law hW hn

end LPP.Burke
