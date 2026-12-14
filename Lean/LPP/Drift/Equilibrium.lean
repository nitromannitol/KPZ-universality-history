module

public import LPP.Drift.Weak
public import LPP.StationaryOutput.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Increment laws of the stationary output on a finite list, p. 152 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.Drift
open Landscape Profile Stationary TightGrid StationaryOutput Contact Shape
open ProfileIdentify (Curve Law)
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b m h y : ℝ}
    {N : ℕ} {k : ℕ → ℕ} {W : Law}

open Evolution (out input increments)
open TwoSided (values)
variable {ν : ProbabilityMeasure Landscape.Field} {ι : Type}

def anchor (y : ι → ℝ) : Option ι → ℝ
  | none => 0
  | some i => y i

def pinValues (f : Option ι → ℝ) (i : ι) := f (some i) - f none

theorem continuous_pinValues : Continuous (pinValues (ι := ι)) :=
  continuous_pi fun i => (continuous_apply (some i)).sub (continuous_apply none)

def offsets (N : ℕ) (v β h : ℝ) (y : ι → ℝ) (i : ι) :=
  ((terminal N v β h (y i) - terminal N v β h 0 : ℤ) : ℝ) / space N β

theorem offsets_limit (hk : Tendsto k atTop atTop) (hβ : 0 < β) (v h : ℝ) (y : ι → ℝ) :
    Tendsto (fun n => offsets (k n) v β h y) atTop (𝓝 y) :=
  tendsto_pi_nhds.mpr fun i => (terminal_gap_tendsto hβ v h (y i)).comp hk

theorem pin_law [Fintype ι] {u : ℝ} (r : Realization μ u) (hN : 0 < N) (hα : 0 < α)
    (hβ : 0 < β) (v d b h m : ℝ) (y : ι → ℝ) :
    (r.ν.map (observations N v α β d b h (anchor y))).map pinValues =
      (r.ν.map (initial N α β d m)).map (values (offsets N v β h y)) := by
  rw [FieldIndep.map_map (measurable_obs ..) continuous_pinValues.measurable,
    FieldIndep.map_map (measurable_initial ..) (TwoSided.measurable_values _)]
  apply ProbabilityMeasure.toMeasure_injective
  have he := output_increments r N α d b ⌊(N:ℝ)*h⌋ (terminal N v β h 0)
    (fun i => terminal N v β h (y i))
  simp only [ProbabilityMeasure.toMeasure_map]
  refine he.map_eq.trans ?_
  exact congrArg (r.ν : Measure State).map (funext fun s => funext fun i =>
    (initial_grid hN hα hβ d m s _).symm)

theorem starts (hμ : ConditionB μ) (hk : Tendsto k atTop atTop)
    (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β) (hh : 0 < h) (m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β (deriv (simplex μ) v) m))) :
    TightStarts (fun n => (r n).ν) k v β h := by
  intro y ε hε
  obtain ⟨R,_,hr⟩ := start_tight hμ hα hβ hh (deriv (simplex μ) v) m y hε
  rw [Curvature.velocity_deriv_simplex hμ hv] at hr
  exact ⟨R,(hk.eventually hr).mono fun n hn => hn (r n)⟩

variable [Fintype ι]

theorem input_samples (hμ : ConditionB μ) (hW : TwoSided.IsBrownian W)
    (hk : Tendsto k atTop atTop) (hα : 0 < α) (hβ : 0 < β)
    (he : β * D μ d = 2*α^2) (v h m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β d m))) (y : ι → ℝ) :
    Tendsto (fun n => ((r n).ν.map (initial (k n) α β d m)).map
      (values (offsets (k n) v β h y))) atTop (𝓝 ((W.map (input m)).map (values y))) :=
  TwoSided.moving_test (F := fun z => values z.2 z.1)
    (initial_limit hμ hW hk hα hβ he m r) (offsets_limit hk hβ v h y)
    (continuous_pi fun i => continuous_fst.eval ((continuous_apply i).comp continuous_snd))

theorem equilibrium (hμ : ConditionB μ) (hW : TwoSided.IsBrownian W)
    (hk : Tendsto k atTop atTop) (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β)
    (he : β * D μ (deriv (simplex μ) v) = 2*α^2) (hh : 0 < h) (m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β (deriv (simplex μ) v) m)))
    (hν : Tendsto (fun n => fieldLaw μ v α β (deriv (simplex μ) v) b (k n)) atTop (𝓝 ν))
    (hT : ParabolicBox.T2 ν) :
    (W.prod ν).map (increments hh m) = W.map (input m) := by
  apply TwoSided.law_ext
  intro I _ y
  have hs := starts hμ hk hv hα hβ hh m r
  have ht := weak hμ hW hk hv hα hβ he hh m r hν hT hs (anchor y)
  have ho := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht
    (continuous_pinValues (ι:=I))
  have hi := input_samples hμ hW hk hα hβ he v h m r y
  rw [FieldIndep.map_map (measurable_limit ..) continuous_pinValues.measurable] at ho
  rw [FieldIndep.map_map (Evolution.measurable_increments ..) (TwoSided.measurable_values _)]
  refine tendsto_nhds_unique (ho.congr' ?_) hi
  filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
  exact pin_law (r n) hn hα hβ v _ b h m y

end LPP.Drift
