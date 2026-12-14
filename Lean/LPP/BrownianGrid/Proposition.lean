module

public import LPP.BrownianGrid.Law
public import LPP.Directional.Maximal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Eighth moment of the largest increment in a block, pp. 135–136 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.BrownianGrid

open SelectedCoordinates (ψ)
open GaussianMax (normal)

variable {n : ℕ} {a b : ℤ}

theorem scale_normal (m : ℕ) :
    MeasurePreserving (Real.sqrt (m:ℝ) • (id : ℝ → ℝ))
      (gaussianReal 0 1) (gaussianReal 0 (m:ℝ≥0)) := by
  refine ⟨by fun_prop,?_⟩
  change (gaussianReal 0 1).map (Real.sqrt (m:ℝ) * ·) = _
  rw [gaussianReal_map_const_mul,mul_zero,mul_one]
  congr 1
  exact NNReal.eq (by simp)

theorem difference_norm (n : ℕ) (hab : a ≤ b) (p : ℝ≥0∞) :
    eLpNorm (W n b - W n a) p (normal (Edge n)) =
      ENNReal.ofReal (Real.sqrt ((edges n a b).card:ℝ)) *
        eLpNorm (id : ℝ → ℝ) p (gaussianReal 0 1) := by
  have h : MeasurePreserving (W n b - W n a) (normal (Edge n))
      (gaussianReal 0 ((edges n a b).card:ℝ≥0)) :=
    ⟨(measurable_W ..).sub (measurable_W ..),(difference_law n hab).map_eq⟩
  have he := (eLpNorm_comp_measurePreserving (p:=p) aestronglyMeasurable_id h).trans
    (eLpNorm_comp_measurePreserving aestronglyMeasurable_id (scale_normal (edges n a b).card)).symm
  rw [Function.id_comp,Function.id_comp,eLpNorm_const_smul,Real.eNorm_eq_ofReal_abs,
    abs_of_nonneg (Real.sqrt_nonneg _)] at he
  exact he

theorem bound : ∃ C : ℝ, 0 < C ∧ ∀ (n : ℕ) (a : ℤ) (k : ℕ),
    eLpNorm (Directional.maximal (fun i => W n (a+i)) k) (ENNReal.ofReal 8)
      (normal (Edge n)) ≤ ENNReal.ofReal (C * Real.sqrt k) := by
  let p := ENNReal.ofReal 8
  let A := eLpNorm (id : ℝ → ℝ) p (gaussianReal 0 1)
  have hA : A ≠ ∞ := (memLp_id_gaussianReal' p ENNReal.ofReal_ne_top).eLpNorm_ne_top
  refine ⟨32*(1+A.toReal),by positivity,fun n a k => ?_⟩
  apply Directional.maximal_of_four_le (by norm_num : (4:ℝ) ≤ 8)
    (by positivity : 0 ≤ 1+A.toReal)
  intro i l _
  rw [difference_norm n (show a+i ≤ a+(i+l) by omega)]
  have hl : (edges n (a+i) (a+(i+l))).card ≤ l :=
    (card_edges_le ..).trans (by omega)
  rw [mul_comm,ENNReal.ofReal_mul (by positivity)]
  exact mul_le_mul' ((ENNReal.ofReal_toReal hA).symm.le.trans
    (ENNReal.ofReal_le_ofReal (le_add_of_nonneg_left zero_le_one)))
    (ENNReal.ofReal_le_ofReal (Real.sqrt_le_sqrt (Nat.cast_le.mpr hl)))

end LPP.BrownianGrid
