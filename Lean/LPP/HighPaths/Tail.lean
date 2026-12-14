module

public import LPP.HighPaths.Union
public import LPP.HighPaths.Power
public import LPP.HighPaths.TailPower
import Mathlib.Tactic.Linarith

/-! # The common reduction in Lemma 7.4, pp. 95–96 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Layer LowerTail Shape Directional Contact Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- A record of height T contains complete shorter records with enough
total score scale to force a high segment on each long path. The same
selection used in (7.8) gives a polynomial bound on both cover dimensions.
The bound k ≤ LT will follow from counting output stations. -/
theorem many_tail (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (L : ℝ) :
    ∃ γ C c : ℝ, 0 < γ ∧ 0 < C ∧ 0 < c ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ k : ℕ, (k:ℝ) ≤ L*T → ∀ (s : ℤ) (c₀ : ℝ),
        (iid μ).real (Many (Shape.slope μ p) (price μ p) (fraction (ρ μ p))
          c₀ (width μ p hT) (costScale μ p hT) ((k:ℝ)^γ) s T k) ≤
        C*Real.exp (-c*Real.sqrt k) := by
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨B',hB',hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨b,H₀,hb,hH₀,hshort⟩ := short_tail hμ hp₀ hI hα' hB'
  obtain ⟨D,P,hD,hP,hsel⟩ := LowScore.select_stack hμ hp₀ hI hα hB
    (show (1:ℝ) ∈ Ioc (0:ℝ) 1 from ⟨zero_lt_one,le_rfl⟩) zero_lt_one hH₀
  obtain ⟨γ,K,hγ,hK,hpow⟩ := choose_power hD hP L
  obtain ⟨C,hC,hc⟩ := extend_tail hb K
  refine ⟨γ,C,b/2,hγ,hC,half_pos hb,?_⟩
  intro p hp T hT hr k hL s c₀
  apply hc k _ measureReal_le_one
  intro hk
  have hp' := hp₀.trans_le hp.1
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hk' : 0 < k := Nat.cast_pos.mp (zero_lt_one.trans_le (hK.trans hk))
  let X := (k:ℝ)^γ
  obtain ⟨hx,hu,ht,hm⟩ := hpow k hk T hT' hL
  have hR : 2 ≤ 2*X := by linarith only [hx]
  obtain ⟨l,m,hl,hH,h₁,h₂,h₃,h₄⟩ := hsel p hp hT hr _ hR ht
  have hH' := dyadic_pos l
  have hlen : (m:ℤ)*2^l ≤ T := by
    rw [one_mul] at h₃
    exact_mod_cast h₃.trans (div_le_self hT'.le (one_le_two.trans hR))
  have hA := costScale_pos hμ hp' hT
  have hF : 2*X*costScale μ p hT < m*costScale μ p hH' := by
    linarith only [h₄,show 0 < X*costScale μ p hT from mul_pos (zero_lt_one.trans_le hx) hA]
  have hw : 0 < width μ p hH' := widthAt_pos hμ hp' le_rfl
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  obtain ⟨n,hn,hmn,hr'⟩ := bins hx hu hm (Nat.cast_pos.mpr hw) h₁ h₂
  have hrH := hrec p hp (a := α/2) ⟨hα'.1.le,hα'.2.le⟩ hl
  refine (many_le hk' hH' hlen hF hW hw hn hr' (hshort p hp hH' hH hrH)).trans ?_
  exact mul_le_mul_of_nonneg_right hmn (Real.exp_pos _).le

end LPP.HighPaths
