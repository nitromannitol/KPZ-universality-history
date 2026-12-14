module

public import LPP.HeightChange.Basic
public import LPP.Evolution.TransposeBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Exponential probability of failure of unit control -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

def orient (r : Bool) (h : ℝ) (M : Landscape.Field) := if r then transpose h M else M

@[fun_prop] theorem measurable_orient (r : Bool) (h : ℝ) : Measurable (orient r h) := by
  cases r
  · exact measurable_id
  exact (continuous_transpose _).measurable

abbrev WK (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field) :=
  (W : Measure Curve).prod (ν : Measure Landscape.Field)

theorem real_preimage_le {Ω Ψ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ψ]
    {P : Measure Ω} {Q : Measure Ψ} [IsFiniteMeasure Q] {F : Ω → Ψ}
    (hf : MeasurePreserving F P Q) (S : Set Ψ) : P.real (F ⁻¹' S) ≤ Q.real S :=
  ENNReal.toReal_mono (measure_ne_top _ _) (hf.measure_preimage_le S)

theorem rect_bound (hT : T2 ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (r : Bool) {h : ℝ} (hh : 0 < h) (u z : ℝ), 0 ≤ z →
      ∀ j : ℤ, (ν : Measure Landscape.Field).real
        {M | rect u z j (kh hh (orient r h M))} ≤ C*Real.exp (-c*(z + |(j:ℝ)| + 1)) := by
  obtain ⟨C,c,hC,hc,ht⟩ := hT
  refine ⟨C,c,hC,hc,?_⟩
  intro r h hh u z hz j
  have h₁ : 1 ≤ z + |(j:ℝ)| + 1 := le_add_of_nonneg_left (by positivity)
  cases r
  · exact ht hh _ _ _ h₁
  refine le_trans (measureReal_mono ?_) (ht hh u (u+j) _ h₁)
  rintro M ⟨x,hx,y,hy,he⟩
  refine ⟨y,hy,x,hx,?_⟩
  have heq : kh hh (orient true h M) (x,y) = kh hh M (y,x) := by
    rw [kh,kh]
    change _ * slice hh (transpose h M) (_,_) = _ * slice hh M (_, _)
    rw [slice_transpose]
  rw [heq,sub_sq_comm x y] at he
  exact he

private theorem sum_bound {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] {S : Set Ω} (E : ℤ → Set Ω)
    (he : S ⊆ ⋃ j, E j) {K : ℝ} (hC : 0 ≤ C) (hc : 0 < c) (hK : 1 ≤ K)
    (hs : (∑' j : ℤ, ENNReal.ofReal (Real.exp (c*(2-|(j:ℝ)|)))) ≤ ENNReal.ofReal K)
    (hu : ∀ j : ℤ, P.real (E j) ≤ C*Real.exp (-c*(z+|(j:ℝ)|+1))) :
    P.real S ≤ C*K*Real.exp (-c*z) := by
  have hk := zero_le_one.trans hK
  rw [← ENNReal.ofReal_le_ofReal_iff (by positivity),ofReal_measureReal (measure_ne_top P S)]
  refine (measure_mono he).trans ((measure_iUnion_le _).trans ?_)
  have hb (j : ℤ) : P (E j) ≤ ENNReal.ofReal (C*Real.exp (-c*z)) *
      ENNReal.ofReal (Real.exp (c*(2-|(j:ℝ)|))) := by
    rw [← ENNReal.ofReal_mul (by positivity),← ofReal_measureReal (measure_ne_top P (E j))]
    refine ENNReal.ofReal_le_ofReal ((hu j).trans ?_)
    rw [mul_assoc,← Real.exp_add]
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith only [hc])) hC
  refine (tsum_le_tsum hb).trans ?_
  rw [ENNReal.tsum_mul_left]
  refine (mul_le_mul_right hs _).trans_eq ?_
  rw [← ENNReal.ofReal_mul (by positivity)]
  congr 1
  ring

theorem raw (hW : IsBrownian W) (hT : T2 ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (r : Bool) {h : ℝ} (hh : 0 < h) (u z : ℝ),
      0 ≤ z → ∀ {l : ℝ} {f : Curve}, Lipschitz l f →
        (WK W ν).real {p | ¬Good (kh hh (orient r h p.2)) (input 0 p.1 + f)
          u (2*z+4+(l+2)^2)} ≤ C*Real.exp (-c*z) := by
  obtain ⟨D,d,hD,hd,hk⟩ := rect_bound hT
  let c := min d (1/32)
  have hc : 0 < c := by unfold c; positivity
  obtain ⟨K,hK,hs⟩ := Tube.exists_tsum_exp_int hc
  have := zero_lt_one.trans_le hK
  refine ⟨(D+4)*K,c,by positivity,hc,?_⟩
  intro r h hh u z hz l f hf
  let A (j : ℤ) := {M | rect u z j (kh hh (orient r h M))}
  let E (j : ℤ) : Set (Curve × Landscape.Field) :=
    Prod.snd ⁻¹' A j ∪ Prod.fst ⁻¹' osc u z j
  refine sum_bound (WK W ν) E ?_ (by positivity) hc hK hs ?_
  · intro p hp
    by_contra hu
    have he (j : ℤ) : p ∉ E j := fun h => hu (mem_iUnion.mpr ⟨j,h⟩)
    exact hp (control hz hf (fun j hj => he j (Or.inl hj)) (fun j hj => he j (Or.inr hj)))
  intro j
  have ht : 0 ≤ z + |(j:ℝ)| + 1 := by positivity
  rw [add_mul]
  refine (measureReal_union_le ..).trans (add_le_add ?_ ?_)
  · refine (real_preimage_le measurePreserving_snd (A j)).trans
      ((hk r hh u z hz j).trans (mul_le_mul_of_nonneg_left ?_ hD.le))
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_left ..)) ht)
  refine (real_preimage_le measurePreserving_fst (osc u z j)).trans
    ((osc_tail hW u hz j).trans (mul_le_mul_of_nonneg_left ?_ (by norm_num)))
  exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_right ..)) ht)

end LPP.HeightChange
