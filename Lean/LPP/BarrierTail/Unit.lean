module

public import LPP.BarrierTail.Basic
public import LPP.BarrierTransfer.Miss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A global linear envelope from uniform unit window tails -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

variable {h C c : ℝ}

def Held (o : Bool) (h : ℝ) (d : Option ℝ) (r : ℝ) (w : Noise) : Prop :=
  B w 0 = 0 ∧ ∀ x : ℝ, |B w x| ≤ r/4 + |x|/16 ∧
    |evolve h (Seed d w.1) (orient o h w.2) x - Seed d w.1 x| ≤ r/4 + |x|/16

private theorem boxes (P : Measure Noise) [IsProbabilityMeasure P] {G : Set Noise}
    (E : ℤ → Set Noise) (he : G ≤ᵐ[P] ⋃ j, E j)
    {K : ℝ} (hC : 0 ≤ C) (hc : 0 < c) (hK : 1 ≤ K)
    (hs : (∑' j : ℤ, ENNReal.ofReal (Real.exp (c*(2-|(j:ℝ)|)))) ≤ ENNReal.ofReal K)
    (hu : ∀ j : ℤ, P.real (E j) ≤ C*Real.exp (-c*(r+|(j:ℝ)|+1))) :
    P.real G ≤ C*K*Real.exp (-c*r) := by
  have hk := zero_le_one.trans hK
  rw [← ENNReal.ofReal_le_ofReal_iff (by positivity),ofReal_measureReal (measure_ne_top P G)]
  refine (measure_mono_ae he).trans ((measure_iUnion_le _).trans ?_)
  have hb (j : ℤ) : P (E j) ≤ ENNReal.ofReal (C*Real.exp (-c*r)) *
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

private def excess (r : ℝ) (j : ℤ) : Set Curve :=
  {w | ∃ x ∈ Icc (-|(j:ℝ)|) (|(j:ℝ)|+1), ∃ y ∈ Icc (-|(j:ℝ)|) (|(j:ℝ)|+1),
    (r+|(j:ℝ)|+1)/16 < |input 0 w x - input 0 w y|}

private theorem excess_bound (hW : IsBrownian W) (hr : 16 ≤ r) (j : ℤ) :
    (W : Measure Curve).real (excess r j) ≤ 4 * Real.exp (-(1/8192)*(r+|(j:ℝ)|+1)) := by
  have hj := abs_nonneg (j:ℝ)
  have hd : -|(j:ℝ)| < |(j:ℝ)|+1 := by linarith
  refine (BrownianMax.oscillation hW hd
    (show 0 ≤ (r+|(j:ℝ)|+1)/16 by linarith)).trans ?_
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by norm_num)
  rw [div_le_iff₀ (mul_pos (by norm_num) (sub_pos.mpr hd))]
  nlinarith only [mul_nonneg (show 0 ≤ r+|(j:ℝ)|+1 by linarith)
    (show 0 ≤ 2*r+1 by linarith)]

theorem held_tail (hW : IsBrownian W) (hν : T2 ν) (ht : 0 < t) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (o : Bool) {h : ℝ}, h ≤ t → ∀ d : Option ℝ,
      ∀ r : ℝ, 16 ≤ r → (WK W ν).real {w | ¬Held o h d r w} ≤ C*Real.exp (-c*r) := by
  obtain ⟨D,e,hD,he,hu⟩ := uniform_tail hW hν ht zero_le_one
  let c := min (e/16) (1/8192)
  have hc : 0 < c := by unfold c; positivity
  obtain ⟨K,hK,hs⟩ := Tube.exists_tsum_exp_int hc
  have hk : 0 < K := zero_lt_one.trans_le hK
  refine ⟨(D+4)*K,c,by positivity,hc,?_⟩
  intro o h hh d r hr
  obtain ⟨f,hf,hd⟩ := seed_lipschitz d
  let a (j : ℤ) := (r+|(j:ℝ)|+1)/16
  let E (j : ℤ) : Set Noise :=
    fail o h f ((j:ℝ)-1) 2 (a j) (Real.sqrt (a j)/2) ∪ Prod.fst ⁻¹' excess r j
  refine boxes (WK W ν) E ?_ (by positivity) hc hK hs ?_
  · filter_upwards [measurePreserving_fst.quasiMeasurePreserving.ae (brownian_zero hW)]
      with w hw
    have h₀ : B w 0 = 0 := by simp [B,input_apply,hw]
    intro hn
    by_contra h'
    refine hn ⟨h₀,?_⟩
    intro x
    let j := ⌊x⌋
    have hj : (j:ℝ) ≤ x := Int.floor_le _
    have hj' : x < (j:ℝ)+1 := Int.lt_floor_add_one _
    have ha : a j ≤ r/4 + |x|/16 := by
      have hm : |(j:ℝ)| ≤ |x|+1 := abs_le.mpr (by
        constructor <;> linarith only [hj,hj',neg_le_abs x,le_abs_self x])
      unfold a
      linarith
    have hm : w ∉ E j := fun h => h' (mem_iUnion.mpr ⟨j,h⟩)
    constructor
    · refine le_trans (le_of_not_gt fun hbad => hm (Or.inr ?_)) ha
      refine ⟨x,⟨by linarith only [hj,neg_le_abs (j:ℝ)],
        by linarith only [hj',le_abs_self (j:ℝ)]⟩,0,⟨by simp,by positivity⟩,?_⟩
      change a j < |B w x - B w 0|
      rwa [h₀,sub_zero]
    rw [hd]
    exact le_trans (le_of_not_gt fun hbad =>
      hm (Or.inl ⟨x,⟨by linarith,by linarith⟩,fun hx => hbad.not_ge hx.1⟩)) ha
  intro j
  have hj := abs_nonneg (j:ℝ)
  have ha : 1 ≤ a j := by unfold a; linarith
  have hrj : 0 ≤ r+|(j:ℝ)|+1 := by linarith
  rw [add_mul]
  refine (measureReal_union_le ..).trans (add_le_add ?_ ?_)
  · refine (hu o hh hf j (a j) ha).trans (mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr ?_) hD.le)
    unfold a
    linarith only [mul_le_mul_of_nonneg_right
      (show c ≤ e/16 from min_le_left _ _) hrj]
  refine (real_preimage_le measurePreserving_fst (excess r j)).trans
    ((excess_bound hW hr j).trans (mul_le_mul_of_nonneg_left ?_ (by norm_num)))
  exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_right ..)) hrj)

end LPP.BarrierLength
