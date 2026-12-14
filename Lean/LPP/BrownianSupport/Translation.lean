module

public import LPP.BrownianSupport.Independent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Absolute continuity under piecewise linear shifts -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

open scoped NNReal

def Allowed (W : ProbabilityMeasure Curve) (g : Curve) : Prop :=
  (W : Measure Curve).map (· + g) ≪ (W : Measure Curve)

theorem allowed_zero (W : ProbabilityMeasure Curve) : Allowed W 0 := by
  unfold Allowed
  simp only [add_zero,Measure.map_id']
  exact Measure.AbsolutelyContinuous.rfl

theorem Allowed.add (hf : Allowed W f) (hg : Allowed W g) : Allowed W (f+g) := by
  unfold Allowed at *
  have he := (hf.map (measurable_id.add_const g)).trans hg
  simp only [id_eq] at he
  rw [Measure.map_map (by fun_prop) (by fun_prop)] at he
  simpa only [Function.comp_def,add_assoc] using he

theorem allowed_sum (n : ℕ) (u : ℕ → Curve) (hu : ∀ i < n, Allowed W (u i)) :
    Allowed W (∑ i ∈ Finset.range n, u i) := by
  induction n with
  | zero => simpa using allowed_zero W
  | succ n ih =>
    rw [Finset.sum_range_succ]
    exact (ih fun i hi => hu i (by omega)).add (hu n (by omega))

def join (a b : ℝ) (z : ℝ × Curve) : Curve := z.2 + (z.1 / (b-a)) • ramp a b

@[fun_prop] theorem continuous_join (a b : ℝ) : Continuous (join a b) := by
  unfold join
  fun_prop

theorem join_shift (hab : a < b) (q : ℝ) (w : Curve) :
    join a b (increment a b w + q * (b-a),residual a b w) = w + q • ramp a b := by
  ext x
  change w x - (ramp a b x / (b-a)) * increment a b w +
    ((increment a b w + q * (b-a))/(b-a)) * ramp a b x = w x + q * ramp a b x
  have hd := sub_ne_zero.mpr hab.ne'
  field_simp
  ring

theorem tilt_law (hW : IsBrownian W) (hab : a < b) (q : ℝ) :
    (W : Measure Curve).map (· + q • ramp a b) =
      ((gaussianReal (q * (b-a)) ‖b-a‖₊).prod
        ((W : Measure Curve).map (residual a b))).map (join a b) := by
  have he : (gaussianReal 0 ‖b-a‖₊).map (· + q * (b-a)) = gaussianReal (q * (b-a)) ‖b-a‖₊ := by
    rw [gaussianReal_map_add_const,zero_add]
  have hp := Measure.map_prod_map (gaussianReal 0 ‖b-a‖₊)
    ((W : Measure Curve).map (residual a b)) (measurable_id.add_const (q * (b-a))) measurable_id
  simp only [id_eq] at hp
  rw [he,Measure.map_id,← joint_law hW hab] at hp
  rw [hp,Measure.map_map (continuous_join a b).measurable (by fun_prop),
    Measure.map_map (by fun_prop) (by fun_prop)]
  exact congrArg (fun F : Curve → Curve => (W : Measure Curve).map F)
    (funext fun w => (join_shift hab q w).symm)

theorem allowed_ramp (hW : IsBrownian W) (hab : a < b) (q : ℝ) :
    Allowed W (q • ramp a b) := by
  have hd : ‖b-a‖₊ ≠ 0 := nnNorm_ne_zero_iff.mpr (sub_ne_zero.mpr hab.ne')
  have ht := ((gaussianReal_absolutelyContinuous (q * (b-a)) hd).trans
    (gaussianReal_absolutelyContinuous' 0 hd)).prod
      (Measure.AbsolutelyContinuous.rfl (μ := (W : Measure Curve).map (residual a b)))
  have he := tilt_law hW hab 0
  simp only [zero_smul,add_zero,Measure.map_id',zero_mul] at he
  have hp := ht.map (continuous_join a b).measurable
  rw [← he] at hp
  unfold Allowed
  rw [tilt_law hW hab]
  exact hp

end LPP.BrownianSupport
