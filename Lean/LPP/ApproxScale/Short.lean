module

public import LPP.ApproxScale.Selection
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Simultaneous choice of scales for two close paths, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.ApproxScale
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The short-record constant and both linear bounds are independent
of the deficit, closeness and probability tolerances. -/
theorem select_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ B' K : ℝ, 1 ≤ B' ∧ 1 ≤ K ∧
      ∀ C ε δ γ : ℝ, 0 < C → 0 < ε → 0 < δ → 0 < γ →
      ∀ H₀ : ℤ, 0 < H₀ → ∃ ζ : ℝ, 0 < ζ ∧ ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (H : ℤ) (hH : 0 < H) (M : ℕ), H₀ ≤ H ∧ IsRecord μ p hH (α/2) B' ∧
        0 < M ∧ (M:ℤ)*H ≤ T ∧ T ≤ (M:ℤ)*H + H ∧
        costScale μ p hT / costScale μ p hH ≤ K*M ∧
        (width μ p hT:ℝ)/width μ p hH ≤ K*M ∧
        2*C*costScale μ p hT/(ε*costScale μ p hH) ≤ (M:ℝ)/8 ∧
        ζ*width μ p hT ≤ δ*width μ p hH ∧ Real.exp (-(M:ℝ)) ≤ γ := by
  obtain ⟨B',P,K,η,hB',_,hK,hη,hsel⟩ := select_record hμ hp₀ hI hα hB
  refine ⟨B',max 2 K,hB',hK.trans (le_max_right ..),?_⟩
  intro C ε δ γ hC hε hδ hγ H₀ hH₀
  obtain ⟨m,hm⟩ := tendsto_atTop_atTop.mp (tendsto_rpow_atTop hη.1) (2*C*K/(ε/8))
  let L := max 2 (max m (-Real.log γ)+1)
  have hL : 2 ≤ L := le_max_left ..
  have hL' : max m (-Real.log γ)+1 ≤ L := le_max_right ..
  have hl : 0 < L := by linarith only [hL]
  obtain ⟨T₀,hT₀,hchoice⟩ := hsel L hL H₀ hH₀
  refine ⟨δ/(2*(2*L^P)),by positivity,T₀,hT₀,?_⟩
  intro p hp T hT ht hr
  obtain ⟨H,hH,M,h₀,hrec,hM,h₁,h₂,hm₀,hm₁,_,hw,hA⟩ := hchoice p hp hT ht hr
  have hp' := hp₀.trans_le hp.1
  have hF := costScale_pos hμ hp' hH
  have hu : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hM' : 0 < (M:ℝ) := Nat.cast_pos.mpr hM
  have hM₁ : 1 ≤ (M:ℝ) := by exact_mod_cast hM
  have hm₂ : max m (-Real.log γ) ≤ (M:ℝ) := by linarith only [hL',hm₀]
  rw [add_mul,one_mul] at h₂
  refine ⟨H,hH,M,h₀,hrec,hM,h₁,h₂.le,?_,?_,?_,?_,?_⟩
  · have he : (M:ℝ)^(1-η) ≤ M :=
      (Real.rpow_le_rpow_of_exponent_le hM₁ (sub_le_self _ hη.1.le)).trans_eq (Real.rpow_one _)
    exact ((div_le_iff₀ hF).mpr hA).trans
      (mul_le_mul (le_max_right ..) he (by positivity) (by positivity))
  · exact ((div_le_iff₀ hu).mpr hw).trans (mul_le_mul_of_nonneg_right (le_max_left ..) hM'.le)
  · have hx := (div_le_iff₀' (by positivity : 0 < ε/8)).mp (hm M ((le_max_left ..).trans hm₂))
    have hh := mul_le_mul_of_nonneg_right hx
      (show 0 ≤ (M:ℝ)^(1-η) by positivity)
    rw [mul_assoc (ε/8),← Real.rpow_add hM',show η + (1-η) = 1 by ring,Real.rpow_one] at hh
    rw [div_le_iff₀ (mul_pos hε hF)]
    calc
      _ ≤ 2*C*(K*(M:ℝ)^(1-η)*costScale μ p hH) :=
        mul_le_mul_of_nonneg_left hA (by positivity)
      _ = 2*C*K*(M:ℝ)^(1-η)*costScale μ p hH := by ring
      _ ≤ ε/8*(M:ℝ)*costScale μ p hH := mul_le_mul_of_nonneg_right hh hF.le
      _ = _ := by ring
  · have hn : 0 < 2*(2*L^P) := by positivity
    refine (mul_le_mul_of_nonneg_left (hw.trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hm₁ (by norm_num)) hu.le))
      (div_pos hδ hn).le).trans_eq ?_
    rw [← mul_assoc,div_mul_cancel₀ _ hn.ne']
  · rw [← Real.le_log_iff_exp_le hγ]
    exact neg_le.mp ((le_max_right ..).trans hm₂)

end LPP.ApproxScale
