module

public import LPP.Density.WeightMesh
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Simultaneous parameter choice for the perturbation, pp. 61–62

Once the mesh is fine enough and R ≥ 9, the Lipschitz constant is at
most 18/R². Consequently the volume loss and the total density loss
admit a common numerical bound independent of the edge threshold.
-/

@[expose] public section
noncomputable section
open Set Filter

namespace LPP.Density

structure PerturbScale (τ c₀ U : ℝ) (R : ℕ) : Prop where
  R_pos : 0 < R
  θ_mem : c₀*(R:ℝ)^(-9:ℝ) ∈ Ioc (0:ℝ) (1/8)
  θR : c₀*(R:ℝ)^(-9:ℝ)*R ≤ 1
  move_mesh : 8*(c₀*(R:ℝ)^(-9:ℝ))*R < (R:ℝ)^(-5:ℝ)
  move_gap : 8*(c₀*(R:ℝ)^(-9:ℝ))*R < τ/2
  mesh : 4*(R:ℝ)^(-5:ℝ) ≤ τ
  lip : c₀*(R:ℝ)^(-9:ℝ) * (4*R*(R*(2*(τ⁻¹ + ((R:ℝ)^(-5:ℝ))⁻¹))) + 2) ≤ 1/2
  volume : (4*(R:ℝ)+3)^2 *
    (c₀*(R:ℝ)^(-9:ℝ) * (4*R*(R*(2*(τ⁻¹ + ((R:ℝ)^(-5:ℝ))⁻¹))) + 2)) ≤ U
  density : (4*((R:ℝ)+1)+3)^2 * ((R:ℝ)^(-3:ℝ) + c₀*(R:ℝ)^(-9:ℝ)*R) ≤ U

variable {τ c₀ x : ℝ}

private theorem move_mesh_lt (hc : c₀ ≤ 1) (hx : 9 ≤ x) :
    8*(c₀*x^(-9:ℝ))*x < x^(-5:ℝ) := by
  have hx' : 0 < x := by linarith only [hx]
  have h₃ : 8 < x^3 :=
    lt_of_lt_of_le (by norm_num : (8:ℝ) < 9^3) (pow_le_pow_left₀ (by norm_num) hx 3)
  refine lt_of_le_of_lt (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (mul_le_of_le_one_left
      (by positivity : 0 ≤ x^(-9:ℝ)) hc) (by norm_num : (0:ℝ) ≤ 8)) hx'.le) ?_
  rw [Real.rpow_neg hx'.le,Real.rpow_neg hx'.le]
  norm_cast
  field_simp
  exact h₃

private theorem perturb_lip_bound (hc : c₀ ≤ 1) (hx : 1 ≤ x)
    (hm : 4*x^(-5:ℝ) ≤ τ) :
    c₀*x^(-9:ℝ) * (4*x*(x*(2*(τ⁻¹ + (x^(-5:ℝ))⁻¹))) + 2) ≤ 18/x^2 := by
  have hx' := zero_lt_one.trans_le hx
  have hh : 0 < x^(-5:ℝ) := by positivity
  have ht : x^(-5:ℝ) ≤ τ := by linarith only [hm,hh]
  have hτ := hh.trans_le ht
  have hK : 2*(τ⁻¹ + (x^(-5:ℝ))⁻¹) ≤ 4*x^5 := by
    have hi := one_div_le_one_div_of_le hh ht
    rw [one_div,one_div] at hi
    have he : (x^(-5:ℝ))⁻¹ = x^5 := by rw [Real.rpow_neg hx'.le,inv_inv]; norm_cast
    rw [he] at hi ⊢
    linarith only [hi]
  have hL : 4*x*(x*(2*(τ⁻¹ + (x^(-5:ℝ))⁻¹))) + 2 ≤ 18*x^7 := by
    have h := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hK hx'.le)
      (by positivity : 0 ≤ 4*x)
    linarith only [h,one_le_pow₀ hx (n := 7)]
  refine (mul_le_mul (mul_le_of_le_one_left (by positivity) hc) hL
    (by positivity) (by positivity)).trans_eq ?_
  rw [Real.rpow_neg hx'.le]
  norm_cast
  field_simp

private theorem square_factor {a b D L : ℝ} (hx : 0 < x) (ha : 0 ≤ a)
    (hb : a ≤ b*x) (hD : 0 ≤ D) (hL : L ≤ D/x^2) : a^2*L ≤ b^2*D := by
  refine (mul_le_mul_of_nonneg_left hL (sq_nonneg _)).trans ?_
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ha hb 2) (by positivity)).trans_eq ?_
  field_simp

private theorem density_loss_bound (hc : c₀ ≤ 1) (hx : 1 ≤ x) :
    x^(-3:ℝ) + c₀*x^(-9:ℝ)*x ≤ 2/x^2 := by
  have hx' := zero_lt_one.trans_le hx
  have h₁ : x^(-3:ℝ) ≤ 1/x^2 := by
    have he := Real.rpow_le_rpow_of_exponent_le hx (show (-3:ℝ) ≤ -2 by norm_num)
    rw [Real.rpow_neg hx'.le (2:ℝ),Real.rpow_two] at he
    rwa [one_div]
  have h₂ : c₀*x^(-9:ℝ)*x ≤ 1/x^2 := by
    refine (mul_le_mul_of_nonneg_right (mul_le_of_le_one_left (by positivity) hc) hx'.le).trans ?_
    rw [show x^(-9:ℝ)*x = x^(-8:ℝ) by
      rw [show (-8:ℝ) = -9+1 by norm_num,Real.rpow_add hx',Real.rpow_one]]
    exact (Real.rpow_le_rpow_of_exponent_le hx (by norm_num : (-8:ℝ) ≤ -3)).trans h₁
  exact (add_le_add h₁ h₂).trans_eq (by rw [← add_div]; norm_num)

theorem perturbScale_of_mesh (hc₀ : c₀ ∈ Ioc (0:ℝ) 1) {R : ℕ} (hR : 9 ≤ R)
    (hm : 4*(R:ℝ)^(-5:ℝ) ≤ τ) : PerturbScale τ c₀ 882 R := by
  have hx : 9 ≤ (R:ℝ) := by exact_mod_cast hR
  have hu : 1 ≤ (R:ℝ) := by linarith only [hx]
  have hr := zero_lt_one.trans_le hu
  have hθ := mul_pos hc₀.1 (show 0 < (R:ℝ)^(-9:ℝ) by positivity)
  have hh : 0 < (R:ℝ)^(-5:ℝ) := by positivity
  have hh' : (R:ℝ)^(-5:ℝ) ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos hu (by norm_num)
  have hmove := move_mesh_lt hc₀.2 hx
  have hL := perturb_lip_bound hc₀.2 hu hm
  refine ⟨by omega,⟨hθ,?_⟩,?_,hmove,?_,hm,?_,?_,?_⟩
  · linarith only [hmove,hh',le_mul_of_one_le_right hθ.le hu]
  · linarith only [hmove,hh']
  · linarith only [hmove,hm,hh]
  · refine hL.trans ((div_le_iff₀ (by positivity)).mpr ?_)
    linarith only [pow_le_pow_left₀ (by norm_num) hx 2]
  · exact (square_factor hr (by positivity)
      (show 4*(R:ℝ)+3 ≤ 7*R by linarith only [hu]) (by norm_num) hL).trans (by norm_num)
  · exact (square_factor hr (by positivity)
      (show 4*((R:ℝ)+1)+3 ≤ 11*R by linarith only [hu]) (by norm_num)
      (density_loss_bound hc₀.2 hu)).trans (by norm_num)

theorem exists_perturbScale (hτ : 0 < τ) (hc₀ : c₀ ∈ Ioc (0:ℝ) 1) :
    ∃ U : ℝ, 0 < U ∧ ∀ᶠ R : ℕ in atTop, PerturbScale τ c₀ U R := by
  refine ⟨882,by norm_num,?_⟩
  filter_upwards [eventually_ge_atTop (9:ℕ),
    eventually_mesh_power (by norm_num : (0:ℝ) < 5) hτ 4] with R hR hm
  exact perturbScale_of_mesh hc₀ hR hm

end LPP.Density
