module

public import Mathlib.MeasureTheory.Measure.Hausdorff
public import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Volume comparison for the height perturbation, p. 61

In the supremum norm, Hausdorff measure in the ambient dimension equals
product Lebesgue measure. The inverse Lipschitz estimate therefore gives
the required distortion directly on each fiber of changing coordinates.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal NNReal

namespace LPP.Density

variable {ι : Type*} [Fintype ι] {L : ℝ≥0} {A : ℝ}

theorem antilipschitz_shift {g : (ι → ℝ) → ι → ℝ}
    (hg : LipschitzWith L g) (hL : (L:ℝ) ≤ 1/2) :
    AntilipschitzWith (1+2*L) (fun y => y + g y) := by
  refine AntilipschitzWith.of_le_mul_dist fun x y => ?_
  have h : dist x y ≤ dist (x+g x) (y+g y) + (L:ℝ)*dist x y := by
    refine le_trans ?_ (add_le_add le_rfl (hg.dist_le_mul x y))
    rw [dist_eq_norm, dist_eq_norm, dist_eq_norm,
      show x-y = ((x+g x)-(y+g y)) - (g x - g y) by abel]
    exact norm_sub_le _ _
  push_cast
  have h₁ := mul_le_mul_of_nonneg_left h (show 0 ≤ 1+2*(L:ℝ) by positivity)
  have h₂ := mul_nonneg (show 0 ≤ (L:ℝ)*dist x y by positivity)
    (show 0 ≤ 1-2*(L:ℝ) by linarith only [hL])
  linarith only [h₁,h₂]

theorem power_distortion (N : ℕ) (hA : (N:ℝ)*L ≤ A) :
    (↑(1+2*L : ℝ≥0) : ℝ≥0∞)^N ≤ ENNReal.ofReal (Real.exp (2*A)) := by
  have he : ((1+2*(L:ℝ))^N) ≤ Real.exp (2*A) := by
    have h : 1+2*(L:ℝ) ≤ Real.exp (2*L) := by
      simpa only [add_comm] using Real.add_one_le_exp (2*(L:ℝ))
    refine (pow_le_pow_left₀ (by positivity) h N).trans ?_
    rw [← Real.exp_nat_mul, Real.exp_le_exp]
    linarith only [hA]
  have hb := ENNReal.ofReal_le_ofReal he
  rw [ENNReal.ofReal_pow (by positivity)] at hb
  rw [ENNReal.ofReal_add (by norm_num) (by positivity),
    ENNReal.ofReal_mul (by norm_num)] at hb
  simpa using hb

/-- Uniform in the coordinates that are held fixed. -/
theorem volume_shift_preimage {g : (ι → ℝ) → ι → ℝ}
    (hg : LipschitzWith L g) (hL : (L:ℝ) ≤ 1/2) (hA : (Fintype.card ι:ℝ)*L ≤ A)
    (s : Set (ι → ℝ)) :
    volume ((fun y => y + g y) ⁻¹' s) ≤ ENNReal.ofReal (Real.exp (2*A)) * volume s := by
  have h := (antilipschitz_shift hg hL).hausdorffMeasure_preimage_le
    (Nat.cast_nonneg (α := ℝ) (Fintype.card ι)) s
  rw [hausdorffMeasure_pi_real, ENNReal.rpow_natCast] at h
  exact h.trans (mul_le_mul_left (power_distortion _ hA) _)

/-- The inactive coordinates can have arbitrary dimension. -/
theorem map_fiber_shift_le {Ω : Type*} [MeasurableSpace Ω] (ρ : Measure Ω)
    {g : Ω × (ι → ℝ) → ι → ℝ} (hm : Measurable g)
    (hg : ∀ ω, LipschitzWith L (fun y => g (ω,y)))
    (hL : (L:ℝ) ≤ 1/2) (hA : (Fintype.card ι:ℝ)*L ≤ A) :
    (ρ.prod volume).map (fun x : Ω × (ι → ℝ) => (x.1, x.2 + g x)) ≤
      ENNReal.ofReal (Real.exp (2*A)) • (ρ.prod (volume : Measure (ι → ℝ))) := by
  have hf : Measurable (fun x : Ω × (ι → ℝ) => (x.1, x.2 + g x)) :=
    measurable_fst.prodMk (measurable_snd.add hm)
  refine Measure.le_iff.mpr fun s hs => ?_
  rw [Measure.map_apply hf hs, smul_apply, smul_eq_mul,
    Measure.prod_apply (hs.preimage hf), Measure.prod_apply hs,
    ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  exact lintegral_mono fun ω => volume_shift_preimage (hg ω) hL hA (Prod.mk ω ⁻¹' s)

end LPP.Density
