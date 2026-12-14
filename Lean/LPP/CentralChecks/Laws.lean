module

public import LPP.CentralChecks.Single
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Lifting bad-level frequency bounds to the two report experiments -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.CentralChecks
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open ReportAges Reports ReportLaw BoundaryData
open BoundaryTest (grid)
open Profile (Realization)
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b₀ γ₀ C B η ε L ℓ K : ℝ}
    {J l : ℕ → ℕ} {D : ℕ → ℝ} {i k n : ℕ} {g u : Grid} {c : Cell} {σ : State}

open InnerBox CommonPrefix RewardTrial BoxChecks

variable {G : ℕ → Grid} {S : Finset ℕ} {E : ℕ → Cell → Set ArrayEnv}
    {v ρ R C₀ C₁ α : ℝ} {o : Source} {w : Raw} {q : Plan} {ω : ArrayEnv}

theorem Local.cost (h : Local G E) (hμ : ConditionB μ) (r : Realization μ v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hu : u.Valid) (ht : 16*u.T ≤ n)
    (hg : ∀ i ∈ S, (G i).Valid ∧ 128*(G i).T ≤ (n:ℤ))
    (hf : Rare μ r.ν u n k K 10 (levelFailure μ G S (1/1000) ε E)) (ℓ : ℝ) :
    BoxChecks.cost μ r.ν u n k K ℓ (adverse G (-startAge n K) (accept μ G E) S ε)
      (4*(n:ℝ)^(-(10:ℝ))) := by
  let := truncated_finite hμ r u n k K
  constructor
  · refine le_trans (measureReal_mono ?_) hf.1
    rintro s ⟨hflag,hbad⟩
    obtain ⟨o,hm,ho⟩ := not_not.mp hflag
    exact ⟨o,hm,ho,by
      by_contra he
      exact h.most hn hK hu ht ho hg
        (by intro i _ c; rw [observe_kept hm ho]; exact ⟨rfl,rfl⟩) he hbad⟩
  refine le_trans ?_ hf.2
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [ae_truncated μ r.ν u n k K] with a ha hbad
  by_contra he
  exact h.most hn hK hu ht ha.1 hg (fun _ _ => ⟨rfl,rfl⟩) he hbad

variable {V W : ℕ → Set Report} {ξ A B' : ℝ}

theorem count_inter {t : ℤ} (h : w ∈ adverse G t (fun i => V i ∩ W i) S (ε+ξ)) :
    w ∈ adverse G t V S ε ∪ adverse G t W S ξ := by
  by_contra hh
  obtain ⟨h₁,h₂⟩ := not_or.mp hh
  let bad (E : ℕ → Set Report) := S.filter fun i => observe t (G i) w ∉ E i
  have hs : bad (fun i => V i ∩ W i) ⊆ bad V ∪ bad W := by
    intro i hi
    simp only [bad,Finset.mem_union,Finset.mem_filter,mem_inter_iff] at hi ⊢
    tauto
  have h₃ : ((bad (fun i => V i ∩ W i)).card:ℝ) ≤ (bad V).card+(bad W).card := by
    exact_mod_cast (Finset.card_le_card hs).trans (Finset.card_union_le ..)
  have h₄ : ((bad V).card:ℝ) ≤ ε*S.card := le_of_not_gt h₁
  have h₅ : ((bad W).card:ℝ) ≤ ξ*S.card := le_of_not_gt h₂
  exact not_le.mpr h (h₃.trans ((add_le_add h₄ h₅).trans_eq (add_mul ..).symm))

theorem combine (hμ : ConditionB μ) (r : Realization μ v)
    (hv : cost μ r.ν u n k K ℓ (adverse G (-startAge n K) V S ε) A)
    (hw : cost μ r.ν u n k K ℓ (adverse G (-startAge n K) W S ξ) B') :
    cost μ r.ν u n k K ℓ (adverse G (-startAge n K) (fun i => V i ∩ W i) S (ε+ξ)) (A+B') := by
  let := truncated_finite hμ r u n k K
  constructor
  · refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add hv.1 hw.1))
    refine measureReal_mono ?_
    rintro s ⟨hs,h⟩
    rcases count_inter h with h|h
    · exact Or.inl ⟨hs,h⟩
    exact Or.inr ⟨hs,h⟩
  refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add hv.2 hw.2))
  exact measureReal_mono (fun _ h => count_inter h)

end LPP.CentralChecks
