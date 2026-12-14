module

public import LPP.Directional.CostShape
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Interior localization and tangents at approximate contacts, p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Directional Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b x y : ℝ}

/-- A tangent to the deficit at any contact of another label b. -/
theorem deficit_tangent (hμ : ConditionB μ) (hb : (∫ t, t ∂μ) < b)
    (hy : y ∈ contacts μ b) (p : ℝ) (hx : 0 ≤ x) :
    deficit μ p y + (p-b)*(x-y) ≤ deficit μ p x := by
  unfold deficit
  linarith only [supportsCross_of_contact hμ hb hy x hx]

theorem deficit_tangent_deriv (hμ : ConditionB μ) (hy : 0 < y) (p : ℝ) (hx : 0 ≤ x) :
    deficit μ p y + (p-deriv (crossSection μ) y)*(x-y) ≤ deficit μ p x := by
  have hd := deriv_crossSection_supports hμ (sublevel_estimates hμ) hy
  exact deficit_tangent hμ (hd.mean_lt hμ) (hd.contact hy.le) p hx

/-- The outer labels provide a uniform compact interval for all sufficiently
small sublevels. A positive margin is retained for taking secants later. -/
theorem deficit_interior (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ a b δ : ℝ, 0 < a ∧ a ≤ b ∧ 0 < δ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ x : ℝ, 0 ≤ x → deficit μ p x ≤ δ → x ∈ Icc a b := by
  obtain ⟨q,hq,hq'⟩ := exists_between hp₀
  have ht := (hp₀.trans_le hI).trans (lt_add_one p₁)
  obtain ⟨l,hl⟩ := contacts_nonempty hμ ht
  obtain ⟨r,hr⟩ := contacts_nonempty hμ hq
  have hl' := contact_pos hμ ht hl
  have hlr := contact_order hμ hq ((hq'.trans_le hI).trans (lt_add_one p₁)) hr hl
  have hq₀ := sub_pos.mpr hq'
  refine ⟨l/2,r+1,min (l/2) (p₀-q),by positivity,by linarith only [hl',hlr],
    by positivity,?_⟩
  intro p hp x hx hd
  have hp' := hp₀.trans_le hp.1
  constructor
  · by_contra! h
    have hsign := mul_nonneg (sub_nonneg.mpr hp.2) (show 0 ≤ l-x by linarith only [hl',h])
    linarith only [deficit_tangent hμ ht hl p hx, deficit_nonneg hμ hp' hl.1, hsign, h,
      hd.trans (min_le_left ..)]
  · by_contra! h
    have h₁ := mul_nonneg (sub_nonneg.mpr hp.1) (show 0 ≤ x-r by linarith only [h])
    have h₂ := mul_pos hq₀ (show 0 < x-r-1 by linarith only [h])
    linarith only [deficit_tangent hμ hq hr p hx, deficit_nonneg hμ hp' hr.1, h₁,h₂,
      hd.trans (min_le_right ..)]

/-- Tangents at the two points x±t, together with the derivative modulus,
give the slope error from a deficit of size M*t. -/
theorem deficit_secants (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    {a b K t M : ℝ} (ha : 0 < a) (hx : x ∈ Icc a b)
    (hK : ∀ y ∈ Icc (a/2) (b+1), ∀ z ∈ Icc (a/2) (b+1),
      |deriv (crossSection μ) y - deriv (crossSection μ) z| ≤ K * Real.sqrt |y-z|)
    (ht : 0 < t) (hta : t ≤ a/2) (ht₁ : t ≤ 1) (hd : deficit μ p x ≤ M*t) :
    |deriv (crossSection μ) x - p| ≤ M + K * Real.sqrt t := by
  have hx' := ha.trans_le hx.1
  have hl : x-t ∈ Icc (a/2) (b+1) := by
    constructor <;> linarith only [hx.1,hx.2,ht,hta]
  have hr : x+t ∈ Icc (a/2) (b+1) := by
    constructor <;> linarith only [hx.1,hx.2,ha,ht,ht₁]
  have hi : x ∈ Icc (a/2) (b+1) := by constructor <;> linarith only [ha,hx.1,hx.2]
  have hl' := (half_pos ha).trans_le hl.1
  have hr' := (half_pos ha).trans_le hr.1
  rw [abs_le]
  constructor
  · have h : p - deriv (crossSection μ) (x-t) ≤ M := by
      apply le_of_mul_le_mul_right _ ht
      linarith only [deficit_tangent_deriv hμ hl' p hx'.le, deficit_nonneg hμ hp hl'.le,hd]
    have h' := hK x hi (x-t) hl
    rw [sub_sub_cancel,abs_of_pos ht] at h'
    linarith only [h,(abs_le.mp h').1]
  · have h : deriv (crossSection μ) (x+t) - p ≤ M := by
      apply le_of_mul_le_mul_right _ ht
      linarith only [deficit_tangent_deriv hμ hr' p hx'.le, deficit_nonneg hμ hp hr'.le,hd]
    have h' := hK (x+t) hr x hi
    rw [add_sub_cancel_left,abs_of_pos ht] at h'
    linarith only [h,(abs_le.mp h').1]

end LPP.Slab
