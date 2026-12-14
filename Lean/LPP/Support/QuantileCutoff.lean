module

public import LPP.Support.QuantileCutoffBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A Gaussian cutoff for varying dimension, p. 65

Take the squared radius to be one plus twice the log of the dimension
offset, with an extra term twice the reciprocal square root of ε.
The probability loss is bounded by twice the square root of ε, and
the interpolation coefficient vanishes even at radius 3R.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.Support

def cutoffRadius (n : ℕ) (ε : ℝ) : ℝ :=
  Real.sqrt (1 + 2*Real.log (2+(n:ℝ)) + 2*(Real.sqrt ε)⁻¹)

theorem one_le_cutoffRadius (n : ℕ) (ε : ℝ) : 1 ≤ cutoffRadius n ε := by
  have hl := Real.log_nonneg (show 1 ≤ 2+(n:ℝ) by linarith [Nat.cast_nonneg (α := ℝ) n])
  apply Real.one_le_sqrt.mpr
  exact le_trans (le_add_of_nonneg_right (by positivity)) (le_add_of_nonneg_right (by positivity))

theorem cutoffRadius_sq (n : ℕ) (ε : ℝ) :
    cutoffRadius n ε ^ 2 = 1 + 2*Real.log (2+(n:ℝ)) + 2*(Real.sqrt ε)⁻¹ := by
  have hl := Real.log_nonneg (show 1 ≤ 2+(n:ℝ) by linarith [Nat.cast_nonneg (α := ℝ) n])
  exact Real.sq_sqrt (by positivity)

theorem cutoffRadius_tail (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    (Measure.pi (fun _ : Fin n => gaussianReal 0 1)).real
      {x | ∃ i, cutoffRadius n ε ≤ |x i|} ≤ 2 * Real.sqrt ε := by
  have ht := gaussian_box_tail n (zero_le_one.trans (one_le_cutoffRadius n ε))
  rw [mul_left_comm (n:ℝ) 2] at ht
  refine ht.trans (mul_le_mul_of_nonneg_left ?_ zero_le_two)
  have h₁ : (n:ℝ) ≤ Real.exp (Real.log (2+(n:ℝ))) := by
    rw [Real.exp_log (by positivity)]
    linarith
  refine (mul_le_mul_of_nonneg_right h₁ (Real.exp_pos _).le).trans ?_
  rw [← Real.exp_add,cutoffRadius_sq]
  refine le_trans (Real.exp_le_exp.mpr
    (show Real.log (2+(n:ℝ)) + -(1+2*Real.log (2+(n:ℝ))+2*(Real.sqrt ε)⁻¹)/2 ≤
      -(Real.sqrt ε)⁻¹ by linarith)) ?_
  rw [Real.exp_neg,inv_le_comm₀ (Real.exp_pos _) (Real.sqrt_pos.mpr hε)]
  exact (le_add_of_nonneg_right zero_le_one).trans (Real.add_one_le_exp _)

theorem cutoffRadius_cost (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    (1+(3*cutoffRadius n ε)^2)*ε =
      10*ε + 18*(ε*Real.log (2+(n:ℝ))) + 18*Real.sqrt ε := by
  have he : (Real.sqrt ε)⁻¹ * ε = Real.sqrt ε := by
    calc
      _ = (Real.sqrt ε)⁻¹ * (Real.sqrt ε * Real.sqrt ε) :=
        congrArg (_ * ·) (Real.mul_self_sqrt hε.le).symm
      _ = Real.sqrt ε := inv_mul_cancel_left₀ (Real.sqrt_pos.mpr hε).ne' _
  rw [mul_pow,cutoffRadius_sq]
  linarith only [he]

variable {N : ℕ → ℕ} {ε : ℕ → ℝ}

theorem tendsto_zero_of_log_dimension (hε : ∀ n, 0 ≤ ε n)
    (h : Tendsto (fun n => ε n * Real.log (2+(N n:ℝ))) atTop (𝓝 0)) :
    Tendsto ε atTop (𝓝 0) := by
  have hl := Real.log_pos (by norm_num : (1:ℝ) < 2)
  have ht := h.div_const (Real.log 2)
  rw [zero_div] at ht
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht hε ?_
  exact fun n => (le_div_iff₀ hl).mpr (mul_le_mul_of_nonneg_left
    (Real.log_le_log (by norm_num) (le_add_of_nonneg_right (Nat.cast_nonneg _))) (hε n))

theorem exists_gaussian_cutoff (hε : ∀ n, 0 < ε n)
    (h : Tendsto (fun n => ε n * Real.log (2+(N n:ℝ))) atTop (𝓝 0)) :
    ∃ R : ℕ → ℝ, (∀ n, 1 ≤ R n) ∧
      Tendsto (fun n => (1+(3*R n)^2)*ε n) atTop (𝓝 0) ∧
      Tendsto (fun n => (Measure.pi (fun _ : Fin (N n) => gaussianReal 0 1)).real
        {x | ∃ i, R n ≤ |x i|}) atTop (𝓝 0) := by
  have ht := tendsto_zero_of_log_dimension (fun n => (hε n).le) h
  have hs : Tendsto (fun n => Real.sqrt (ε n)) atTop (𝓝 0) := by
    simpa only [Real.sqrt_zero] using ht.sqrt
  refine ⟨fun n => cutoffRadius (N n) (ε n),fun _ => one_le_cutoffRadius _ _,?_,?_⟩
  · have hlim := ((ht.const_mul 10).add (h.const_mul 18)).add (hs.const_mul 18)
    simp only [mul_zero,add_zero] at hlim
    exact hlim.congr fun n => (cutoffRadius_cost (N n) (hε n)).symm
  · have hlim := hs.const_mul 2
    rw [mul_zero] at hlim
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim
      (fun _ => measureReal_nonneg) (fun n => cutoffRadius_tail (N n) (hε n))

/-- Zero coefficient bounds are allowed. Enlarge the bound by an amount
whose product with the logarithmic dimension is 1/(n+1). -/
theorem exists_gaussian_cutoff_nonneg (hε : ∀ n, 0 ≤ ε n)
    (h : Tendsto (fun n => ε n * Real.log (2+(N n:ℝ))) atTop (𝓝 0)) :
    ∃ R : ℕ → ℝ, (∀ n, 1 ≤ R n) ∧
      Tendsto (fun n => (1+(3*R n)^2)*ε n) atTop (𝓝 0) ∧
      Tendsto (fun n => (Measure.pi (fun _ : Fin (N n) => gaussianReal 0 1)).real
        {x | ∃ i, R n ≤ |x i|}) atTop (𝓝 0) := by
  let δ := fun n : ℕ => (1/((n:ℝ)+1)) / Real.log (2+(N n:ℝ))
  have hl (n : ℕ) : 0 < Real.log (2+(N n:ℝ)) :=
    Real.log_pos (by linarith [Nat.cast_nonneg (α := ℝ) (N n)])
  have hd (n : ℕ) : 0 < δ n := div_pos (by positivity) (hl n)
  have hp (n : ℕ) : 0 < ε n + δ n := add_pos_of_nonneg_of_pos (hε n) (hd n)
  have ht : Tendsto (fun n => (ε n+δ n) * Real.log (2+(N n:ℝ))) atTop (𝓝 0) := by
    have hc := h.add (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    rw [add_zero] at hc
    exact hc.congr fun n => by simp only [δ,add_mul,div_mul_cancel₀ _ (hl n).ne']
  obtain ⟨R,hR,hcost,htail⟩ := exists_gaussian_cutoff hp ht
  refine ⟨R,hR,?_,htail⟩
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hcost
    (fun n => mul_nonneg (by positivity) (hε n))
    (fun n => mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (hd n).le) (by positivity))

end LPP.Support
