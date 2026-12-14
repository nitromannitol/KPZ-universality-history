module

public import LPP.FieldLimit.Snap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Passing deterministic moving corrections to the weak limit -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ParabolicPoint
open Landscape

open FieldLimit TightGrid Layer Shape Contact NeighborWidth
variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b s t x y R : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → Site}

theorem corrected_limit {D : ℕ → ℝ} {r : ℝ} (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν))
    (p : Domain) (hD : Tendsto D atTop (𝓝 r)) :
    Tendsto (fun n => (environment μ).map
      (fun ω => value (k n) α d b ω (start (k n) v β p) (finish (k n) v β p) + D n))
      atTop (𝓝 (ν.map (fun M => M p + r))) := by
  let ps := fun _ : Unit => p
  let F := fun z : (Unit → ℝ) × ℝ => z.1 () + z.2
  have hc : Continuous F := ((continuous_apply ()).comp continuous_fst).add continuous_snd
  have hm : (ν.map (sample ps)).map (fun x => F (x,r)) = ν.map (fun M => M p + r) := by
    apply ProbabilityMeasure.toMeasure_injective
    simp only [ProbabilityMeasure.toMeasure_map]
    rw [Measure.map_map (show Measurable (fun x => F (x,r)) from
      (hc.comp (continuous_id.prodMk continuous_const)).measurable) (measurable_sample ps)]
    rfl
  rw [← hm]
  refine moving_map (g:=fun n ω =>
    value (k n) α d b ω (start (k n) v β p) (finish (k n) v β p) + D n)
    (P:=environment μ) (ε:=fun _ => 0)
    (fun n => measurable_obs (k n) v α β d b ps)
    (fun _ => (continuous_value ..).measurable.add measurable_const)
    (snap_limit hk hβ hν ps) hc hD tendsto_const_nhds ?_
  exact Eventually.of_forall fun _ => ae_of_all _ fun _ => le_of_eq (dist_self _)

theorem corrected_tail {D : ℕ → ℝ} {r a E : ℝ} (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν))
    (p : Domain) (hD : Tendsto D atTop (𝓝 r)) (hE : 0 ≤ E)
    (hbound : ∀ᶠ n in atTop, (iid μ).real {ω | a <
      |value (k n) α d b ω (start (k n) v β p) (finish (k n) v β p) + D n|} ≤ E) :
    (ν : Measure Landscape.Field).real {M | a < |M p + r|} ≤ E := by
  let S := {x : ℝ | a < |x|}
  have hopen : IsOpen S := isOpen_lt continuous_const continuous_id.abs
  have he : ((ν.map (fun M => M p + r)) : Measure ℝ) S ≤ ENNReal.ofReal E := by
    refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto
      (corrected_limit hk hβ hν p hD) hopen).trans
      (liminf_le_of_frequently_le (Eventually.frequently ?_))
    filter_upwards [hbound] with n hn
    rw [ProbabilityMeasure.toMeasure_map,
      Measure.map_apply (show Measurable (fun ω => value (k n) α d b ω
        (start (k n) v β p) (finish (k n) v β p) + D n) from
        (continuous_value ..).measurable.add measurable_const) hopen.measurableSet]
    exact ((ENNReal.ofReal_toReal (measure_ne_top _ _)).symm.le.trans (ENNReal.ofReal_le_ofReal hn))
  rw [ProbabilityMeasure.toMeasure_map,
    Measure.map_apply (show Measurable (fun M : Landscape.Field => M p + r) from
      (continuous_eval_const _).measurable.add measurable_const)
      hopen.measurableSet] at he
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top he).trans_eq (ENNReal.toReal_ofReal hE)

end LPP.ParabolicPoint
