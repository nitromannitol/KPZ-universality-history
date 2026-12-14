module

public import LPP.Routes.Free
public import LPP.Routes.Finish

/-! # Exposed data of the two route optimizations, pp. 108–109 -/

@[expose] public section
noncomputable section
open Set
open scoped Classical

namespace LPP.Routes.Plan
open LocalKernel Layer RewardTubes Priced BlockDensity

variable {p : Plan} {σ : ℝ} {ω η : ArrayEnv}

theorem value_eq_of_eq (X : Prices) (s t : ℤ) (S : Set Site) (d q : ℝ)
    (he : ∀ z ∈ S, layer z ∈ Ioc s t → ω z = η z) :
    value X s t S d q ω = value X s t S d q η := by
  unfold value
  congr 1
  ext y
  simp only [scores,mem_ofPred_eq]
  refine exists_congr fun i => and_congr_right fun _ =>
    exists_congr fun j => and_congr_right fun _ =>
      exists_congr fun π => and_congr_right fun hπ => ?_
  rw [hπ.score d q he]

theorem V0_congr (P Q : ℤ → ℝ) (d q : ℝ)
    (he : ∀ j ≤ p.N, ∀ z ∈ counted (p.start j) (p.stop j)
      p.v (p.rewardOrigin σ j) p.W p.α, ω z = η z) :
    p.V0 σ P Q d q ω = p.V0 σ P Q d q η := by
  refine Finset.sum_congr rfl fun j hj => value_eq_of_eq _ _ _ _ d q ?_
  have hj' := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  exact fun z hz hl => he j hj' z ⟨hz.1 j hj' ⟨hl.1.le,hl.2⟩,hl⟩

theorem V_congr (P Q : ℤ → ℝ) (d q : ℝ)
    (he : ∀ z ∈ p.route σ, layer z ∈ Ioc (p.start 0) (p.stop p.N) → ω z = η z) :
    p.V σ P Q d q ω = p.V σ P Q d q η :=
  value_eq_of_eq _ _ _ _ d q he

theorem offer_congr (P Q : ℤ → ℝ) (d q : ℝ)
    (he : ∀ z ∈ p.route σ,
      layer z ∉ Ioc (p.stop (p.N-1)) (p.start ((p.N-1)+1)) → ω z = η z) :
    p.offer σ P Q d q ω = p.offer σ P Q d q η := by
  unfold offer
  by_cases h : p.Ready σ P Q (p.N-1)
  · rw [h.eq,h.eq]
    unfold middle
    congr 1
    · exact funext fun _ => value_eq_of_eq _ _ _ _ d q fun z hz hl =>
        he z hz fun hx => hl.2.not_gt hx.1
    exact funext fun _ => value_eq_of_eq _ _ _ _ d q fun z hz hl =>
      he z hz fun hx => hx.2.not_gt hl.1
  simp only [offerAt,dite_eq_right h]

end LPP.Routes.Plan
