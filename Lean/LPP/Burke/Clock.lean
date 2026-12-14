module

public import LPP.Burke.Transform
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Conditional independence of increments across the random clock -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Evolution
open TwoSided (IsBrownian)
open scoped NNReal

variable {W : ProbabilityMeasure Curve} {n : ℕ}

abbrev ClockSample := Row × Curve

def clock (n : ℕ) (x : Row) (i : ℤ) := walk x i / space n 1

def ticks (n : ℕ) (z : ClockSample) : Row := fun i =>
  scale n 2 * Real.sqrt 2 * (z.2 (clock n z.1 i) - z.2 (clock n z.1 (i-1)))

@[fun_prop] theorem measurable_clock (n : ℕ) (i : ℤ) :
    Measurable (fun x => clock n x i) := by unfold clock; fun_prop

@[fun_prop] theorem measurable_ticks (n : ℕ) : Measurable (ticks n) := by
  refine Measurable.of_eval fun i => ?_
  have hm (j : ℤ) : Measurable (fun z : ClockSample => z.2 (clock n z.1 j)) :=
    continuous_eval.measurable.comp (measurable_snd.prodMk
      ((measurable_clock n j).comp measurable_fst))
  exact measurable_const.mul ((hm i).sub (hm (i-1)))

theorem tick_map (hW : IsBrownian W) (hn : 0 < n) (x : Row) (i : ℤ) :
    (W : Measure Curve).map (fun w => ticks n (x,w) i) =
      (W : Measure Curve).map (fun w => atClock (x i,w)) := by
  have he : (scale n 2 * Real.sqrt 2)^2 = 8 * space n 1 := by
    have hs : space n 1 = ((n:ℝ)^(1/3:ℝ))^2 := by
      simp only [space,one_mul,← Real.rpow_mul_natCast (Nat.cast_nonneg n)]
      norm_num
    rw [hs,mul_pow,Real.sq_sqrt (by norm_num)]
    unfold scale
    ring
  have hw : clock n x i - clock n x (i-1) = x i / space n 1 := by
    rw [clock,clock,← sub_div]
    exact congrArg (· / space n 1) (congrFun (inc_walk x) i)
  have hg := (gaussianReal_const_mul (hW.increments (clock n x (i-1)) (clock n x i))
    (scale n 2 * Real.sqrt 2)).map_eq
  refine hg.trans (Eq.trans ?_ (hW.eval_law (8*x i)).map_eq.symm)
  rw [mul_zero,hw]
  congr 1
  apply NNReal.eq
  simp only [NNReal.coe_mul,NNReal.coe_mk,coe_nnNorm,Real.norm_eq_abs,he,abs_div,
    abs_of_pos (space_pos hn zero_lt_one),abs_mul,abs_of_pos (by norm_num : (0:ℝ)<8)]
  have hs := space_pos hn zero_lt_one
  field_simp

theorem ticks_independent (hW : IsBrownian W) (hn : 0 < n) {x : Row} (hx : ∀ i, 0 ≤ x i) :
    iIndepFun (fun i w => ticks n (x,w) i) (W : Measure Curve) := by
  have hm : Monotone (clock n x) := fun _ _ hij =>
    div_le_div_of_nonneg_right (walk_mono hx hij) (space_pos hn zero_lt_one).le
  have hd := hW.disjoint (fun i => clock n x (i-1)) (clock n x)
    (fun i => hm (by omega)) (by
      intro i j hij
      rcases lt_or_gt_of_ne hij with h|h
      · exact Or.inl (hm (by omega))
      · exact Or.inr (hm (by omega)))
  exact hd.comp (fun _ r => scale n 2 * Real.sqrt 2 * r) (by fun_prop)

private def clockProb (W : ProbabilityMeasure Curve) (s : Set ℝ) (a : ℝ) :=
  (W : Measure Curve) ((fun w => atClock (a,w)) ⁻¹' s)

private lemma prob_meas (W : ProbabilityMeasure Curve) {s : Set ℝ} (hs : MeasurableSet s) :
    Measurable (clockProb W s) :=
  measurable_measure_prodMk_left (ν:=W) (measurable_atClock hs)

theorem ticks_preserving (hW : IsBrownian W) (hn : 0 < n) :
    MeasurePreserving (ticks n) (noise.prod (W : Measure Curve)) symmetric := by
  have := difference_probability symmetric_rate
  refine ⟨measurable_ticks n,Measure.eq_infinitePi (fun _ : ℤ => difference (1/2)) ?_⟩
  intro s t ht
  have hs := MeasurableSet.pi s.countable_toSet (fun i _ => ht i)
  rw [Measure.map_apply (measurable_ticks n) hs,Measure.prod_apply ((measurable_ticks n) hs)]
  let X (i : ℤ) (x : Row) := clockProb W (t i) (x i)
  have hi : iIndepFun X noise := iIndepFun_infinitePi (P:=fun _ : ℤ => DV.weights)
    (X:=fun i => clockProb W (t i)) (fun i => prob_meas W (ht i))
  have hm (i : ℤ) : Measurable (X i) := (prob_meas W (ht i)).comp (measurable_pi_apply i)
  refine Eq.trans ?_ ((lintegral_prod_eq_prod_lintegral_of_indepFun s X hi hm).trans ?_)
  · refine lintegral_congr_ae ?_
    filter_upwards [noise_nonneg] with x hx
    have he : Prod.mk x ⁻¹' (ticks n ⁻¹' (s : Set ℤ).pi t) =
        ⋂ i ∈ s, (fun w => ticks n (x,w) i) ⁻¹' t i := by ext; simp
    rw [he,(ticks_independent hW hn hx).measure_inter_preimage_eq_mul s (fun i _ => ht i)]
    refine Finset.prod_congr rfl fun i _ => ?_
    exact ((Measure.map_apply (by fun_prop) (ht i) (μ:=W)
      (f:=fun w => ticks n (x,w) i)).symm.trans (congrArg (fun μ : Measure ℝ => μ (t i))
        (tick_map hW hn x i))).trans
      (Measure.map_apply (by fun_prop) (ht i) (f:=fun w => atClock (x i,w)))
  · refine Finset.prod_congr rfl fun i _ => ?_
    have hh := (measurePreserving_eval_infinitePi (fun _ : ℤ => DV.weights) i).lintegral_comp
      (prob_meas W (ht i))
    refine hh.trans ?_
    rw [← (clock_law hW).map_eq,Measure.map_apply measurable_atClock (ht i),
      Measure.prod_apply (measurable_atClock (ht i))]
    rfl

end LPP.Burke
