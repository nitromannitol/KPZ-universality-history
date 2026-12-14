module

public import LPP.ConnectionScale.Half
public import LPP.ConnectionScale.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # From the half-interval tests to (8.8) and low excursions -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ConnectionScale
open Layer Reward Slab LowerTail Directional Contact Shape Priced BlockDensity RewardTubes

variable {s t m : ℤ} {v c₀ W d q A F u N C c B L g : ℝ} {ω : ArrayEnv}

private theorem penalty (hN : 2 ≤ N) : 2*N^(-4:ℝ) ≤ N^(-3:ℝ) := by
  have hn := (by norm_num : (0:ℝ)<2).trans_le hN
  calc
    _ ≤ N*N^(-4:ℝ) := mul_le_mul_of_nonneg_right hN (by positivity)
    _ = N^(-3:ℝ) := by
      rw [mul_comm,← Real.rpow_add_one hn.ne',show (-4:ℝ)+1 = -3 by norm_num]

theorem Ready.control (h : Ready A W F u N C c B L g)
    (hA : 0 < A) (hF : 0 < F) (hC : 0 < C) (hB : 2 ≤ B) (hN : 2 ≤ N)
    (h₀ : ω ∈ limited s m d q A v c₀ W (C*(F/A)*(2+Real.log N)^2)
      (2*(c*(F*W/(A*u)))) (N^(-4:ℝ)) univ)
    (h₁ : ω ∈ limited m t d q A v c₀ W (C*(F/A)*(2+Real.log N)^2)
      (2*(c*(F*W/(A*u)))) (N^(-4:ℝ)) univ) :
    Control ω s t v c₀ W d q A F u N (2*C) c B L g := by
  have hm := one_le_two.trans hN
  have hn := zero_lt_one.trans_le hm
  have hε := Real.rpow_le_one_of_one_le_of_nonpos hm (by norm_num : (-4:ℝ) ≤ 0)
  have hξ := Real.rpow_le_one_of_one_le_of_nonpos hm (by norm_num : (-3:ℝ) ≤ 0)
  have hj := @ConnectionScale.join s t m ω v c₀ W d q A _ _ _ _ h₀ h₁
    (by positivity) (by positivity) (penalty hN) (hε.trans h.gain)
  constructor
  · intro a b π ha hb
    rw [mul_assoc 2 C, mul_assoc 2]
    exact hj π ha hb
  · intro a b π ha hb
    have h₁' := mul_le_mul_of_nonneg_right h.gain (diam_nonneg v W π)
    linarith only [hj π ha hb,h.positive,h₁']
  · intro a b π ha hb hx hdiam
    have h₁' := mul_le_mul_of_nonneg_left hdiam (zero_le_one.trans h.gain)
    have h₂' := (mul_le_of_le_one_left (abs_nonneg _) hξ).trans hx
    have hneg : π.centeredArrival ω d q/A < -200*B := by
      linarith only [hj π ha hb,h.positive,h.loss,h₁',h₂']
    exact ⟨hneg,by linarith only [(div_lt_iff₀ hA).mp hneg,
      (div_le_one hA).mp h.cost,mul_le_mul_of_nonneg_right hB hA.le,hA]⟩

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ α' B' : ℝ}

theorem half_tests (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB₀ : 1 ≤ B₀)
    (hα' : α' ∈ Ioo (0:ℝ) 1) (hB' : 1 ≤ B') :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B₀ →
      ∀ {h : ℤ} (hh : 0 < h), 2 ≤ h → h ≤ T → IsRecord μ p hh α' B' →
      ∀ {N B L g : ℝ}, 2 ≤ N → (T:ℝ)/h ≤ N^2/3 → 2 ≤ B →
        let A := costScale μ p hT
        let F := costScale μ p hh
        let W := (width μ p hT:ℝ)
        let u := (width μ p hh:ℝ)
        Ready A W F u N C c B L g →
        ∀ {s t : ℤ}, t-s = h → ∀ c₀ : ℝ, HalfTests μ s t (fraction (ρ μ p)) c₀ W
          (Shape.slope μ p) (price μ p) A F u N (2*C) c B L g := by
  obtain ⟨B'',hB'',hr⟩ := record_comparable hμ hp₀ hI hα'.1.le hB' 3
  obtain ⟨C,c,hC,hc,hb⟩ := half_bound hμ hp₀ hI hα hB₀ hα' hB''
  refine ⟨C,c,hC,hc,?_⟩
  intro p hp T hT hrec h hh hh₂ hht hhrec N B L g hN hN' hB A F W u hready s t he c₀
  let m := midpoint s t
  let E := C*(F/A)*(2+Real.log N)^2
  let b := 2*(c*(F*W/(A*u)))
  let V (a z : ℤ) := limited a z (Shape.slope μ p) (price μ p) A (fraction (ρ μ p))
    c₀ W E b (N^(-4:ℝ)) univ
  have hv (a z : ℤ) (haz : a < z) (hl : z-a ≤ h) (hu : h ≤ 3*(z-a)) :
      (iid μ).real (V a z)ᶜ ≤ (N^(-8:ℝ))^4 := by
    have hk := sub_pos.mpr haz
    have h₁ : (↑(z-a:ℤ):ℝ) ≤ 3*h :=
      by exact_mod_cast (show z-a ≤ 3*h by omega)
    have h₂ : (h:ℝ) ≤ 3*(↑(z-a:ℤ):ℝ) := by exact_mod_cast hu
    have hkrec := hr p hp hh hk hhrec h₁ h₂
    have hp' : (T:ℝ)/(↑(z-a:ℤ):ℝ) ≤ 2*N^(3:ℝ) := by
      have hx := (div_le_iff₀ (Int.cast_pos.mpr hh)).mp hN'
      have hpow : N^2 ≤ 2*N^(3:ℝ) := by
        rw [Real.rpow_ofNat]
        nlinarith only [mul_le_mul_of_nonneg_right hN (sq_nonneg N),sq_nonneg N]
      refine le_trans ?_ hpow
      rw [div_le_iff₀ (Int.cast_pos.mpr hk)]
      linarith only [hx,mul_le_mul_of_nonneg_left h₂ (sq_nonneg N)]
    have hb' := hb p hp hT hrec hh hk hht hl hu hkrec N (one_le_two.trans hN) hp' a c₀
    rw [show a+(z-a) = z by omega] at hb'
    exact hb'
  have hm : m = (s+t)/2 := rfl
  refine ⟨V s m,V m t,(reads_limited ..).mono inter_subset_right,
    (reads_limited ..).mono inter_subset_right,hv _ _ (by omega) (by omega) (by omega),
    hv _ _ (by omega) (by omega) (by omega),?_⟩
  intro ω hω
  have hp' := hp₀.trans_le hp.1
  exact hready.control (costScale_pos hμ hp' hT) (costScale_pos hμ hp' hh)
    hC hB hN hω.1 hω.2

end LPP.ConnectionScale
