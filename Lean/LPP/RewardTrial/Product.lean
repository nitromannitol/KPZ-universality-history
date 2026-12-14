module

public import LPP.RewardTrial.Exterior

/-! # Intersecting the core conditions of the slices, pp. 104–105 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.RewardTrial
open BlockDensity RewardTubes

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {J : ℕ}
    {U K S : Set Site} {L : Fin J → Set Site} {E : Fin J → Set ArrayEnv}
    {D H : Set ArrayEnv} {c δ : ℝ}

theorem reads_biInter (he : ∀ i, Reads (L i) (E i)) (Z : Finset (Fin J)) :
    Reads (⋃ i ∈ Z, L i) (⋂ i ∈ Z, E i) := by
    refine ⟨MeasurableSet.iInter (fun i => MeasurableSet.iInter fun _ => (he i).1),?_⟩
    intro ω η h
    simp only [mem_iInter]
    exact forall_congr' fun i => forall_congr' fun hi =>
      (he i).2 ω η (fun z hz => h z (mem_iUnion₂.mpr ⟨i,hi,hz⟩))

theorem disjoint_rest (hd : ∀ i j, i ≠ j → Disjoint (L i) (L j))
    {i : Fin J} {Z : Finset (Fin J)} (hi : i ∉ Z) :
    Disjoint (L i) (⋃ j ∈ Z, L j) := by
  refine Set.disjoint_left.mpr fun z hz hv => ?_
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp hv
  exact Set.disjoint_left.mp (hd i j (fun h => hi (h.symm ▸ hj))) hz hj'

theorem joint_product (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hd : ∀ i j, i ≠ j → Disjoint (L i) (L j))
    (he : ∀ i, Reads (L i) (E i)) (Z : Finset (Fin J)) :
    (iid μ).real (⋂ i ∈ Z, E i) = ∏ i ∈ Z, (iid μ).real (E i) := by
  induction Z using Finset.induction_on with
  | empty => simp
  | @insert i Z hi ih =>
    rw [Finset.set_biInter_insert,Finset.prod_insert hi,← ih]
    exact Reads.inter_real μ (he i) (reads_biInter he Z) (disjoint_rest hd hi)

theorem joint_lower (hc : 0 < c)
    (hd : ∀ i j, i ≠ j → Disjoint (L i) (L j))
    (he : ∀ i, Reads (L i) (E i)) (hb : ∀ i, c ≤ (iid μ).real (E i)) :
    c^J ≤ (iid μ).real (⋂ i, E i) := by
  have h := joint_product μ hd he Finset.univ
  have hp := Finset.prod_le_prod₀ (s := Finset.univ)
    (fun _ _ => hc.le) (fun i _ => hb i)
  simpa using hp.trans_eq h.symm

/-- The loss of conditioning can be charged to just the core test of
the affected slice. All the other factors cancel. -/
theorem slice_failure (hc : 0 < c)
    (hd : ∀ i j, i ≠ j → Disjoint (L i) (L j))
    (he : ∀ i, Reads (L i) (E i)) (hb : ∀ i, c ≤ (iid μ).real (E i))
    {i : Fin J} (hD : Reads (L i) D) (hp : (iid μ).real D ≤ δ) :
    (iid μ).real ((⋂ j, E j) ∩ D) ≤ δ/c * (iid μ).real (⋂ j, E j) := by
  let Z := Finset.univ.erase i
  let V := ⋂ j ∈ Z, E j
  have hi : i ∉ Z := Finset.notMem_erase _ _
  have hrest := reads_biInter he Z
  have hs := disjoint_rest hd hi
  have hh : (⋂ j, E j) = E i ∩ V := by
    rw [show V = (⋂ j ∈ Z, E j) from rfl,← Finset.set_biInter_insert]
    simp [Z]
  rw [hh]
  refine le_trans (measureReal_mono (s₂ := D ∩ V) (fun _ h => ⟨h.2,h.1.2⟩)
    (measure_ne_top _ _)) ?_
  rw [Reads.inter_real μ hD hrest hs,Reads.inter_real μ (he i) hrest hs,← mul_assoc]
  refine mul_le_mul_of_nonneg_right ?_ measureReal_nonneg
  have hδ : 0 ≤ δ := measureReal_nonneg.trans hp
  exact hp.trans ((div_mul_cancel₀ _ hc.ne').symm.le.trans
    (mul_le_mul_of_nonneg_left (hb i) (div_nonneg hδ hc.le)))

/-- For failures outside the cores there is no loss of conditioning. -/
theorem external_failure (hc : 0 < c) (hc' : c ≤ 1)
    (he : Reads K H) (hD : Reads (S \ K) D) (hp : (iid μ).real D ≤ δ) :
    (iid μ).real (H ∩ D) ≤ δ/c * (iid μ).real H := by
  rw [Reads.inter_real μ he hD (Set.disjoint_left.mpr fun _ hz h => h.2 hz),mul_comm]
  have hδ : 0 ≤ δ := measureReal_nonneg.trans hp
  exact mul_le_mul_of_nonneg_right (hp.trans (le_div_self hδ hc hc')) measureReal_nonneg

end LPP.RewardTrial
