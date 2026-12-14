module

public import LPP.RewardScale.ChoiceBasic
public import LPP.Reward.Tests
public import LPP.Priced.FarMiddle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Joining two half-interval tests on a connection, p. 107 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.ConnectionScale
open Layer Reward Priced RewardTubes BlockDensity

/-- Both inequalities of (8.8) and the two normalizations of the
excursion bound. The sharp estimate uses the scale of the connection. -/
structure Control (ω : ArrayEnv) (s t : ℤ) (v c₀ W d q A F u N C c B L g : ℝ) : Prop where
  fine : ∀ {a b : Site} (π : Path a b), s ≤ layer a → layer b ≤ t →
    π.centeredArrival ω d q/A ≤ C*(F/A)*(2+Real.log N)^2 -
      c*(F*W/(A*u))*diam v W π + N^(-3:ℝ)*|x v c₀ W a|
  coarse : ∀ {a b : Site} (π : Path a b), s ≤ layer a → layer b ≤ t →
    π.centeredArrival ω d q/A ≤ 1 - diam v W π + N^(-3:ℝ)*|x v c₀ W a|
  low : ∀ {a b : Site} (π : Path a b), s ≤ layer a → layer b ≤ t →
    |x v c₀ W a| ≤ L+g/2 → g/2 ≤ diam v W π →
    π.centeredArrival ω d q/A < -200*B ∧ π.centeredArrival ω d q < -3*F

variable {s t m : ℤ} {ω : ArrayEnv} {v c W d q A E b ε ξ : ℝ}

/-- The coefficient loss at the joining cut is only ε. -/
theorem join (h₀ : ω ∈ limited s m d q A v c W E (2*b) ε univ)
    (h₁ : ω ∈ limited m t d q A v c W E (2*b) ε univ)
    (hE : 0 ≤ E) (hε : 0 ≤ ε) (hξ : 2*ε ≤ ξ) (hb : ε ≤ b)
    {i j : Site} (π : Path i j) (hi : s ≤ layer i) (hj : layer j ≤ t) :
    π.centeredArrival ω d q/A ≤ 2*E - b*diam v W π + ξ*|x v c W i| := by
  have hb' := hε.trans hb
  have hv : ε ≤ ξ := by linarith only [hε,hξ]
  have single (h : π.centeredArrival ω d q/A ≤
      E-2*b*diam v W π + ε*|x v c W i|) :
      π.centeredArrival ω d q/A ≤ 2*E - b*diam v W π + ξ*|x v c W i| := by
    linarith only [h,hE,mul_nonneg hb' (diam_nonneg v W π),
      mul_le_mul_of_nonneg_right hv (abs_nonneg (x v c W i))]
  by_cases ha : layer j ≤ m
  · exact single (h₀ i j π hi ha (fun _ _ => mem_univ _))
  by_cases hu : m ≤ layer i
  · exact single (h₁ i j π hu hj (fun _ _ => mem_univ _))
  obtain ⟨α,β,he⟩ := visits_station π (le_of_not_ge hu) (le_of_not_ge ha)
  rw [he,Path.centeredArrival_append,add_div]
  have hα := h₀ _ _ α hi (by rw [layer_site]) (fun _ _ => mem_univ _)
  have hβ := h₁ _ _ β (by rw [layer_site]) hj (fun _ _ => mem_univ _)
  have hx := near_anchor α.visits_start (le_refl |x v c W i|) α.visits_end
  linarith only [hα,hβ,mul_le_mul_of_nonneg_left hx hε,
    mul_le_mul_of_nonneg_right hξ (abs_nonneg (x v c W i)),
    mul_le_mul_of_nonneg_right hb (diam_nonneg v W α),
    mul_le_mul_of_nonneg_left (diam_append v W α β) hb',
    mul_nonneg hb' (diam_nonneg v W β)]

/-- Probability tests for the two independent counted halves. -/
def HalfTests (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ)
    (v c₀ W d q A F u N C c B L g : ℝ) : Prop :=
  ∃ G₀ G₁ : Set ArrayEnv,
    Reads (layers s (midpoint s t)) G₀ ∧ Reads (layers (midpoint s t) t) G₁ ∧
    (iid μ).real G₀ᶜ ≤ (N^(-8:ℝ))^4 ∧
    (iid μ).real G₁ᶜ ≤ (N^(-8:ℝ))^4 ∧
    ∀ ω ∈ G₀ ∩ G₁, Control ω s t v c₀ W d q A F u N C c B L g

end LPP.ConnectionScale
