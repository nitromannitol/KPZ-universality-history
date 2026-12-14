module

public import Mathlib.Analysis.Convex.Deriv
public import Mathlib.Analysis.Convex.Slope
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic.Linarith

/-!
# A supporting-function criterion for convexity on a half-line

A continuous function is convex if subtracting any linear function
leaves no local maximum in the interior. For this criterion it suffices
to touch the function from below by a twice differentiable function
whose second derivative is strictly positive at the point of contact.
-/

@[expose] public section
noncomputable section
open Set Filter Topology

namespace LPP.Support

variable {f f' : ℝ → ℝ} {x d R : ℝ}

theorem not_localMax_of_second_pos (hd : ∀ y, HasDerivAt f (f' y) y)
    (hd' : HasDerivAt f' d x) (hpos : 0 < d) : ¬ IsLocalMax f x := by
  intro h
  have hz := h.hasDerivAt_eq_zero (hd x)
  have h₁ : ∀ᶠ y in 𝓝[>] x, 0 < slope f' x y :=
    ((hasDerivAt_iff_tendsto_slope_left_right.mp hd').2).eventually (Ioi_mem_nhds hpos)
  have h₂ : ∀ᶠ y in 𝓝[>] x, f y ≤ f x := nhdsWithin_le_nhds h
  obtain ⟨z,hz',hh⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp (h₁.and h₂)
  change x < z at hz'
  have hf : Continuous f := continuous_iff_continuousAt.mpr fun y => (hd y).continuousAt
  obtain ⟨c,hc,hs⟩ := exists_hasDerivAt_eq_slope f f' hz' hf.continuousOn (fun y _ => hd y)
  have hl := (hh (show c ∈ Ioc x z from Ioo_subset_Ioc_self hc)).1
  have hu := (hh (show z ∈ Ioc x z from ⟨hz',le_rfl⟩)).2
  rw [slope_def_field, hz, sub_zero, hs] at hl
  exact hl.not_ge (div_nonpos_of_nonpos_of_nonneg
    (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hu) (sub_nonneg.mpr hz'.le))
    (sub_nonneg.mpr hc.1.le))

theorem convexOn_Iic_of_noLocalMax (hc : ContinuousOn f (Iic R))
    (hn : ∀ x < R, ∀ m : ℝ, ¬ IsLocalMax (fun z => f z - m*z) x) :
    ConvexOn ℝ (Iic R) f := by
  refine convexOn_of_slope_mono_adjacent (convex_Iic _) ?_
  intro x y z _ hz hxy hyz
  by_contra! h
  obtain ⟨m,hm,hm'⟩ := exists_between h
  rw [div_lt_iff₀ (sub_pos.mpr hyz)] at hm
  rw [lt_div_iff₀ (sub_pos.mpr hxy)] at hm'
  let F := fun t => f t - m*t
  have ha : F x < F y := by unfold F; linarith only [hm']
  have hb : F z < F y := by unfold F; linarith only [hm]
  have hF : ContinuousOn F (Icc x z) :=
    (hc.mono (Icc_subset_Iic_self.trans (Iic_subset_Iic.mpr hz))).sub
      (continuous_const.mul continuous_id').continuousOn
  obtain ⟨u,hu,hu'⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr (hxy.trans hyz).le) hF
  have hy : F y ≤ F u := hu' ⟨hxy.le,hyz.le⟩
  have hl : x < u := hu.1.lt_of_ne fun he => (ha.trans_le hy).ne (congrArg F he)
  have hr : u < z := hu.2.lt_of_ne fun he => (hb.trans_le hy).ne (congrArg F he.symm)
  exact hn _ (hr.trans_le hz) m (hu'.isLocalMax (Icc_mem_nhds hl hr))

end LPP.Support
