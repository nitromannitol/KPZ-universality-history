module

public import LPP.TestPieces.Combine
public import LPP.TestPieces.Sums
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Absorbing the accumulated logarithm into the start and diameter terms -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open BlockDensity Walk

variable {μ : Measure ℝ} {o : Option Site} {ω : ArrayEnv} {X : Site → ℝ}
    {d b A b₀ B T R ρ γ : ℝ} {l r : ℤ}

theorem absorb_log (hγ : 0 < γ) (hb₀ : 0 < b₀) (hR : 0 < R) :
    ∃ C : ℝ, R ≤ C ∧ ∀ x D : ℝ, 0 ≤ x → 0 ≤ D →
      R*Real.log (2+x+D) ≤ C+γ*x+b₀*D := by
  let t := min γ b₀ / R
  have ht : 0 < t := div_pos (lt_min hγ hb₀) hR
  refine ⟨max R (R*(2*t-1-Real.log t)),le_max_left ..,?_⟩
  intro x D hx hD
  have he := Real.log_le_sub_one_of_pos (show 0 < t*(2+x+D) by positivity)
  rw [Real.log_mul ht.ne' (by positivity)] at he
  have hu : R*t = min γ b₀ := mul_div_cancel₀ _ hR.ne'
  have hx' := mul_le_mul_of_nonneg_right (hu.le.trans (min_le_left ..)) hx
  have hD' := mul_le_mul_of_nonneg_right (hu.le.trans (min_le_right ..)) hD
  linarith only [hx',hD',le_max_right R (R*(2*t-1-Real.log t)),
    mul_le_mul_of_nonneg_left he hR.le]

theorem regular_of_control (hT : 0 < T) (hb₀ : 0 < b₀) {δ Z C : ℝ}
    (hδ₀ : 0 ≤ δ) (hδ : δ ≤ 1) (hρ : δ < ρ) (hZ : Z ≤ R) (hC : R ≤ C)
    (hlog : ∀ x D : ℝ, 0 ≤ x → 0 ≤ D → R*Real.log (2+x+D) ≤ C+γ*x+b₀*D)
    (h : ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r → Control μ o ω X d b A b₀ B T s t δ Z) :
    Regular μ o ω X d b A b₀ γ C B (ρ*T) l r := by
  constructor
  · intro s t hs hst ht π hπ u hu w hw
    obtain ⟨D,hD,hd,he⟩ := (h s t hs hst ht).upper π hπ
    have hh := (mul_le_mul_of_nonneg_right hZ
      (Real.log_nonneg (show 1 ≤ 2+|X (vertex π s)|+D by
        linarith only [abs_nonneg (X (vertex π s)),hD]))).trans (hlog _ D (abs_nonneg _) hD)
    linarith only [he,hh,mul_le_mul_of_nonneg_left (hd u hu w hw) hb₀.le]
  intro x y hx hy ht h₁ h₂
  have he := (mul_lt_mul_of_pos_right hρ hT).trans_le ht
  have hst : layer x ≤ layer y := by
    exact_mod_cast (by linarith only [he,mul_nonneg hδ₀ hT.le] : (layer x:ℝ) ≤ layer y)
  have hh := (h _ _ hx hst hy).full he x.1 y.1
    (by rw [site_layer]; exact add_le_add h₁ hδ)
    (by rw [site_layer]; exact add_le_add h₂ hδ)
  obtain ⟨π,hπ,hs,ht',hf⟩ := hh
  exact ⟨π,hπ,hs,ht',(neg_le_neg (hZ.trans hC)).trans hf⟩

end LPP.TestPieces
