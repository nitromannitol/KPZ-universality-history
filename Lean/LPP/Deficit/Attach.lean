module

public import LPP.Deficit.AttachGeometry
public import LPP.Deficit.AttachMoment
import Mathlib.Tactic.Linarith

/-! # Uniform costs for the two attachments of each translated route, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape Directional LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R L : ℝ}

/-- The absolute first moments control the attachment cost even if the
choice of route is allowed to depend on the attachment weights. -/
theorem attachments (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) (hL : 1 ≤ L) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {a b : Site} (_h : a ≤ b), layer b - layer a = T →
      |((b.1:ℝ)-a.1)-fraction (ρ μ p)*T| ≤ R*width μ p hT →
      ∀ u : Site, u = 0 ∨ u = site ⌈L*(width μ p hT:ℝ)⌉ 0 →
      ∃ k : (0:Site) ≤ b-a+u, ∃ j : (0:Site) ≤ b-a-u,
        (∫ ω, |score (Shape.slope μ p) (price μ p) (costScale μ p hT) k ω| ∂iid μ) ≤ C ∧
        (∫ ω, |score (Shape.slope μ p) (price μ p) (costScale μ p hT) j ω| ∂iid μ) ≤ C := by
  obtain ⟨C,T₀,hC,hT₀,hm⟩ := pair_moment hμ hp₀ hI hα hB
    (show 2 ≤ R+L+1 by linarith only [hR,hL])
  refine ⟨C,T₀,hC,hT₀,?_⟩
  intro p hp T hT ht hr a b _ he hx u hu
  have hw : 1 ≤ (width μ p hT:ℝ) := by
    exact_mod_cast (show 1 ≤ width μ p hT from widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  obtain ⟨⟨ht₁,hx₁⟩,⟨ht₂,hx₂⟩⟩ := attach_geometry hL hw he hx hu
  obtain ⟨k,_,_,hk⟩ := hm p hp hT ht hr ht₁ hx₁
  obtain ⟨j,_,_,hj⟩ := hm p hp hT ht hr ht₂ hx₂
  exact ⟨k,j,hk,hj⟩

end LPP.Deficit
