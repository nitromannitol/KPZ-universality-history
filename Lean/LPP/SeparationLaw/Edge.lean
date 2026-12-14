module

public import LPP.SeparationLaw.Error
public import LPP.Directional.BarrierTail
public import LPP.Profile.MomentBasic
public import LPP.Shape.Duality
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Polynomial tails for the perturbation of one layer, p. 110 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open Shape Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p p₀ p₁ C B L D n : ℝ}

theorem edge_tail (hm : MaxBound μ p ν C) (hC : 0 < C)
    (hd : |Shape.slope μ p| ≤ L) (hn : 1 ≤ n) (hD : 0 < D) (t i : ℤ) :
    (ν : Measure State).real {σ | (Real.exp 1*C*(1+D)+L)*(1+Real.log n) <
      |H t σ (i+1)-H t σ i|} ≤ n^(-D) := by
  let x := -(site i t)
  let Y := centeredMax p (price μ p) x (1,-1) 1
  let r := 1+D*Real.log n
  let T := Real.exp 1*C*r
  have hl := Real.log_nonneg hn
  have hr : 1 ≤ r := le_add_of_nonneg_right (mul_nonneg hD.le hl)
  have ht : 0 < T := mul_pos (mul_pos (Real.exp_pos _) hC) (zero_lt_one.trans_le hr)
  have h : (ν : Measure State).real {σ | T < Y σ} ≤ Real.exp (1-r) := by
    refine probability_le_of_eLpNorm ht fun hr' => ?_
    refine (hm _ _ (.inr (.inr rfl)) r hr' 1).trans_eq ?_
    rw [Nat.cast_one,Real.sqrt_one,mul_one]
    unfold T
    rw [← mul_assoc,← mul_assoc,← Real.exp_add,neg_add_cancel,Real.exp_zero,one_mul]
  have he : Real.exp (1-r) = n^(-D) := by
    rw [Real.rpow_def_of_pos (zero_lt_one.trans_le hn)]
    congr 1
    unfold r
    ring
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (h.trans_eq he)
  intro σ hσ
  have hh := pinned_sub_le_centeredMax p (price μ p) t i (k := 1) (i := i+1) (by simp) σ
  simp only [pinned,pin,sub_sub_sub_cancel_right,Int.cast_add,Int.cast_one,
    add_sub_cancel_left,mul_one] at hh
  have hi : |H t σ (i+1)-H t σ i| ≤ Y σ + L := by
    refine le_trans ?_ (add_le_add hh hd)
    simpa only [sub_zero,Shape.slope] using abs_sub_le (H t σ (i+1)-H t σ i) (Shape.slope μ p) 0
  have hu : T+L ≤ (Real.exp 1*C*(1+D)+L)*(1+Real.log n) := by
    unfold T r
    have hL := (abs_nonneg _).trans hd
    have hc' := mul_pos (Real.exp_pos 1) hC
    linarith only [mul_pos hc' hD,mul_nonneg hc'.le hl,mul_nonneg hL hl]
  exact (add_lt_add_iff_right L).mp (hu.trans_lt (lt_of_lt_of_le hσ hi))

theorem row_control_bound {H₀ : ℕ} (i : ℤ) {X : ℝ}
    (hh : ∀ t j : ℤ, (ν : Measure State).real {σ | B < |H t σ (j+1)-H t σ j|} ≤ X) :
    (ν : Measure State).real {σ | ¬ ∀ s ≤ H₀, RowControl s i B σ} ≤
      ((H₀:ℝ)+1)*(H₀+2)*X := by
  let S := Finset.range (H₀+1) ×ˢ Finset.Icc (i-(H₀:ℤ)-1) i
  let E (r : ℕ × ℤ) := {σ | B < |H (-(r.1:ℤ)-1) σ (r.2+1)-H (-(r.1:ℤ)-1) σ r.2|}
  have he : {σ | ¬ ∀ s ≤ H₀, RowControl s i B σ} ⊆ ⋃ r ∈ S, E r := by
    intro σ hσ
    by_contra h
    apply hσ
    intro s hs j hj
    obtain ⟨h₁,h₂⟩ := hj
    have hm : (s,j) ∈ S := Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr (by omega),Finset.mem_Icc.mpr ⟨by omega,h₂⟩⟩
    exact le_of_not_gt (fun hh => h (mem_iUnion₂.mpr ⟨_,hm,hh⟩))
  refine ((measureReal_mono he (measure_ne_top _ _)).trans
    (measureReal_biUnion_finset_le S E)).trans ?_
  refine (Finset.sum_le_sum (s := S) (g := fun _ => X) (fun r _ => hh _ _)).trans_eq ?_
  rw [Finset.sum_const,nsmul_eq_mul]
  have hs : S.card = (H₀+1)*(H₀+2) := by
    unfold S
    rw [Finset.card_product,Finset.card_range,Int.card_Icc]
    congr 1
    omega
  rw [hs,Nat.cast_mul,Nat.cast_add,Nat.cast_add,Nat.cast_one,Nat.cast_ofNat]

end LPP.SeparationLaw
