module

public import LPP.RouteScale.Reward
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Combining the exterior tests for all reward intervals and links -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RouteScale
open Layer Reward RewardTubes RewardTrial Routes Priced BlockDensity Targets

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {n : ℕ} {U : Set Site} {δ ε : ℝ} {p : Plan} {zmin L d q A β R F₀ Y m : ℝ}

theorem aggregate {P : ℕ → ArrayEnv → Prop} (h : ∀ j < n, ∃ G : Set ArrayEnv,
    Reads U G ∧ (iid μ).real Gᶜ ≤ δ ∧ ∀ ω ∈ G, P j ω) :
    ∃ V : Set ArrayEnv, Reads U V ∧ (iid μ).real Vᶜ ≤ n*δ ∧
      ∀ ω ∈ V, ∀ j < n, P j ω := by
  choose G hG hfail hp using (fun i : Fin n => h i.val i.isLt)
  refine ⟨⋂ i, G i,Reads.iInter hG,?_,fun ω hω j hj => hp ⟨j,hj⟩ ω (mem_iInter.mp hω _)⟩
  rw [compl_iInter]
  have hsum := (measureReal_biUnion_finset_le Finset.univ (fun i => (G i)ᶜ) (μ := iid μ)).trans
    (Finset.sum_le_card_nsmul _ _ δ fun i _ => hfail i)
  simpa only [Finset.mem_univ,iUnion_true,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul] using hsum

theorem exterior_subset {s t : ℤ} (hs : p.t₀ ≤ s) (ht : t ≤ p.t₀+p.total) :
    layers s t \ U ⊆ layers p.t₀ (p.t₀+p.total) \ U :=
  fun _ ha => ⟨⟨hs.trans_lt ha.1.1,ha.1.2.trans ht⟩,ha.2⟩

theorem reward_exterior (ht : p.Timed) (hs : p.Spatial zmin L)
    (hf : Fresh p U)
    (hr : Tested μ p.τ d q A p.v p.W p.α β ((p.N:ℝ)^(-3:ℝ)) R F₀ Y (1/((p.N:ℝ)+1))
      L δ m) :
    ∃ V : Set ArrayEnv, Reads (layers p.t₀ (p.t₀+p.total) \ U) V ∧
      (iid μ).real Vᶜ ≤ ((p.N:ℝ)+1)*δ ∧ ∀ ω ∈ V, ∀ j ≤ p.N,
      m ≤ (iid μ).real (test U ω (rewards p d q A β R F₀ Y j)) := by
  suffices ∀ j < p.N+1, ∃ G : Set ArrayEnv,
      Reads (layers p.t₀ (p.t₀+p.total) \ U) G ∧ (iid μ).real Gᶜ ≤ δ ∧
      ∀ ω ∈ G, m ≤ (iid μ).real (test U ω (rewards p d q A β R F₀ Y j)) by
    simpa only [Nat.cast_add,Nat.cast_one,Nat.lt_succ_iff] using aggregate
      (P:=fun j ω => m ≤ (iid μ).real (test U ω (rewards p d q A β R F₀ Y j))) this
  intro j hj
  have hj' := Nat.le_of_lt_succ hj
  have habs (σ : ℝ) (hσ : |σ| = 1) : |σ*p.z j| ≤ L :=
    (hs.abs_center hσ j).le.trans (hs.z_max hj')
  have hsep : 4*p.α < |(-1)*p.z j-1*p.z j| := by
    have ha := hs.separation (σ:=1) (abs_one) j
    rw [abs_sub_comm]
    exact lt_of_le_of_lt (by linarith only [hs.alpha_le,hs.radius]) ha
  obtain ⟨W,hW,hf',hh⟩ := hr (p.start j) p.c _ _ (habs (-1) (by simp))
    (habs 1 abs_one) (.inr hsep) U (hf.1 j hj')
  obtain ⟨h₁,h₂⟩ := ht.reward_bounds hj'
  refine ⟨W,hW.mono (exterior_subset h₁ h₂),hf',?_⟩
  intro ω hω
  exact (hh ω hω ω hω).trans (measureReal_mono fun _ h => h.1)

end LPP.RouteScale
