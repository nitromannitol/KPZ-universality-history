module

public import LPP.ApproxScale.Selection
public import LPP.ApproxScale.Decay
public import LPP.Deficit.ListMoving
public import LPP.Directional.BracketContacts
public import LPP.Contact.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Scales for testing a polynomial collection of lists, pp. 99–100 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ApproxScale
open Slab LowerTail Deficit Directional Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D : ℝ}

/-- The moving-coordinate radius is a/M. The constant a is fixed before
the polynomial size bound or the error tolerance is chosen. -/
theorem select_for_lists (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ a : ℝ, a ∈ Ioc (0:ℝ) 1 ∧ ∀ (K : ℝ) (k : ℕ) {δ : ℝ}, 0 < K → 0 < δ →
      ∃ (R : ℝ) (T₀ : ℤ), 2 ≤ R ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (H : ℤ) (M : ℕ), 0 < H ∧ 0 < M ∧ (M:ℝ) ≤ R ∧ (T:ℝ)/R ≤ H ∧ (M:ℤ)*H ≤ T ∧
      ∀ (c : ℝ) (f : Fin (M+1) → ℝ), K*(M:ℝ)^k *
        (iid μ).real (movingListHit 0 T H M (Shape.slope μ p) (price μ p)
          (D*costScale μ p hT) (fraction (ρ μ p)) c (width μ p hT) (2*(a/M)) f) ≤ δ := by
  obtain ⟨B',P,C,η,hB',hP,hC,hη,hsel⟩ := select_record hμ hp₀ hI hα hB
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 :=
    ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨ε,t,c,U,H₀,hε,ht,hc,hU,hH₀,hlist⟩ := moving_list_bound hμ hp₀ hI hα' hB'
  have hε' := hε.1
  refine ⟨ε/4,⟨by positivity,by linarith only [hε.2]⟩,?_⟩
  intro K k δ hK hδ
  obtain ⟨L,hL,hsmall⟩ := polynomial_exp_small hη.1 ht (zero_lt_one.trans_le hD)
    (zero_lt_one.trans_le hC) hc (K*U) k hδ
  obtain ⟨T₀,hT₀,hchoice⟩ := hsel L hL H₀ hH₀
  have hR : 2 ≤ 2*L^P :=
    le_mul_of_one_le_right (by norm_num) (Real.one_le_rpow (one_le_two.trans hL) hP.le)
  refine ⟨2*L^P,T₀,hR,hT₀,?_⟩
  intro p hp T hT ht' hr
  obtain ⟨H,hH,M,h₀,hrec,hM,h₁,h₂,hm,hR',hH',hw,hA⟩ := hchoice p hp hT ht' hr
  have hp' := hp₀.trans_le hp.1
  have hM' : 0 < (M:ℝ) := Nat.cast_pos.mpr hM
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hδ' : 2*(ε/4/M) * width μ p hT ≤ ε*width μ p hH := by
    refine (mul_le_mul_of_nonneg_left hw (by positivity)).trans_eq ?_
    field_simp
    ring
  rw [add_mul,one_mul] at h₂
  refine ⟨H,M,hH,hM,hR',hH',h₁,?_⟩
  intro c₀ f
  have h₃ := hlist p hp hH h₀ hrec 0 T M h₁ h₂.le (D*costScale μ p hT)
    (fraction (ρ μ p)) c₀ _ _ hW hδ' f
  refine (mul_le_mul_of_nonneg_left h₃ (by positivity : 0 ≤ K*(M:ℝ)^k)).trans ?_
  rw [← mul_assoc,mul_right_comm K]
  exact hsmall M hm (costScale_pos hμ hp' hH) hA

end LPP.ApproxScale
