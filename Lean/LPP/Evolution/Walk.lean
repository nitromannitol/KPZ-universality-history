module

public import LPP.Evolution.Deterministic
public import LPP.TwoSided.Existence
public import LPP.TwoSided.Law
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Interval maximum tails for the two-sided Brownian motion -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open TwoSided ProfileTight
open scoped ENNReal

def excess (R ε : ℝ) : Set Curve := {w | ∃ x : ℝ, |x| ≤ R ∧ ε < |w x|}

theorem isOpen_excess (R ε : ℝ) : IsOpen (excess R ε) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro w ⟨x,hx,hw⟩
  have hc : Continuous (fun w : Curve => |w x|) := (continuous_eval_const x).abs
  filter_upwards [hc.continuousAt (Ioi_mem_nhds hw)] with w' hw'
  exact ⟨x,hx,hw'⟩

theorem approx_limit (hW : IsBrownian W) :
    ∃ k : ℕ → ℕ, (∀ n, 0 < k n) ∧ Tendsto (fun n => approx (k n)) atTop (𝓝 W) := by
  obtain ⟨ν,k,hk,hν⟩ := AhlbergHoffman.WeakLimit.exists_subseq_tendsto_of_isTightMeasureSet
    (fun n => approx (n+1)) approx_tight
  have he : IsBrownian ν := brownian_of_limit (k:=fun n => k n + 1)
    (tendsto_atTop_mono (fun n => Nat.le_succ (k n)) hk.tendsto_atTop) hν
  rw [hW.unique he]
  exact ⟨fun n => k n + 1,fun _ => Nat.succ_pos _,hν⟩

theorem brownian_tail (hW : IsBrownian W) :
    ∃ C : ℝ, 0 < C ∧ ∀ R ε : ℝ, 0 < R → 0 < ε →
      (W : Measure Curve) (excess R ε) ≤ ENNReal.ofReal ((C/ε)^8 * R^4) := by
  obtain ⟨k,hk,hν⟩ := approx_limit hW
  obtain ⟨C,hC,h⟩ := BrownianGrid.bound
  refine ⟨6*C,by positivity,?_⟩
  intro R ε hR hε
  have ho := isOpen_excess R ε
  refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto hν ho).trans
    (liminf_le_of_frequently_le (Eventually.frequently (Eventually.of_forall ?_)))
  intro n
  let N := k n
  let X := BrownianGrid.W (N^2)
  let μ := GaussianMax.normal (BrownianGrid.Edge (N^2))
  have hL : 0 < (N:ℝ) := Nat.cast_pos.mpr (hk n)
  have hb : Blocks μ X C := h _
  have hm : Measurable (fun z => path N (fun i => X i z)) :=
    (measurable_path _).comp (Measurable.of_eval (fun _ => BrownianGrid.measurable_W ..))
  change (↑(approx N) : Measure Curve) _ ≤ _
  rw [approx,ProbabilityMeasure.toMeasure_map,Measure.map_apply hm ho.measurableSet]
  refine (measure_mono ?_).trans ((ENNReal.ofReal_toReal (measure_ne_top _ _)).symm.le.trans
    (ENNReal.ofReal_le_ofReal (hb.tail hC hL hR 0 hε)))
  rintro z ⟨x,hx,he⟩
  have hv := path_sub_le (y:=0) (a:=0) (x:=x) (t:=R) X z hL
    (by rw [sub_zero]; linarith only [hx,hR]) (by simp; positivity) (by simpa using hx)
  have hz : path N (fun i => X i z) 0 = 0 := by
    rw [path_apply,mul_zero,← Int.cast_zero (R:=ℝ),blend_int]
    simp [X]
  rw [hz,sub_zero] at hv
  exact he.trans_le hv

end LPP.Evolution
