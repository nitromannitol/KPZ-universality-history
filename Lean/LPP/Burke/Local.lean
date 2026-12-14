module

public import LPP.Burke.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Burke factorization at a single vertex -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

def difference (p : ℝ) : Measure ℝ :=
  ((expMeasure p).prod (expMeasure (1-p))).map (fun z => z.1-z.2)

def split (x : ℝ × ℝ) : ℝ × ℝ := (x.1-x.2, min x.1 x.2)

def join (z : ℝ × ℝ) : ℝ × ℝ := (z.2 + max z.1 0,z.2 + max (-z.1) 0)

@[fun_prop] theorem measurable_split : Measurable split := by unfold split; fun_prop

@[fun_prop] theorem measurable_join : Measurable join := by unfold join; fun_prop

theorem join_split (x : ℝ × ℝ) : join (split x) = x := by
  rcases le_total x.1 x.2 with h|h
  · ext <;> simp only [join,split,min_eq_left h,max_eq_right (sub_nonpos.mpr h),
      max_eq_left (neg_nonneg.mpr (sub_nonpos.mpr h))] <;> ring
  · ext <;> simp only [join,split,min_eq_right h,max_eq_left (sub_nonneg.mpr h),
      max_eq_right (neg_nonpos.mpr (sub_nonneg.mpr h))] <;> ring

theorem difference_probability (hp : p ∈ Ioo (0:ℝ) 1) : IsProbabilityMeasure (difference p) := by
  have := isProbabilityMeasure_expMeasure hp.1
  have := isProbabilityMeasure_expMeasure (sub_pos.mpr hp.2)
  exact ⟨by rw [difference,Measure.map_apply (by fun_prop) MeasurableSet.univ,
    preimage_univ,measure_univ]⟩

theorem difference_unit (hp : p ∈ Ioo (0:ℝ) 1) :
    ((expMeasure 1).prod (expMeasure 1)).map (fun z => z.1/p-z.2/(1-p)) = difference p := by
  have := isProbabilityMeasure_expMeasure zero_lt_one
  unfold difference
  rw [← expMeasure_div hp.1,← expMeasure_div (sub_pos.mpr hp.2),
    Measure.map_prod_map _ _ (by fun_prop) (by fun_prop),
    Measure.map_map (by fun_prop) (by fun_prop)]
  rfl

theorem split_tail (hp : p ∈ Ioo (0:ℝ) 1) {s : Set ℝ} (hs : MeasurableSet s)
    {t : ℝ} (ht : 0 ≤ t) :
    ((expMeasure p).prod (expMeasure (1-p)))
      ((fun z => z.1-z.2) ⁻¹' s ∩ (Ioi t ×ˢ Ioi t)) =
      difference p s * expMeasure 1 (Ioi t) := by
  have := isProbabilityMeasure_expMeasure hp.1
  have := isProbabilityMeasure_expMeasure (sub_pos.mpr hp.2)
  let f (x : ℝ) := x-t
  have h : (((expMeasure p).prod (expMeasure (1-p))).restrict
      (Ioi t ×ˢ Ioi t)).map (Prod.map f f) =
      expMeasure 1 (Ioi t) • ((expMeasure p).prod (expMeasure (1-p))) := by
    unfold f
    rw [← Measure.prod_restrict,← Measure.map_prod_map _ _ (by fun_prop) (by fun_prop),
      residual hp.1 ht,residual (sub_pos.mpr hp.2) ht,Measure.prod_smul_left,
      Measure.prod_smul_right,smul_smul,← ENNReal.ofReal_mul (Real.exp_pos _).le,
      ← Real.exp_add,survival zero_lt_one,max_eq_left ht]
    rw [show -(p*t) + -((1-p)*t) = -(1*t) by ring]
  have h' := congrArg (fun m : Measure (ℝ × ℝ) => m ((fun z => z.1-z.2) ⁻¹' s)) h
  have hm := hs.preimage (by fun_prop : Measurable (fun z : ℝ × ℝ => z.1-z.2))
  rw [Measure.map_apply (by unfold f; fun_prop) hm,
    Measure.restrict_apply (hm.preimage (by unfold f; fun_prop)),preimage_preimage,
    show (fun z : ℝ × ℝ => (Prod.map f f z).1 - (Prod.map f f z).2) =
      (fun z => z.1-z.2) by ext; simp [f],
    smul_apply,smul_eq_mul,mul_comm] at h'
  rw [h',difference,Measure.map_apply (by fun_prop) hs]


/-- The difference and the minimum of two independent exponentials are independent. -/
theorem split_preserving (hp : p ∈ Ioo (0:ℝ) 1) :
    MeasurePreserving split ((expMeasure p).prod (expMeasure (1-p)))
      ((difference p).prod (expMeasure 1)) := by
  have := isProbabilityMeasure_expMeasure hp.1
  have := isProbabilityMeasure_expMeasure (sub_pos.mpr hp.2)
  have := isProbabilityMeasure_expMeasure zero_lt_one
  have := difference_probability hp
  refine ⟨measurable_split,Measure.ext_prod ?_⟩
  intro s t hs ht
  let P := (expMeasure p).prod (expMeasure (1-p))
  let S : Set (ℝ × ℝ) := (fun z => z.1-z.2) ⁻¹' s
  let X := fun z : ℝ × ℝ => min z.1 z.2
  have hX : Measurable X := by unfold X; fun_prop
  have h₀ : (P.restrict S).map X univ = difference p s := by
    rw [Measure.map_apply hX MeasurableSet.univ,preimage_univ,Measure.restrict_apply_univ,
      difference,Measure.map_apply (by fun_prop) hs]
  have h₁ (a : ℝ) (ha : 0 ≤ a) :
      (P.restrict S).map X (Ioi a) = difference p s * expMeasure 1 (Ioi a) := by
    have hpre : X ⁻¹' Ioi a = Ioi a ×ˢ Ioi a := by ext; simp [X]
    rw [Measure.map_apply hX measurableSet_Ioi,Measure.restrict_apply
      (hX measurableSet_Ioi),hpre,inter_comm]
    exact split_tail hp hs ha
  have he : (P.restrict S).map X = difference p s • expMeasure 1 := by
    refine tail_ext (by rw [h₀,smul_apply,smul_eq_mul,measure_univ,mul_one]) fun a => ?_
    rw [smul_apply,smul_eq_mul]
    rcases le_total 0 a with ha | ha
    · exact h₁ a ha
    · rw [survival zero_lt_one,max_eq_right ha,mul_zero,neg_zero,Real.exp_zero,
        ENNReal.ofReal_one,mul_one]
      have hi := h₁ 0 le_rfl
      rw [survival zero_lt_one,max_self,mul_zero,neg_zero,Real.exp_zero,ENNReal.ofReal_one,
        mul_one] at hi
      exact le_antisymm ((measure_mono (subset_univ _)).trans h₀.le)
        (hi.ge.trans (measure_mono (Ioi_subset_Ioi ha)))
  have h' : (P.restrict S).map X t = (difference p s • expMeasure 1) t := by rw [he]
  rw [Measure.map_apply hX ht,Measure.restrict_apply (hX ht),inter_comm,
    smul_apply,smul_eq_mul] at h'
  rw [Measure.map_apply measurable_split (hs.prod ht),Measure.prod_prod]
  exact h'

theorem join_preserving (hp : p ∈ Ioo (0:ℝ) 1) :
    MeasurePreserving join ((difference p).prod (expMeasure 1))
      ((expMeasure p).prod (expMeasure (1-p))) := by
  refine ⟨measurable_join,?_⟩
  rw [← (split_preserving hp).map_eq,Measure.map_map measurable_join measurable_split,
    show join ∘ split = id from funext join_split,Measure.map_id]

end LPP.Burke
