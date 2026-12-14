module

public import LPP.Nearby.WidthBasic
public import LPP.Nearby.WidthScale
public import LPP.Tube.Comparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Width at a nearby label selected by the local mass bound, (6.28) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Growth LowerTail Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ S γ : ℝ}

/-- The decay exponent is independent of the coefficient K in the local
mass bound. The estimate also holds at the initial height (l = 0). -/
theorem nearby_width (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hS : 1 ≤ S) (hγ : 0 < γ) :
    ∃ ε ∈ Ioo (0:ℝ) (1/10), ∀ θ ∈ Ioc (0:ℝ) ε, ∀ K : ℝ, 0 < K →
      ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ z ∈ Icc p₀ p₁,
        ∀ {H : ℤ} (hH : 0 < H), costScale μ z hH ≤ S*costScale μ p hH →
          (∫ x, x ∂μ) < z - γ*costPerWidth μ p hH → ∀ l : ℕ,
          (∀ u ∈ Ioc (0:ℝ) (γ*costPerWidth μ p hH),
            mass μ z u ≤ K*(2:ℝ)^(θ*l)*((width μ p hH:ℝ)/H)*u/costPerWidth μ p hH) →
          (width μ z (mul_pos (dyadic_pos l) hH):ℝ) ≤
            C*(2:ℝ)^(-4*ε*l)*((width μ p hH:ℝ)/H)*((2:ℝ)^l*H) := by
  obtain ⟨η,A,hη,hA,hs⟩ := slope_dyadic_multiple hμ hp₀ hI hS
  obtain ⟨B,_,_,hB,_,_,hb⟩ := Tube.contact_estimates hμ hp₀ hI
  let ε := min (1/20:ℝ) (η/10)
  have hε : ε ∈ Ioo (0:ℝ) (1/10) :=
    ⟨by unfold ε; positivity,lt_of_le_of_lt (min_le_left ..) (by norm_num)⟩
  have he : 10*ε ≤ η := (le_div_iff₀' (by norm_num : (0:ℝ) < 10)).mp (min_le_right ..)
  refine ⟨ε,hε,?_⟩
  intro θ hθ K hK
  refine ⟨B * max (4*A/γ) (Real.sqrt (16*K*A)),by positivity,?_⟩
  intro p hp z hz H hH ha hleft l hm
  have hp' := hp₀.trans_le hp.1
  have hz' := hp₀.trans_le hz.1
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hΔ : 0 < costPerWidth μ p hH := div_pos (costScale_pos hμ hp' hH) hW
  have hU := mul_pos (dyadic_pos l) hH
  obtain ⟨hY,hXY⟩ := width_exponents hε.1 he hθ.2 l
  have hd := sublevel_of_mass hμ hz' hγ hA hK (div_pos hW hH') hΔ
    (by positivity : (0:ℝ) < 2^(θ*l:ℝ)) (by positivity : (0:ℝ) < 2^(-4*ε*l:ℝ))
    hY hXY (scaleSlope_pos hμ hz' hU) (hs p hp z hz hH ha l) hleft hm
  have hu : (width μ z hU:ℝ) ≤
      B * ((((2:ℤ)^l*H:ℤ):ℝ) * Shape.sublevelLength μ z (scaleSlope μ z hU)) :=
    (hb z hz hU le_rfl).1
  rw [Int.cast_mul, Int.cast_pow, Int.cast_ofNat] at hu
  refine hu.trans ((mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hd (by positivity)) hB.le).trans_eq ?_)
  ring

end LPP.Nearby
