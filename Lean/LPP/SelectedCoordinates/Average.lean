module

public import LPP.SelectedCoordinates.Taylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # A midpoint formula for the linear contribution -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}
variable [Fintype ι] [DecidableEq ι] {F G : (ι → ℝ) → ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C K B : ℝ}

theorem average_bound {X : ℝ → ℝ} {A B : ℝ} (hc : Continuous X)
    (hb : ∀ q ∈ Icc (0:ℝ) 1, |X q + X (1-q) - 2*A| ≤ 2*B) :
    |(∫ q in (0:ℝ)..1, X q) - A| ≤ B := by
  let Y := fun q => X (1-q)
  have hy : Continuous Y := hc.comp (continuous_const.sub continuous_id)
  have he : (∫ q in (0:ℝ)..1, Y q) = ∫ q in (0:ℝ)..1, X q := by
    simp only [Y,intervalIntegral.integral_comp_sub_left,sub_self,sub_zero]
  have ht : ∀ q ∈ Set.uIoc (0:ℝ) 1, ‖X q + Y q - 2*A‖ ≤ 2*B := by
    intro q hq
    rw [Real.norm_eq_abs]
    rw [Set.uIoc_of_le zero_le_one] at hq
    exact hb q ⟨hq.1.le,hq.2⟩
  have h := intervalIntegral.norm_integral_le_of_norm_le_const ht
  erw [Real.norm_eq_abs,intervalIntegral.integral_sub
    ((hc.add hy).intervalIntegrable ..) intervalIntegrable_const,
    intervalIntegral.integral_add (hc.intervalIntegrable ..) (hy.intervalIntegrable ..),
    he,intervalIntegral.integral_const,sub_zero,smul_eq_mul,one_mul,abs_one,mul_one] at h
  rw [abs_le] at h ⊢
  constructor <;> linarith only [h]

theorem advance_mid (j l : ℤ) (q : ℝ) (σ : State) :
    advance j q l σ + advance j (1-q) l σ = 2*advance j (1/2) l σ := by
  unfold advance
  split_ifs <;> ring

omit [Fintype ι] [DecidableEq ι] in
theorem continuous_change (n : ℕ) (r : ι → ℤ) (j : ℤ) (σ : State) :
    Continuous (fun q => changeY n r j q σ) := by
  apply continuous_pi
  intro b
  unfold changeY advance
  split_ifs <;> fun_prop

omit [DecidableEq ι] in
theorem dot_mid (n : ℕ) (r : ι → ℤ) (j : ℤ) (σ : State) (u : ι → ℝ) (q : ℝ) :
    (∑ b, u b * changeY n r j q σ b) + (∑ b, u b * changeY n r j (1-q) σ b) =
      2 * ∑ b, u b * changeY n r j (1/2) σ b := by
  rw [← Finset.sum_add_distrib,Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  unfold changeY
  rw [← mul_add,← add_div,sub_add_sub_comm,advance_mid,advance_mid]
  ring

def radius (n : ℕ) (r : ι → ℤ) (σ : State) :=
  (∑ b, (|J (r b) σ| + |J 0 σ|)) / Real.sqrt n

theorem abs_advance (j l : ℤ) {q : ℝ} (hq : q ∈ Icc (0:ℝ) 1) (σ : State) :
    |advance j q l σ| ≤ |J l σ| := by
  unfold advance
  split_ifs <;> subst_vars
  · exact le_rfl
  · rw [abs_mul,abs_of_nonneg hq.1]
    exact mul_le_of_le_one_left (abs_nonneg _) hq.2
  simp

omit [DecidableEq ι] in
theorem size_change (n : ℕ) (r : ι → ℤ) (j : ℤ) {q : ℝ}
    (hq : q ∈ Icc (0:ℝ) 1) (σ : State) :
    size (changeY n r j q σ) ≤ radius n r σ := by
  rw [size,radius,Finset.sum_div]
  refine Finset.sum_le_sum fun b _ => ?_
  rw [changeY,abs_div,abs_of_nonneg (Real.sqrt_nonneg _)]
  exact div_le_div_of_nonneg_right ((abs_sub ..).trans
    (add_le_add (abs_advance _ _ hq _) (abs_advance _ _ hq _))) (Real.sqrt_nonneg _)

omit [DecidableEq ι] in
theorem avg_expand (hg : Continuous G) (n : ℕ) (d : ℝ) (r : ι → ℤ)
    (j : ℤ) (σ : State) (u : ι → ℝ) {E : ℝ}
    (he : ∀ e : ι → ℝ, size e ≤ radius n r σ →
      |G (Y n d r (H 0 σ) + e) - G (Y n d r (H 0 σ)) - ∑ b, u b * e b| ≤ E) :
    |translateIntegral j 0 0 (G ∘ Y n d r) σ -
      J j σ * (G (Y n d r (H 0 σ)) + ∑ b, u b * changeY n r j (1/2) σ b)| ≤ |J j σ| * E := by
  rw [translate_Y,intervalIntegral.integral_const_mul,← mul_sub,abs_mul]
  refine mul_le_mul_of_nonneg_left (average_bound (hg.comp
    (continuous_const.add (continuous_change n r j σ))) ?_) (abs_nonneg _)
  intro q hq
  have h₁ := abs_le.mp (he _ (size_change n r j hq σ))
  have h₂ := abs_le.mp (he _ (size_change n r j
    (show 1-q ∈ Icc (0:ℝ) 1 from ⟨sub_nonneg.mpr hq.2,sub_le_self _ hq.1⟩) σ))
  rw [abs_le]
  constructor <;> linarith only [h₁,h₂,dot_mid n r j σ u q]

end LPP.SelectedCoordinates
