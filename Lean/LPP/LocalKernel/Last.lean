module

public import LPP.LocalKernel.First
public import LPP.LocalKernel.Schedule
public import LPP.LocalKernel.Barrier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Cost of failure on the last block, p. 95 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p R c₀ D δ : ℝ}
    {s₀ s t u h T : ℤ} {hT : 0 < T} {X : Prices} {E : Set ℝ}
    {k : ℕ} {G : Set ArrayEnv}

theorem last_cost (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hk : BlockDensity.Regular μ k) (hR : 2 ≤ R) :
    ∃ M : ℝ, 0 < M ∧ ∀ p ≥ p₀, ∀ {T : ℤ} (hT : 0 < T),
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
      X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t → s+k ≤ t →
      ∀ {D δ : ℝ} {G : Set ArrayEnv} {E : Set ℝ}, MeasurableSet E →
      Outside (block s k) G →
      iid μ (G ∩ scaledHit μ p hT c₀ D δ s t X E) ≤
        ENNReal.ofReal (M*(T:ℝ)^2) * volume E * iid μ G := by
  obtain ⟨L,hL,hw⟩ := scales_linear hμ hp₀
  have hb := bound_pos hμ k
  have hr : 0 < R := by linarith
  let N := 3*|price μ p₀|+1
  have hn : 0 < N := by unfold N; positivity
  refine ⟨bound μ k * 2^k * (2*R*L+1)*N,by positivity,?_⟩
  intro p hp T hT s₀ s t c₀ X h ht D δ G E hE hG
  have hp' := hp₀.trans_le hp
  have hW : (0:ℝ) < width μ p hT := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA := costScale_pos hμ hp' hT
  have hT' : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from hT)
  have h₁ : (X.input.card:ℝ) ≤ (2*R*L+1)*T := by
    refine (h.input_card hW).trans ?_
    linarith only [mul_le_mul_of_nonneg_left (hw p hp hT).2 (by positivity : 0 ≤ 2*R),hT']
  have h₂ : costScale μ p hT ≤ N*T := (costScale_linear hμ hp₀ hp hT).trans
    (mul_le_mul_of_nonneg_right (by unfold N; linarith only [le_abs_self (price μ p₀)])
      (zero_le_one.trans hT'))
  refine (coarse_inner hμ hk ht hA hE hG).trans ?_
  refine mul_le_mul_left (mul_le_mul_left (ENNReal.ofReal_le_ofReal ?_) _) _
  refine (mul_le_mul (mul_le_mul_of_nonneg_left h₁ (by positivity))
    h₂ hA.le (by positivity)).trans_eq ?_
  ring

theorem previous_bad {J : ℕ} {u h : ℕ → ℤ} {F : ℕ → Set ArrayEnv} {C ℓ : ℝ}
    (hC : 0 < C) (he : ∀ i, ScoreEvent (u i) (u i + h i) (F i))
    (hs : ∀ i, i+1 < J → u i+h i ≤ u (i+1))
    (hb : ∀ i < J, (iid μ).real (F i) ≤ C*((h i:ℝ)/T)^ℓ)
    (i : ℕ) (hi : i < J) :
    Outside (layers (u i) (u i+h i)) (previous F i) ∧
    (iid μ).real (previous F i) ≤ max 1 C *
      (if i=0 then 1 else ((h (i-1):ℝ)/T)^ℓ) := by
  cases i with
  | zero =>
    simp only [previous,ite_true,probReal_univ,mul_one]
    exact ⟨⟨MeasurableSet.univ,fun _ _ _ => Iff.rfl⟩,le_max_left ..⟩
  | succ i =>
    simp only [previous,Nat.succ_ne_zero,ite_false,Nat.succ_sub_one]
    refine ⟨⟨(he i).1,fun ω η hh => (he i).congr ω η ?_⟩,?_⟩
    · exact fun v hv => hh v (fun hx => (hv.2.trans (hs i hi)).not_gt hx.1)
    have ha := hb i (by omega)
    exact ha.trans (mul_le_mul_of_nonneg_right (le_max_right ..)
      (nonneg_of_mul_nonneg_right (measureReal_nonneg.trans ha) hC))

end LPP.LocalKernel
