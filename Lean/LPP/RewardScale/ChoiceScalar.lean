module

public import LPP.RewardScale.ChoiceError
public import LPP.RewardScale.ChoiceOutside
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Simultaneous parameter inequalities for reward intervals, pp. 104–105 -/

@[expose] public section
noncomputable section
open Set Filter Real

namespace LPP.RewardScale

private theorem total_cost {j δ f L' C D M N Z P γ : ℝ}
    (hL' : 0 < L') (hc : 0 < C) (hD : 0 < D) (hM : 1 ≤ M) (hP : 0 < P)
    (hZ : 1 ≤ Z) (hg : γ ≤ 1) (hN : 1 ≤ N) (hn : N ≤ 2*M^P)
    (hcost : j*f ≤ L') (he : j*δ ≤ 1) (hδ : δ = M^(-(P+1))) :
    let Q := C*L'*(Z+2*P+3)^2+1+D
    let Y := Q*(window M)^2
    let E := C*f*(Z*window M+1+log N+|log δ|)^2
    j*E + D*(j*δ) ≤ Y ∧ γ*(1+D) ≤ Y := by
  intro Q Y E
  have hl := norm_log hM hP hN hn hZ
  rw [← hδ] at hl
  have hmain : j*E ≤ C*L'*(Z+2*P+3)^2*(window M)^2 := by
    calc
      _ = C*(j*f)*(Z*window M+1+log N+|log δ|)^2 := by unfold E; ring
      _ ≤ C*L'*((Z+2*P+3)^2*(window M)^2) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hcost hc.le) hl (sq_nonneg _) (by positivity)
      _ = _ := by ring
  have hs : 1 ≤ (window M)^2 := one_le_pow₀ (window_one hM)
  have hq : 1+D ≤ Q := by
    unfold Q
    linarith only [show 0 ≤ C*L'*(Z+2*P+3)^2 by positivity]
  constructor
  · unfold Y Q
    linarith only [hmain,le_mul_of_one_le_right (by positivity : 0 ≤ 1+D) hs,
      mul_le_mul_of_nonneg_left he hD.le]
  · exact ((mul_le_of_le_one_left (by positivity) hg).trans hq).trans
      (le_mul_of_one_le_right ((by positivity : 0 ≤ 1+D).trans hq) hs)

theorem choose_scalar {P η L L' C b D R r κ γ g ρ₀ K₁ d₁ θ Z : ℝ}
    (hP : 0 < P) (hη : 0 < η) (hL : 0 < L) (hL' : 0 < L') (hc : 0 < C)
    (hb : 0 < b) (hD : 0 < D) (hR : 0 < R) (hr : 0 < r) (hκ : 0 < κ)
    (hg : γ ∈ Ioc (0:ℝ) 1) (hg₀ : 0 < g) (hρ : 0 < ρ₀)
    (hK : 0 < K₁) (hd : 0 < d₁) (hθ : 0 < θ) (hZ : 1 ≤ Z) :
    ∃ Q : ℝ, 0 < Q ∧ ∀ᶠ M : ℝ in atTop,
      ∀ {j t f N B : ℝ}, 0 ≤ j → j ≤ L*M^P → 0 < t → t ≤ L*M^(-η) →
      0 < f → j*f ≤ L' → 1 ≤ N → N ≤ 2*M^P → b*M^η ≤ B →
      let δ := M^(-(P+1))
      let z := Z*window M
      let E := C*f*(z+1+log N+|log δ|)^2
      Guarantee j t E B (Q*(window M)^2) z δ δ D R r κ γ g ρ₀ K₁ d₁ θ := by
  let Q := C*L'*(Z+2*P+3)^2+1+D
  have hQ : 0 < Q := by unfold Q; positivity
  refine ⟨Q,hQ,?_⟩
  filter_upwards [eventually_ge_atTop (1:ℝ),
    eventually_outside hL hη hZ hR hK hθ hd hg.1,
    eventually_exit hQ hb hη hR hr,eventually_error hQ hκ hg₀ hL hP hρ]
    with M hM ho he hf
  intro j t f N B hj hj' ht ht' hf' hcost hN hn hB δ z E
  obtain ⟨h₁,h₂⟩ := ho t ht ht'
  obtain ⟨h₃,h₄,h₅⟩ := hf j hj hj'
  obtain ⟨h₆,h₇⟩ := he B (j*δ) hB h₃
  obtain ⟨h₈,h₉⟩ := total_cost hL' hc hD hM hP hZ hg.2 hN hn hcost h₃ rfl
  have hm := zero_lt_one.trans_le hM
  exact ⟨by unfold E; positivity,(by positivity : 0 ≤ b*M^η).trans hB,
    h₁,h₂,h₈,h₉,h₆,h₇,h₄,h₅⟩

end LPP.RewardScale
