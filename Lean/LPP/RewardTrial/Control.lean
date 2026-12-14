module

public import LPP.RewardTrial.Product
import Mathlib.Tactic.Ring

/-! # Simultaneous exterior and fresh estimates, pp. 104–105 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.RewardTrial
open BlockDensity RewardTubes

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {J : ℕ}
    {U K S : Set Site} {L : Fin J → Set Site} {E D : Fin J → Set ArrayEnv}
    {H : Set ArrayEnv} {c δ : ℝ}

/-- All J slice tests and the one test away from every core pass in
the spliced environment. -/
def accepts (U : Set Site) (D : Fin J → Set ArrayEnv) (H : Set ArrayEnv)
    (ω : ArrayEnv) : Set ArrayEnv :=
  {η | splice U (ω,η) ∈ H ∧ ∀ i, splice U (ω,η) ∈ D i}

def good (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site) (δ : ℝ)
    (D : Fin J → Set ArrayEnv) (H : Set ArrayEnv) : Set ArrayEnv :=
  tolerable μ U δ H ∩ ⋂ i, tolerable μ U δ (D i)

theorem reads_good (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site) (δ : ℝ)
    (hL : ∀ i, L i ⊆ S) (hD : ∀ i, Reads (L i) (D i)) (hH : Reads (S \ K) H) :
    Reads (S \ U) (good μ U δ D H) :=
  (reads_tolerable μ U δ (hH.mono sdiff_subset)).inter
    (Reads.iInter fun i => reads_tolerable μ U δ ((hD i).mono (hL i)))

theorem union_control (hd : ∀ i, (iid μ).real (D i) ≤ δ) (hh : (iid μ).real H ≤ δ) :
    (iid μ).real (H ∪ ⋃ i, D i) ≤ ((J:ℝ)+1)*δ := by
  have h := (measureReal_biUnion_finset_le Finset.univ D (μ := iid μ)).trans
    (Finset.sum_le_card_nsmul _ _ δ fun i _ => hd i)
  have h' : (iid μ).real (⋃ i, D i) ≤ J*δ := by simpa only [Finset.mem_univ,
    iUnion_true,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] using h
  exact (measureReal_union_le ..).trans ((add_le_add hh h').trans_eq (by ring))

theorem exterior_bound (hδ : 0 < δ) (U : Set Site)
    (hD : ∀ i, Reads (L i) (D i)) (hH : Reads S H)
    (hp : ∀ i, (iid μ).real (D i)ᶜ ≤ δ^2) (hq : (iid μ).real Hᶜ ≤ δ^2) :
    (iid μ).real (good μ U δ D H)ᶜ ≤ ((J:ℝ)+1)*δ := by
  rw [good,compl_inter,compl_iInter]
  exact union_control (fun i => exterior_failure hδ U (hD i) (hp i))
    (exterior_failure hδ U hH hq)

theorem failure_bound (hc : 0 < c) (hc' : c ≤ 1)
    (hd : ∀ i j, i ≠ j → Disjoint (L i) (L j))
    (he : ∀ i, Reads (L i ∩ K) (E i))
    (hb : ∀ i, c ≤ (iid μ).real (E i))
    (hD : ∀ i, Reads (L i) (D i)) (hH : Reads (S \ K) H)
    {ω : ArrayEnv} (hω : ω ∈ good μ U δ D H) :
    (iid μ).real ((⋂ i, E i) \ accepts U D H ω) ≤
      ((J:ℝ)+1)*(δ/c * (iid μ).real (⋂ i, E i)) := by
  let C := ⋂ i, E i
  have h₁ (i : Fin J) : (iid μ).real (C ∩ test U ω (D i)ᶜ) ≤ δ/c*(iid μ).real C :=
    slice_failure hc hd (fun j => (he j).mono inter_subset_left) hb
      (reads_test_failure U ω (hD i)) (mem_iInter.mp hω.2 i)
  have h₂ : (iid μ).real (C ∩ test U ω Hᶜ) ≤ δ/c*(iid μ).real C :=
    external_failure hc hc' (Reads.iInter fun i => (he i).mono inter_subset_right)
      (reads_test_failure U ω hH) hω.1
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (union_control h₁ h₂)
  rintro η ⟨hη,hbad⟩
  by_cases hh : splice U (ω,η) ∈ H
  · have h : ¬ ∀ i, splice U (ω,η) ∈ D i := fun hh' => hbad ⟨hh,hh'⟩
    obtain ⟨i,hi⟩ := not_forall.mp h
    exact .inr (mem_iUnion.mpr ⟨i,hη,hi⟩)
  exact .inl ⟨hη,hh⟩

end LPP.RewardTrial
