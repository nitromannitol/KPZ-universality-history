module

public import LPP.RecoveryError.Tail
public import LPP.RecoveryError.Integral
public import LPP.ReportRatio.Mass
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Logarithmic error of the displaced profile in a full window, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.RecoveryError
open Stationary Profile SeparationLaw ReportGrid ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v K V L Q : ℝ}
    {P k n : ℕ} {g : Grid}

def cutoff (c : ℝ) (n : ℕ) : ℝ := 1+c*(1+2*Real.log (2+(n:ℝ)))

theorem Ustar_shifted_tail (hμ : ConditionB μ) (hV : 0 < V) (hK : 1 ≤ K)
    (r : Realization μ v) (hr : r.C ≤ V) (hd : |Shape.slope μ r.p| ≤ L)
    (hg : g.Valid) (hT : 16*g.T ≤ (P:ℤ)) (hP : 2 ≤ P)
    (hn : P ≤ 2*n) (k : ℕ) (t : ℝ) (ht : 0 ≤ t) :
    (truncated μ r.ν g P k K).real {s |
      cutoff (factor V L K) n + factor V L K*t < Ustar n s} ≤ 24 * Real.exp (-t) := by
  let u := (2+(n:ℝ))^2 * Real.exp t
  have hu : 4*(n:ℝ)+1 ≤ u := by
    refine le_trans ?_ (le_mul_of_one_le_right (sq_nonneg _) (Real.one_le_exp_iff.mpr ht))
    linarith only [sq_nonneg (n:ℝ)]
  have hp : (P:ℝ) ≤ u := by
    have h : (P:ℝ) ≤ 2*n := by exact_mod_cast hn
    linarith only [h,hu,Nat.cast_nonneg (α:=ℝ) n]
  have hf : 1+factor V L K*(1+Real.log u) = cutoff (factor V L K) n + factor V L K*t := by
    unfold u cutoff
    rw [Real.log_mul (by positivity) (Real.exp_pos _).ne',Real.log_exp,Real.log_pow]
    push_cast
    ring
  rw [← hf]
  refine (Ustar_tail hμ hV hK r hr hd hg hT hP hp hu k).trans ?_
  rw [Real.rpow_neg_one,Real.exp_neg]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply (inv_le_inv₀ (show 0 < u by unfold u; positivity) (Real.exp_pos _)).mpr
  exact le_mul_of_one_le_left (Real.exp_pos _).le
    (one_le_pow₀ (by linarith only [Nat.cast_nonneg (α:=ℝ) n]))

private theorem cutoff_le {c : ℝ} (hc : 0 < c) (hQ : 0 ≤ Q) (n : ℕ) :
    Q*cutoff c n + c*24 ≤
      ((Q*(1+c)+c*24)/Real.log 2 + 2*Q*c)*Real.log (2+(n:ℝ)) := by
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have h := Real.log_le_log (show (0:ℝ) < 2 by norm_num)
    (le_add_of_nonneg_right (Nat.cast_nonneg (α:=ℝ) n))
  have hh := mul_le_mul_of_nonneg_left h
    (show 0 ≤ (Q*(1+c)+c*24)/Real.log 2 by positivity)
  rw [div_mul_cancel₀ _ hl.ne'] at hh
  unfold cutoff
  linarith only [hh]

theorem profile_error (hμ : ConditionB μ) (hV : 0 < V) (hL : 0 ≤ L)
    (hK : 1 ≤ K) (hQ : 0 ≤ Q) :
    ∃ C : ℝ, 0 < C ∧ ∀ {v : ℝ} (r : Realization μ v), r.C ≤ V → |Shape.slope μ r.p| ≤ L →
      ∀ {g : Grid} {P k n : ℕ}, g.Valid → 16*g.T ≤ (P:ℤ) → 2 ≤ P → P ≤ 2*n →
      ReportRatio.q r k ≤ Q →
      let ρ := truncated μ r.ν g P k K
      Integrable (Ustar n) ρ ∧ (∫ s, Ustar n s ∂ρ) ≤ C*Real.log (2+(n:ℝ)) ∧
      ∀ᵐ s ∂ρ, ∀ i j : ℤ, |i| ≤ 2*(n:ℤ) → |j| ≤ 2*(n:ℤ) →
        |(observed μ s i - observed μ s j) - (H 0 s.2 i - H 0 s.2 j)| ≤ 2*Ustar n s := by
  let c := factor V L K
  have hc : 0 < c := factor_pos hV hL hK
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨(Q*(1+c)+c*24)/Real.log 2 + 2*Q*c,by positivity,?_⟩
  intro v r hr hd g P k n hg hT hP hn hq ρ
  let := truncated_finite hμ r g P k K
  obtain ⟨hi,hu⟩ := shifted_mean (measurable_Ustar n) (Ustar_nonneg n)
    (by norm_num : (0:ℝ) ≤ 24) hc (Ustar_shifted_tail hμ hV hK r hr hd hg hT hP hn k)
  have hm : ρ.real univ ≤ Q := (le_add_of_nonneg_right measureReal_nonneg).trans
    ((truncated_mass hμ r g P k K).le.trans hq)
  have h0 : 0 ≤ cutoff c n := by
    have hh : 0 ≤ Real.log (2+(n:ℝ)) :=
      Real.log_nonneg (by linarith only [Nat.cast_nonneg (α:=ℝ) n])
    unfold cutoff
    positivity
  exact ⟨hi,hu.trans ((add_le_add (mul_le_mul_of_nonneg_right hm h0) le_rfl).trans
    (cutoff_le hc hQ n)),ae_pair_error hμ r g P k n K⟩

end LPP.RecoveryError
