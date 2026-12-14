module

public import LPP.RewardTrial.Trial
public import LPP.Deficit.ListBasic
public import LPP.Priced.StripBasic

/-! # Instantiation on the consecutive slices of a reward interval -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.RewardTrial
open BlockDensity RewardTubes Deficit Priced

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {J : ℕ}
    {U K : Set Site} {E D : Fin J → Set ArrayEnv}
    {H : Set ArrayEnv} {c δ : ℝ} {s h : ℤ}

/-- Here K may be the union of the core tubes over all layers.
Only its counted part must be fresh. -/
theorem slice_trial (hh : 0 < h) (hc : 0 < c) (hc' : c ≤ 1) (hδ : 0 < δ)
    (hK : K ∩ layers s (cutTime s h J) ⊆ U)
    (he : ∀ i : Fin J, Reads (K ∩ layers (cutTime s h i.val) (cutTime s h (i.val+1))) (E i))
    (hb : ∀ i, c ≤ (iid μ).real (E i))
    (hD : ∀ i : Fin J, Reads (layers (cutTime s h i.val) (cutTime s h (i.val+1))) (D i))
    (hH : Reads (Kᶜ ∩ layers s (cutTime s h J)) H)
    (hp : ∀ i, (iid μ).real (D i)ᶜ ≤ δ^2) (hq : (iid μ).real Hᶜ ≤ δ^2) :
    c^J ≤ (iid μ).real (⋂ i, E i) ∧
    (∀ ω η, splice U (ω,η) ∈ (⋂ i, E i) ↔ η ∈ (⋂ i, E i)) ∧
    ∃ G : Set ArrayEnv, Reads (layers s (cutTime s h J) \ U) G ∧
      (iid μ).real Gᶜ ≤ ((J:ℝ)+1)*δ ∧ ∀ ω ∈ G, ∀ ω' ∈ G,
        (iid μ).real ((⋂ i, E i) \ (accepts U D H ω ∩ accepts U D H ω')) ≤
          2*((J:ℝ)+1)*δ/c * (iid μ).real (⋂ i, E i) := by
  let L (i : Fin J) := layers (cutTime s h i.val) (cutTime s h (i.val+1))
  have hm := cutTime_mono s hh
  have hl (i : Fin J) : L i ⊆ layers s (cutTime s h J) := by
    intro z hz
    have h₀ : s ≤ cutTime s h i.val := by
      simpa only [cutTime_zero] using hm (Nat.zero_le i.val)
    exact ⟨h₀.trans_lt hz.1,hz.2.trans (hm i.isLt)⟩
  have hd {i j : Fin J} (hij : i < j) : Disjoint (L i) (L j) :=
    Set.disjoint_left.mpr fun _ hi hj =>
      hj.1.not_ge (hi.2.trans (hm (show i.val+1 ≤ j.val from hij)))
  refine trial_bound hc hc' hδ hK hl ?_ ?_ hb hD ?_ hp hq
  · intro i j hne
    exact (lt_or_gt_of_ne hne).elim (fun hlt => hd hlt) fun hlt => (hd hlt).symm
  · intro i
    exact (he i).mono fun _ hz => ⟨hz.2,hz.1,hl i hz.2⟩
  exact hH.mono fun _ hz => ⟨hz.2,fun h => hz.1 h.1⟩

end LPP.RewardTrial
