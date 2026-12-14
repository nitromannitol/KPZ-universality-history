module

public import LPP.Density.Perturb
public import LPP.Density.CutoffBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Equal-cutoff edges and preservation of maximizing parents, p. 62 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Density

variable {ι : Type*} [Fintype ι] {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len : (ι → ℝ) → ι → ι → ℝ} {z u v : ι} {anchor y : ι → ℝ} {θ τ : ℝ}

/-- The geometric conditions needed on one height configuration.
The exceptional set excludes long paths with every edge short. -/
structure Retained (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (len : (ι → ℝ) → ι → ι → ℝ)
    (z : ι) (anchor y : ι → ℝ) : Prop where
  pos : 0 < R
  nonneg : ∀ x, ∀ ⦃i j⦄, A i j → 0 ≤ len x i j
  adj_symm : ∀ ⦃i j⦄, A i j → A j i
  symm : ∀ ⦃i j⦄, A i j → len y i j = len y j i
  noLight : NoLightPath A M R (len y)
  marked : ∀ x ∈ M, |y z + anchor x - y x| ≤ 2
  height : ∀ ⦃i j⦄, A i j → len y i j < 1 → |y i - y j| ≤ 3/2
  tilt : ∀ ⦃i j⦄, A i j → len y i j < 1 → |anchor j - anchor i| ≤ 1/4

namespace Retained

variable (h : Retained A M R len z anchor y)
include h

theorem shift_eq (θ : ℝ) (i : ι) :
    (y + perturb A M R len z anchor θ y) i =
      y i + θ * (χ A M R (len y) i * (y z + anchor i - y i)) := by
  rw [Pi.add_apply, perturb, clipHeight, neg_mul,
    χ_mul_truncated_eq h.pos (h.nonneg y) h.marked h.height h.tilt]

theorem edge_eq (e : A u v) (he : len y u v = 0) (θ : ℝ) :
    let w := y + perturb A M R len z anchor θ y
    let r := θ * χ A M R (len y) u
    w u - w v = (1-r)*(y u-y v) + r*(anchor u - anchor v) := by
  dsimp only
  rw [h.shift_eq θ u,h.shift_eq θ v,χ_eq_of_zero_edge (h.nonneg y) h.adj_symm h.symm h.noLight e he]
  ring

theorem move_le (hθ : 0 ≤ θ) (u v : ι) :
    let w := y + perturb A M R len z anchor θ y
    |(w u - w v) - (y u - y v)| ≤ 8*θ*R := by
  dsimp only [Pi.add_apply]
  rw [add_sub_add_comm,add_sub_cancel_left]
  have h' := perturb_le h.nonneg hθ M R z anchor y
  exact (abs_sub _ _).trans ((add_le_add (h' u) (h' v)).trans_eq (by ring))

/-- Both equalities and strict inequalities are preserved. This keeps
the tie rule in the choice of a maximizing parent unchanged. -/
theorem parent_order (e : A u v) (ha : anchor u = anchor v)
    (hl : 0 < len y u v → τ < |y u-y v|) (hθ : θ ∈ Ico (0:ℝ) 1)
    (hm : 8*θ*R < τ) :
    let w := y + perturb A M R len z anchor θ y
    (w u ≤ w v ↔ y u ≤ y v) ∧ (w u < w v ↔ y u < y v) := by
  dsimp only
  rcases (h.nonneg y e).eq_or_lt with h₀ | hp
  · have hr := (mul_le_of_le_one_right hθ.1 (χ_le_one (h.nonneg y) M R u)).trans_lt hθ.2
    have he := h.edge_eq e h₀.symm θ
    dsimp only at he
    rw [ha,sub_self,mul_zero,add_zero] at he
    have hr' := sub_pos.mpr hr
    rcases lt_trichotomy (y u) (y v) with hlt | heq | hgt
    · have hs := mul_neg_of_pos_of_neg hr' (sub_neg.mpr hlt)
      rw [← he] at hs
      exact ⟨iff_of_true (sub_neg.mp hs).le hlt.le, iff_of_true (sub_neg.mp hs) hlt⟩
    · rw [heq, sub_self, mul_zero] at he
      rw [sub_eq_zero.mp he, heq]
      simp
    · have hs := mul_pos hr' (sub_pos.mpr hgt)
      rw [← he] at hs
      exact ⟨iff_of_false (sub_pos.mp hs).not_ge hgt.not_ge,
        iff_of_false (sub_pos.mp hs).not_gt hgt.not_gt⟩
  · have h' := abs_le.mp (h.move_le hθ.1 u v)
    rcases lt_abs.mp (hl hp) with hpos | hneg <;>
      constructor <;> constructor <;> intro <;> linarith

end Retained
end LPP.Density
