module

public import LPP.Reward.Pair
public import LPP.RewardTubes.Close
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Comparing the two maxima after the core tests, p. 105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes
variable {s H : ℤ} {F v y y' W r β Y κ ξ : ℝ} {n : ℕ} {μ : Measure ℝ}
    [IsProbabilityMeasure μ] {G : Set ArrayEnv}

theorem pair_close (d q A : ℝ)
    (hH : 0 < H) (hW : 0 < W) (hb : β ≤ r) (hc : Compatible v W r y y')
    (hk : 0 < κ) (hx : ξ ≤ binShare Y κ)
    (hbad : (iid μ).real ((⋂ i, twice s H d q F v y y' W β n i) \ G) ≤
      ξ * (iid μ).real (⋂ i, twice s H d q F v y y' W β n i))
    (hr : ∀ ω ∈ (⋂ i, twice s H d q F v y y' W β n i) ∩ G,
      freeMax s (cutTime s H n) d q A v y W r ω ∈ Icc 0 Y) :
    let E := ⋂ i, twice s H d q F v y y' W β n i
    let f := fun z => freeMax s (cutTime s H n) d q A v z W r
    binShare Y κ * (iid μ).real E ≤
      (iid μ).real ((E ∩ G) ∩ {ω | |f y ω - f y' ω| ≤ κ}) := by
  intro E f
  rcases hc with h|⟨hs,hd⟩
  · have h₁ : (iid μ).real E ≤ (iid μ).real (E \ G) + (iid μ).real (E ∩ G) :=
      (measureReal_mono (by intro w hw; by_cases h' : w ∈ G
                            · exact Or.inr ⟨hw,h'⟩
                            · exact Or.inl ⟨hw,h'⟩ : E ⊆ (E \ G) ∪ (E ∩ G))).trans
        (measureReal_union_le ..)
    refine le_trans ?_ (measureReal_mono (show E ∩ G ⊆ _ from
      fun ω hω => ⟨hω,by simp [h,hk.le]⟩))
    change (iid μ).real (E \ G) ≤ ξ * (iid μ).real E at hbad
    have h₂ := mul_le_mul_of_nonneg_right hx (measureReal_nonneg (μ:=iid μ) (s:=E))
    have h₃ := mul_le_mul_of_nonneg_right (binShare_le Y κ) (measureReal_nonneg (μ:=iid μ) (s:=E))
    linarith only [h₁,h₂,h₃,hbad,measureReal_nonneg (μ:=iid μ) (s:=E)]
  unfold E f
  rw [twice_all] at hbad hr ⊢
  exact allCores_close μ s hH n d q A F hW hb hs hd hk hx hbad hr

end LPP.Reward
