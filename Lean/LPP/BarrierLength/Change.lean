module

public import LPP.BarrierLength.Mesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform change in height over the logarithmic window, condition (ii) on p. 166 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

def Stable (δ : ℝ) (w : Noise) := ∀ x ∈ wide δ, |output δ w x-B w x| ≤ eta δ

theorem height_arithmetic {C : ℝ} (hd : 0 < δ) (hd' : δ ≤ 1)
    (hC : 0 ≤ C) (he : 3*C ≤ δ^(24:ℝ)) :
    (2/rho δ^2+1)*C ≤ δ^(22:ℝ) := by
  have h₀ : δ ≤ rho δ := by
    simpa [rho] using Real.rpow_le_rpow_of_exponent_ge hd hd' (show (1/3:ℝ) ≤ 1 by norm_num)
  have hh : 2/rho δ^2+1 ≤ 3/δ^2 := by
    have hx := div_le_div_of_nonneg_left (show (0:ℝ) ≤ 2 by norm_num) (sq_pos_of_pos hd)
      (pow_le_pow_left₀ hd.le h₀ 2)
    have hy : 1 ≤ 1/δ^2 := (one_le_div (sq_pos_of_pos hd)).mpr (pow_le_one₀ hd.le hd')
    exact (add_le_add hx hy).trans_eq (by rw [← add_div]; norm_num)
  have hh' : C ≤ δ^(24:ℝ)/3 := by linarith
  refine (mul_le_mul hh hh' hC (by positivity)).trans_eq ?_
  norm_num
  field_simp

theorem stable_bound (hW : IsBrownian W) (hA : T2 A) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, (WK W A).real {w | ¬Stable δ w} ≤ δ^10 := by
  obtain ⟨C,c,hC,hc,h⟩ := cover_tail hW hA 1 (le_refl 0)
  filter_upwards [radius_eventually,big_grid,exp_small hc (show 0 < 3*C by positivity) 24]
    with δ hd hg he
  obtain ⟨hd,hd',hr,_,_,_⟩ := hd
  let E := fun x : ℝ => HeightChange.fail false δ 0 (x-1) 2 (eta δ)
    (rho δ^2 * Real.sqrt (r0 δ))
  have he' : {w | ¬Stable δ w} ⊆ ⋃ x ∈ grid (r0 δ+2) 1,E x := by
    intro w hw
    simp only [Stable,mem_ofPred_eq,not_forall,not_le] at hw
    obtain ⟨y,hy,hh⟩ := hw
    obtain ⟨x,hx,h₁,h₂⟩ := cover_grid zero_lt_one hy
    refine mem_iUnion₂.mpr ⟨x,hx,y,⟨by linarith,by linarith⟩,?_⟩
    intro hf
    rw [add_zero] at hf
    exact hh.not_ge hf.1
  have hf (x : ℝ) : (WK W A).real (E x) ≤ δ^(22:ℝ) := by
    have hz : HeightChange.Lipschitz 0 0 := by intro x y; simp
    have ha := h false hd hd' hz x (r0 δ) (zero_le_one.trans hr)
    rw [mul_assoc] at he
    exact ha.trans (height_arithmetic hd hd' (by positivity) he)
  refine (measureReal_mono he' (measure_ne_top _ _)).trans ((measureReal_biUnion_finset_le _ _).trans
    ((Finset.sum_le_sum (fun x _ => hf x)).trans ?_))
  rw [Finset.sum_const,nsmul_eq_mul]
  refine (mul_le_mul_of_nonneg_right (hg 1 (pow_le_one₀ hd.le hd') le_rfl)
    (by positivity)).trans_eq ?_
  rw [← Real.rpow_add hd]
  norm_num

end LPP.BarrierLength

