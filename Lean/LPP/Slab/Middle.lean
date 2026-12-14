module

public import LPP.Slab.MiddleChoice
public import LPP.Slab.TreeScale

/-! # The common middle block between two endpoint trees, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D : ℝ}

/-- At records the two endpoint trees can be chosen uniformly, so every
admissible pair of intervals leaves a middle block on the enlarged sublevel. -/
theorem middle_parameters (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ (K : ℝ) (H₀ : ℤ), 1 ≤ K ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ ρ ∈ contacts μ p, ∃ J : ℕ, 0 < J ∧ (width μ p hH:ℝ) ≤ K*(2:ℝ)^J ∧ 2^J ≤ width μ p hH ∧
        0 < treeRows μ p J ∧ H ≤ 2*(H-2*treeRows μ p J) ∧
        512 * treeBudget μ p J ≤ K * costScale μ p hH ∧
        ∀ y : ℕ, H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
        ∀ u v : ℤ, |v-u-y| ≤ 2*(2:ℤ)^J →
        0 ≤ v-u-2*treeTarget μ p J ∧
        ((H-2*treeRows μ p J:ℤ):ℝ) * deficit μ p
          (((v-u-2*treeTarget μ p J:ℤ):ℝ)/(H-2*treeRows μ p J:ℤ)) ≤
          (D+1) * costScale μ p hH := by
  obtain ⟨c,C,hc,hC,h⟩ := tree_parameters hμ hp₀ hI hα.1 hB
  obtain ⟨t,K,H₁,ht,ht',hK,hH₁,hmid⟩ := middle_choice hμ hp₀ hI hα hB hD hc hC
  obtain ⟨H₂,_,haux⟩ := h t ht ht'
  refine ⟨K,max H₁ H₂,hK,hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH h₀ hrec ρ hρ
  obtain ⟨J,hJ,hl,hu,hs,hb,hy⟩ := haux p hp hH ((le_max_right ..).trans h₀) hrec
  exact ⟨J,hmid p hp hH ((le_max_left ..).trans h₀) hrec ρ hρ J hJ hl hu hs hb (hy ρ hρ)⟩

end LPP.Slab
