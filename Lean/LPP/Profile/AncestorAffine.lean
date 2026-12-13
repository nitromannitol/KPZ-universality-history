module

public import LPP.Profile.AncestorMax

/-!
# Affine pieces for two varying input heights, pp. 53–54

The leftmost rule specifies a disjoint cell decomposition. For each origin
its cell is cut out by strict inequalities against earlier origins and
weak inequalities against all other origins in the finite cone.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Profile

/-- The independent variables add to the heights at `x` and `x+1`. -/
def TwoSite (h : ℝ → ℝ → Row) (x : ℤ) : Prop :=
  ∀ u v k, h u v k = h 0 0 k + (if k = x then u else 0) +
    (if k = x+1 then v else 0)

/-- The affine function contributed by an origin. -/
def routePlane (w : ℕ → Row) (s : ℕ) (h : ℝ → ℝ → Row) (x i k : ℤ) (u v : ℝ) : ℝ :=
  routeWeight w s i k + h 0 0 k + (if k = x then u else 0) + (if k = x+1 then v else 0)

variable {h : ℝ → ℝ → Row} {x : ℤ}

namespace TwoSite

variable (hh : TwoSite h x) (w : ℕ → Row) (s : ℕ) (i : ℤ) (u v : ℝ)

include hh

theorem plane_eq (k : ℤ) : routePlane w s h x i k u v = routeWeight w s i k + h u v k := by
  unfold routePlane
  rw [hh u v k, add_assoc (routeWeight _ _ _ _), add_assoc (routeWeight _ _ _ _)]

theorem Qs_eq_max :
    Qs w s (h u v) i = ⨆ k : Icc (i-s) i, routePlane w s h x i k u v := by
  simp only [hh.plane_eq, Qs_eq_iSup]

theorem plane_le {k : ℤ} (hk : k ∈ Icc (i-s) i) :
    routePlane w s h x i k u v ≤ Qs w s (h u v) i := by
  rw [hh.plane_eq]
  exact routeWeight_le _ _ hk

theorem active_plane :
    routePlane w s h x i (ancestor w s (h u v) i) u v = Qs w s (h u v) i := by
  rw [hh.plane_eq, ancestor_attains]

theorem ancestor_eq_iff (k : ℤ) :
    ancestor w s (h u v) i = k ↔ k ∈ Icc (i-s) i ∧
      (∀ l ∈ Icc (i-s) i, routePlane w s h x i l u v ≤ routePlane w s h x i k u v) ∧
      (∀ l ∈ Icc (i-s) i, l < k →
        routePlane w s h x i l u v < routePlane w s h x i k u v) := by
  constructor
  · rintro rfl
    refine ⟨ancestor_mem .., fun l hl => (hh.plane_le w s i u v hl).trans_eq
      (hh.active_plane w s i u v).symm, fun l hl hlt => ?_⟩
    rw [hh.active_plane]
    refine lt_of_le_of_ne (hh.plane_le w s i u v hl) fun he => ?_
    rw [hh.plane_eq] at he
    exact hlt.not_ge (ancestor_le_of_eq hl he)
  · rintro ⟨hk,hmax,hstrict⟩
    have hA := ancestor_mem w s (h u v) i
    have hQ := hmax _ hA
    rw [hh.active_plane] at hQ
    have he := (hh.plane_le w s i u v hk).antisymm hQ
    have he' := he
    rw [hh.plane_eq] at he'
    refine (ancestor_le_of_eq hk he').antisymm (le_of_not_gt fun hlt => ?_)
    have ha := hstrict _ hA hlt
    rw [hh.active_plane, he] at ha
    exact ha.false

/-- Control of all outputs along a variation of both heights. -/
theorem Qs_abs_sub_le (a b : ℝ) :
    |Qs w s (h u v) i - Qs w s (h a b) i| ≤ max |u-a| |v-b| := by
  let D := max |u-a| |v-b|
  have hu : |u-a| ≤ D := le_max_left _ _
  have hv : |v-b| ≤ D := le_max_right _ _
  have ht (k : ℤ) : |h u v k - h a b k| ≤ D := by
    rw [hh u v k, hh a b k]
    by_cases hk : k = x
    · simp only [hk, ite_eq_left, ite_eq_right (show x ≠ x+1 by omega),
        add_zero, add_sub_add_left_eq_sub]
      exact hu
    · simp only [ite_eq_right hk, add_zero, add_sub_add_left_eq_sub]
      split
      · exact hv
      · simpa using (abs_nonneg (u-a)).trans hu
  apply abs_sub_le_iff.mpr
  constructor
  · have ht' : h u v ≤ fun k => h a b k + D := fun k =>
      sub_le_iff_le_add'.mp (abs_sub_le_iff.mp (ht k)).1
    have := Qs_mono w s ht' i
    rw [Qs_add_const] at this
    exact sub_le_iff_le_add'.mpr this
  · have ht' : h a b ≤ fun k => h u v k + D := fun k =>
      sub_le_iff_le_add'.mp (abs_sub_le_iff.mp (ht k)).2
    have := Qs_mono w s ht' i
    rw [Qs_add_const] at this
    exact sub_le_iff_le_add'.mpr this

theorem lipschitz_Qs : LipschitzWith 1
    (fun z : ℝ × ℝ => Qs w s (h z.1 z.2) i) := by
  apply LipschitzWith.of_dist_le_mul
  intro z z'
  simpa only [Prod.dist_eq, Real.dist_eq, NNReal.coe_one, one_mul]
    using hh.Qs_abs_sub_le w s i z.1 z.2 z'.1 z'.2

theorem continuous_Qs : Continuous (fun z : ℝ × ℝ => Qs w s (h z.1 z.2) i) :=
  (hh.lipschitz_Qs w s i).continuous

end TwoSite

end LPP.Profile
