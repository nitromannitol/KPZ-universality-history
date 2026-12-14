module

public import LPP.Density.LogBoundBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Uniform time and radius choices for (5.1)

The auxiliary parameter N is allowed to exceed k. This gives a single
choice of the time and radius covering every k ≤ N, including all small
separations when the two error estimates first become valid.
-/

@[expose] public section
noncomputable section
open Filter

namespace LPP.Density

variable {c₀ c C γ : ℝ}

theorem log_bound_window (hc₀ : 0 < c₀) (hc : 0 < c) (hC : 0 < C) (hγ : 0 < γ)
    (R₀ : ℕ) :
    ∃ b : ℝ, 0 < b ∧ ∀ᶠ N : ℕ in atTop, ∃ T R : ℕ, 8*N ≤ T ∧ R₀ ≤ R ∧ 0 < R ∧
      ∀ k : ℕ, k ≤ N → ∀ q : ℝ, let B := (c₀/8)*(R:ℝ)^(-9:ℝ)
        B^2/2 ≤ C*q + C*k*(T:ℝ)^(-γ) + C*B^2*(T:ℝ)^2*Real.exp (-c*R) →
          b / Real.log (2+(N:ℝ))^18 ≤ q := by
  obtain ⟨P,hP⟩ := exists_nat_gt (max 2 (1/γ))
  have hP₂ : 2 ≤ P := by
    exact_mod_cast (lt_of_le_of_lt (le_max_left _ _) hP).le
  have hρ : 0 < (P:ℝ)*γ-1 :=
    sub_pos.mpr ((div_lt_iff₀ hγ).mp (lt_of_le_of_lt (le_max_right _ _) hP))
  let α := (2*(P:ℝ)+1)/c
  have hα : 0 < α := by unfold α; positivity
  let D := α+1
  have hD : 0 < D := by unfold D; positivity
  let b := (c₀/8)^2 / (8*C*D^18)
  have hb : 0 < b := by unfold b; positivity
  refine ⟨b,hb,?_⟩
  have hlog : Tendsto (fun N : ℕ => Real.log N) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hR' := (hlog.const_mul_atTop hα).eventually (eventually_ge_atTop ((R₀:ℝ)+1))
  have hCN := (tendsto_natCast_atTop_atTop (R := ℝ)).eventually (eventually_ge_atTop (8*C))
  have hpow := Variance.eventually_power_lt_log_bound (mul_pos hC hb) hC hρ
  filter_upwards [eventually_ge_atTop (8:ℕ),hlog.eventually (eventually_ge_atTop 1),
    hR',hCN,hpow] with N hN hl hR hCN' ht
  have hn : 0 < N := by omega
  have hn' : 0 < (N:ℝ) := Nat.cast_pos.mpr hn
  let R := ⌈α * Real.log N⌉₊
  have hlR : α * Real.log N ≤ R := Nat.le_ceil _
  have hR₀ : R₀ < R := by
    exact_mod_cast ((lt_add_one (R₀:ℝ)).trans_le (hR.trans hlR))
  have hr : 0 < R := by omega
  have hbR : (R:ℝ) ≤ D * Real.log (2+(N:ℝ)) := by
    have hlt : (R:ℝ) < α * Real.log N + 1 :=
      Nat.ceil_lt_add_one (mul_nonneg hα.le (zero_le_one.trans hl))
    have hlog' := Real.log_le_log hn' (show (N:ℝ) ≤ 2+N by linarith)
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hlog' hD.le)
    unfold D
    linarith only [hlt,hl]
  have htime : 8*N ≤ N^P := calc
    _ ≤ N*N := Nat.mul_le_mul_right _ hN
    _ = N^2 := (sq _).symm
    _ ≤ N^P := Nat.pow_le_pow_right hn hP₂
  refine ⟨N^P,R,htime,hR₀.le,hr,?_⟩
  intro k hk q B h
  have he := exponential_error_le hc hn hCN' (P := P) hlR
  have ht' := (time_error_le hC hn hk P γ).trans ht.le
  rw [mul_div_assoc] at ht'
  refine absorb_log_errors hC (B := B)
    (t := C*k*((N^P : ℕ):ℝ)^(-γ)) (e := ((N^P : ℕ):ℝ)^2*Real.exp (-c*R))
    ?_ ht' ?_ (boost_lower hC hD hr hbR c₀)
  · simpa only [mul_assoc] using h
  · rwa [← mul_assoc]

end LPP.Density
