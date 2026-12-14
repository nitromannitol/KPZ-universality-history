module

public import LPP.ProfileRate.Proposition
public import LPP.Contact.Intercept
public import LPP.Frequency.Power
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Every height is a record, p. 138 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

abbrev W (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) {T : ℤ} (hT : 0 < T) : ℝ :=
  width μ (label μ d) hT

abbrev A (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) {T : ℤ} (hT : 0 < T) : ℝ :=
  costScale μ (label μ d) hT

def M (μ : Measure ℝ) [IsProbabilityMeasure μ] (d t : ℝ) : ℝ :=
  velocity μ (d-t) - velocity μ (d+t)

theorem W_one (hμ : ConditionB μ) (d : ℝ) (hT : 0 < T) : 1 ≤ W μ d hT := by
  unfold W
  exact_mod_cast widthAt_pos hμ (mean_lt_label hμ d) (hm := hT) le_rfl

theorem W_pos (hμ : ConditionB μ) (d : ℝ) (hT : 0 < T) : 0 < W μ d hT :=
  zero_lt_one.trans_le (W_one hμ d hT)

theorem A_pos (hμ : ConditionB μ) (d : ℝ) (hT : 0 < T) : 0 < A μ d hT :=
  costScale_pos hμ (mean_lt_label hμ d) hT

theorem M_pos (hμ : ConditionB μ) (d : ℝ) (ht : 0 < t) : 0 < M μ d t :=
  sub_pos.mpr (strictAnti_velocity hμ (by linarith only [ht]))

theorem M_mono (hμ : ConditionB μ) (d : ℝ) : Monotone (M μ d) :=
  fun _ _ h => sub_le_sub ((strictAnti_velocity hμ).antitone (sub_le_sub_left h d))
    ((strictAnti_velocity hμ).antitone (add_le_add_right h d))

theorem label_mem (hμ : ConditionB μ) (hd : |d| ≤ R) :
    label μ d ∈ Icc (label μ (-R)) (label μ R) :=
  ⟨(strictMono_label hμ).monotone (abs_le.mp hd).1,
   (strictMono_label hμ).monotone (abs_le.mp hd).2⟩

theorem label_interval (hμ : ConditionB μ) (hR : 0 ≤ R) : label μ (-R) ≤ label μ R :=
  (strictMono_label hμ).monotone (neg_le_self hR)

theorem Λ_sqrt (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ r : ℝ, 1 ≤ r →
      c * Real.sqrt r ≤ Λ μ p r ∧ Λ μ p r ≤ C * Real.sqrt r := by
  obtain ⟨c,C,hc,hC,hs⟩ := ProfileRate.scale_bounds hμ hp₀ hI
  obtain ⟨B,hB,hb⟩ := height_bounds hμ hp₀ hI
  have hp := zero_lt_one.trans_le hB
  refine ⟨c,C*Real.sqrt B,hc,by positivity,?_⟩
  intro p hp' r hr
  obtain ⟨_,hl,hu⟩ := hb p hp' r hr
  obtain ⟨ha,hd⟩ := hs p hp' (height_pos μ p r)
  refine ⟨(mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hl) hc.le).trans ha,
    hd.trans ((mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hu) hC.le).trans_eq ?_)⟩
  rw [Real.sqrt_mul hp.le, mul_assoc]

theorem all_records (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ p hT (1/4) B := by
  obtain ⟨c,_,hc,_,hs⟩ := ProfileRate.scale_bounds hμ hp₀ hI
  obtain ⟨_,C,_,hC,hl⟩ := Λ_sqrt hμ hp₀ hI
  refine ⟨max 1 (C/c),le_max_left ..,?_⟩
  intro p hp T hT r hr hw
  have hr' := zero_lt_one.trans_le hr
  have hw' := hr'.trans_le hw
  have hb : Real.sqrt (r / width μ p hT) ≤ (r / width μ p hT)^(1/4:ℝ) := by
    rw [Real.sqrt_eq_rpow]
    exact Real.rpow_le_rpow_of_exponent_ge (div_pos hr' hw')
      ((div_le_one hw').mpr hw) (by norm_num)
  refine (hl p hp r hr).2.trans ?_
  refine le_trans ?_ (mul_le_mul (mul_le_mul (le_max_right 1 (C/c)) hb
    (Real.sqrt_nonneg _) (by positivity)) (hs p hp hT).1 (by positivity) (by positivity))
  rw [Real.sqrt_div hr'.le]
  have := Real.sqrt_pos.mpr hw'
  apply le_of_eq
  field_simp

end LPP.NeighborWidth
