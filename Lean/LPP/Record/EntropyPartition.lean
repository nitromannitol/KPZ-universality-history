module

public import LPP.Record.EntropySum

/-! # An exponential sum controlling all index choices, pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Record

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {q : ℕ}
  {Y : Fin q → ℤ → Ω → ℝ} {θ u M K : ℝ}

/-- Each term pays an exponential penalty for its index variation. -/
def partition (θ u : ℝ) (Y : Fin q → ℤ → Ω → ℝ) (ω : Ω) : ℝ≥0∞ :=
  ∑' k : IndexList q, ENNReal.ofReal (Real.exp (-(θ*u) * variation k.val)) *
    ENNReal.ofReal (Real.exp (θ * ∑ i : Fin q, Y i (k.val i.castSucc) ω))

theorem measurable_partition (θ u : ℝ) (hY : ∀ l i, Measurable (Y l i)) :
    Measurable (partition θ u Y) := by
  unfold partition
  apply Measurable.tsum
  intro k
  fun_prop

theorem partition_integral (hK : 1 ≤ K)
    (hw : (∑' k : IndexList q, ENNReal.ofReal (Real.exp (-(θ*u) * variation k.val))) ≤
      ENNReal.ofReal (K^q)) (hY : ∀ l i, Measurable (Y l i))
    (hmgf : ∀ a : Fin q → ℤ, (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * ∑ l, Y l (a l) ω)) ∂P)
      ≤ ENNReal.ofReal (M^q)) :
    (∫⁻ ω, partition θ u Y ω ∂P) ≤ ENNReal.ofReal ((K*M)^q) := by
  unfold partition
  rw [lintegral_tsum (fun k => by fun_prop)]
  rw [mul_pow, ENNReal.ofReal_mul (pow_nonneg (zero_le_one.trans hK) _)]
  refine le_trans ?_ (mul_le_mul_left hw (ENNReal.ofReal (M ^ q)))
  rw [← ENNReal.tsum_mul_right]
  apply tsum_le_tsum
  intro k
  dsimp only
  rw [lintegral_const_mul _ (f := fun ω => ENNReal.ofReal
    (Real.exp (θ * ∑ i : Fin q, Y i (k.val i.castSucc) ω))) (by fun_prop)]
  gcongr
  exact hmgf (fun i => k.val i.castSucc)

omit [MeasurableSpace Ω] in
theorem le_partition (θ u : ℝ) (Y : Fin q → ℤ → Ω → ℝ) (ω : Ω)
    (hfin : partition θ u Y ω ≠ ∞) (k : Fin (q+1) → ℤ) (hk : k 0 = 0) :
    Real.exp (-(θ*u) * variation k + θ * ∑ i : Fin q, Y i (k i.castSucc) ω) ≤
      (partition θ u Y ω).toReal := by
  have h : ENNReal.ofReal
      (Real.exp (-(θ*u) * variation k + θ * ∑ i : Fin q, Y i (k i.castSucc) ω)) ≤
      partition θ u Y ω := by
    rw [Real.exp_add, ENNReal.ofReal_mul (Real.exp_pos _).le]
    exact le_tsum (f := fun r : IndexList q =>
      ENNReal.ofReal (Real.exp (-(θ*u) * variation r.val)) *
      ENNReal.ofReal (Real.exp (θ * ∑ i : Fin q, Y i (r.val i.castSucc) ω))) ⟨k,hk⟩
  simpa only [ENNReal.toReal_ofReal (Real.exp_pos _).le] using ENNReal.toReal_mono hfin h

end LPP.Record
