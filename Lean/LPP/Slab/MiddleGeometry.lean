module

public import LPP.Slab.DeficitNeighborhood
public import LPP.Slab.DeficitBoundary
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Geometry after removing two short connecting trees, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {p₀ p₁ p α B D ε C t ρ W R : ℝ} {H s : ℤ}

/-- Two trees leave at least half the original height. -/
theorem middle_half (hH : 0 < H) (hs : (s:ℝ) ≤ C*t*H) (ht : 4*(C*t) ≤ 1) :
    H ≤ 2*(H-2*s) := by
  have hH' : (0:ℝ) < H := Int.cast_pos.mpr hH
  have hu : (4:ℝ)*s ≤ H := by linarith only [hs,mul_le_mul_of_nonneg_right ht hH'.le]
  have : 4*s ≤ H := by exact_mod_cast hu
  omega

private theorem middle_distance {r x y y₀ : ℝ} (hH : 0 < H) (hs : 0 ≤ s)
    (hm : H ≤ 2*(H-2*s)) (hW : 0 < W) (hC : 0 < C) (ht : 0 < t)
    (hε : 0 < ε) (hsmall : 4*(1+C+C*R)*t ≤ ε) (hr : r ≤ t*W)
    (hsu : (s:ℝ) ≤ C*t*H) (hb : |y₀-ρ*s| ≤ C*t*W)
    (hy : (H:ℝ)*|y/H-ρ| ≤ R*W) (hx : |x-y| ≤ 2*r) :
    |(x-2*y₀)/((H-2*s:ℤ):ℝ) - y/H| ≤ ε*W/H := by
  have hH' : (0:ℝ) < H := Int.cast_pos.mpr hH
  have hs' : (0:ℝ) ≤ s := Int.cast_nonneg hs
  have hm' : (0:ℝ) < ((H-2*s:ℤ):ℝ) := Int.cast_pos.mpr (by omega)
  have hterm : (s:ℝ)*|y/H-ρ| ≤ C*t*(R*W) := by
    refine (mul_le_mul_of_nonneg_right hsu (abs_nonneg _)).trans ?_
    rw [mul_assoc (C*t)]
    exact mul_le_mul_of_nonneg_left hy (by positivity)
  have hid : (x-2*y₀) - y/H*((H-2*s:ℤ):ℝ) =
      (x-y) - 2*(y₀-ρ*s) + 2*s*(y/H-ρ) := by
    push_cast
    field_simp
    ring
  rw [div_sub' hm'.ne',mul_comm ((H-2*s:ℤ):ℝ) (y/H),abs_div,abs_of_pos hm',div_le_iff₀ hm',hid]
  have hu : |(x-y) - 2*(y₀-ρ*s) + 2*s*(y/H-ρ)| ≤ ε*W/2 := by
    refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) le_rfl).trans ?_)
    rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2),
      abs_of_nonneg (by positivity : (0:ℝ) ≤ 2*s)]
    linarith only [hx,hr,hb,hterm,mul_le_mul_of_nonneg_right hsmall hW.le]
  have hm₂ : (H:ℝ)/2 ≤ ((H-2*s:ℤ):ℝ) := by
    rw [div_le_iff₀' (by norm_num : (0:ℝ)<2)]
    exact_mod_cast hm
  refine hu.trans ?_
  rw [show ε*W/2 = ε*W/H*((H:ℝ)/2) by field_simp]
  exact mul_le_mul_of_nonneg_left hm₂ (by positivity)

/-- For a sufficiently short pair of trees the displacement between the
two common stations is nonnegative and lies on the enlarged sublevel. -/
theorem middle_geometry (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ (ε R : ℝ) (H₀ : ℤ), 0 < ε ∧ 0 < R ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ ρ ∈ contacts μ p, ∀ {C t r : ℝ} {s y₀ : ℤ}, 0 < C → 0 < t →
        4*(1+C+C*R)*t ≤ ε → r ≤ t * width μ p hH →
        0 ≤ s → (s:ℝ) ≤ C*t*H → H ≤ 2*(H-2*s) →
        |(y₀:ℝ)-ρ*s| ≤ C*t*width μ p hH →
        ∀ y : ℕ, H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
        ∀ u v : ℤ, |(v:ℝ)-u-y| ≤ 2*r →
        0 ≤ v-u-2*y₀ ∧ ((H-2*s:ℤ):ℝ) * deficit μ p (((v-u-2*y₀:ℤ):ℝ)/(H-2*s:ℤ)) ≤
          (D+1) * costScale μ p hH := by
  obtain ⟨ε,H₀,hε,hH₀,h⟩ := deficit_neighborhood hμ hp₀ hI hα hB hD
  obtain ⟨T,hT,hd⟩ := deficit_distance hμ hp₀ hI
  have hD' := zero_lt_one.trans_le hD
  refine ⟨ε,T*D,H₀,hε,by positivity,hH₀,?_⟩
  intro p hp H hH h₀ hrec ρ hρ C t r s y₀ hC ht hsmall hr hs hsu hm hb y hy u v hx
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hy' : (0:ℝ) ≤ (y:ℝ)/H := by positivity
  have hz := middle_distance hH hs hm hW hC ht hε hsmall hr hsu hb
    (hd p hp ρ hρ hD hy' hH hy) hx
  have he : ((v-u-2*y₀:ℤ):ℝ) = (v:ℝ)-u-2*y₀ := by push_cast; ring
  rw [← he] at hz
  obtain ⟨hx₀,hx'⟩ := h p hp hH h₀ hrec _ hy' hy _ hz
  have hm' : (0:ℝ) < ((H-2*s:ℤ):ℝ) := Int.cast_pos.mpr (by omega)
  have hx₁ := (le_div_iff₀ hm').mp hx₀
  rw [zero_mul] at hx₁
  exact ⟨by exact_mod_cast hx₁, (mul_le_mul_of_nonneg_right
    (Int.cast_le.mpr (by omega)) (deficit_nonneg hμ hp' hx₀)).trans hx'⟩

end LPP.Slab
