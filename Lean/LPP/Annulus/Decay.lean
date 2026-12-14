module

public import LPP.Annulus.Absorb
public import LPP.Annulus.Tolerance
public import LPP.Growth.WidthRatioGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A uniform failure bound at each lag of the mesh, pp. 111–112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p a b σ J c C ε M : ℝ}

theorem mesh_decay (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : (∫ x,x ∂μ) < a) (hab : a ≤ b)
    (hc : 0 < c) (hC : 0 < C) (he : 0 < ε) (hM : 0 < M) (hJ : 0 ≤ J) (A : ℝ) :
    ∀ᶠ l : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ j : ℕ, ∀ σ : ℝ,
      ∀ g : Tilt c C (rate (W μ p) j), Calibrated μ p a b σ ε M j g →
      ∀ e t i : ℤ,
      (iid μ).real (mesh (fraction (ρ μ p)) e t i (2^(j+l)) σ (g.q l) (g.d l)
        ((2:ℝ)^(J*l)*W μ p (j+l)))ᶜ ≤ Real.exp (-A*l) := by
  obtain ⟨B,D,u,χ,hB,hD,hu,hχ,ht⟩ := mesh_tail hμ ha hab
  obtain ⟨K,hK,hw⟩ := Growth.width_linear_growth hμ hp₀ hI
  let G := 128*(K+2*C)/c+13
  have hG : 0 < G := by unfold G; positivity
  filter_upwards [eventually_ge_atTop 1,dyadic_large he (128*(B+1)*M/c),
    absorb he hχ hu hD hG J A] with l hl hlarge hdec
  intro p hp j σ g hg e t i
  obtain ⟨hd,x,hx,hq,hV⟩ := hg l
  let H := (2:ℕ)^(j+l)
  let z := (2:ℝ)^(ε*l)
  let R := (2:ℝ)^(J*l)
  let y := rate (W μ p) j
  let S := y*2^(j+l)
  let w := g.d l*H/32
  have hH : (H:ℝ) = 2^(j+l) := by simp [H]
  have hz : 1 ≤ z := Real.one_le_rpow (by norm_num) (by positivity)
  have hR : 1 ≤ R := Real.one_le_rpow (by norm_num) (by positivity)
  have hy : 0 < y := div_pos (W_pos hμ (hp₀.trans_le hp.1) j) (by positivity)
  have hS : 0 < S := mul_pos hy (by positivity)
  have he' : w = c/64*z⁻¹*S := by
    unfold w
    rw [hH,hd,neg_mul,Real.rpow_neg (by norm_num : (0:ℝ) ≤ 2)]
    unfold z S y
    ring
  have hV' : W μ x (j+l) ≤ M*(z^4)⁻¹*S := by
    have hh : (2:ℝ)^(-4*ε*l) = (z^4)⁻¹ := by
      rw [show -4*ε*l = -(ε*l*4) by ring,
        Real.rpow_neg (by norm_num : (0:ℝ) ≤ 2)]
      rw [show (4:ℝ) = ((4:ℕ):ℝ) by norm_num,Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)]
    rw [hh,mul_assoc _ (rate _ j)] at hV
    exact hV
  have hroom := room hc hB hM hz hS (W_one hμ (ha.trans_le hx.1) (j+l)) he' hV' hlarge
  have hq' : |g.q l| * H ≤ C*S := by
    have hn := g.positive l hl
    have hp' := mul_pos hc hy
    have hq' : 0 ≤ g.q l := by
      have hlow : c*y ≤ g.q l - g.d l := g.lower l hl
      linarith only [hp',hlow,hn]
    rw [abs_of_nonneg hq',hH,show C*S = C*y*2^(j+l) by unfold S; ring]
    exact mul_le_mul_of_nonneg_right (le_trans (le_add_of_nonneg_right hn.le)
      (g.upper l hl)) (by positivity)
  have hb : W μ p (j+l) ≤ K*S := by
    have hh := hw p hp (dyadic_pos j) (dyadic_pos (j+l))
      (pow_le_pow_right₀ (by norm_num) (Nat.le_add_right j l))
    push_cast at hh
    refine hh.trans_eq ?_
    unfold S y rate W
    ring
  have hcount := mesh_count hc hC hK hz hS hR he'
    (W_pos hμ (hp₀.trans_le hp.1) _).le hb hq'
  refine (ht x hx (j+l) z hz _ σ (g.q l) (g.d l) _ hq hroom e t i).trans ?_
  exact (mul_le_mul_of_nonneg_right hcount (mul_pos hD (Real.exp_pos _)).le).trans hdec

end LPP.Annulus
