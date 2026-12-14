module

public import LPP.Slab.Scale
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Geometric allocation of the label differences in Lemma 6.2

For χ = (1 − β)/2 use tⱼ = t (1 + 2⁻ʲχ)/4. The difference with the
next label, multiplied by the class length, grows fast enough to absorb
the cost bound and the linear factor in the class index on p. 72.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Slab

variable {β χ H u d : ℝ}

private theorem linear_le_geometric (hd : 1 < d) {v : ℝ} (hv : 1 ≤ v) (j : ℕ) :
    v + j ≤ (1+(d-1)⁻¹) * d^j * v := by
  have hd' : 0 < d-1 := sub_pos.mpr hd
  have hg := one_add_mul_sub_le_pow (by linarith : -1 ≤ d) j
  have hj : (j:ℝ) ≤ (d-1)⁻¹ * d^j := by
    rw [le_inv_mul_iff₀ hd']
    linarith only [hg]
  have h := mul_le_mul_of_nonneg_right (one_le_pow₀ hd.le (n := j))
    (zero_le_one.trans hv)
  rw [one_mul] at h
  rw [add_mul, one_mul, add_mul]
  exact add_le_add h (hj.trans (le_mul_of_one_le_right
    ((Nat.cast_nonneg _).trans hj) hv))

private theorem class_factor {q : ℝ} (hd : 1 < d) (hH : 0 < H)
    {v : ℝ} (hv : 1 ≤ v) (h : H * (1+(d-1)⁻¹) ≤ (1-q)/16 * v) (j : ℕ) :
    H * (v+j) ≤ (1-q)/16 * d^j * (v*v) := by
  have hd' := zero_lt_one.trans hd
  calc
    _ ≤ H * ((1+(d-1)⁻¹) * d^j * v) :=
      mul_le_mul_of_nonneg_left (linear_le_geometric hd hv j) hH.le
    _ = H * (1+(d-1)⁻¹) * (d^j * v) := by ring
    _ ≤ (1-q)/16 * v * (d^j * v) := mul_le_mul_of_nonneg_right h
      (mul_nonneg (pow_nonneg hd'.le _) (zero_le_one.trans hv))
    _ = _ := by ring

private theorem class_identity {q n A : ℝ} (hu : 0 < u) (hn : 0 < n)
    (he : χ+χ+β = 1) (hd : d = (2:ℝ)^χ) (hq : q = d⁻¹) (j : ℕ) :
    ((1-q)/16 * d^j * (u^χ*u^χ)) * ((2:ℝ)^j*u)^β * A =
      ((2:ℝ)^j*n) * ((u*A/n)/4 * (1+q^j) - (u*A/n)/4 * (1+q^(j+1))) / 4 := by
  have hu' : u^χ * u^χ * u^β = u := by
    rw [← Real.rpow_add hu, ← Real.rpow_add hu, he, Real.rpow_one]
  have hd' : d * (2:ℝ)^β = 2*q := by
    rw [hq,← div_eq_mul_inv,eq_div_iff (show d ≠ 0 by rw [hd]; positivity),hd]
    rw [mul_right_comm, ← Real.rpow_add (by norm_num : (0:ℝ) < 2),
      ← Real.rpow_add (by norm_num : (0:ℝ) < 2),he,Real.rpow_one]
  calc
    _ = (1-q)/16 * (d*(2:ℝ)^β)^j * (u^χ*u^χ*u^β) * A := by
      rw [Real.mul_rpow (by positivity) hu.le,
        ← Real.rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 2), mul_comm (j:ℝ),
        Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2), mul_pow]
      ring
    _ = _ := by rw [hd',hu',mul_pow,pow_succ]; field_simp; ring

/-- Geometric label differences with a uniform margin over all classes. -/
theorem exists_label_budget (hβ : β < 1) (hH : 0 < H) :
    ∃ χ U : ℝ, 0 < χ ∧ 1 ≤ U ∧ ∀ u ≥ U, ∀ n A : ℝ, 0 < n → 0 < A →
      ∃ t : ℕ → ℝ, Antitone t ∧ (∀ j, u*A/n/4 ≤ t j) ∧ (∀ j, t j ≤ u*A/n/2) ∧
        ∀ j : ℕ, H * (u^χ+j) * ((2:ℝ)^j*u)^β * A ≤
          ((2:ℝ)^j*n) * (t j - t (j+1)) / 4 := by
  let χ := (1-β)/2
  let d := (2:ℝ)^χ
  let q := d⁻¹
  have hχ : 0 < χ := by unfold χ; linarith
  have hd : 1 < d := Real.one_lt_rpow (by norm_num) hχ
  have hq : q < 1 := inv_lt_one_of_one_lt₀ hd
  have hq' : 0 < q := inv_pos.mpr (zero_lt_one.trans hd)
  have hc : 0 < (1-q)/16 := by linarith
  obtain ⟨U,hU⟩ := eventually_atTop.1 ((tendsto_rpow_atTop hχ).eventually
    (eventually_ge_atTop (H * (1+(d-1)⁻¹) / ((1-q)/16))))
  refine ⟨χ,max 1 U,hχ,le_max_left ..,?_⟩
  intro u hu n A hn hA
  have hu' := (le_max_left ..).trans hu
  have hup := zero_lt_one.trans_le hu'
  have ha : 0 < u*A/n/4 := by positivity
  refine ⟨fun j => u*A/n/4 * (1+q^j),?_,?_,?_,?_⟩
  · intro i j hij
    exact mul_le_mul_of_nonneg_left (add_le_add le_rfl
      (pow_le_pow_of_le_one hq'.le hq.le hij)) ha.le
  · intro j
    exact le_mul_of_one_le_right ha.le (le_add_of_nonneg_right (pow_nonneg hq'.le _))
  · intro j
    have h := mul_le_mul_of_nonneg_left
      (add_le_add (le_refl 1) (pow_le_one₀ hq'.le hq.le (n := j))) ha.le
    linarith only [h]
  · intro j
    have h := (div_le_iff₀ hc).mp (hU u ((le_max_right ..).trans hu))
    rw [mul_comm _ ((1-q)/16)] at h
    have hb := class_factor hd hH (Real.one_le_rpow hu' hχ.le) h j
    exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hb (by positivity))
      hA.le).trans_eq (class_identity hup hn (by unfold χ; ring) rfl rfl j)

end LPP.Slab
