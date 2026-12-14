module

public import LPP.StationaryOutput.Scales
public import LPP.StationaryOutput.Tail
public import LPP.Record.Fourth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform integrability at the tilted endpoints -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StationaryOutput

open TightGrid Shape Contact Landscape StartLaw NeighborWidth LowerTail
open Profile (Z H Realization)
open Layer (K layerAlarm measurableSet_layerAlarm layer_tail)
open Stationary (State Update)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β v d b e m h y : ℝ} {N : ℕ} {T i j : ℤ}

variable {z D R a c C u : ℝ} {w : ℕ} {s : State}

variable {B : ℝ}

theorem second_bound (hμ : ConditionB μ) (hR : 0 ≤ R) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ e : ℝ, |e| ≤ R → ∀ r : Realization μ (velocity μ e),
      ∀ {N : ℕ} {α β : ℝ} {T j : ℤ}, 0 < N → 0 < α → Aligned μ e α β N T j B →
      let X := output N α e (intercept (simplex μ) e) T j
      let P := (r.ν : Measure State)
      Integrable (fun s => (X s)^2) P ∧ (∫ s, (X s)^2 ∂P) ≤ C := by
  obtain ⟨F,D,c,hF,_,hc,ht⟩ := height_tail hμ hR hB.le
  let χ : ℝ := 1/2
  have hχ : 0 < χ := by norm_num [χ]
  obtain ⟨M,hM,hm⟩ := Record.fourth_of_stretched
    (show 0 < c/(F*B)^χ by positivity) (max D (Real.exp c)) hχ
  refine ⟨1+M,by positivity,?_⟩
  intro e he r N α β T j hN hα ha X P
  have hx : Measurable X := measurable_output ..
  have hs := scale_pos hN hα
  have hu (z : ℝ) (hz : 1 ≤ z) :
      P.real {s | F*B*z < |X s|} ≤ D*Real.exp (-c*z^χ) := by
    rw [show χ = 1/2 from rfl,← Real.sqrt_eq_rpow]
    refine le_trans ?_ (ht e he r ha.positive j ha.center z hz)
    apply measureReal_mono _ (measure_ne_top _ _)
    intro s h
    change F*B*z < |output N α e _ T j s| at h
    rw [output,abs_div,abs_of_pos hs,Profile.H_zero,sub_zero,lt_div_iff₀ hs] at h
    have hz' := zero_lt_one.trans_le hz
    refine lt_of_le_of_lt ?_ h
    linarith only [mul_le_mul_of_nonneg_left ha.cost (mul_pos hF hz').le]
  obtain ⟨hi,hh⟩ := hm P X hx (fun z hz => Slab.rescale_stretched_tail (D:=D) (mul_pos hF hB)
    hc hχ (fun u => P.real {s | u < |X s|}) (fun _ => measureReal_le_one) hu z
    (zero_le_one.trans hz))
  have hi' : Integrable (fun s => 1 + (X s)^4) P := (integrable_const 1).add hi
  have hpt (s : State) : X s ^ 2 ≤ 1 + X s ^ 4 := by
    nlinarith only [sq_nonneg (X s ^ 2 - 1),sq_nonneg (X s)]
  have hi₂ : Integrable (fun s => (X s)^2) P := by
    refine hi'.mono' (by exact (hx.pow_const 2).aestronglyMeasurable) (.of_forall fun s => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
    exact hpt _
  refine ⟨hi₂,(integral_mono hi₂ hi' hpt).trans ?_⟩
  rw [integral_add (integrable_const _) hi,integral_const,probReal_univ,one_smul]
  exact add_le_add le_rfl hh

theorem output_second (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (hh : 0 < h)
    (d m y : ℝ) : ∃ C : ℝ, 0 < C ∧ ∀ᶠ N : ℕ in atTop,
      ∀ (r : Realization μ (velocity μ (tilt N α β d m))),
        let X := output N α d (intercept (simplex μ) d) ⌊(N:ℝ)*h⌋ (terminal N (velocity μ d) β h y)
        let P := (r.ν : Measure State)
        Integrable (fun s => (X s - ∫ t,X t ∂P)^2) P ∧ (∫ s,(X s - ∫ t,X t ∂P)^2 ∂P) ≤ C := by
  obtain ⟨B,hB,hb⟩ := aligned hμ hα hβ hh d m y
  obtain ⟨C,hC,hc⟩ := second_bound hμ (show 0 ≤ |d|+1 by positivity) hB
  refine ⟨C,hC,?_⟩
  filter_upwards [hb,eventually_gt_atTop 0,(tilt_tendsto α β d m).abs.eventually
    (ge_mem_nhds (show |d| < |d|+1 by linarith))] with N ha hN he
  intro r
  dsimp only
  simp_rw [output_centered hμ r]
  exact hc _ he r hN hα ha

end LPP.StationaryOutput
