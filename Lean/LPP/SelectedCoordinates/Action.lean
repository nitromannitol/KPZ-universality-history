module

public import LPP.SelectedCoordinates.Power
public import LPP.SelectedCoordinates.Sum
public import LPP.RecoveryBox.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Comparing displaced partial derivatives with the ordinary law -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {T : Row → ℝ} {S L ρ C : ℝ}
open ReportRatio (δ)

theorem signed_decay (he : RecoveryBox.Compares μ ν d ρ C n) (hC : 0 < C)
    (hw : RecoveryBox.WindowTest n T S L) (hj : |j| ≤ (n:ℤ)) (hl : |l| ≤ (n:ℤ)) :
    |signedD μ ν j l T - (if j < l then 1 else 0) *
      (δ μ d * (∫ σ, T (H 0 σ) ∂(ν:Measure State)))| ≤
    C * (decay ρ (l-j)*S + (n:ℝ)^(-(7/16:ℝ))*L) := by
  have hS := hw.positive
  have hL := hw.slope
  by_cases h : j < l
  · rw [ite_eq_left h,one_mul,decay,ite_eq_left (sub_pos.mpr h)]
    exact he j l hj hl h T S L hw
  rw [ite_eq_right h,zero_mul,sub_zero,signedD_reverse μ ν (le_of_not_gt h),abs_zero]
  have := decay_nonneg ρ (l-j)
  positivity

theorem action_decay (he : RecoveryBox.Compares μ ν d ρ C n) (hC : 0 < C)
    (hw : RecoveryBox.WindowTest n T S L) (hj : |j| ≤ (n:ℤ)) (hl : |l| ≤ (n:ℤ)) :
    |action μ ν j l T -
      ((1-2*share j l) * (δ μ d * (∫ σ, T (H 0 σ) ∂(ν:Measure State))))| ≤
    C * ((decay ρ (l-j) + decay ρ (j-l))*S + 2*((n:ℝ)^(-(7/16:ℝ))*L)) := by
  rw [show 1-2*share j l = (if j < l then 1 else 0) - (if l < j then 1 else 0)
      by unfold share; split_ifs <;> first | omega | norm_num,
    sub_mul,action,sub_sub_sub_comm]
  exact (abs_sub ..).trans ((add_le_add (signed_decay he hC hw hj hl)
    (signed_decay he hC hw hl hj)).trans_eq (by ring))

theorem avg_action (he : RecoveryBox.Compares μ ν d ρ C n) (hC : 0 < C)
    (hw : RecoveryBox.WindowTest n T S L) (hρ : ρ ∈ Ioo (0:ℝ) (1/4))
    (hn : 0 < n) (t : ℤ) (hl : |l| ≤ (n:ℤ)) :
    |avg n t (fun j => action μ ν j l T) -
      avg n t (fun j => (1-2*share j l) * (δ μ d * (∫ σ, T (H 0 σ) ∂(ν:Measure State))))| ≤
    C * (8*(n:ℝ)^(-ρ)*S + 4*((n:ℝ)^(-(7/16:ℝ))*L)) := by
  rw [← avg_sub,avg,abs_div,abs_of_nonneg (Nat.cast_nonneg n : (0:ℝ) ≤ n),
    div_le_iff₀ (by positivity)]
  have h (j : ℤ) (hj : j ∈ stations n) :
      |ψ t j * (action μ ν j l T -
        (1-2*share j l) * (δ μ d * (∫ σ, T (H 0 σ) ∂(ν:Measure State))))| ≤
      C * ((decay ρ (l-j)+decay ρ (j-l))*S + 2*((n:ℝ)^(-(7/16:ℝ))*L)) := by
    rw [abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) (abs_ψ t j)).trans
      (action_decay he hC hw (abs_of_station hj) hl)
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum h).trans ?_)
  rw [← Finset.mul_sum, Finset.sum_add_distrib,← Finset.sum_mul, Finset.sum_const,
    nsmul_eq_mul,stations_card]
  exact (mul_le_mul_of_nonneg_left
    (add_le_add_left (mul_le_mul_of_nonneg_right (sum_pair_decay hρ hn hl) hw.positive) _)
    hC.le).trans_eq (by ring)

theorem window_normalized [Fintype ι] [DecidableEq ι] {G : (ι → ℝ) → ℝ}
    (d : ℝ) (hr : ∀ b, |r b| ≤ (n:ℤ)) (hg : ContDiff ℝ 1 G) (hs : ∀ y, |G y| ≤ S)
    (hb : ∀ b y, |testPartial G b y| ≤ L) (hL : 0 ≤ L) :
    RecoveryBox.WindowTest n (G ∘ Y n d r) S (Fintype.card ι * L) := by
  have ht := test_lipschitz_of_partials (hg.differentiable one_ne_zero)
    (fun _ => L.toNNReal) (fun x b => (hb b x).trans (Real.le_coe_toNNReal _))
  simpa only [NNReal.coe_mul,NNReal.coe_natCast,NNReal.coe_sum,Real.coe_toNNReal _ hL,Finset.sum_const,Finset.card_univ,
    nsmul_eq_mul] using RecoveryBox.normalized d hr ht hs

end LPP.SelectedCoordinates
