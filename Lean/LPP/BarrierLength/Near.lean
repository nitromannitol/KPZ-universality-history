module

public import LPP.BarrierLength.Close
public import LPP.BarrierLength.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform negligible contribution from close barriers, p. 167 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

open ThreeBrownian (close)
open Real

theorem hit_prob (W P Q : ProbabilityMeasure Curve)
    (ν τ A : ProbabilityMeasure Landscape.Field) (u v δ : ℝ) {C : ℝ} (hC : 0 ≤ C)
    (hr : 1 ≤ r0 δ) (hr' : 0 < rho δ) (hr₁ : rho δ ≤ 1)
    (hh : ∀ x : ℝ, (trials P Q ν τ (W.map (input 0) : Measure Curve)).real
      (observe u v ⁻¹' close x (13*eta δ)) ≤ C) :
    (law W P Q ν τ A).real (hit u v δ) ≤ (6*r0 δ/rho δ^2)*C := by
  let F (z : Sample) := (z.1,B z.2)
  have hp : MeasurePreserving F (law W P Q ν τ A)
      (trials P Q ν τ (W.map (input 0) : Measure Curve)) :=
    (MeasurePreserving.id _).prod ((show MeasurePreserving (input 0) (W : Measure Curve)
      (W.map (input 0) : Measure Curve) from
        ⟨(continuous_input _).measurable,by rw [ProbabilityMeasure.toMeasure_map]⟩).comp
          measurePreserving_fst)
  have h (x : ℝ) : (law W P Q ν τ A).real
      {z | ((L u z.1,U v z.1),B z.2) ∈ close x (13*eta δ)} ≤ C :=
    (real_preimage_le hp _).trans (hh x)
  refine (measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_sum (fun x _ => h x)).trans ?_)
  rw [Finset.sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (grid_card hr (by positivity) (pow_le_one₀ hr'.le hr₁)) hC

private theorem power_eq (hd : 0 < δ) (C : ℝ) :
    13*eta δ * (6*r0 δ/rho δ^2 * (δ^(-1/12:ℝ) * (1+C) * (13*eta δ)^5)) =
    (6*13^6*(1+C)) * r0 δ^7 * δ^(5/4:ℝ) := by
  have hp : 0 < rho δ := Real.rpow_pos_of_pos hd _
  have he : δ^(-1/12:ℝ) * rho δ^4 = δ^(5/4:ℝ) := by
    unfold rho
    rw [← rpow_mul_natCast hd.le,← rpow_add hd]
    norm_num
  rw [← he,eta]
  field_simp

theorem near_bound (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (h₁ : T3 ν) (h₂ : T3 τ) (ht : 0 < t)
    (hε : 0 < ε) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ {u v : ℝ}, u ≤ t → v ≤ t →
      ∀ A : ProbabilityMeasure Landscape.Field,
        (∫⁻ z, (nearEvent u v δ).indicator (value univ u v δ) z ∂law W P Q ν τ A) ≤
          ENNReal.ofReal (ε*δ) := by
  obtain ⟨C,hC,h⟩ := ThreeBrownian.near hW hP hQ hν hτ h₁ h₂ ht
    (by norm_num : (0:ℝ) < 1/12) 5
  let K := 6*13^6*(1+C)
  have hK : 0 < K := by unfold K; positivity
  filter_upwards [radius_eventually,h,radius_small (by norm_num : (0:ℝ) < 1/4)
    (div_pos hε hK) 7] with δ hd hh hs
  obtain ⟨hd,hd',hr,hp,hp',he⟩ := hd
  intro u v hu hv A
  let d := 13*eta δ
  have h₀ : δ ≤ d := by
    have h₀ : δ ≤ rho δ := by
      simpa [rho] using rpow_le_rpow_of_exponent_ge hd hd' (show (1/3:ℝ) ≤ 1 by norm_num)
    unfold d eta
    nlinarith only [h₀,hd,le_mul_of_one_le_right hp.le hr]
  have h₃ : δ^(5:ℝ) ≤ δ^(-1/12:ℝ) * d^5 := by
    have ht : 1 ≤ δ^(-1/12:ℝ) := by
      simpa [rho] using rpow_le_rpow_of_exponent_ge hd hd' (show (-1/12:ℝ) ≤ 0 by norm_num)
    norm_num at ht ⊢
    exact (pow_le_pow_left₀ hd.le h₀ 5).trans
      (le_mul_of_one_le_left (pow_nonneg (hd.le.trans h₀) _) ht)
  have hh' (x : ℝ) : (trials P Q ν τ (W.map (input 0) : Measure Curve)).real
      (observe u v ⁻¹' close x d) ≤ δ^(-1/12:ℝ) * (1+C) * d^5 := by
    refine (hh hu hv x d (hd.trans_le h₀)).trans ?_
    rw [show -(1/12:ℝ) = -1/12 by ring]
    linarith only [h₃]
  have hm := hit_prob W P Q ν τ A u v δ (show 0 ≤ δ^(-1/12:ℝ)*(1+C)*d^5 by
    unfold d; positivity) hr hp hp' hh'
  refine (near_integral hr hp u v _).trans ?_
  rw [← ofReal_measureReal (measure_ne_top (law W P Q ν τ A) (hit u v δ)),
    ← ENNReal.ofReal_mul (by positivity)]
  refine ENNReal.ofReal_le_ofReal ((mul_le_mul_of_nonneg_left hm (by positivity)).trans ?_)
  unfold d
  rw [power_eq hd]
  change K * _ * _ ≤ _
  refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hs hK.le)
    (by positivity : 0 ≤ δ^(5/4:ℝ))).trans_eq ?_
  rw [← mul_assoc K,mul_div_cancel₀ _ hK.ne',mul_assoc,← rpow_add hd]
  norm_num

end LPP.BarrierLength

