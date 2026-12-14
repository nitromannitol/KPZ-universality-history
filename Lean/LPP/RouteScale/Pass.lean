module

public import LPP.RouteScale.Links
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The common exterior test for the two prescribed routes, p. 108 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RouteScale
open Reward Layer Routes Priced BlockDensity Shape LowerTail Contact Directional
open RewardTubes Slab Targets

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B₀ : ℝ}
    {w : Plan} {zmin L D ν b r₀ A B C c β R F₀ Y ε m : ℝ} {H₀ : ℤ}

theorem passed (hp : p ∈ Icc p₀ p₁) (hε : 0 < ε)
    (hlink : LinkTests μ p₀ p₁ α B₀ D ν b r₀ H₀)
    (hn : 2 ≤ w.N) (hn' : (w.N:ℝ) ≤ D) (hr : (w.N:ℝ)^(-8:ℝ) ≤ r₀)
    (he : (w.N:ℝ) * (2*((w.N:ℝ)^(-8:ℝ))^2) ≤ ε/2)
    (ht : w.Timed) (hs : w.Spatial zmin L) (hv : w.v = fraction (ρ μ p))
    {F u : ℕ → ℝ} (hcheck : ∀ j < w.N, Checked μ p w A α B₀ ν H₀ C c B L F u j)
    (hreward : Tested μ w.τ (Shape.slope μ p) (price μ p) A w.v w.W w.α β
      ((w.N:ℝ)^(-3:ℝ)) R F₀ Y (1/((w.N:ℝ)+1)) L (ε/(2*(D+1))) m)
    (U : Set Site) (hf : Fresh w U) :
    ∃ V : Set ArrayEnv, Reads (layers w.t₀ (w.t₀+w.total) \ U) V ∧
      (iid μ).real Vᶜ ≤ ε ∧
      ∀ ω ∈ V, Passed μ w U (Shape.slope μ p) (price μ p) A B β R F₀ Y C c L m b F u ω := by
  obtain ⟨V,hV,hv₀,hv'⟩ := hlink p hp hn hn' hr ht hs hv hcheck hf
  obtain ⟨W,hW,hw₀,hw'⟩ := reward_exterior ht hs hf hreward
  refine ⟨W ∩ V,hW.inter hV,?_,fun ω hω => ⟨hw' ω hω.1,hv' ω hω.2⟩⟩
  rw [compl_inter]
  refine (measureReal_union_le ..).trans ((add_le_add hw₀ (hv₀.trans he)).trans ?_)
  have hD : 0 ≤ D := (Nat.cast_nonneg w.N).trans hn'
  have hwd : ((w.N:ℝ)+1)*(ε/(2*(D+1))) ≤ ε/2 := by
    rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith only [mul_le_mul_of_nonneg_right hn' hε.le]
  linarith only [hwd]

end LPP.RouteScale
