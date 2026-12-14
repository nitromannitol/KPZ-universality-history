module

public import LPP.ProfileTight.Oscillation
public import LPP.ProfileTight.Compact
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Finite covers and uniform control on compact intervals -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileTight

open Landscape Directional

variable {Ω : Type*} [MeasurableSpace Ω] {L C ε δ : ℝ} {K : Set ℝ} {n m : ℕ}

private def centers (n m : ℕ) : Finset ℤ := Finset.Icc (-((n*m:ℕ):ℤ)) (n*m)

private theorem card_centers (n : ℕ) (hm : 1 ≤ m) :
    ((centers n m).card:ℝ) ≤ (2*(n:ℝ)+1)*m := by
  have ht : (centers n m).card ≤ (2*n+1)*m := by
    rw [centers,Int.card_Icc,add_mul,mul_assoc,one_mul]
    omega
  exact_mod_cast ht

private theorem covers {x : ℝ} (hx : |x| ≤ n) (hm : 1 ≤ m) :
    ∃ i ∈ centers n m, |x-(i:ℝ)/m| ≤ 1/m := by
  refine ⟨⌊x*m⌋,Finset.mem_Icc.mpr ?_,?_⟩
  · obtain ⟨hx₁,hx₂⟩ := abs_le.mp hx
    constructor
    · apply Int.le_floor.mpr
      push_cast
      rw [← neg_mul]
      exact mul_le_mul_of_nonneg_right hx₁ (by positivity)
    rw [← Int.cast_le (R:=ℝ)]
    push_cast
    exact (Int.floor_le _).trans (mul_le_mul_of_nonneg_right hx₂ (by positivity))
  have hm' : 0 < (m:ℝ) := by positivity
  rw [show x-(⌊x*m⌋:ℝ)/m = (x*m-⌊x*m⌋)/m by rw [sub_div,mul_div_cancel_right₀ x hm'.ne'],abs_div,abs_of_pos hm']
  refine div_le_div_of_nonneg_right ?_ hm'.le
  rw [abs_of_nonneg (sub_nonneg.mpr (Int.floor_le _))]
  linarith only [Int.lt_floor_add_one (x*m)]

private theorem select_mesh (n : ℕ) (hC : 0 < C) (hδ : 0 < δ) (hε : 0 < ε) :
    ∃ m : ℕ, 1 ≤ m ∧ ((centers n m).card:ℝ) * ((6*C/δ)^8 * (1/(m:ℝ))^4) ≤ ε := by
  obtain ⟨m,hm⟩ := exists_nat_gt (max 1 ((2*(n:ℝ)+1)*(6*C/δ)^8/ε))
  have hm₀ := (le_max_left _ _).trans hm.le
  have hm₁ : 1 ≤ m := by exact_mod_cast hm₀
  have hm' : 0 < (m:ℝ) := by positivity
  refine ⟨m,hm₁,?_⟩
  calc
    _ ≤ ((2*(n:ℝ)+1)*m) * ((6*C/δ)^8 * (1/(m:ℝ))^4) :=
      mul_le_mul_of_nonneg_right (card_centers n hm₁) (by positivity)
    _ = ((2*(n:ℝ)+1)*(6*C/δ)^8) / (m:ℝ)^3 := by field_simp
    _ ≤ ε := by
      rw [div_le_iff₀ (by positivity),mul_comm ε,← div_le_iff₀ hε]
      exact ((le_max_right _ _).trans hm.le).trans (le_self_pow₀ hm₀ (by decide))

private theorem select_height (n : ℕ) (C : ℝ) (hε : 0 < ε) :
    ∃ B : ℝ, 0 < B ∧ (6*C/B)^8 * (n:ℝ)^4 ≤ ε := by
  have ht : Tendsto (fun B : ℝ => (6*C/B)^8 * (n:ℝ)^4) atTop (𝓝 0) := by
    simpa using (((tendsto_const_nhds (x:=6*C)).div_atTop tendsto_id).pow 8).mul_const
      ((n:ℝ)^4)
  exact ((eventually_gt_atTop 0).and (ht.eventually (ge_mem_nhds hε))).exists

theorem uniform (hC : 0 < C) (hK : IsCompact K) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ {L : ℝ}, 0 < L →
      ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
        (X : ℤ → Ω → ℝ), (∀ ω, X 0 ω = 0) → Blocks P X C →
          P.real {ω | ¬Bounds K B η δ (path L (fun i => X i ω))} ≤ ε := by
  obtain ⟨r,hr⟩ := hK.exists_bound_of_continuousOn (f:=id) continuousOn_id
  obtain ⟨n,hn⟩ := exists_nat_gt (max (0:ℝ) r)
  have hn' := (le_max_left _ _).trans_lt hn
  have hx (x : ℝ) (h : x ∈ K) : |x| ≤ n := by
    rw [← Real.norm_eq_abs]
    exact (hr x h).trans ((le_max_right _ _).trans hn.le)
  obtain ⟨m,hm,hm'⟩ := select_mesh n hC hδ (half_pos hε)
  obtain ⟨B,hB,hB'⟩ := select_height n C (half_pos hε)
  have ht : 0 < 1/(m:ℝ) := by positivity
  refine ⟨B,1/m,ht,?_⟩
  intro L hL Ω _ P _ X hz hb
  let E := {ω | B < osc L n 0 X ω}
  let G (i : ℤ) := {ω | δ < osc L (1/m) (i/m) X ω}
  have hG : P.real (⋃ i ∈ centers n m, G i) ≤ ε/2 := by
    refine (measureReal_biUnion_finset_le ..).trans ((Finset.sum_le_sum
      (fun (i : ℤ) _ => hb.tail hC hL ht ((i:ℝ)/m) hδ)).trans (le_trans ?_ hm'))
    rw [Finset.sum_const,nsmul_eq_mul]
  refine (measureReal_mono ?_ (measure_ne_top P (E ∪ ⋃ i ∈ centers n m, G i))).trans
    ((measureReal_union_le ..).trans ((add_le_add ((hb.tail hC hL hn' 0 hB).trans hB') hG).trans_eq
      (add_halves _)))
  intro ω hω
  by_contra he
  have hE : osc L n 0 X ω ≤ B := le_of_not_gt fun h => he (Or.inl h)
  apply hω
  constructor
  · intro x h
    have hv := path_sub_le (y:=0) X ω hL
      (show |x-0| ≤ 2*(n:ℝ) by rw [sub_zero]; linarith only [hx x h,hn'])
      (by simp) (by simpa using hx x h)
    have hz' : path L (fun i => X i ω) 0 = 0 := by
      rw [path_apply,mul_zero,← Int.cast_zero (R:=ℝ),blend_int,hz,zero_div,Int.cast_zero]
    rw [hz',sub_zero] at hv
    exact hv.trans hE
  intro x h y _ hd
  rw [Real.dist_eq] at hd
  obtain ⟨i,hi,hxi⟩ := covers (hx x h) hm
  have hyi : |y-(i:ℝ)/m| ≤ 2*(1/m) := by
    rw [abs_sub_comm] at hd
    linarith only [abs_sub_le y x ((i:ℝ)/m),hd,hxi]
  refine (path_sub_le X ω hL (by linarith only [hxi,ht]) hyi hd).trans ?_
  exact le_of_not_gt fun hh => he (Or.inr (mem_iUnion₂.mpr ⟨i,hi,hh⟩))

end LPP.ProfileTight
