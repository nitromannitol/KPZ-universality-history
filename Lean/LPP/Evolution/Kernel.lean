module

public import LPP.Evolution.Box
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Growth control of the parabolically adjusted kernel at the original scale -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open ParabolicBox

theorem ae_growth (hT : T2 ν) (hh : 0 < h) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), KernelGrowth hh M := by
  let s := h^(1/3:ℝ)
  let q := h^(2/3:ℝ)
  have hs : 0 < s := by unfold s; positivity
  have hq : 0 < q := by unfold q; positivity
  have hp : q^2 = s*h := by
    unfold s q
    rw [← Real.rpow_mul_natCast hh.le,show (2/3:ℝ)*((2:ℕ):ℝ) = 1/3+1 by norm_num,
      Real.rpow_add hh,Real.rpow_one]
  have hr : s*h^((-1:ℝ)/3) = 1 := by
    unfold s
    rw [← Real.rpow_add hh]; norm_num
  filter_upwards [ae_normalized_growth hT hh] with M hM
  obtain ⟨C,hC,hb⟩ := hM
  refine ⟨s*C*(1+1/q),by positivity,?_⟩
  intro x y
  have he : s*(kh hh M (x/q,y/q)+(x/q-y/q)^2) =
      slice hh M (x,y)+(x-y)^2/h := by
    rw [kh_apply,mul_div_cancel₀ _ hq.ne',mul_div_cancel₀ _ hq.ne',mul_add,
      ← mul_assoc,hr,one_mul,← sub_div,div_pow,hp]
    congr 1
    field_simp
  rw [← he,abs_mul,abs_of_pos hs]
  refine (mul_le_mul_of_nonneg_left (hb _ _) hs.le).trans ?_
  rw [← mul_assoc, mul_assoc (s*C), abs_div,abs_div,abs_of_pos hq]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  field_simp
  linarith only [hq,mul_nonneg hq.le (abs_nonneg x),mul_nonneg hq.le (abs_nonneg y)]

end LPP.Evolution
