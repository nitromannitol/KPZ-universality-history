module

public import LPP.Deficit.ClipTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Choosing the separation threshold, truncation and window radius -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Deficit

theorem clip_distance {c C : ℝ} (hc : 0 < c) :
    ∃ R r : ℝ, 2 ≤ R ∧ 0 ≤ r ∧ C*Real.exp (-(c*r)) ≤ c/4 ∧
    ∀ y : ℝ, R ≤ |y|+2 → 1+r ≤ c*max 0 (|y|-2) := by
  have ht : Tendsto (fun r : ℝ => C*Real.exp (-(c*r))) atTop (𝓝 0) := by
    simpa only [Function.comp_def,mul_zero,id_eq] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        (tendsto_id.const_mul_atTop hc)).const_mul C
  obtain ⟨r,hr,he⟩ := ((eventually_ge_atTop 0).and
    (ht.eventually (Iio_mem_nhds (show 0 < c/4 by positivity)))).exists
  have hp : 0 < (1+r)/c := by positivity
  refine ⟨4+(1+r)/c,r,by linarith only [hp],hr,he.le,?_⟩
  intro y hy
  rw [← div_le_iff₀' hc]
  exact le_max_of_le_right (by linarith only [hy])

theorem clip_parameters {c M θ : ℝ} (hc : 0 < c) (hM : 0 < M) (hθ : 0 < θ) :
    ∃ a₀ ε : ℝ, 1 ≤ a₀ ∧ ε ∈ Ioc (0:ℝ) 1 ∧ (1/a₀+(4*ε)^θ)*M ≤ c/2 := by
  let t := c/4/M
  have ht : 0 < t := by unfold t; positivity
  let ε := min 1 (t^(θ⁻¹)/4)
  have hε : 0 < ε := by unfold ε; positivity
  refine ⟨max 1 (1/t),ε,le_max_left ..,⟨hε,min_le_left ..⟩,?_⟩
  have ha : 1/max 1 (1/t) ≤ t := by
    refine (one_div_le_one_div_of_le (by positivity) (le_max_right ..)).trans_eq ?_
    rw [one_div,one_div,inv_inv]
  have he : 4*ε ≤ t^(θ⁻¹) := (le_div_iff₀' (by norm_num : (0:ℝ) < 4)).mp (min_le_right ..)
  have he' := Real.rpow_le_rpow (by positivity) he hθ.le
  rw [Real.rpow_inv_rpow ht.le hθ.ne'] at he'
  refine (mul_le_mul_of_nonneg_right (add_le_add ha he') hM.le).trans_eq ?_
  rw [add_mul,show t*M = c/4 from div_mul_cancel₀ _ hM.ne']
  ring

end LPP.Deficit
