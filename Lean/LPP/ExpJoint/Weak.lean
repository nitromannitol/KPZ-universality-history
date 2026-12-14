module

public import LPP.ExpJoint.Interpolation
public import LPP.ExpStart.Proposition
public import LPP.DV.Limits
public import LPP.Drift.Transfer
public import LPP.Burke.Proposition
public import LPP.ProfileMeasure.Limit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The integrated reversal identity from exponential lattice approximations, pp. 157–158 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpJoint
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}

open ExpStart LimitCut

variable {z : ℕ → Space} {J I : ℕ → ℤ} {M : Landscape.Field} {f : Curve}


open ProfileMeasure

abbrev seeds : ProbabilityMeasure Seeds := ⟨noise.prod noise,inferInstance⟩

def limiting (z : Curve × Landscape.Field) := (Evolution.input 0 z.1,z.2)

theorem measurable_limiting : Measurable limiting :=
  ((Evolution.continuous_input 0).measurable.comp measurable_fst).prodMk measurable_snd

theorem data_limit (hi : DV.Input ν)
    (hiw : Tendsto (fun n => seeds.map (H n (1/2))) atTop (𝓝 (W.map (Evolution.input 0)))) :
    Tendsto (fun n => sample.map (data n)) atTop (𝓝 ((W.prod ν).map limiting)) := by
  have hf := (ProbabilityMeasure.continuous_prod.tendsto _).comp (hiw.prodMk_nhds hi.field_limit)
  have he : (W.map (Evolution.input 0)).prod ν = (W.prod ν).map limiting := by
    apply ProbabilityMeasure.toMeasure_injective
    have ha := Measure.map_prod_map (W : Measure Curve) (ν : Measure Landscape.Field)
      (Evolution.continuous_input 0).measurable measurable_id
    rw [Measure.map_id] at ha
    exact ha
  rw [← he]
  refine hf.congr' (.of_forall fun n => ?_)
  apply ProbabilityMeasure.toMeasure_injective
  exact Measure.map_prod_map (noise.prod noise) (iid DV.weights)
    (measurable_H n (1/2)) (continuous_interpolant n (1/2) 2 1 0 2).measurable

theorem pair_limit (hi : DV.Input ν) (hT : ParabolicBox.T2 ν)
    (hW : TwoSided.IsBrownian W) (hh : 0 < h)
    (hiw : Tendsto (fun n => seeds.map (H n (1/2))) atTop (𝓝 (W.map (Evolution.input 0)))) :
    Tendsto (fun n => pairLaw n h (1/2)) atTop (𝓝 (pinnedProbability W ν h)) := by
  let _ : MetricSpace Pair := TopologicalSpace.metrizableSpaceMetric Pair
  refine Drift.transfer (P:=fun _ => sample) (Q:=W.prod ν) (g:=fun n => observe n h (1/2))
    measurable_data (fun _ => measurable_observe ..) measurable_limiting (measurable_pinned h)
    (data_limit hi hiw) ?_
  intro ε hε
  obtain ⟨R,N,hg⟩ := (tight hi hh).uniform hε
  refine ⟨Good h R N,.of_forall hg,?_⟩
  filter_upwards [Evolution.localized hT hW hh 0] with w hw
  intro j z hj hz hp
  have h₁ := (continuous_fst.tendsto _).comp hp
  have h₂ := output_limit hj hh hw hz hp
  simp only [pinned,ProfileMeasure.pair,Evolution.evolve_of_pos hh]
  exact h₁.prodMk_nhds h₂

theorem symmetric_of_input (hi : DV.Input ν) (hT : ParabolicBox.T2 ν)
    (hW : TwoSided.IsBrownian W) (hh : 0 < h)
    (hiw : Tendsto (fun n => seeds.map (H n (1/2))) atTop (𝓝 (W.map (Evolution.input 0)))) :
    Symmetric W ν h :=
  symmetric_of_limit hh (Evolution.localized hT hW hh 0) (pair_limit hi hT hW hh hiw)
    ((eventually_gt_atTop 0).mono fun n hn => symmetric_spread n h hn)

end LPP.ExpJoint
