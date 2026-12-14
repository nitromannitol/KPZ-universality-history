module

public import LPP.RouteScale.Pass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Applying the connection-height bounds to the actual route plan -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RouteScale
open Reward Layer Routes Priced BlockDensity Shape LowerTail Contact Directional
open RewardTubes Slab Targets ConnectionScale

/-- Precomputed bounds for every duration in the allowed range, before
the starting layer, the full duration or either center is specified. -/
def Every (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ} (hT : 0 < T)
    (N : ℕ) (a α B₀ ν : ℝ) (H₀ : ℤ) (S C c B L g : ℝ) : Prop :=
  ∀ {h : ℤ} (hh : 0 < h), (T:ℝ)/((4*S)*N) ≤ h → (h:ℝ) ≤ (4*S)*T/N →
    H₀ ≤ h ∧ h ≤ T ∧ IsRecord μ p hh α B₀ ∧
    let W := (width μ p hT:ℝ)
    let A := costScale μ p hT
    let u := (width μ p hh:ℝ)
    let F := costScale μ p hh
    L/N ≤ u/W ∧ 2*a*W/u ≤ min 1 ν ∧ 10*B/N ≤ F/A ∧ F/A ≤ 1 ∧
    ∀ {s t : ℤ}, t-s = h → ∀ c₀ : ℝ, HalfTests μ s t (fraction (ρ μ p)) c₀ W
      (Shape.slope μ p) (price μ p) A F u N C c B L g

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B₀ : ℝ}
    {w : Plan} {zmin L D ν b r₀ A B C c β R F₀ Y ε m S : ℝ} {H₀ T : ℤ} {hT : 0 < T}

theorem quarter (hS : 1 ≤ S) (ht : 0 < w.τ) (hl : (T:ℝ)/S ≤ w.total)
    (hn : (w.N:ℝ) ≤ D) (htiny : 4*S*(D+1)*w.τ ≤ (T:ℝ)) :
    4*((w.N:ℤ)+1)*w.τ ≤ w.total := by
  have hs := zero_lt_one.trans_le hS
  have ht' : 0 < (w.τ:ℝ) := Int.cast_pos.mpr ht
  have h : 4*((w.N:ℝ)+1)*w.τ ≤ (w.total:ℝ) := by
    refine le_trans ?_ hl
    rw [le_div_iff₀ hs]
    linarith only [htiny,mul_le_mul_of_nonneg_right hn (mul_pos hs ht').le]
  exact_mod_cast h

theorem assemble (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hp : p ∈ Icc p₀ p₁) (hε : 0 < ε) (hS : 1 ≤ S)
    (hlink : LinkTests μ p₀ p₁ α B₀ D ν b r₀ H₀)
    (hn : 2 ≤ w.N) (hn' : (w.N:ℝ) ≤ D) (hr : (w.N:ℝ)^(-8:ℝ) ≤ r₀)
    (he : (w.N:ℝ)*(2*((w.N:ℝ)^(-8:ℝ))^2) ≤ ε/2)
    (hs : w.Spatial zmin L) (hv : w.v = fraction (ρ μ p))
    (hw : w.W = (width μ p hT:ℝ)) (ht : 0 < w.τ)
    (hl : (T:ℝ)/S ≤ w.total) (hu : (w.total:ℝ) ≤ S*T)
    (htiny : 4*S*(D+1)*w.τ ≤ (T:ℝ)) (hbig : 4*S*D ≤ T)
    (hrow : Every μ p hT w.N w.α α B₀ ν H₀ S C c B L w.g)
    (hreward : Tested μ w.τ (Shape.slope μ p) (price μ p) (costScale μ p hT) w.v w.W
      w.α β ((w.N:ℝ)^(-3:ℝ)) R F₀ Y (1/((w.N:ℝ)+1)) L (ε/(2*(D+1))) m) :
    let A := costScale μ p hT
    w.Timed ∧ w.Spatial zmin L ∧ 0 < A ∧ ∃ F u : ℕ → ℝ,
      (∀ j < w.N, ∃ h : 0 < w.length j, F j = costScale μ p h ∧ u j = (width μ p h:ℝ)) ∧
      (∀ j < w.N, 0 < F j ∧ 10*B/w.N ≤ F j/A ∧ F j/A ≤ 1) ∧
      ∀ U : Set Site, Fresh w U → ∃ V : Set ArrayEnv,
        Reads (layers w.t₀ (w.t₀+w.total) \ U) V ∧ (iid μ).real Vᶜ ≤ ε ∧
        ∀ ω ∈ V, Passed μ w U (Shape.slope μ p) (price μ p) A B β R F₀ Y C c L m b F u ω := by
  intro A
  have hp' := hp₀.trans_le hp.1
  have hS' := zero_lt_one.trans_le hS
  have hq := quarter hS ht hl hn' htiny
  have hbig' : 4*S*w.N ≤ T := (mul_le_mul_of_nonneg_left hn' (by positivity)).trans hbig
  have htime := Plan.timed (p:=w) (by omega) ht hq hS' hl hbig'
  have hlen (j : ℕ) : 0 < w.length j :=
    lt_of_lt_of_le (by decide : (0:ℤ) < 2) (htime.length_ge j)
  let F := fun j => costScale μ p (hlen j)
  let u := fun j => (width μ p (hlen j):ℝ)
  have hinfo (j : ℕ) := hrow (hlen j) (htime.length_scale hq hS' hl hu j).1
    (htime.length_scale hq hS' hl hu j).2
  refine ⟨htime,hs,costScale_pos hμ hp' hT,F,u,fun j _ => ⟨hlen j,rfl,rfl⟩,?_,?_⟩
  · intro j _
    obtain ⟨_,_,_,_,_,h₁,h₂,_⟩ := hinfo j
    exact ⟨costScale_pos hμ hp' (hlen j),h₁,h₂⟩
  · refine passed hp hε hlink hn hn' hr he htime hs hv ?_ hreward
    intro j _
    obtain ⟨h₁,_,h₂,h₃,h₄,_,_,h₅⟩ := hinfo j
    refine ⟨hlen j,h₁,h₂,rfl,rfl,?_,?_,?_⟩
    · rw [hw]
      exact h₃
    · rw [hw]
      exact h₄
    · rw [hw,hv]
      exact h₅ rfl w.c

end LPP.RouteScale
