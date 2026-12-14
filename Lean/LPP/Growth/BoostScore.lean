module

public import LPP.Growth.BoostIndependent
public import LPP.Growth.BoostConnection
import Mathlib.Tactic.Linarith

/-! # Fitting disjoint tubes inside one interval of starts, pp. 69–70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p R V : ℝ}
  {h l : ℤ} {k J : ℕ}

/-- The chosen spacing fits the available width and makes the tubes disjoint. -/
theorem boost_spacing (hR : 0 ≤ R) (hJ : 0 < J) {W : ℕ} (hw : J * (2*R+2) ≤ (W:ℝ)) :
    ∃ k : ℕ, 2*R < (k:ℝ) ∧ (J-1)*k < W := by
  let k := ⌊2*R⌋₊ + 1
  have hk : 2*R < (k:ℝ) := by
    simpa only [k,Nat.cast_add,Nat.cast_one] using Nat.lt_floor_add_one (2*R)
  have hb : (k:ℝ) ≤ 2*R+2 := by
    simp only [k,Nat.cast_add,Nat.cast_one]
    linarith only [Nat.floor_le (show 0 ≤ 2*R by positivity)]
  have hh : J*k ≤ W := by
    exact_mod_cast (mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg J)).trans hw
  exact ⟨k,hk,(Nat.mul_lt_mul_of_pos_right (Nat.sub_lt hJ one_pos) (Nat.succ_pos _)).trans_le hh⟩

theorem boost_winning_start (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hl : 0 < l) (ρ R Z : ℝ) (k J : ℕ) :
    ∀ᵐ ω ∂iid μ, ω ∉ missTubes (originTube l ρ R p (price μ p) Z) k J →
      Z ≤ freeStartMax p (price μ p) hl ((J-1)*k) ω := by
  filter_upwards [ae_all_iff.mpr fun i : ℕ =>
    (iid_translate μ ((i*k:ℕ),0)).quasiMeasurePreserving.ae
      (originTube_le_free hμ hp hl ρ R Z)] with ω hw
  intro hω
  by_contra! h
  apply hω
  intro i hi hi'
  have hik : i*k ≤ (J-1)*k := Nat.mul_le_mul_right k (by omega)
  exact (hw i hi').not_ge ((freeScore_le_freeStartMax p (price μ p) hl hik ω).trans h.le)

theorem freeScore_le_freeStartMax_zero (p q : ℝ) (hl : 0 < l) (N : ℕ) (ω : Site → ℝ) :
    freeScore p q hl ω ≤ freeStartMax p q hl N ω := by
  have he : translate ((0:ℕ),0) ω = ω := by
    funext v
    change ω (v+0) = ω v
    rw [add_zero]
  simpa only [he] using freeScore_le_freeStartMax p q hl (Nat.zero_le N) ω

end LPP.Growth
