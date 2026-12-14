module

public import LPP.SlopeCycle.Density
public import LPP.LocalChange.Joint
public import LPP.Growth.BoostMoment
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A second moment estimate for replacing three changes by local copies -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.SlopeCycle
open Landscape Evolution TwoSided ParabolicBox HeightChange BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h r a b x y z p q s : ℝ}

open LocalChange (Moment)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X Y Z X' Y' Z' : Ω → ℝ} {C c d : ℝ}

private theorem exp_bound (hc : 0 < c) (hpq : |p-q| ≤ c/3) (hqs : |q-s| ≤ c/3)
    (hsp : |s-p| ≤ c/3) (x y z : ℝ) :
    Real.exp (contrast p q s x y z) ^ 2 ≤
      Real.exp (c* |x|) + Real.exp (c* |y|) + Real.exp (c* |z|) := by
  have h (a t : ℝ) (ha : |a| ≤ c/3) : a*t ≤ c/3 * |t| := by
    exact (le_abs_self _).trans ((abs_mul ..).le.trans
      (mul_le_mul_of_nonneg_right ha (abs_nonneg _)))
  have he : contrast p q s x y z + contrast p q s x y z ≤ c * max (max |x| |y|) |z| := by
    unfold contrast
    linarith only [h _ x hpq,h _ y hqs,h _ z hsp,
      mul_le_mul_of_nonneg_left ((le_max_left |x| |y|).trans (le_max_left _ |z|)) hc.le,
      mul_le_mul_of_nonneg_left ((le_max_right |x| |y|).trans (le_max_left _ |z|)) hc.le,
      mul_le_mul_of_nonneg_left (le_max_right (max |x| |y|) |z|) hc.le]
  rw [pow_two,← Real.exp_add]
  refine (Real.exp_le_exp.mpr he).trans ?_
  rcases max_choice (max |x| |y|) |z| with h₁|h₁
  · rw [h₁]
    rcases max_choice |x| |y| with h₂|h₂ <;>
      rw [h₂] <;> linarith only [Real.exp_pos (c* |x|),Real.exp_pos (c* |y|),Real.exp_pos (c* |z|)]
  rw [h₁]
  exact le_add_of_nonneg_left (by positivity)

def exponential (p q s : ℝ) (X Y Z : Ω → ℝ) (t : Ω) :=
  Real.exp (contrast p q s (X t) (Y t) (Z t))

@[fun_prop] theorem measurable_exponential (p q s : ℝ) (hx : Measurable X)
    (hy : Measurable Y) (hz : Measurable Z) : Measurable (exponential p q s X Y Z) := by
  unfold exponential contrast
  fun_prop

omit [IsProbabilityMeasure P] in
theorem second (hc : 0 < c) (hpq : |p-q| ≤ c/3) (hqs : |q-s| ≤ c/3)
    (hsp : |s-p| ≤ c/3) (hx : Measurable X) (hy : Measurable Y) (hz : Measurable Z)
    (hX : Moment P C c X) (hY : Moment P C c Y) (hZ : Moment P C c Z) :
    MemLp (exponential p q s X Y Z) 2 P ∧
      (∫ t, exponential p q s X Y Z t ^ 2 ∂P) ≤ 3*C := by
  have hf := measurable_exponential p q s hx hy hz
  have hxy : Integrable (fun t => Real.exp (c* |X t|) + Real.exp (c* |Y t|)) P :=
    hX.1.add hY.1
  have hi : Integrable (fun t => Real.exp (c* |X t|) + Real.exp (c* |Y t|) + Real.exp (c* |Z t|)) P :=
    hxy.add hZ.1
  have hu : Integrable (fun t => exponential p q s X Y Z t ^ 2) P := by
    refine hi.mono' (by fun_prop) ?_
    refine ae_of_all _ fun t => ?_
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
    exact exp_bound hc hpq hqs hsp ..
  refine ⟨(memLp_two_iff_integrable_sq hf.aestronglyMeasurable).mpr hu,?_⟩
  refine (integral_mono hu hi fun t => exp_bound hc hpq hqs hsp ..).trans ?_
  rw [integral_add hxy hZ.1,integral_add hX.1 hY.1]
  linarith only [hX.2,hY.2,hZ.2]

private theorem loss (hX : MemLp X 2 P) (hY : MemLp Y 2 P)
    (hC : 0 < C) (hx : (∫ t, X t ^ 2 ∂P) ≤ 3*C)
    (hy : ∀ t, 0 ≤ Y t) {B : Set Ω} (hB : MeasurableSet B)
    (he : ∀ t, t ∉ B → X t = Y t) :
    (∫ t, X t ∂P) - (∫ t, Y t ∂P) ≤ Real.sqrt (P.real B) * Real.sqrt (3*C) := by
  have hi := hX.integrable (by norm_num)
  have hj := hY.integrable (by norm_num)
  have hh := Growth.fallback_integral hB hX (Real.sqrt_nonneg (3*C))
    (by rw [Real.sq_sqrt (by positivity)]; exact hx)
  rw [← integral_sub hi hj]
  apply le_trans _ hh
  refine integral_mono (hi.sub hj) (hi.indicator hB) fun t => ?_
  change X t - Y t ≤ B.indicator X t
  by_cases ht : t ∈ B
  · rw [indicator_of_mem ht]
    exact sub_le_self _ (hy t)
  rw [indicator_of_notMem ht,he t ht,sub_self]

theorem compare (hc : 0 < c) (hC : 0 < C)
    (hpq : |p-q| ≤ c/3) (hqs : |q-s| ≤ c/3) (hsp : |s-p| ≤ c/3)
    (hx : Measurable X) (hy : Measurable Y) (hz : Measurable Z)
    (hx' : Measurable X') (hy' : Measurable Y') (hz' : Measurable Z')
    (hX : Moment P C c X) (hY : Moment P C c Y) (hZ : Moment P C c Z)
    (hX' : Moment P C c X') (hY' : Moment P C c Y') (hZ' : Moment P C c Z')
    (he₁ : P.real {t | X t ≠ X' t} ≤ d)
    (he₂ : P.real {t | Y t ≠ Y' t} ≤ d)
    (he₃ : P.real {t | Z t ≠ Z' t} ≤ d) :
    |(∫ t, exponential p q s X Y Z t ∂P) - (∫ t, exponential p q s X' Y' Z' t ∂P)| ≤
      Real.sqrt (3*d) * Real.sqrt (3*C) := by
  let B := {t | X t ≠ X' t} ∪ {t | Y t ≠ Y' t} ∪ {t | Z t ≠ Z' t}
  have hm : MeasurableSet B :=
    ((measurableSet_eq_fun hx hx').compl.union (measurableSet_eq_fun hy hy').compl).union
      (measurableSet_eq_fun hz hz').compl
  have hb : P.real B ≤ 3*d :=
    (measureReal_union_le ..).trans ((add_le_add ((measureReal_union_le ..).trans
      (add_le_add he₁ he₂)) he₃).trans_eq (by ring))
  have he (t : Ω) (ht : t ∉ B) : exponential p q s X Y Z t = exponential p q s X' Y' Z' t := by
    simp only [B,mem_union,mem_ofPred_eq,not_or,not_not] at ht
    rw [exponential,exponential,ht.1.1,ht.1.2,ht.2]
  obtain ⟨hi,h₁⟩ := second hc hpq hqs hsp hx hy hz hX hY hZ
  obtain ⟨hj,h₂⟩ := second hc hpq hqs hsp hx' hy' hz' hX' hY' hZ'
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hb) (Real.sqrt_nonneg _))
  rw [abs_sub_le_iff]
  exact ⟨loss hi hj hC h₁ (fun _ => (Real.exp_pos _).le) hm he,
    loss hj hi hC h₂ (fun _ => (Real.exp_pos _).le) hm (fun t ht => (he t ht).symm)⟩

end LPP.SlopeCycle
