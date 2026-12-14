module

public import LPP.Density.LogBoundWindow
import Mathlib.Tactic.Linarith

/-!
# The logarithmic lower bound from the density comparison, pp. 62–63

The constants depend only on the five parameters in the hypothesis. The
radius and time can be selected before the value of the two-site mass is
known. The same scalar inequality therefore applies uniformly in the label.
-/

@[expose] public section
noncomputable section
open Filter

namespace LPP.Density

variable {c₀ c C γ : ℝ}

/-- Proved. Enlarging k to a fixed lower cutoff changes the logarithmic
bound by at most a constant factor, uniformly over k ≥ 1. -/
theorem log_bound_cutoff {b : ℝ} (hb : 0 < b) (N₀ : ℕ) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ k : ℕ, 1 ≤ k →
      ε / Real.log (2+(k:ℝ))^18 ≤ b / Real.log (2+((max k N₀:ℕ):ℝ))^18 := by
  have h₀ : 0 < Real.log (2+(N₀:ℝ)) :=
    Real.log_pos (by linarith only [Nat.cast_nonneg (α := ℝ) N₀])
  have h₃ : 0 < Real.log 3 := Real.log_pos (by norm_num)
  let m := b / Real.log (2+(N₀:ℝ))^18
  have hm : 0 < m := by unfold m; positivity
  refine ⟨min b (m*Real.log 3^18),lt_min hb (by positivity),?_⟩
  intro k hk
  rcases le_total N₀ k with h | h
  · rw [max_eq_left h]
    exact div_le_div_of_nonneg_right (min_le_left _ _) (by positivity)
  · rw [max_eq_right h]
    have hk' : 1 ≤ (k:ℝ) := by exact_mod_cast hk
    have hl := Real.log_le_log (by norm_num : (0:ℝ) < 3)
      (show (3:ℝ) ≤ 2+(k:ℝ) by linarith only [hk'])
    exact (div_le_iff₀ (pow_pos (h₃.trans_le hl) 18)).mpr
      ((min_le_right _ _).trans
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h₃.le hl 18) hm.le))

/-- Proved. A single admissible pair of integer parameters for each k suffices. -/
theorem log_bound_parameters (hc₀ : 0 < c₀) (hc : 0 < c) (hC : 0 < C) (hγ : 0 < γ)
    (R₀ : ℕ) :
    ∃ b : ℝ, 0 < b ∧ ∀ k : ℕ, 1 ≤ k → ∃ T R : ℕ, 8*k ≤ T ∧ R₀ ≤ R ∧ 0 < R ∧
      ∀ q : ℝ, let B := (c₀/8)*(R:ℝ)^(-9:ℝ)
        B^2/2 ≤ C*q + C*k*(T:ℝ)^(-γ) + C*B^2*(T:ℝ)^2*Real.exp (-c*R) →
          b / Real.log (2+(k:ℝ))^18 ≤ q := by
  obtain ⟨b,hb,hw⟩ := log_bound_window hc₀ hc hC hγ R₀
  obtain ⟨N₀,hN⟩ := eventually_atTop.1 hw
  obtain ⟨ε,hε,he⟩ := log_bound_cutoff hb N₀
  refine ⟨ε,hε,?_⟩
  intro k hk
  obtain ⟨T,R,hT,hR,hr,h⟩ := hN (max k N₀) (le_max_right _ _)
  exact ⟨T,R,(Nat.mul_le_mul_left 8 (le_max_left k N₀)).trans hT,hR,hr,
    fun q hq => (he k hk).trans (h k (le_max_left _ _) q hq)⟩

/-- Proved. The numerical implication used to obtain (5.1) from (4.9) and (5.3). -/
theorem log_bound (hc₀ : 0 < c₀) (hc : 0 < c) (hC : 0 < C) (hγ : 0 < γ)
    (R₀ : ℕ) :
    ∃ b : ℝ, 0 < b ∧ ∀ k : ℕ, 1 ≤ k → ∀ q : ℝ,
      (∀ T R : ℕ, 8*k ≤ T → R₀ ≤ R → let B := (c₀/8)*(R:ℝ)^(-9:ℝ)
        B^2/2 ≤ C*q + C*k*(T:ℝ)^(-γ) + C*B^2*(T:ℝ)^2*Real.exp (-c*R)) →
      b / Real.log (2+(k:ℝ))^18 ≤ q := by
  obtain ⟨b,hb,h⟩ := log_bound_parameters hc₀ hc hC hγ R₀
  refine ⟨b,hb,?_⟩
  intro k hk q hq
  obtain ⟨T,R,hT,hR,_,he⟩ := h k hk
  exact he q (hq T R hT hR)

/-- Proved. Version using the integer separation from Proposition 4.2. -/
theorem log_bound_int (hc₀ : 0 < c₀) (hc : 0 < c) (hC : 0 < C) (hγ : 0 < γ)
    (R₀ : ℕ) :
    ∃ b : ℝ, 0 < b ∧ ∀ k : ℤ, 0 < k → ∀ q : ℝ,
      (∀ T R : ℕ, 8*k ≤ (T:ℤ) → R₀ ≤ R → let B := (c₀/8)*(R:ℝ)^(-9:ℝ)
        B^2/2 ≤ C*q + C*k*(T:ℝ)^(-γ) + C*B^2*(T:ℝ)^2*Real.exp (-c*R)) →
      b / Real.log (2+(k:ℝ))^18 ≤ q := by
  obtain ⟨b,hb,h⟩ := log_bound hc₀ hc hC hγ R₀
  refine ⟨b,hb,?_⟩
  intro k hk q hq
  have he : (k.toNat:ℝ) = k := by exact_mod_cast Int.toNat_of_nonneg hk.le
  rw [← he]
  refine h k.toNat (by omega) q ?_
  intro T R hT hR
  rw [he]
  exact hq T R (by omega) hR

end LPP.Density
