module

public import LPP.Priced.FarMiddle
public import LPP.BlockDensity.Prices
public import LPP.LowerTail.ScalesWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A polynomial coarse bound for the density on a block, pp. 92–93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer Shape LowerTail Directional Contact BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ : ℝ}
    {D : Prices} {W R v c : ℝ} {s₀ s t T : ℤ} {k : ℕ}

/-- A section of the moving window has length 2RW. -/
theorem Prices.InWindow.input_card (h : D.InWindow v c W R s₀ T s t) (hw : 0 < W) :
    (D.input.card:ℝ) ≤ 2*R*W+1 := by
  let l := v*s+c-R*W
  let u := v*s+c+R*W
  have hh : D.input ⊆ Finset.Icc ⌈l⌉ ⌊u⌋ := by
    intro i hi
    have hx := (h.1 i hi).2.2
    rw [x,layer_site,abs_div,abs_of_pos hw,div_le_iff₀ hw,abs_le] at hx
    change -(R*W) ≤ (i:ℝ)-v*s-c ∧ (i:ℝ)-v*s-c ≤ R*W at hx
    rw [Finset.mem_Icc,Int.ceil_le,Int.le_floor]
    unfold l u
    constructor <;> linarith only [hx.1,hx.2]
  obtain ⟨i,hi⟩ := D.input_ne
  obtain ⟨hl,hu⟩ := Finset.mem_Icc.mp (hh hi)
  refine (Nat.cast_le.mpr (Finset.card_le_card hh)).trans ?_
  rw [Int.card_Icc,← Int.cast_natCast,Int.toNat_of_nonneg (by omega),Int.cast_sub,Int.cast_add,Int.cast_one]
  have hh₁ := Int.floor_le u
  have hh₂ := Int.le_ceil l
  unfold u at hh₁ ⊢
  unfold l at hh₂ ⊢
  linarith only [hh₁,hh₂]

/-- A polynomial bound valid at every smoothing block. It is enough here
to count every displacement from every feasible initial column separately. -/
theorem coarse_count (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (k : ℕ) :
    ∃ M : ℝ, 0 < M ∧ ∀ p ≥ p₀, ∀ {T : ℤ} (hT : 0 < T), ∀ {R : ℝ}, 1 ≤ R →
    ∀ {s₀ s t r : ℤ} {c : ℝ} {D : Prices},
      D.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
      s ≤ r → r ≤ t →
      bound μ k * 2^k * (D.input.card * ((r-s).toNat+1) : ℕ) * costScale μ p hT ≤
        M*R*(T:ℝ)^3 := by
  obtain ⟨L,hL,hw⟩ := scales_linear hμ hp₀
  have hb := bound_pos hμ k
  let N := 3*|price μ p₀|+1
  have hn : 0 < N := by unfold N; positivity
  refine ⟨bound μ k * 2^k * (2*L+1) * 2 * N,by positivity,?_⟩
  intro p hp T hT R hR s₀ s t r c D h hs ht
  have hp' := hp₀.trans_le hp
  have hW : (0:ℝ) < width μ p hT := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA := costScale_pos hμ hp' hT
  have hr := zero_lt_one.trans_le hR
  have hT' : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from hT)
  have ht' := zero_lt_one.trans_le hT'
  have h₁ : (D.input.card:ℝ) ≤ (2*L+1)*R*T := by
    refine (h.input_card hW).trans ?_
    linarith only [mul_le_mul_of_nonneg_left (hw p hp hT).2 (by positivity : 0 ≤ 2*R),
      one_le_mul_of_one_le_of_one_le hR hT']
  have h₂ : (↑((r-s).toNat+1 : ℕ) : ℝ) ≤ 2*T := by
    obtain ⟨ha,_,_,hz⟩ := h.layers
    exact_mod_cast (show (↑((r-s).toNat+1 : ℕ) : ℤ) ≤ 2*T by omega)
  have h₃ : costScale μ p hT ≤ N*T := (costScale_linear hμ hp₀ hp hT).trans
    (mul_le_mul_of_nonneg_right (by unfold N; linarith only [le_abs_self (price μ p₀)]) ht'.le)
  rw [Nat.cast_mul]
  refine (mul_le_mul (mul_le_mul_of_nonneg_left
    (mul_le_mul h₁ h₂ (by positivity) (by positivity)) (by positivity)) h₃
    hA.le (by positivity)).trans_eq ?_
  ring

end LPP.Priced
