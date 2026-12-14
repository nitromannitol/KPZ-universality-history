module

public import LPP.Curvature.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # A maximum principle for second differences along one null sequence -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

variable {g : ℝ → ℝ} {s : ℕ → ℝ}

theorem deriv_le_of_positive_differences
    (hf : Continuous f) (ha : HasDerivAt f a d) (hb : HasDerivAt f b e)
    (hde : d < e) (hs : Tendsto s atTop (𝓝 0))
    (hQ : ∀ y ∈ Ioo d e, ∀ᶠ n in atTop, 0 < Q f y (s n)) : a ≤ b := by
  by_contra! h
  obtain ⟨m,hm,hm'⟩ := exists_between h
  let G := fun y => f y - m*y
  have hg : Continuous G := hf.sub (continuous_const.mul continuous_id)
  obtain ⟨z,hz,hu⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr hde.le) hg.continuousOn
  have hz₁ : d < z := by
    by_contra! he
    have he' := le_antisymm he hz.1
    subst z
    have ht := (hasDerivAt_iff_tendsto_slope_left_right.mp ha).2
    have ht' : ∀ᶠ w in 𝓝[>] d, m < slope f d w := ht.eventually (Ioi_mem_nhds hm')
    obtain ⟨w,hw,hw',hw''⟩ := (ht'.and (eventually_mem_set.mpr
      (Ioc_mem_nhdsGT hde))).exists
    have hle : G w ≤ G d := hu ⟨hw'.le,hw''⟩
    rw [slope_def_field,lt_div_iff₀ (sub_pos.mpr hw')] at hw
    unfold G at hle
    linarith
  have hz₂ : z < e := by
    by_contra! he
    have he' := le_antisymm hz.2 he
    subst z
    have ht := (hasDerivAt_iff_tendsto_slope_left_right.mp hb).1
    have ht' : ∀ᶠ w in 𝓝[<] e, slope f e w < m := ht.eventually (Iio_mem_nhds hm)
    obtain ⟨w,hw,hw',hw''⟩ := (ht'.and (eventually_mem_set.mpr
      (Ico_mem_nhdsLT hde))).exists
    have hle : G w ≤ G e := hu ⟨hw',hw''.le⟩
    rw [slope_def_field,div_lt_iff_of_neg (sub_neg.mpr hw'')] at hw
    unfold G at hle
    linarith
  have hp := (tendsto_const_nhds (x:=z)).add hs
  have hn := (tendsto_const_nhds (x:=z)).sub hs
  rw [add_zero] at hp
  rw [sub_zero] at hn
  have hm := Icc_mem_nhds hz₁ hz₂
  obtain ⟨i,hi,hp',hn'⟩ := ((hQ z ⟨hz₁,hz₂⟩).and
    ((hp.eventually hm).and (hn.eventually hm))).exists
  have h₁ : G (z+s i) ≤ G z := hu hp'
  have h₂ : G (z-s i) ≤ G z := hu hn'
  unfold G at h₁ h₂
  unfold Q at hi
  exact hi.not_ge (div_nonpos_of_nonpos_of_nonneg (by linarith) (sq_nonneg _))

variable {p : ℝ}
def tilt (f : ℝ → ℝ) (p z : ℝ) := f z - p*z^2/2

theorem deriv_tilt (hf : Differentiable ℝ f) (p z : ℝ) :
    HasDerivAt (tilt f p) (deriv f z-p*z) z := by
  have h := (hf z).hasDerivAt.sub
    ((((hasDerivAt_id' z).pow 2).const_mul p).div_const 2)
  convert h using 1
  · rfl
  norm_num
  ring

theorem Q_tilt (f : ℝ → ℝ) (p z : ℝ) (hx : 0 < x) :
    Q (tilt f p) z x = Q f z x - p := by
  unfold Q tilt
  field_simp
  ring

theorem slope_interval (hf : Differentiable ℝ f) (hde : d < e)
    (hs : Tendsto s atTop (𝓝 0)) (hs' : ∀ n, 0 < s n)
    (hq : ∀ y ∈ Ioo d e, ∀ᶠ n in atTop, Q f y (s n) ∈ Ioo a b) :
    slope (deriv f) d e ∈ Icc a b := by
  have ha := deriv_le_of_positive_differences
    (show Continuous (tilt f a) from by unfold tilt; have := hf.continuous; fun_prop)
    (deriv_tilt hf a d) (deriv_tilt hf a e) hde hs (by
      intro y hy
      filter_upwards [hq y hy] with n hn
      rw [Q_tilt f _ _ (hs' n)]
      exact sub_pos.mpr hn.1)
  have hb := deriv_le_of_positive_differences
    (show Continuous (fun x => -tilt f b x) from by unfold tilt; have := hf.continuous; fun_prop)
    (deriv_tilt hf b d).neg (deriv_tilt hf b e).neg hde hs (by
      intro y hy
      filter_upwards [hq y hy] with n hn
      rw [show Q (fun x => -tilt f b x) y (s n) = -Q (tilt f b) y (s n) from by unfold Q; ring,
        Q_tilt f _ _ (hs' n)]
      linarith only [hn.2])
  rw [slope_def_field,mem_Icc,le_div_iff₀ (sub_pos.mpr hde),div_le_iff₀ (sub_pos.mpr hde)]
  constructor <;> linarith

end LPP.Curvature
