module

public import LPP.Routes.Values
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Removing both endpoint prices in the formal optimization, p. 108 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Routes.Plan
open LocalKernel Layer RewardTubes Priced BlockDensity

variable {p : Plan} {σ zmin L A B : ℝ} {P Q : ℤ → ℝ} {j : ℕ}

theorem part_free (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1)
    (hj : j ≤ p.N) (ho : p.Open σ j) (d q : ℝ) (ω : ArrayEnv) (hA : 0 < A)
    (hP : ∀ i, site i (p.start 0) ∈ p.reward σ 0 → |P i| ≤ B*A)
    (hQ : ∀ i, site i (p.stop p.N) ∈ p.reward σ p.N → |Q i| ≤ B*A) :
    |p.part σ P Q d q ω j j/A -
      freeMax (p.start j) (p.stop j) d q A p.v (p.rewardOrigin σ j) p.W p.α ω| ≤
      (if j = 0 then B else 0) + (if j = p.N then B else 0) := by
  let X := p.tickets σ P Q j j
  let S := p.reward σ j
  let C := (if j = 0 then B else 0) + (if j = p.N then B else 0)
  have hp {i k : ℤ} {π : Path (site i (p.start j)) (site k (p.stop j))}
      (hπ : Stays S π) : |X.P i + X.Q k| ≤ C*A := by
    unfold C
    rw [add_mul]
    refine (abs_add_le ..).trans (add_le_add ?_ ?_)
    · by_cases hj₀ : j = 0
      · subst j
        simpa only [X,tickets,↓reduceIte] using hP i (hπ π.visits_start)
      simp [X,tickets,hj₀]
    by_cases hjN : j = p.N
    · subst j
      simpa only [X,tickets,↓reduceIte] using hQ k (hπ π.visits_end)
    simp [X,tickets,hjN]
  let Y := freePrices (p.start j) (p.stop j) p.v (p.rewardOrigin σ j) p.W p.α
  have hreach := reach_reward ht hs hσ P Q hj ho
  obtain ⟨i,hi,k,hk,π,hπ,hv⟩ := hreach.attained d q ω
  have hπ' := (follows_reward (π := π) ht hs hσ hj (layer_site ..) (layer_site ..)).mp hπ
  have hy : Reach Y (p.start j) (p.stop j) S := ⟨i,hi,k,hk,π,hπ'⟩
  obtain ⟨l,hl,r,hr,τ,hτ,hv'⟩ := hy.attained d q ω
  have hτ' := (follows_reward (π := τ) ht hs hσ hj (layer_site ..) (layer_site ..)).mpr hτ
  change |value X _ _ _ d q ω/A - value Y _ _ S d q ω/A| ≤ C
  rw [← sub_div,abs_div,abs_of_pos hA,div_le_iff₀ hA,abs_le]
  have hx := le_value (X := X) d q ω hl hr hτ'
  have hy' := le_value (X := Y) d q ω hi hk hπ'
  change value Y _ _ S d q ω = (0:ℝ) + τ.centeredArrival ω d q + 0 at hv'
  change (0:ℝ) + π.centeredArrival ω d q + 0 ≤ value Y _ _ S d q ω at hy'
  exact ⟨by linarith only [hv',hx,(abs_le.mp (hp hτ)).1],
    by linarith only [hv,hy',(abs_le.mp (hp hπ')).2]⟩

theorem V0_close (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1)
    (ho : ∀ j ≤ p.N, p.Open σ j) (d q : ℝ) (ω : ArrayEnv) (hA : 0 < A)
    (hP : ∀ i, site i (p.start 0) ∈ p.reward σ 0 → |P i| ≤ B*A)
    (hQ : ∀ i, site i (p.stop p.N) ∈ p.reward σ p.N → |Q i| ≤ B*A) :
    |p.V0 σ P Q d q ω/A - ∑ j ∈ Finset.range (p.N+1),
      freeMax (p.start j) (p.stop j) d q A p.v (p.rewardOrigin σ j) p.W p.α ω| ≤ 2*B := by
  rw [V0,Finset.sum_div,← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs ..).trans ((Finset.sum_le_sum (fun j hj =>
    part_free ht hs hσ (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
      (ho j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))) d q ω hA hP hQ)).trans ?_)
  simp [Finset.sum_add_distrib,two_mul]

end LPP.Routes.Plan
