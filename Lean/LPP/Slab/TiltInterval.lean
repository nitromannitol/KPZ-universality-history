module

public import LPP.Slab.Deficit
public import LPP.Slab.TiltCostBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Midpoint labels on a compact interval, p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D ε a b q₀ q₁ : ℝ}

omit [IsProbabilityMeasure μ] in
/-- Keep a fixed margin on both sides of the given labels. -/
theorem label_margin (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ q₀ q₁ a : ℝ, (∫ x, x ∂μ) < q₀ ∧ q₀ ≤ q₁ ∧ 0 < a ∧
      ∀ p ∈ Icc p₀ p₁, p ∈ Icc q₀ q₁ ∧ ∀ b : ℝ, |p-b| ≤ a → b ∈ Icc q₀ q₁ := by
  let a := (p₀ - (∫ x, x ∂μ))/2
  have ha : 0 < a := half_pos (sub_pos.mpr hp₀)
  refine ⟨p₀-a,p₁+a,a,by unfold a; linarith,by linarith,ha,?_⟩
  rintro p ⟨hl,hu⟩
  refine ⟨⟨by linarith,by linarith⟩,?_⟩
  intro b hb
  obtain ⟨h₁,h₂⟩ := abs_le.mp hb
  exact ⟨by linarith, by linarith⟩

theorem midpoint_delta {x : ℝ} (hmid : b = (p+x)/2) :
    |x-p| = 2*|p-b| := by
  rw [show x-p = -(2*(p-b)) by linarith only [hmid], abs_neg, abs_mul,
    abs_of_pos (show (0:ℝ) < 2 by norm_num)]

/-- The midpoint label at any point of the sublevel lies in the enlarged
interval and qualifies for the comparison at a shorter height. -/
theorem midpoint_interval (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hD : 1 ≤ D) (hε : 0 < ε) (ha : 0 < a)
    (hm : ∀ p ∈ Icc p₀ p₁, p ∈ Icc q₀ q₁ ∧ ∀ b : ℝ, |p-b| ≤ a → b ∈ Icc q₀ q₁) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H →
      ∀ {x b : ℝ}, 0 ≤ x → b = (p + deriv (crossSection μ) x)/2 →
      H * deficit μ p x ≤ D * costScale μ p hH →
      0 < x ∧ b ∈ Icc q₀ q₁ ∧ |p-b| ≤ ε := by
  obtain ⟨H₀,hH₀,h⟩ := deficit_deriv_small hμ hp₀ hI hD (lt_min hε ha)
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH hl x b hx he hd
  obtain ⟨hpos,hd'⟩ := h p hp hH hl x hx hd
  rw [midpoint_delta he] at hd'
  have hu : |p-b| ≤ min ε a := by linarith only [hd', abs_nonneg (p-b)]
  exact ⟨hpos,(hm p hp).2 b (hu.trans (min_le_right ..)),hu.trans (min_le_left ..)⟩

/-- A positive lower bound on a quantity which decays as a power of 1+L
bounds L. The estimate need only apply from L = 1 onwards. -/
theorem tilt_parameter_bound {ν : ℝ} (C : ℝ) (ha : 0 < a) (hν : 0 < ν) :
    ∃ M : ℝ, 0 < M ∧ ∀ L : ℝ, (1 ≤ L → a ≤ C*(1+L)^(-ν)) → L ≤ M := by
  obtain ⟨T,hT⟩ := eventually_atTop.1 ((tendsto_rpow_atTop hν).eventually
    (eventually_gt_atTop (C/a)))
  refine ⟨max 1 T,zero_lt_one.trans_le (le_max_left ..),?_⟩
  intro L h
  by_contra! ht
  have hl := (le_max_left ..).trans ht.le
  have hp : 0 < 1+L := by linarith only [hl]
  have hv := h hl
  rw [Real.rpow_neg hp.le, ← div_eq_mul_inv] at hv
  exact (not_lt_of_ge ((le_div_iff₀' (Real.rpow_pos_of_pos hp ν)).mp hv))
    ((div_lt_iff₀ ha).mp (hT (1+L) (by linarith only [(le_max_right ..).trans ht.le])))

end LPP.Slab
