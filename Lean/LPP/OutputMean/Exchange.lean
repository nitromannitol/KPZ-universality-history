module

public import LPP.Vendor.FPP.WeakLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Convergence of means with eventually bounded centered second moments -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.OutputMean
open AhlbergHoffman.WeakLimit

variable {Ω : Type*} [MeasurableSpace Ω] {P : ProbabilityMeasure Ω}
  {X : Ω → ℝ} {a B C ε : ℝ}

private theorem tail_integral (hm : Measurable X) (hε : 0 < ε) (hC : 0 < C) (ha : |a| ≤ B)
    (hi : Integrable (fun s => (X s-a)^2) (P : Measure Ω))
    (hb : (∫ s,(X s-a)^2 ∂(P : Measure Ω)) ≤ C) :
    (∫⁻ x, ENNReal.ofReal (|x|-(B+C/ε)) ∂((P.map X) : Measure ℝ)) ≤ ENNReal.ofReal ε := by
  let R := C/ε
  have hR : 0 < R := by unfold R; positivity
  rw [ProbabilityMeasure.toMeasure_map,lintegral_map (by fun_prop) hm]
  refine le_trans (lintegral_mono (g:=fun s => ENNReal.ofReal ((X s-a)^2 / R)) ?_) ?_
  · intro s
    apply ENNReal.ofReal_le_ofReal
    have he := abs_sub_abs_le_abs_sub (X s) a
    have hh : |X s-a|-R ≤ (X s-a)^2/R := by
      rw [le_div_iff₀ hR]
      nlinarith [sq_abs (X s-a),sq_nonneg (|X s-a|-R)]
    linarith only [hh,he,ha]
  · rw [← ofReal_integral_eq_lintegral_ofReal (hi.div_const R)
        (ae_of_all _ (fun s => div_nonneg (sq_nonneg _) hR.le)), integral_div]
    apply ENNReal.ofReal_le_ofReal
    rw [div_le_iff₀ hR,show ε*R = C by unfold R; field_simp]
    exact hb

theorem expectation_of_limit {Q : ProbabilityMeasure ℝ} {p : ℕ → ProbabilityMeasure Ω}
    {f : ℕ → Ω → ℝ} (hm : ∀ n, Measurable (f n))
    (hq : Tendsto (fun n => (p n).map (f n)) atTop (𝓝 Q))
    (ha : Tendsto (fun n => ∫ s,f n s ∂(p n : Measure Ω)) atTop (𝓝 a))
    (hC : 0 < C)
    (hh : ∀ᶠ n in atTop, let v := ∫ s,f n s ∂(p n : Measure Ω)
      Integrable (fun s => (f n s-v)^2) (p n : Measure Ω) ∧
      (∫ s,(f n s-v)^2 ∂(p n : Measure Ω)) ≤ C) :
    Integrable id (Q : Measure ℝ) ∧ (∫ x,x ∂(Q : Measure ℝ)) = a := by
  obtain ⟨N,hN⟩ := eventually_atTop.1 (hh.and
    (ha.abs.eventually (ge_mem_nhds (lt_add_one |a|))))
  let j : ℕ → ℕ := fun n => N+n
  have ht : Tendsto j atTop atTop := tendsto_atTop_mono
    (show ∀ n, id n ≤ j n from fun _ => Nat.le_add_left ..) tendsto_id
  have hu : ∀ ε : ℝ, 0 < ε → ∃ M : ℝ, 0 ≤ M ∧ ∀ n,
      (∫⁻ x, ENNReal.ofReal (|id x|-M)
        ∂(((p (j n)).map (f (j n))) : Measure ℝ)) ≤ ENNReal.ofReal ε := by
    intro ε hε
    refine ⟨|a|+1+C/ε, by positivity, fun n => ?_⟩
    obtain ⟨⟨hi,hb⟩,he⟩ := hN (j n) (Nat.le_add_right ..)
    exact tail_integral (hm _) hε hC he hi hb
  obtain ⟨hi,he⟩ := tendsto_integral_of_tendsto_of_uniformIntegrable (hq.comp ht) continuous_id hu
  refine ⟨hi,tendsto_nhds_unique he ((ha.comp ht).congr' ?_)⟩
  refine Eventually.of_forall fun n => ?_
  exact (integral_map (hm (j n)).aemeasurable (f:=id) aestronglyMeasurable_id).symm

end LPP.OutputMean
