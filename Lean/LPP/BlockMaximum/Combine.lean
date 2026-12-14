module

public import LPP.BlockMaximum.Scaling
public import LPP.BlockMaximum.Rate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Combining the three errors in (11.4) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary Profile RecoveryBox GaussianMax

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

variable {m x y ρ C : ℝ}

def power (ρ : ℝ) := (ρ/16)*(3/8)

theorem power_range (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) : power ρ ∈ Ioo (0:ℝ) (1/2) := by
  unfold power
  constructor <;> linarith only [hρ.1,hρ.2]

theorem comparison_bound (hx : 1 ≤ x) (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hs : s = x^(ρ/16))
    (hm : 0 < m) (hm' : m ≤ 3*s) (hy : y ≤ 2*x/s) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hC : 0 ≤ C) {u v w z : ℝ}
    (ha : |u-v| ≤ m^((1:ℝ)/8)*(A*Real.sqrt y))
    (hb : |z-w| ≤ m^((1:ℝ)/8)*(B*Real.sqrt y))
    (hc : |v-w| ≤ Real.sqrt x *
      (m*(C*(m*s*x^(-ρ)+m^2*s^2*x^(-(7/16:ℝ)))) + 2*Real.log m/s)) :
    |u-z| ≤ (6*A+6*B+36*C+8)*x^(1/2-power ρ) := by
  have hs' : 1 ≤ s := by rw [hs]; exact Real.one_le_rpow hx (by linarith [hρ.1])
  have ha' := ha.trans (block_error hx hs' hm.le hm' hy hA)
  have hb' := hb.trans (block_error hx hs' hm.le hm' hy hB)
  have hc' := hc.trans (mul_le_mul_of_nonneg_left
    (selection_error hx hρ hs hm hm' hC) (Real.sqrt_nonneg _))
  rw [abs_sub_comm z w] at hb'
  have he : x^(1/2-power ρ) = Real.sqrt x * s^(-(3/8:ℝ)) := by
    have hx0 := zero_lt_one.trans_le hx
    rw [hs,Real.sqrt_eq_rpow,← Real.rpow_mul hx0.le,← Real.rpow_add hx0]
    unfold power
    congr 1
    ring
  rw [he]
  exact (abs_sub_le _ v _).trans ((add_le_add ha'
    ((abs_sub_le _ w _).trans (add_le_add hc' hb'))).trans_eq (by ring))

end LPP.BlockMaximum
