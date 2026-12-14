module

public import LPP.Layer.StationaryRound
public import LPP.Directional.Scale
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Space-time displacement in the two moving frames, p. 89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Layer
open Shape Directional LowerTail

variable {v v' c W R d e L : ℝ} {a z : Site} {T : ℤ}

private theorem delta_window (hT : 0 < T) (hR : 1 ≤ R)
    (hspan : layer z - layer a ≤ T) (h : layer a ≤ layer z)
    (ha : |x v c W a| ≤ R) (hz : |x v c W z| ≤ R) :
    0 ≤ delta v c W T a z ∧ √(delta v c W T a z) ≤ 2*R := by
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hu : ((layer z:ℝ) - layer a) / T ≤ 1 := by
    rw [div_le_one hT']
    exact_mod_cast hspan
  unfold delta
  refine ⟨by positivity,?_⟩
  rw [abs_of_nonneg (sub_nonneg.mpr (Int.cast_le.mpr h))]
  have hb := (abs_sub _ _).trans (add_le_add hz ha)
  apply sqrt_le_iff.mpr
  exact ⟨by linarith only [hR],by nlinarith only [hR,hb,hu]⟩

private theorem rounding_error (hT : 0 < T) (he : 0 < e) (hw : e*√T ≤ W)
    (h : layer a ≤ layer z) (v v' c : ℝ) :
    |((along v' a z).1:ℝ) - a.1 - v'*((layer z:ℝ)-layer a)| / W ≤
      e⁻¹ * √(delta v c W T a z) := by
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hw' := (mul_pos he (sqrt_pos.mpr hT')).trans_le hw
  rcases h.eq_or_lt with hh | hh
  · rw [along_same _ hh,hh,sub_self,sub_self,mul_zero,sub_zero,abs_zero,zero_div]
    positivity
  have h₀ : (1:ℝ) ≤ (layer z:ℝ) - layer a := by
    exact_mod_cast (show 1 ≤ layer z - layer a by omega)
  have hl : (1:ℝ)/T ≤ delta v c W T a z := by
    refine (div_le_div_of_nonneg_right (h₀.trans (le_abs_self _)) hT'.le).trans
      (le_add_of_nonneg_right (abs_nonneg _))
  have h' := sqrt_le_sqrt hl
  rw [sqrt_div zero_le_one,sqrt_one] at h'
  refine (div_le_div₀ zero_le_one (along_approx v' a z)
    (mul_pos he (sqrt_pos.mpr hT')) hw).trans ?_
  rw [one_div,mul_inv,← one_div (√(T:ℝ))]
  exact mul_le_mul_of_nonneg_left h' (by positivity)

private theorem frame_displacement (hT : 0 < T) (he : 0 < e) (hw : e*√T ≤ W)
    (h : layer a ≤ layer z) (hv : |v'-v| * (T:ℝ) / W ≤ L) (hL : 1 ≤ L) (c : ℝ) :
    let d := delta v c W T a z
    |(z.1:ℝ) - (along v' a z).1| / W ≤ d + L*d + e⁻¹*√d := by
  intro d
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hw' := (mul_pos he (sqrt_pos.mpr hT')).trans_le hw
  have hL' := zero_lt_one.trans_le hL
  let r := (layer z:ℝ)-layer a
  let t := (z.1:ℝ) - a.1 - v*r
  let u := ((along v' a z).1:ℝ) - a.1 - v'*r
  have heq : (z.1:ℝ) - (along v' a z).1 = (t - (v'-v)*r) - u := by
    unfold t u
    ring
  have ht : |t| / W ≤ d := by
    have h' : x v c W z - x v c W a = t / W := by unfold x t r; ring
    unfold d delta
    rw [h',abs_div,abs_of_pos hw']
    exact le_add_of_nonneg_left (by positivity)
  have hv' : |(v'-v)*r| / W ≤ L*d := by
    have h' : |r|/(T:ℝ) ≤ d := le_add_of_nonneg_right (abs_nonneg _)
    rw [abs_mul]
    refine le_trans (b := (|v'-v| *(T:ℝ)/W)*(|r|/(T:ℝ))) ?_
      (mul_le_mul hv h' (by positivity) hL'.le)
    field_simp
    exact le_rfl
  rw [heq]
  have h' := (abs_sub _ u).trans (add_le_add (abs_sub t ((v'-v)*r)) le_rfl)
  refine (div_le_div_of_nonneg_right h' hw'.le).trans ?_
  rw [add_div,add_div]
  exact add_le_add (add_le_add ht hv') (rounding_error hT he hw h v v' c)


private theorem displacement_scalar (hL : 1 ≤ L) (hR : 1 ≤ R) (he : 0 < e)
    (hd : 0 ≤ d) (hm : √d ≤ 2*R) :
    let M := (4+e⁻¹)*L^2*R
    1 ≤ M ∧ √d ≤ M ∧ d*L ≤ M*√d ∧ (d + L*d + e⁻¹*√d)*L ≤ M*√d := by
  intro M
  have hL' := zero_lt_one.trans_le hL
  have hr : 1 ≤ L*R := one_le_mul_of_one_le_of_one_le hL hR
  have he' := inv_pos.mpr he
  have h₂ : 2*R ≤ M := by
    unfold M
    have h' : 2 ≤ (4+e⁻¹)*L^2 :=
      (show 2 ≤ 4+e⁻¹ by linarith only [he']).trans (le_mul_of_one_le_right
        (by positivity) (one_le_pow₀ hL))
    exact mul_le_mul_of_nonneg_right h' (zero_le_one.trans hR)
  have h₃ : d ≤ 2*R*√d := by
    simpa only [mul_self_sqrt hd] using mul_le_mul_of_nonneg_right hm (sqrt_nonneg d)
  have h₄ : d + L*d + e⁻¹*√d ≤ (4+e⁻¹)*L*R*√d := by
    have h₅ := le_mul_of_one_le_left hd hL
    have h₆ := mul_le_mul_of_nonneg_left h₃ hL'.le
    have h₇ := le_mul_of_one_le_right (mul_nonneg he'.le (sqrt_nonneg d)) hr
    linarith only [h₅,h₆,h₇]
  have h₈ : (d + L*d + e⁻¹*√d)*L ≤ M*√d :=
    (mul_le_mul_of_nonneg_right h₄ hL'.le).trans_eq (by unfold M; ring)
  refine ⟨by linarith only [h₂,hR],hm.trans h₂,?_,h₈⟩
  exact (mul_le_mul_of_nonneg_right
    ((le_add_of_nonneg_right (show 0 ≤ L*d by positivity)).trans
      (le_add_of_nonneg_right (by positivity : 0 ≤ e⁻¹*√d))) hL'.le).trans h₈

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- The two scale ratios are controlled by a common multiple of
the square root of the space-time distance. -/
theorem stationary_displacement (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ p' ∈ Icc p₀ p₁,
    ∀ {T U : ℤ} (hT : 0 < T) (hU : 0 < U) {L : ℝ},
      ComparableScales μ p p' hT hU L →
    ∀ (c : ℝ) {R : ℝ}, 1 ≤ R → ∀ {a z : Site}, layer a ≤ layer z → layer z-layer a ≤ T →
      |x (fraction (Contact.ρ μ p)) c (width μ p hT) a| ≤ R →
      |x (fraction (Contact.ρ μ p)) c (width μ p hT) z| ≤ R →
      let b := along (fraction (Contact.ρ μ p')) a z
      let d := delta (fraction (Contact.ρ μ p)) c (width μ p hT) T a z
      let M := K*L^2*R
      1 ≤ M ∧ 0 ≤ d ∧ √d ≤ M ∧
      ((b.2-a.2:ℤ):ℝ)/U ≤ M*√d ∧
      ((|z.1-b.1|:ℤ):ℝ)/width μ p' hU ≤ M*√d := by
  obtain ⟨e,_,he,_,hs⟩ := scale_estimates hμ hp₀ hI
  refine ⟨4+e⁻¹,by positivity,?_⟩
  intro p hp p' hp' T U hT hU L hcomp c R hR a z haz hspan ha hz b d M
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hU' : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have hL := hcomp.one_le
  have hL' := zero_lt_one.trans_le hL
  have hw : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hw' : 0 < (width μ p' hU:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp'.1) le_rfl)
  have hv := fraction_mem (Contact.ρ_pos hμ (hp₀.trans_le hp'.1))
  obtain ⟨hd,hm⟩ := delta_window hT hR hspan haz ha hz
  obtain ⟨hM,hM',hx,hy⟩ := displacement_scalar hL hR he hd hm
  refine ⟨hM,hd,hM',?_,?_⟩
  · have hb : b.2-a.2 ≤ layer z-layer a := by
      rcases haz.eq_or_lt with hh|hh
      · rw [show b = a from along_same _ hh,hh,sub_self,sub_self]
      exact (along_vertical hv hh).2
    have hr : ((b.2-a.2:ℤ):ℝ)/T ≤ d := by
      refine (div_le_div_of_nonneg_right ?_ hT'.le).trans
        (le_add_of_nonneg_right (abs_nonneg _))
      exact (show ((b.2-a.2:ℤ):ℝ) ≤ (layer z:ℝ) - layer a by exact_mod_cast hb).trans
        (le_abs_self _)
    refine le_trans ?_ ((mul_le_mul hr hcomp.height (by positivity) hd).trans hx)
    field_simp
    exact le_rfl
  · have hxy := frame_displacement hT he (hs p hp hT).2 haz hcomp.velocity hL c
    rw [Int.cast_abs,Int.cast_sub]
    refine le_trans ?_ ((mul_le_mul hxy hcomp.width (by positivity)
      (by positivity)).trans hy)
    unfold b
    field_simp
    exact le_rfl

end LPP.Layer
