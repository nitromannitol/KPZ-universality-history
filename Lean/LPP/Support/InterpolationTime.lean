module

public import LPP.Support.InterpolationSpace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Maximum principle for the three logarithmic heat evolutions -/

@[expose] public section
noncomputable section
open Filter Set Topology

namespace LPP.Support.Interpolation

variable {F G H : ℝ → ℝ → ℝ} {d t z y : ℝ}

private theorem nonneg_at_max {f : ℝ → ℝ} {v : ℝ}
    (ht : t ∈ Ioc (0:ℝ) 1) (hd : HasDerivAt f v t)
    (hm : ∀ s ∈ Icc (0:ℝ) 1, f s ≤ f t) : 0 ≤ v := by
  apply ge_of_tendsto (hasDerivAt_iff_tendsto_slope_left_right.mp hd).1
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds ht.1)]
    with s (hs : s < t) (hs' : 0 < s)
  rw [slope_def_field]
  exact div_nonneg_of_nonpos (sub_nonpos.mpr (hm s ⟨hs'.le,hs.le.trans ht.2⟩))
    (sub_nonpos.mpr hs.le)

theorem maximum_time_zero (hf : LogFlow F) (hg : LogFlow G) (hh : LogFlow H)
    (hd : d ∈ Ioc (0:ℝ) 1) (ht : t ∈ Icc (0:ℝ) 1)
    (hm : ∀ s ∈ Icc (0:ℝ) 1, ∀ u v, gap F G H d s u v ≤ gap F G H d t z y) :
    t = 0 := by
  by_contra h
  have ht' : 0 < t := ht.1.lt_of_ne (Ne.symm h)
  obtain ⟨f₂,df,hf'⟩ := hf.eqn t ht' (2*z-y)
  obtain ⟨g₂,dg,hg'⟩ := hg.eqn t ht' z
  obtain ⟨h₂,dh,hh'⟩ := hh.eqn t ht' y
  have hz := left_grad hf hg ht' (fun u => hm t ht u y)
  have hy := right_grad hf hh ht' (fun u => hm t ht z u)
  have hc := common_curvature hf hg hh ht' df dg dh (hm t ht)
  have hneg := time_negative hd ht hz hy hc
  have hp := ((hasDerivAt_id' t).const_add 1).mul_const (penalty d z y)
  have he := (((hg'.add hh').const_mul 128).sub hf').sub hp
  have hle := nonneg_at_max ⟨ht',ht.2⟩ he (fun s hs => hm s hs z y)
  exact hneg.not_ge (by simpa only [one_mul] using hle)

theorem gap_continuous (hf : LogFlow F) (hg : LogFlow G) (hh : LogFlow H) (d : ℝ) :
    Continuous (fun p : ℝ × ℝ × ℝ => gap F G H d p.1 p.2.1 p.2.2) := by
  have h₁ := hg.cont.comp (f := fun p : ℝ × ℝ × ℝ => (p.1,p.2.1)) (by fun_prop)
  have h₂ := hh.cont.comp (f := fun p : ℝ × ℝ × ℝ => (p.1,p.2.2)) (by fun_prop)
  have h₃ := hf.cont.comp (f := fun p : ℝ × ℝ × ℝ => (p.1,2*p.2.1-p.2.2)) (by fun_prop)
  refine (((h₁.add h₂).const_mul 128).sub h₃).sub ?_
  unfold penalty
  fun_prop

private theorem bounded_positive_gap (hf : LogFlow F) (hg : LogFlow G) (hh : LogFlow H)
    (hd : 0 < d) :
    ∃ R : ℝ, 0 ≤ R ∧ ∀ t ∈ Icc (0:ℝ) 1, ∀ z y, 0 < gap F G H d t z y →
      z ∈ Icc (-R) R ∧ y ∈ Icc (-R) R := by
  obtain ⟨B,hB,hf'⟩ := hf.bound
  obtain ⟨C,hC,hg'⟩ := hg.bound
  obtain ⟨D,hD,hh'⟩ := hh.bound
  refine ⟨(128*(C+D)+B)/d+1,by positivity,?_⟩
  intro t ht z y hp
  have hP : 0 ≤ penalty d z y := by unfold penalty; positivity
  have hu : d*(z^2+y^2) ≤ (1+t)*penalty d z y := by
    refine le_trans (b := penalty d z y) ?_ (le_mul_of_one_le_left hP (by linarith [ht.1]))
    unfold penalty
    linarith only [hd,sq_nonneg (z-y)]
  have h : z^2+y^2 ≤ (128*(C+D)+B)/d := by
    apply (le_div_iff₀ hd).mpr
    unfold gap at hp
    linarith only [hp,hu,(abs_le.mp (hf' t (2*z-y))).1,
      (abs_le.mp (hg' t z)).2,(abs_le.mp (hh' t y)).2]
  rw [mem_Icc,mem_Icc]
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩⟩ <;>
    linarith only [h,sq_nonneg (z-1),sq_nonneg (y-1),sq_nonneg (z+1),
      sq_nonneg (y+1),sq_nonneg z,sq_nonneg y]

/-- Supersolutions cannot acquire a positive gap. The compact maximizer
also covers a possible maximum at the final time. -/
theorem comparison (hf : LogFlow F) (hg : LogFlow G) (hh : LogFlow H)
    (hd : d ∈ Ioc (0:ℝ) 1) (h₀ : ∀ z y, gap F G H d 0 z y ≤ 0)
    (ht : t ∈ Icc (0:ℝ) 1) (z y : ℝ) : gap F G H d t z y ≤ 0 := by
  by_contra! hp
  obtain ⟨R,_,hR⟩ := bounded_positive_gap hf hg hh hd.1
  have hbox : IsCompact (Icc (0:ℝ) 1 ×ˢ Icc (-R) R ×ˢ Icc (-R) R) :=
    isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  have hm : (t,z,y) ∈ Icc (0:ℝ) 1 ×ˢ Icc (-R) R ×ˢ Icc (-R) R := ⟨ht,hR t ht z y hp⟩
  obtain ⟨⟨s,u,v⟩,⟨hs,_⟩,hmax⟩ := hbox.exists_isMaxOn ⟨_,hm⟩
    (gap_continuous hf hg hh d).continuousOn
  have hpos : 0 < gap F G H d s u v := hp.trans_le (hmax hm)
  have he : s = 0 := by
    apply maximum_time_zero hf hg hh hd hs
    intro r hr p q
    by_cases hg' : 0 < gap F G H d r p q
    · exact hmax (show (r,p,q) ∈ _ from ⟨hr,hR r hr p q hg'⟩)
    · exact (le_of_not_gt hg').trans hpos.le
  exact hpos.not_ge (he.symm ▸ h₀ u v)

end LPP.Support.Interpolation
