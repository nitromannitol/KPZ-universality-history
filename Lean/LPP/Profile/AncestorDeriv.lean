module

public import LPP.Profile.AncestorCells
public import LPP.Profile.GreenOutput
import Mathlib.Analysis.Calculus.LocalExtr.Basic

/-!
# Partial derivatives of the output, p. 54

At every differentiability point a supporting affine piece has the same
derivative as the output. Almost everywhere the ancestor is even locally
constant, so the output agrees with that affine piece in a neighborhood.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Profile
namespace TwoSite

variable {h : ℝ → ℝ → Row} {x : ℤ} (hh : TwoSite h x)
  (w : ℕ → Row) (s : ℕ) (i : ℤ)

include hh

theorem maxOutput : MaxOutput (fun z => Qs w s (h z.1 z.2) i) := by
  induction s generalizing i with
  | zero =>
    simp only [Qs_zero]
    rw [show (fun z : ℝ × ℝ => h z.1 z.2 i) =
      (fun z : ℝ × ℝ => h 0 0 i + (if i = x then z.1 else 0) +
        (if i = x+1 then z.2 else 0)) from funext fun z => hh z.1 z.2 i]
    by_cases he : i = x
    · simp only [he, ite_eq_left, ite_eq_right (show x ≠ x+1 by omega), add_zero]
      exact MaxOutput.fst.const_add _
    · simp only [ite_eq_right he,add_zero]
      by_cases he' : i = x+1
      · simp only [ite_eq_left he']
        exact MaxOutput.snd.const_add _
      · simp only [ite_eq_right he',add_zero]
        exact MaxOutput.const _
  | succ s ih =>
    exact ((ih (i-1)).max_output (ih i)).const_add (w s i)

omit hh in
private theorem plane_du (h : ℝ → ℝ → Row) (x k : ℤ) (u v : ℝ) :
    HasDerivAt (fun t => routePlane w s h x i k t v) (if k = x then 1 else 0) u := by
  simp only [routePlane]
  by_cases he : k = x
  · simp only [ite_eq_left he]
    exact ((hasDerivAt_id' u).const_add _).add_const _
  · simp only [ite_eq_right he]
    exact hasDerivAt_const _ _

omit hh in
private theorem plane_dv (h : ℝ → ℝ → Row) (x k : ℤ) (u v : ℝ) :
    HasDerivAt (fun t => routePlane w s h x i k u t) (if k = x+1 then 1 else 0) v := by
  simp only [routePlane]
  by_cases he : k = x+1
  · simp only [ite_eq_left he]
    exact (hasDerivAt_id' v).const_add _
  · simp only [ite_eq_right he]
    exact hasDerivAt_const _ _

theorem du_of_differentiable (z : ℝ × ℝ)
    (hd : DifferentiableAt ℝ (fun t => Qs w s (h t z.2) i) z.1) :
    du (fun y => Qs w s (h y.1 y.2) i) z =
      if ancestor w s (h z.1 z.2) i = x then 1 else 0 := by
  let k := ancestor w s (h z.1 z.2) i
  have hm : IsLocalMin
      (fun t => Qs w s (h t z.2) i - routePlane w s h x i k t z.2) z.1 := by
    refine Eventually.of_forall fun t => ?_
    dsimp only [k]
    rw [hh.active_plane, sub_self]
    exact sub_nonneg.mpr (hh.plane_le w s i t z.2 (ancestor_mem ..))
  exact sub_eq_zero.mp (hm.hasDerivAt_eq_zero
    (hd.hasDerivAt.sub (plane_du w s i h x k z.1 z.2)))

theorem dv_of_differentiable (z : ℝ × ℝ)
    (hd : DifferentiableAt ℝ (fun t => Qs w s (h z.1 t) i) z.2) :
    dv (fun y => Qs w s (h y.1 y.2) i) z =
      if ancestor w s (h z.1 z.2) i = x+1 then 1 else 0 := by
  let k := ancestor w s (h z.1 z.2) i
  have hm : IsLocalMin
      (fun t => Qs w s (h z.1 t) i - routePlane w s h x i k z.1 t) z.2 := by
    refine Eventually.of_forall fun t => ?_
    dsimp only [k]
    rw [hh.active_plane, sub_self]
    exact sub_nonneg.mpr (hh.plane_le w s i z.1 t (ancestor_mem ..))
  exact sub_eq_zero.mp (hm.hasDerivAt_eq_zero
    (hd.hasDerivAt.sub (plane_dv w s i h x k z.1 z.2)))

theorem ae_partials (μ ν : Measure ℝ) [SFinite ν] [NullSingletonClass μ]
    [NullSingletonClass ν] :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ j : ℤ,
      HasDerivAt (fun t => Qs w s (h t z.2) j)
        (if ancestor w s (h z.1 z.2) j = x then 1 else 0) z.1 ∧
      HasDerivAt (fun t => Qs w s (h z.1 t) j)
        (if ancestor w s (h z.1 z.2) j = x+1 then 1 else 0) z.2 := by
  filter_upwards [hh.ae_ancestor_locally_constant μ ν w s] with z hz
  intro j
  let k := ancestor w s (h z.1 z.2) j
  have he : ∀ᶠ y : ℝ × ℝ in 𝓝 z, Qs w s (h y.1 y.2) j = routePlane w s h x j k y.1 y.2 := by
    filter_upwards [hz j] with y hy
    rw [show k = ancestor w s (h y.1 y.2) j from hy.symm, hh.active_plane]
  have hu : Tendsto (fun t => (t,z.2)) (𝓝 z.1) (𝓝 z) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  have hv : Tendsto (fun t => (z.1,t)) (𝓝 z.2) (𝓝 z) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  exact ⟨(plane_du w s j h x k z.1 z.2).congr_of_eventuallyEq (hu.eventually he),
    (plane_dv w s j h x k z.1 z.2).congr_of_eventuallyEq (hv.eventually he)⟩

end TwoSite
end LPP.Profile
