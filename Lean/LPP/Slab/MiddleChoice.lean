module

public import LPP.Slab.MiddleGeometry
public import LPP.Slab.TreeScaleBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Choosing the fraction of the width for the endpoint trees, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D c C : ℝ}

/-- Choose a common fraction and budget constant before fixing the height,
label, contact, or the admissible endpoint pair. -/
theorem middle_choice (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D)
    (hc : 0 < c) (hC : 1 ≤ C) :
    ∃ (t K : ℝ) (H₀ : ℤ), 0 < t ∧ t ≤ c ∧ 1 ≤ K ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ ρ ∈ contacts μ p, ∀ J : ℕ, 0 < J → t * width μ p hH / 2 < (2:ℝ)^J →
        (2:ℝ)^J ≤ t * width μ p hH → (treeRows μ p J:ℝ) ≤ C*t*H →
        treeBudget μ p J ≤ C * costScale μ p hH →
        |(treeTarget μ p J:ℝ) - ρ * treeRows μ p J| ≤ C*t*width μ p hH →
        0 < J ∧ (width μ p hH:ℝ) ≤ K*(2:ℝ)^J ∧ 2^J ≤ width μ p hH ∧
        0 < treeRows μ p J ∧ H ≤ 2*(H-2*treeRows μ p J) ∧
        512 * treeBudget μ p J ≤ K * costScale μ p hH ∧
        ∀ y : ℕ, H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
        ∀ u v : ℤ, |v-u-y| ≤ 2*(2:ℤ)^J →
        0 ≤ v-u-2*treeTarget μ p J ∧
        ((H-2*treeRows μ p J:ℤ):ℝ) * deficit μ p
          (((v-u-2*treeTarget μ p J:ℤ):ℝ)/(H-2*treeRows μ p J:ℤ)) ≤
          (D+1) * costScale μ p hH := by
  obtain ⟨ε,R,H₀,hε,hR,hH₀,hgeom⟩ := middle_geometry hμ hp₀ hI hα hB hD
  have hC' := zero_lt_one.trans_le hC
  let t := min (min c 1) (min (1/(4*C)) (ε/(4*(1+C+C*R))))
  let K := max (2/t) (512*C)
  have ht : 0 < t := by unfold t; positivity
  have ht₁ : t ≤ 1 := (min_le_left ..).trans (min_le_right ..)
  have hK : 1 ≤ K := (show 1 ≤ 512*C by linarith).trans (le_max_right ..)
  have hs : 4*(C*t) ≤ 1 := by
    have hu : t ≤ 1/(4*C) := (min_le_right ..).trans (min_le_left ..)
    rw [← mul_assoc]
    exact (le_div_iff₀' (by positivity)).mp hu
  have ht' : 4*(1+C+C*R)*t ≤ ε := by
    rw [← le_div_iff₀' (by positivity)]
    exact (min_le_right ..).trans (min_le_right ..)
  refine ⟨t,K,H₀,ht,(min_le_left ..).trans (min_le_left ..),hK,hH₀,?_⟩
  intro p hp H hH h₀ hrec ρ hρ J hJ hl hu hrows hbudget htarget
  have hm := middle_half hH hrows hs
  refine ⟨hJ,?_,?_,treeRows_pos μ p hJ,hm,?_,?_⟩
  · refine le_trans ?_ (mul_le_mul_of_nonneg_right (show 2/t ≤ K from le_max_left ..)
      (by positivity))
    rw [div_mul_eq_mul_div,le_div_iff₀ ht]
    linarith only [hl]
  · exact_mod_cast hu.trans (mul_le_of_le_one_left (Nat.cast_nonneg _) ht₁)
  · refine (mul_le_mul_of_nonneg_left hbudget (by norm_num : (0:ℝ) ≤ 512)).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_max_right ..) (costScale_pos hμ (hp₀.trans_le hp.1) hH).le
  · intro y hy u v hv
    exact hgeom p hp hH h₀ hrec ρ hρ hC' ht ht' hu (treeRows_nonneg μ p J)
      hrows hm htarget y hy u v (by exact_mod_cast hv)

end LPP.Slab
