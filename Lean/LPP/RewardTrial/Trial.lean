module

public import LPP.RewardTrial.Control
import Mathlib.Tactic.Ring

/-! # Common fresh weights for two good exteriors, Lemma 8.1 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.RewardTrial
open BlockDensity RewardTubes

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {J : ℕ}
    {U K S : Set Site} {L : Fin J → Set Site} {E D : Fin J → Set ArrayEnv}
    {H : Set ArrayEnv} {c δ : ℝ}


theorem reads_accepts (U : Set Site) (ω : ArrayEnv)
    (hL : ∀ i, L i ⊆ S) (hD : ∀ i, Reads (L i) (D i)) (hH : Reads (S \ K) H) :
    Reads (S ∩ U) (accepts U D H ω) := by
  have hh : Reads S (H ∩ ⋂ i, D i) := (hH.mono sdiff_subset).inter
    (Reads.iInter fun i => (hD i).mono (hL i))
  have ht : accepts U D H ω = test U ω (H ∩ ⋂ i, D i) := by
    ext η
    simp only [accepts,test,mem_ofPred,mem_inter_iff,mem_iInter]
  rw [ht]
  refine ⟨(reads_test U ω hh).1,?_⟩
  intro η η' h
  apply hh.2
  intro z hz
  by_cases hu : z ∈ U
  · simp [splice,hu,h z ⟨hz,hu⟩]
  simp [splice,hu]

/-- Slice conditions read disjoint subsets of the fresh cores K enclosed
in U. H reads only S outside K, so no auxiliary replacement sample is
needed. The probability bound is relative to the core event. -/
theorem trial_bound (hc : 0 < c) (hc' : c ≤ 1) (hδ : 0 < δ)
    (hK : K ⊆ U) (hL : ∀ i, L i ⊆ S)
    (hd : ∀ i j, i ≠ j → Disjoint (L i) (L j))
    (he : ∀ i, Reads (L i ∩ K) (E i))
    (hb : ∀ i, c ≤ (iid μ).real (E i))
    (hD : ∀ i, Reads (L i) (D i)) (hH : Reads (S \ K) H)
    (hp : ∀ i, (iid μ).real (D i)ᶜ ≤ δ^2) (hq : (iid μ).real Hᶜ ≤ δ^2) :
    c^J ≤ (iid μ).real (⋂ i, E i) ∧
    (∀ ω η, splice U (ω,η) ∈ (⋂ i, E i) ↔ η ∈ (⋂ i, E i)) ∧
    ∃ G : Set ArrayEnv, Reads (S \ U) G ∧ (iid μ).real Gᶜ ≤ ((J:ℝ)+1)*δ ∧
      ∀ ω ∈ G, ∀ ω' ∈ G,
        (iid μ).real ((⋂ i, E i) \ (accepts U D H ω ∩ accepts U D H ω')) ≤
          2*((J:ℝ)+1)*δ/c * (iid μ).real (⋂ i, E i) := by
  have hcore : Reads K (⋂ i, E i) := Reads.iInter fun i => (he i).mono inter_subset_right
  have hj := joint_lower hc hd (fun i => (he i).mono inter_subset_left) hb
  refine ⟨hj,hcore.splice_iff hK,good μ U δ D H,reads_good μ U δ hL hD hH,
    exterior_bound hδ U hD hH hp hq,?_⟩
  intro ω hω ω' hω'
  have h₁ := failure_bound hc hc' hd he hb hD hH hω
  have h₂ := failure_bound hc hc' hd he hb hD hH hω'
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_union_le _ _).trans ((add_le_add h₁ h₂).trans_eq (by ring)))
  rintro η ⟨hη,hη'⟩
  by_cases h : η ∈ accepts U D H ω
  · exact .inr ⟨hη,fun h' => hη' ⟨h,h'⟩⟩
  exact .inl ⟨hη,h⟩

end LPP.RewardTrial
