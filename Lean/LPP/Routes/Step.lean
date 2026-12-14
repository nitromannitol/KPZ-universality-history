module

public import LPP.Routes.Couple
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A nearly constant connection perturbs the optimum by at most its error -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Routes.Plan
open LocalKernel Layer Priced BlockDensity Connection

variable {p : Plan} {σ d q zmin L y e F ξ : ℝ} {P Q : ℤ → ℝ} {j n : ℕ} {ω : ArrayEnv}

theorem priced_close {U : Side} {s t : ℤ} {X : Prices}
    (h : U.Restricted s t d q F ξ y ω) (hl : U.Lists X) :
    Reach X s t U.tube ∧ |value X s t U.tube d q ω - (X.m + y)| ≤ ξ*F := by
  obtain ⟨l,hl',r,hr',he⟩ := X.m_attained
  obtain ⟨π,hπ,hπ',_⟩ := h l (hl.1 hl') r (hl.2 hr')
  have hr : Reach X s t U.tube := ⟨l,hl',r,hr',π,hπ⟩
  refine ⟨hr,abs_le.mpr ⟨?_,?_⟩⟩
  · linarith only [he,le_value d q ω hl' hr' hπ,(abs_le.mp hπ').1]
  rw [sub_le_iff_le_add]
  apply value_le hr
  intro i hi k hk τ hτ
  obtain ⟨γ,_,hγ,hmax⟩ := h i (hl.1 hi) k (hl.2 hk)
  linarith only [(abs_le.mp hγ).2,hmax τ hτ,X.price_le_m hi hk]

/-- Peeling off one reward and its incoming connection. -/
theorem step_close (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1)
    (hj : j < p.N) (hl : Reach (p.tickets σ P Q 0 j) (p.start 0) (p.stop j) (p.route σ))
    (ho : p.Open σ (j+1)) (h : (p.side σ j).Restricted (p.stop j) (p.start (j+1)) d q F ξ y ω) :
    Reach (p.tickets σ P Q 0 (j+1)) (p.start 0) (p.stop (j+1)) (p.route σ) ∧
    |p.part σ P Q d q ω 0 (j+1) -
      (p.part σ P Q d q ω 0 j + p.part σ P Q d q ω (j+1) (j+1) + y)| ≤ ξ*F := by
  have hd := ready ht hs hσ hj hl ho
  obtain ⟨hr,hb⟩ := priced_close h (hd.lists d q ω)
  obtain ⟨hv,hv'⟩ := hd.value_eq ht hs hσ hj d q ω ω (fun _ _ => rfl) hr
  rw [hd.m_eq ht hs hj d q ω hl (reach_reward ht hs hσ P Q hj ho)] at hb
  rw [hv']
  exact ⟨hv,hb⟩

theorem prefix_close (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1)
    (ho : ∀ j ≤ p.N, p.Open σ j) (P Q : ℤ → ℝ) (hn : n ≤ p.N)
    (h : p.Targets σ d q y e ω n) :
    Reach (p.tickets σ P Q 0 n) (p.start 0) (p.stop n) (p.route σ) ∧
    |p.part σ P Q d q ω 0 n -
      ((∑ j ∈ Finset.range (n+1), p.part σ P Q d q ω j j) + n*y)| ≤ n*e := by
  induction n with
  | zero =>
    exact ⟨reach_reward ht hs hσ P Q hn (ho _ hn),by simp⟩
  | succ n ih =>
    obtain ⟨hl,hb⟩ := ih (Nat.le_of_succ_le hn) (fun j hj => h j (Nat.lt_succ_of_lt hj))
    obtain ⟨F,ξ,he,hg⟩ := h n (Nat.lt_succ_self _)
    obtain ⟨hr,hb'⟩ := step_close ht hs hσ hn hl (ho _ hn) hg
    refine ⟨hr,?_⟩
    rw [Finset.sum_range_succ,Nat.cast_succ]
    refine le_trans (abs_sub_le _ (p.part σ P Q d q ω 0 n +
      p.part σ P Q d q ω (n+1) (n+1) + y) _) ?_
    rw [show p.part σ P Q d q ω 0 n + p.part σ P Q d q ω (n+1) (n+1) + y -
      ((∑ j ∈ Finset.range (n+1), p.part σ P Q d q ω j j) +
        p.part σ P Q d q ω (n+1) (n+1) + ((n:ℝ)+1)*y) =
      p.part σ P Q d q ω 0 n - ((∑ j ∈ Finset.range (n+1), p.part σ P Q d q ω j j) + n*y)
        from by ring]
    linarith only [hb,hb',he]

theorem V_close (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1)
    (ho : ∀ j ≤ p.N, p.Open σ j) (P Q : ℤ → ℝ) (h : p.Targets σ d q y e ω p.N) :
    p.Whole σ ∧ |p.V σ P Q d q ω - (p.V0 σ P Q d q ω + p.N*y)| ≤ p.N*e := by
  obtain ⟨⟨_,_,_,_,π,hπ⟩,hb⟩ := prefix_close ht hs hσ ho P Q le_rfl h
  exact ⟨⟨_,_,π,layer_site ..,layer_site ..,hπ⟩,hb⟩

end LPP.Routes.Plan
