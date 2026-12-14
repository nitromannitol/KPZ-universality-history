module

public import LPP.Layer.Basic
public import LPP.Contact.Unique
public import LPP.Directional.BracketContacts
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Communication and row geometry of a prescribed pair, p. 89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- The two step frequencies stay uniformly away from zero. -/
theorem fraction_margin (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ η B : ℝ, 0 < η ∧ 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ρ ≤ B ∧ η ≤ fraction ρ ∧ η ≤ 1 - fraction ρ := by
  obtain ⟨a,b,ha,hab,h⟩ := compact_contact_range hμ hp₀ hI
  have hb := ha.trans_le hab
  refine ⟨min (fraction a) (1 - fraction b),b,
    lt_min (fraction_mem ha).1 (sub_pos.mpr (fraction_mem hb).2),hb,?_⟩
  intro p hp ρ hρ
  obtain ⟨hl,hu⟩ := h p hp hρ
  have h₁ : fraction a ≤ fraction ρ :=
    hl.eq_or_lt.elim (fun e => e ▸ le_rfl) fun h => (fraction_strict ha.le h).le
  have h₂ : fraction ρ ≤ fraction b :=
    hu.eq_or_lt.elim (fun e => e ▸ le_rfl) fun h => (fraction_strict hρ.1 h).le
  exact ⟨hu,(min_le_left ..).trans h₁,
    (min_le_right ..).trans (sub_le_sub le_rfl h₂)⟩

variable {η B T R W v ρ ω D : ℝ}

private theorem width_inequality (hη : 0 < η) (hD : 0 < D) (hω : 0 < ω)
    (hT : 0 < T) (hR : 0 < R) (hw : W ≤ D * T^(1-ω))
    (hlarge : (4*D/η)^(1/ω) * R^(2/ω) ≤ T) :
    2*R*W ≤ η/2 * (T/R) := by
  have ht := Real.rpow_le_rpow (by positivity) hlarge hω.le
  rw [Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul (by positivity),
    ← Real.rpow_mul hR.le, div_mul_cancel₀ _ hω.ne', div_mul_cancel₀ _ hω.ne',
    Real.rpow_one, Real.rpow_two] at ht
  have h := mul_le_mul_of_nonneg_right ht (Real.rpow_nonneg hT.le (1-ω))
  rw [← Real.rpow_add hT, add_sub_cancel, Real.rpow_one] at h
  refine (mul_le_mul_of_nonneg_left hw (by positivity : 0 ≤ 2*R)).trans ?_
  field_simp at h ⊢
  linarith only [h]

/-- Uniformly over the label, the entire radius-R window uses only
a small fraction of the station range over a time span T/R. -/
theorem width_margin (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hη : 0 < η) :
    ∃ P C : ℝ, 1 ≤ P ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      ∀ {R : ℝ}, 0 < R → C*R^P ≤ (T:ℝ) → 2*R*width μ p hT ≤ η/2*((T:ℝ)/R) := by
  obtain ⟨ω,D,hω,hD,h⟩ := Contact.sublinear hμ hp₀ hI
  refine ⟨2/ω,(4*D/η)^(1/ω),(le_div_iff₀ hω.1).mpr (by linarith only [hω.2]),
    by positivity,?_⟩
  intro p hp T hT R hR ht
  exact width_inequality hη hD hω.1 (Int.cast_pos.mpr hT) hR (h p hp hT).1 ht

theorem abs_dx_le {c : ℝ} {a z : Site} (hw : 0 < W)
    (ha : |x v c W a| ≤ R) (hz : |x v c W z| ≤ R) :
    |(z.1:ℝ) - a.1 - v * ((layer z:ℝ) - layer a)| ≤ 2*R*W := by
  have h : |x v c W z - x v c W a| ≤ 2*R :=
    (abs_sub _ _).trans ((add_le_add hz ha).trans_eq (two_mul R).symm)
  rw [x,x,← sub_div, abs_div, abs_of_pos hw, div_le_iff₀ hw] at h
  convert h using 2
  ring


private theorem row_residual {t y : ℝ} (hρ : 0 ≤ ρ) (hB : ρ ≤ B)
    (hR : 1 ≤ R) (hw : 1 ≤ W) (hd : |y - fraction ρ * t| ≤ 2*R*W) :
    1 + |y - ρ*(t - y + 1)| / W ≤ (3 + 3*B) * R := by
  have he : y - ρ*(t-y+1) = (ρ+1)*(y-fraction ρ*t) - ρ := by
    unfold fraction
    field_simp
    ring
  rw [he]
  have h := (abs_sub _ _).trans
    (add_le_add (le_refl |(ρ+1)*(y-fraction ρ*t)|) (abs_of_nonneg hρ).le)
  rw [abs_mul, abs_of_pos (by positivity : 0 < ρ+1)] at h
  have hw' := zero_lt_one.trans_le hw
  have hrw : 1 ≤ R*W := one_le_mul_of_one_le_of_one_le hR hw
  have he' := h.trans (add_le_add (mul_le_mul_of_nonneg_left hd
    (by positivity : 0 ≤ ρ+1)) (le_mul_of_one_le_right hρ hrw))
  rw [← le_sub_iff_add_le', div_le_iff₀ hw']
  linarith only [he', mul_le_mul_of_nonneg_right hB (show 0 ≤ R*W by linarith only [hrw]),
    le_mul_of_one_le_left hw'.le hR]


private theorem row_bounds {T : ℤ} {a z : Site} (hT : 0 < T) (hR : 1 ≤ R)
    (hη : 0 < η) (hl : η ≤ v) (hu : η ≤ 1-v)
    (hgap : (T:ℝ)/R ≤ (layer z:ℝ)-layer a) (hspan : layer z-layer a ≤ T)
    (hd : |(z.1:ℝ)-a.1-v*((layer z:ℝ)-layer a)| ≤ η/2*((T:ℝ)/R)) :
    a ≤ z ∧ z.2-a.2+1 ≤ T ∧ (T:ℝ) ≤ (2/η*R)*((z.2:ℝ)-a.2+1) := by
  have hT' : 0 < (T:ℝ) := by exact_mod_cast hT
  have hR' := zero_lt_one.trans_le hR
  have ht := div_pos hT' hR'
  have h₁ := mul_le_mul hl hgap ht.le (hη.le.trans hl)
  have h₂ := mul_le_mul hu hgap ht.le (hη.le.trans hu)
  obtain ⟨hdl,hdu⟩ := abs_le.mp hd
  have hz : a.1 < z.1 := Int.cast_lt (R := ℝ) |>.mp (by
    linarith only [hdl,h₁,mul_pos hη ht])
  simp only [layer, Int.cast_add] at hdu h₂
  have hm : η/2*((T:ℝ)/R) ≤ (z.2:ℝ)-a.2 := by linarith only [hdu,h₂]
  have hza : a.2 ≤ z.2 := Int.cast_le (R := ℝ) |>.mp (by
    linarith only [hm,mul_pos hη ht])
  refine ⟨⟨hz.le,hza⟩,by unfold layer at hspan; omega,?_⟩
  field_simp at hm ⊢
  linarith only [hm,hR']

/-- Communication, the number of visited rows and the dimensionless
factor entering (6.25). The positive horizontal displacement saves the
extra row, so that (6.25) may be applied at T itself. -/
theorem prescribed_geometry (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ P C D : ℝ, 1 ≤ P ∧ 0 < C ∧ 0 < D ∧
    ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p, ∀ {T : ℤ} (hT : 0 < T),
    ∀ {R : ℝ}, 1 ≤ R → C*R^P ≤ (T:ℝ) →
    ∀ (c : ℝ) {a z : Site}, layer z - layer a ≤ T →
      (T:ℝ)/R ≤ (layer z:ℝ)-layer a →
      |x (fraction ρ) c (width μ p hT) a| ≤ R →
      |x (fraction ρ) c (width μ p hT) z| ≤ R →
      let m := z.2-a.2+1
      a ≤ z ∧ 0 < m ∧ m ≤ T ∧
      (T:ℝ)/m * (1 + |(z.1:ℝ)-a.1-ρ*m|/width μ p hT) ≤ D*R^2 := by
  obtain ⟨η,B,hη,hB,hf⟩ := fraction_margin hμ hp₀ hI
  obtain ⟨P,C,hP,hC,hwm⟩ := width_margin hμ hp₀ hI hη
  refine ⟨P,C,2/η*(3+3*B),hP,hC,by positivity,?_⟩
  intro p hp ρ hρ T hT R hR hlarge c a z hspan hgap ha hz m
  obtain ⟨hb,hl,hu⟩ := hf p hp ρ hρ
  have hw : 1 ≤ (width μ p hT:ℝ) := by
    exact_mod_cast Nat.succ_le_of_lt (widthAt_pos hμ (hp₀.trans_le hp.1)
      (le_refl (costScale μ p hT)))
  have hd := abs_dx_le (zero_lt_one.trans_le hw) ha hz
  have hR' := zero_lt_one.trans_le hR
  obtain ⟨h,hmt,ht⟩ := row_bounds hT hR hη hl hu hgap hspan
    (hd.trans (hwm p hp hT hR' hlarge))
  have hm : 0 < m := by unfold m; have := h.2; omega
  refine ⟨h,hm,hmt,?_⟩
  have h₁ : (T:ℝ)/m ≤ 2/η*R := by
    rw [div_le_iff₀ (Int.cast_pos.mpr hm)]
    simpa only [m,Int.cast_add,Int.cast_sub,Int.cast_one] using ht
  have hm' : (m:ℝ) = (layer z:ℝ)-layer a - ((z.1:ℝ)-a.1) + 1 := by
    simp only [m,layer,Int.cast_add,Int.cast_sub,Int.cast_one]
    ring
  refine (mul_le_mul h₁ ?_ (by positivity) (by positivity) :
    _ ≤ 2/η*R * ((3+3*B)*R)).trans_eq (by ring)
  rw [hm']
  exact row_residual hρ.1 hb hR hw hd

end LPP.Layer
