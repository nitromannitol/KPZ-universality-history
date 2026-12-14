module

public import LPP.TestPieces.Single
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Summing the losses of the signed pieces uniformly in the level -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TestPieces
open TestLayers

def indices (i : ℕ) := pieces i ×ˢ (Finset.univ : Finset (Fin 3))

def drift (θ : ℝ) (j₀ i : ℕ) (a : ℕ × Fin 3) : ℝ :=
  decay θ (q j₀ i a.1)

def price (θ Z C : ℝ) (j₀ i : ℕ) (a : ℕ × Fin 3) : ℝ :=
  z θ Z C j₀ i a.1

variable {θ Z C ρ : ℝ}

theorem lag_factor (hθ : 0 < θ) (j₀ i m : ℕ) :
    let t := (2:ℝ)^(-θ/2)
    decay θ (q j₀ i m) ≤ (t^j₀/t^7)*t^(lag i m) := by
  intro t
  have ht : 0 < t := Real.rpow_pos_of_pos (by norm_num) _
  have hu : t ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos (by norm_num) (by linarith)
  have he : j₀+lag i m ≤ q j₀ i m+q j₀ i m+7 := by unfold lag q; omega
  have hd : decay θ (q j₀ i m) = t^(q j₀ i m+q j₀ i m) := by
    unfold t decay
    rw [← Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2),Nat.cast_add]
    congr 1
    ring
  rw [hd,div_mul_eq_mul_div,le_div_iff₀ (by positivity),← pow_add,← pow_add]
  exact pow_le_pow_of_le_one ht.le hu he

theorem drift_bound (hθ : 0 < θ) (j₀ i : ℕ) :
    let t := (2:ℝ)^(-θ/2)
    ∑ a ∈ indices i, drift θ j₀ i a ≤ 3*(t^j₀/t^7)*(1-t)⁻¹ := by
  intro t
  have ht : 0 < t := Real.rpow_pos_of_pos (by norm_num) _
  have hu : t < 1 := by
    unfold t
    rw [← Real.rpow_zero 2]
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by linarith)
  have hi : Set.InjOn (lag i) (pieces i : Set ℕ) := by
    intro a ha b hb he
    have h₁ := mem_pieces.mp ha
    have h₂ := mem_pieces.mp hb
    unfold lag at he
    omega
  have hh : ∑ m ∈ pieces i, t^(lag i m) ≤ (1-t)⁻¹ := by
    rw [← Finset.sum_image (f := fun l : ℕ => t^l) hi]
    have hh := hasSum_geometric_of_lt_one ht.le hu
    exact (hh.summable.sum_le_tsum _ (fun _ _ => by positivity)).trans_eq hh.tsum_eq
  rw [indices,Finset.sum_product]
  simp only [drift,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin,Nat.cast_ofNat]
  apply le_trans _ (mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ 3*(t^j₀/t^7)))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun m _ => ?_
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left (lag_factor hθ j₀ i m) (by norm_num)

theorem drift_small (hθ : 0 < θ) (hρ : 0 < ρ) :
    ∀ᶠ j₀ : ℕ in atTop, ∀ i : ℕ, ∑ a ∈ indices i, drift θ j₀ i a < ρ := by
  let t := (2:ℝ)^(-θ/2)
  have ht : 0 < t := Real.rpow_pos_of_pos (by norm_num) _
  have hu : t < 1 := by
    unfold t
    exact (Real.rpow_lt_rpow_of_exponent_lt (by norm_num : (1:ℝ)<2)
      (by linarith : -θ/2 < 0)).trans_eq (Real.rpow_zero _)
  have he : Tendsto (fun j : ℕ => 3*(t^j/t^7)*(1-t)⁻¹) atTop (𝓝 0) := by
    simpa using (((tendsto_pow_atTop_nhds_zero_of_lt_one ht.le hu).div_const (t^7)).const_mul
      (3:ℝ)).mul_const (1-t)⁻¹
  filter_upwards [he.eventually (gt_mem_nhds hρ)] with j hj
  exact fun i => (drift_bound hθ j i).trans_lt hj

theorem price_bound (hZ : 1 ≤ Z) (hC : 1 ≤ C) {j₀ i : ℕ}
    (hd : ∑ a ∈ indices i, drift θ j₀ i a ≤ 1) :
    ∑ a ∈ indices i, price θ Z C j₀ i a ≤ Z/decay θ j₀+C := by
  let R := Z/decay θ j₀+C
  have hw := decay_pos θ j₀
  have hZ' := zero_le_one.trans hZ
  have hC' := zero_le_one.trans hC
  have hr : 0 ≤ R := by unfold R; positivity
  refine le_trans ?_ ((mul_le_mul_of_nonneg_left hd hr).trans_eq (mul_one _))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun a _ => ?_
  unfold price drift z
  split
  · next h =>
      rw [show q j₀ i a.1 = j₀ from max_eq_left (by omega)]
      exact ((div_mul_cancel₀ Z hw.ne').symm.le).trans
        (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hC') hw.le)
  exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_left (div_nonneg hZ' hw.le))
    (decay_pos ..).le

end LPP.TestPieces
