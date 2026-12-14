module

public import LPP.Density.HeightLenBasic
public import LPP.Density.PerturbWeightsBasic
import Mathlib.Tactic.Linarith

/-!
# The retained layered height graph, pp. 61–62

The anchor is constant on each layer and increases by the selected
quantile a on passing from a parent to a child. In particular, horizontal
order and ties are preserved on the retained configurations.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density

variable {ι : Type*} {A : ι → ι → Prop} {t : ι → ℤ} {i j u v : ι}
  {μ : Measure ℝ} {τ c₀ U a : ℝ} {R : ℕ} {y : ι → ℝ}

def heightAnchor (t : ι → ℤ) (i : ι) (a : ℝ) (k : ι) : ℝ :=
  a * ((t k:ℝ) - (t i:ℝ))

@[simp] theorem heightAnchor_self (t : ι → ℤ) (i : ι) (a : ℝ) :
    heightAnchor t i a i = 0 := by simp [heightAnchor]

theorem heightAnchor_eq (i : ι) (a : ℝ) (ht : t u = t v) :
    heightAnchor t i a u = heightAnchor t i a v := by simp only [heightAnchor, ht]

theorem heightAnchor_sub (t : ι → ℤ) (i : ι) (a : ℝ) (u v : ι) :
    heightAnchor t i a u - heightAnchor t i a v = a * ((t u:ℝ) - (t v:ℝ)) := by
  rw [heightAnchor, heightAnchor, ← mul_sub, sub_sub_sub_cancel_right]

theorem heightAnchor_parent (i : ι) (a : ℝ) (ht : t u = t v + 1) :
    heightAnchor t i a u - heightAnchor t i a v = a := by
  simp [heightAnchor_sub, ht]

theorem heightAnchor_abs_le (i : ι) (ha : a ∈ Ioc (0:ℝ) (1/4))
    (ht : |t u-t v| ≤ 1) :
    |heightAnchor t i a u - heightAnchor t i a v| ≤ 1/4 := by
  have ht' : |(t u:ℝ) - (t v:ℝ)| ≤ 1 := by exact_mod_cast ht
  rw [heightAnchor_sub, abs_mul, abs_of_pos ha.1]
  exact (mul_le_of_le_one_right ha.1.le ht').trans ha.2

theorem PerturbScale.heightLen_abs_le (hs : PerturbScale τ c₀ U R) (hτ : τ ≤ 1/4)
    (h : heightLen μ τ R t y u v < 1) : |y u-y v| ≤ 3/2 := by
  have hp {w : ℝ} : parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) w < 1 → |w| ≤ 3/2 :=
    abs_le_of_parentLen_lt_one hs.τ_pos hτ hs.mesh_pos
      (by linarith only [hs.mesh, hτ]) (badSet_subset hs.τ_pos hs.mesh_pos hs.mesh)
  rcases lt_trichotomy (t u) (t v) with ht | ht | ht
  · rw [heightLen_parent_rev μ τ R y ht] at h
    rw [abs_sub_comm]
    exact hp h
  · rw [heightLen_horizontal μ τ R y ht] at h
    exact abs_le_of_horizontalLen_lt_one hs.τ_pos hτ h
  · rw [heightLen_parent μ τ R y ht] at h
    exact hp h

/-- All geometric conditions for the height perturbation on the complement
of the long light path event. No distinctness assumption on the marks is
needed for this part. -/
theorem retained_heightLen (hs : PerturbScale τ c₀ U R) (hτ : τ ≤ 1/4)
    (ha : a ∈ Ioc (0:ℝ) (1/4))
    (hsym : ∀ ⦃u v⦄, A u v → A v u)
    (ht : ∀ ⦃u v⦄, A u v → |t u-t v| ≤ 1)
    (hij : t i = t j) (hy : |y i-y j| ≤ 2)
    (hpath : NoLightPath A {i,j} R (heightLen μ τ R t y)) :
    Retained A {i,j} R (heightLen μ τ R t) i (heightAnchor t i a) y := by
  refine ⟨hs.R_pos, fun x u v _ => heightLen_nonneg μ τ R t x u v, hsym,
    fun u v _ => heightLen_symm μ τ R t y u v, hpath, ?_,
    fun _ _ _ h => hs.heightLen_abs_le hτ h, ?_⟩
  · intro k hk
    rcases (show k = i ∨ k = j by simpa using hk) with rfl | rfl
    · simp
    · simpa only [heightAnchor_eq i a hij.symm, heightAnchor_self, add_zero] using hy
  · intro u v e _
    rw [abs_sub_comm]
    exact heightAnchor_abs_le i ha (ht e)

variable [Fintype ι]

theorem Retained.height_parent_order {M : Set ι}
    (h : Retained A M R (heightLen μ τ R t) i (heightAnchor t i a) y)
    (hs : PerturbScale τ c₀ U R) (e : A u v) (ht : t u = t v) :
    let y' := y + perturb A M R (heightLen μ τ R t) i
      (heightAnchor t i a) (c₀*(R:ℝ)^(-9:ℝ)) y
    (y' u ≤ y' v ↔ y u ≤ y v) ∧ (y' u < y' v ↔ y u < y v) := by
  refine h.parent_order (τ := τ) e (heightAnchor_eq i a ht) ?_
    ⟨hs.θ_mem.1.le, hs.θ_mem.2.trans_lt (by norm_num)⟩
    (hs.move_gap.trans (half_lt_self hs.τ_pos))
  rw [heightLen_horizontal μ τ R y ht]
  exact (horizontalLen_pos_iff hs.τ_pos).mp

/-- For a maximum over a pair of adjacent parents, one witness realizes
both increments in the hypotheses of `Retained.boostedDensity_le`. -/
theorem Retained.height_common_parent {M : Set ι} {k : ι}
    (h : Retained A M R (heightLen μ τ R t) i (heightAnchor t i a) y)
    (hs : PerturbScale τ c₀ U R) (eu : A k u) (ev : A k v) (e : A u v)
    (hu : t k = t u + 1) (hv : t k = t v + 1) :
    let y' := y + perturb A M R (heightLen μ τ R t) i
      (heightAnchor t i a) (c₀*(R:ℝ)^(-9:ℝ)) y
    ∃ p, A k p ∧
      heightLen μ τ R t y k p = parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y k-y p) ∧
      heightAnchor t i a k - heightAnchor t i a p = a ∧
      y k - max (y u) (y v) = y k-y p ∧ y' k - max (y' u) (y' v) = y' k-y' p := by
  dsimp only
  have ho := h.height_parent_order hs e (show t u = t v by omega)
  rcases le_or_gt (y u) (y v) with hle | hgt
  · refine ⟨v,ev,heightLen_parent μ τ R y (show t v < t k by omega),
      heightAnchor_parent i a hv,?_⟩
    rw [max_eq_right hle,max_eq_right (ho.1.mpr hle)]
    exact ⟨rfl,rfl⟩
  · refine ⟨u,eu,heightLen_parent μ τ R y (show t u < t k by omega),
      heightAnchor_parent i a hu,?_⟩
    rw [max_eq_left hgt.le,max_eq_left (le_of_not_ge (mt ho.1.mp hgt.not_ge))]
    exact ⟨rfl,rfl⟩

/-- Outside the enlarged ball the heights of a vertex and all its
neighbors are fixed. This also covers a base containing pinned data. -/
theorem Retained.height_fixed_weight {M : Set ι} {k : ι} {base : (ι → ℝ) → ℝ}
    (h : Retained A M R (heightLen μ τ R t) i (heightAnchor t i a) y)
    (hk : ¬ InCutoffBall A M (R+1) k) (θ : ℝ)
    (hb : ∀ x, (∀ u, A k u → y u = x u) → base y = base x) :
    let y' := y + perturb A M R (heightLen μ τ R t) i (heightAnchor t i a) θ y
    y k - base y = y' k - base y' := by
  have hk' : ¬ InCutoffBall A M R k := by
    rintro ⟨p,hp⟩
    exact hk ⟨p,hp.trans (Nat.le_succ _)⟩
  refine congrArg₂ (· - ·) ?_ (hb _ ?_)
  · rw [Pi.add_apply, perturb_eq_zero hk', add_zero]
  · intro u e
    have hu : ¬ InCutoffBall A M R u := by
      rintro ⟨p,hp⟩
      exact hk ⟨p.step (h.adj_symm e),Nat.succ_le_succ hp⟩
    rw [Pi.add_apply, perturb_eq_zero hu, add_zero]

end LPP.Density
