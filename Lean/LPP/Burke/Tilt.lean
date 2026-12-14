module

public import LPP.Burke.Mean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The exponential density parameter at a prescribed drift -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Filter
open scoped Topology

theorem d_strictAntiOn : StrictAntiOn d (Ioo (0:ℝ) 1) := by
  intro p hp q hq hpq
  exact sub_lt_sub (one_div_lt_one_div_of_lt hp.1 hpq)
    (one_div_lt_one_div_of_lt (sub_pos.mpr hq.2) (sub_lt_sub_left hpq 1))

def rate (x : ℝ) := 2 / (2 + (x + Real.sqrt (x^2+4)))

private theorem rate_mem (x : ℝ) : rate x ∈ Ioo (0:ℝ) 1 := by
  have hs := Real.sq_sqrt (show 0 ≤ x^2 + 4 by positivity)
  have hz : 0 < x + Real.sqrt (x^2+4) := by
    have hl : -x < Real.sqrt (x^2+4) := by
      by_contra! h
      have hi := (sq_le_sq₀ (Real.sqrt_nonneg _) ((Real.sqrt_nonneg _).trans h)).mpr h
      nlinarith
    linarith
  unfold rate
  exact ⟨by positivity,(div_lt_one (by positivity)).mpr (by linarith)⟩

private theorem d_rate (x : ℝ) : d (rate x) = x := by
  have hp := rate_mem x
  have hs := Real.sq_sqrt (show 0 ≤ x^2 + 4 by positivity)
  have ht : 2 + (x + Real.sqrt (x^2+4)) ≠ 0 := by
    intro he
    have h := hp.1
    simp [rate,he] at h
  apply (mul_right_cancel₀ (mul_pos hp.1 (sub_pos.mpr hp.2)).ne')
  rw [d]
  calc
    _ = 1-2*rate x := by
      have h₀ := hp.1
      have h₁ := sub_pos.mpr hp.2
      field_simp
      ring
    _ = _ := by
      unfold rate
      field_simp
      nlinarith

/-- The rationalized solution is defined at zero drift as well. -/
def pn (n : ℕ) (m : ℝ) : ℝ := rate (2*m*(n:ℝ)^(-(1/3:ℝ)))

theorem pn_mem (n : ℕ) (m : ℝ) : pn n m ∈ Ioo (0:ℝ) 1 := rate_mem _

theorem d_pn (n : ℕ) (m : ℝ) : d (pn n m) = 2*m*(n:ℝ)^(-(1/3:ℝ)) := d_rate _

theorem pn_unique {n : ℕ} {m : ℝ} (hp : p ∈ Ioo (0:ℝ) 1)
    (hd : d p = 2*m*(n:ℝ)^(-(1/3:ℝ))) : p = pn n m :=
  d_strictAntiOn.injOn hp (pn_mem n m) (hd.trans (d_pn n m).symm)

@[simp] theorem pn_zero (n : ℕ) : pn n 0 = 1/2 := by
  symm
  apply pn_unique symmetric_rate
  norm_num [d]

theorem pn_lt {n : ℕ} (hn : 0 < n) {m m' : ℝ} (hm : m < m') : pn n m' < pn n m := by
  apply lt_of_not_ge
  intro h
  have he := d_strictAntiOn.antitoneOn (pn_mem n m) (pn_mem n m') h
  rw [d_pn,d_pn] at he
  exact (not_lt_of_ge he) (mul_lt_mul_of_pos_right (by linarith) (by positivity))

theorem drift_eq (hp : p ∈ Ioo (0:ℝ) 1) : d p * (p * (1-p)) = 1-2*p := by
  have h₀ := hp.1
  have h₁ := sub_pos.mpr hp.2
  rw [d]
  field_simp
  ring

theorem pn_distance (n : ℕ) (m : ℝ) :
    |pn n m - 1/2| ≤ |m|/4 * (n:ℝ)^(-(1/3:ℝ)) := by
  let p := pn n m
  have hp : p ∈ Ioo (0:ℝ) 1 := pn_mem n m
  have he : p - 1/2 = -(m * ((n:ℝ)^(-(1/3:ℝ)))) * (p*(1-p)) := by
    have hh := drift_eq hp
    rw [show d p = _ from d_pn n m] at hh
    linarith
  have ht : 0 ≤ p*(1-p) := (mul_pos hp.1 (sub_pos.mpr hp.2)).le
  have hn : 0 ≤ (n:ℝ)^(-(1/3:ℝ)) := by positivity
  change |p - _| ≤ _
  rw [he,abs_mul,abs_neg,abs_mul,abs_of_nonneg hn,abs_of_nonneg ht]
  calc
    _ ≤ |m| * (n:ℝ)^(-(1/3:ℝ)) * (1/4) :=
      mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg (p-1/2)]) (by positivity)
    _ = _ := by ring

theorem pn_tendsto (m : ℝ) : Tendsto (fun n : ℕ => pn n m) atTop (𝓝 (1/2)) := by
  have ht : Tendsto (fun n : ℕ => (n:ℝ)^(1/3:ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/3)).comp tendsto_natCast_atTop_atTop
  have h := (tendsto_const_nhds (x:=|m|/4)).div_atTop ht
  rw [tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero (fun n => dist_nonneg) (fun n => ?_) h
  rw [Real.dist_eq]
  simp only [div_eq_mul_inv]
  simpa only [div_eq_mul_inv,Real.rpow_neg (Nat.cast_nonneg n)] using pn_distance n m

end LPP.Burke
