module

public import LPP.Deficit.SeparateBasic
import Mathlib.Tactic.Linarith

/-! # Positive probability on both sides of the prescribed score -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer LocalKernel Shape Directional LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R : ℝ}

/-- The two probabilities are estimated separately, with no condition
on joint locations of the two translates. -/
theorem pair_margins (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) :
    ∃ (c u : ℝ) (T₀ : ℤ), 0 < c ∧ 0 < u ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {a b : Site} (h : a ≤ b), layer b - layer a = T →
      |((b.1:ℝ)-a.1)-fraction (ρ μ p)*T| ≤ R * width μ p hT →
      c ≤ (iid μ).real {ω | 2 ≤ K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT} ∧
      u ≤ (iid μ).real {ω | K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT < -1} := by
  obtain ⟨c,T₀,hc,hT₀,hk⟩ := Priced.kernel_positive hμ hp₀ hI hα hB hR
    (le_refl (2:ℝ))
  obtain ⟨D,P,_,_,hl⟩ := LowScore.low_score hμ hp₀ hI hα hB
  refine ⟨c,Real.exp (-D*R^P),max T₀ ⌈D*R^P⌉,hc,Real.exp_pos _,
    hT₀.trans_le (le_max_left ..),?_⟩
  intro p hp T hT ht hr a b h he hx
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hW : 0 < (width μ p hT : ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hR' := one_lt_two.trans_le hR
  obtain ⟨ha,hb⟩ := pair_windows hT (zero_lt_one.trans hR') hW he hx
  have hg : (T:ℝ)/R ≤ (layer b:ℝ)-layer a := by
    rw [← Int.cast_sub,he]
    exact div_le_self (Int.cast_pos.mpr hT).le hR'.le
  obtain ⟨_,hh⟩ := hk p hp hT ((le_max_left ..).trans ht) hr ha hb hg
  refine ⟨hh.trans (measureReal_mono ?_),?_⟩
  · intro ω hω
    simp only [mem_ofPred_eq] at hω ⊢
    exact hω.le
  refine (hl p hp hT hr R hR (Int.ceil_le.mp ((le_max_right ..).trans ht))
    _ (origin (fraction (ρ μ p)) a) _ _ hg le_rfl (by omega)).trans (measureReal_mono ?_)
  intro ω hω
  exact ((div_le_iff₀ hA).mpr (hω a b ha hb rfl rfl h)).trans_lt (neg_lt_neg hR')

end LPP.Deficit
