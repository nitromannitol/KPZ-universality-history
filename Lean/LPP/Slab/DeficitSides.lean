module

public import LPP.Slab.DeficitPoints
import Mathlib.Tactic.Linarith

/-! # Two tilted labels cover the closed exterior of the sublevel, p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p l r s D : ℝ}

theorem deficit_outward (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hl : 0 < l) (hlr : l < r) (hs : 0 < s)
    (hleft : deficit μ p l = s) (hright : deficit μ p r = s)
    (he : deficitSublevel μ p s = Icc l r) {z : ℝ} (hz : s ≤ deficit μ p z) :
    0 ≤ (p - (p + deriv (crossSection μ) l)/2)*(z-l) ∨
    0 ≤ (p - (p + deriv (crossSection μ) r)/2)*(z-r) := by
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp
  have hmem : ρ ∈ deficitSublevel μ p s := ⟨hρ.1,hρ.2.le.trans hs.le⟩
  rw [he] at hmem
  rcases le_or_gt z l with h | h
  · left
    refine mul_nonneg_of_nonpos_of_nonpos ?_ (sub_nonpos.mpr h)
    by_contra! ht
    have hc := tilt_at_contact hμ hl rfl hρ
    exact (hs.trans_eq hleft.symm).not_ge
      (hc.trans (mul_nonpos_of_nonneg_of_nonpos (by positivity) (sub_nonpos.mpr hmem.1)))
  right
  have hrz : r ≤ z :=
    le_of_not_gt fun hz' => hz.not_gt
      (deficit_lt_between hμ hl.le hs hleft.le hright.le ⟨h,hz'⟩)
  refine mul_nonneg ?_ (sub_nonneg.mpr hrz)
  by_contra! ht
  have hc := tilt_at_contact hμ (hl.trans hlr) rfl hρ
  exact (hs.trans_eq hright.symm).not_ge
    (hc.trans (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonneg_of_nonpos (by norm_num) ht.le) (sub_nonneg.mpr hmem.2)))

/-- Boundary points at level D and the sign test assigning each exterior
displacement to a suitable tilted label. The equality case is included. -/
theorem deficit_boundaries (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hD : 1 ≤ D) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H →
      ∃ l r : ℝ, 0 < l ∧ l < r ∧
        H * deficit μ p l = D * costScale μ p hH ∧
        H * deficit μ p r = D * costScale μ p hH ∧
        (∀ z : ℝ, 0 ≤ z → D * costScale μ p hH ≤ H * deficit μ p z →
          0 ≤ (p - (p + deriv (crossSection μ) l)/2)*(z-l) ∨
          0 ≤ (p - (p + deriv (crossSection μ) r)/2)*(z-r)) ∧
        deficitSublevel μ p (D * costScale μ p hH / H) = Icc l r := by
  obtain ⟨H₀,hH₀,hu⟩ := deficit_deriv_small hμ hp₀ hI hD zero_lt_one
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH h₀
  have hp' := hp₀.trans_le hp.1
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  let s := D * costScale μ p hH / H
  have hs : 0 < s :=
    div_pos (mul_pos (zero_lt_one.trans_le hD) (costScale_pos hμ hp' hH)) hH'
  have hzero : 0 ∉ deficitSublevel μ p s := by
    intro hx
    exact (lt_irrefl _) (hu p hp hH h₀ 0 le_rfl ((le_div_iff₀' hH').mp hx.2)).1
  obtain ⟨l,r,hl,hlr,hle,hre,he⟩ := deficit_points hμ hp' hs hzero
  refine ⟨l,r,hl,hlr,?_,?_,?_,he⟩
  · rw [hle]
    exact mul_div_cancel₀ _ hH'.ne'
  · rw [hre]
    exact mul_div_cancel₀ _ hH'.ne'
  · intro z _ hz
    exact deficit_outward hμ hp' hl hlr hs hle hre he ((div_le_iff₀' hH').mpr hz)

end LPP.Slab
