module

public import LPP.Drift.Good
public import LPP.TwoSided.Law
public import LPP.Evolution.Increments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Finite-dimensional convergence of stationary outputs, pp. 151–152 -/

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

open StartLaw (array start)
open Evolution (Localized out input)
open TwoSided (values)
variable {ν : ProbabilityMeasure Landscape.Field} {ι : Type} [Fintype ι]

def joint (hh : 0 < h) (m : ℝ) (z : Curve × Landscape.Field) : Curve × Sheet :=
  (input m z.1,slice hh z.2)

theorem measurable_joint (hh : 0 < h) (m : ℝ) : Measurable (joint hh m) :=
  (Evolution.continuous_input m).measurable.prodMap (continuous_slice hh).measurable

theorem joint_limit (hμ : ConditionB μ) (hW : TwoSided.IsBrownian W)
    (hk : Tendsto k atTop atTop) (hα : 0 < α) (hβ : 0 < β)
    (he : β * D μ d = 2*α^2) (hh : 0 < h) (m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β d m)))
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) :
    Tendsto (fun n => (r n).ν.map (pair (k n) v α β d b h m)) atTop
      (𝓝 ((W.prod ν).map (joint hh m))) := by
  have hp := InputSlab.joint_limit r (fun n => measurable_initial (k n) α β d m)
    (fun n => initial_congr (k n) α β d m) (initial_limit hμ hW hk hα hβ he m r) hk hh hν
  have hmap : (W.map (input m)).prod (ν.map (slice hh)) = (W.prod ν).map (joint hh m) := by
    apply ProbabilityMeasure.toMeasure_injective
    exact Measure.map_prod_map _ _ (Evolution.continuous_input m).measurable
      (continuous_slice hh).measurable
  rw [← hmap]
  exact hp

def observations (N : ℕ) (v α β d b h : ℝ) (y : ι → ℝ) (s : State) (i : ι) :=
  response N v α β d b h (y i) s

omit [Fintype ι] in
theorem measurable_obs (N : ℕ) (v α β d b h : ℝ) (y : ι → ℝ) :
    Measurable (observations N v α β d b h y) :=
  Measurable.of_eval fun _ => measurable_output ..

def limit (hh : 0 < h) (m : ℝ) (y : ι → ℝ) (z : Curve × Landscape.Field) :=
  values y (out hh (input m z.1) z.2)

omit [Fintype ι] in
theorem measurable_limit (hh : 0 < h) (m : ℝ) (y : ι → ℝ) : Measurable (limit hh m y) :=
  (TwoSided.measurable_values _).comp (Evolution.measurable_out_input hh m)

def TightStarts (P : ℕ → ProbabilityMeasure State) (k : ℕ → ℕ) (v β h : ℝ) : Prop :=
  ∀ y : ℝ, ∀ ε : ℝ, 0 < ε → ∃ R : ℝ, ∀ᶠ n in atTop,
    (P n : Measure State).real {s |
      R*space (k n) β < |(start ⌊(k n:ℝ)*h⌋ (terminal (k n) v β h y) s:ℝ)|} ≤ ε

theorem weak (hμ : ConditionB μ) (hW : TwoSided.IsBrownian W)
    (hk : Tendsto k atTop atTop) (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β)
    (he : β * D μ d = 2*α^2) (hh : 0 < h) (m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β d m)))
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν))
    (hT : ParabolicBox.T2 ν)
    (hs : TightStarts (fun n => (r n).ν) k v β h) (y : ι → ℝ) :
    Tendsto (fun n => (r n).ν.map (observations (k n) v α β d b h y)) atTop
      (𝓝 ((W.prod ν).map (limit hh m y))) := by
  have hp (n : ℕ) : Measurable (pair (k n) v α β d b h m) :=
    (measurable_initial ..).prodMk ((InputSlab.measurable_slab ..).comp
      (StartLaw.array_preserving (r n).law).measurable)
  refine transfer hp (fun _ => measurable_obs ..) (measurable_joint hh m)
    (measurable_limit hh m y) (joint_limit hμ hW hk hα hβ he hh m r hν) ?_
  intro ε hε
  have ht : ∀ᶠ n in atTop, 0 < ⌊(k n:ℝ)*h⌋ := by
    have ht := (tendsto_natCast_atTop_atTop.comp hk).atTop_mul_const hh
    filter_upwards [ht.eventually (eventually_ge_atTop 1)] with n hn
    exact Int.floor_pos.mpr hn
  have hB : ∀ i : ι, ∀ δ : ℝ, 0 < δ → ∃ R : ℝ, ∀ᶠ n in atTop,
      ((r n).ν : Measure State).real {s | ¬Good (k n) v α β d b h m (y i) R s} ≤ δ := by
    intro i δ hδ
    obtain ⟨R,hR⟩ := hs (y i) δ hδ
    refine ⟨R,?_⟩
    filter_upwards [ht,hR,hk.eventually (eventually_gt_atTop 0)] with n hn h₁ h₂
    exact (prob_good (r n) h₂ hα hβ hn v d b m (y i) R).trans h₁
  obtain ⟨R,hR⟩ := joint_bound (r := fun n => (r n).ν)
    (A := fun n i R => Good (k n) v α β d b h m (y i) R) hB hε
  refine ⟨fun n s => ∀ i, Good (k n) v α β d b h m (y i) (R i) s,hR,?_⟩
  refine (Evolution.localized hT hW hh m).mono ?_
  intro z hz j w hj hw hw'
  exact tendsto_pi_nhds.mpr fun i =>
    response_limit hμ hv hβ hh (hk.comp hj) hz (fun n => hw n i) hw'

end LPP.Drift
