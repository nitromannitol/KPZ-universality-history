module

public import LPP.ShortProduct.Independent
public import LPP.Layer.UniformCounted

/-! # The two-array tests on successive intervals use disjoint sites, p. 101 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.ShortProduct
open BlockDensity Alternation Layer ShortSegments Deficit

variable {d q F v c u R ε δ : ℝ} {s H : ℤ} {M : ℕ}

private theorem near_congr {ω η : ArrayEnv} {i j : ℤ}
    (he : ∀ z : Site, layer z ∈ Ioc s (s+H) → ω z = η z)
    (π : Path (site i s) (site j (s+H))) :
    Near ω d q F ε π ↔ Near η d q F ε π := by
  have hh (τ : Path (site i s) (site j (s+H))) :
      τ.centeredArrival ω d q = τ.centeredArrival η d q := by
    rw [Path.centeredArrival,Path.centeredArrival,arrival_sum,arrival_sum]
    congr 2
    refine Finset.sum_congr rfl fun r hr => he _ ?_
    simpa only [layer_site,mem_Ioc,Finset.mem_Ioc] using hr
  unfold Near
  rw [hh π,K_congr π.le hh]

theorem reads_shortHit (s H : ℤ) (d q F v c u R ε δ : ℝ) :
    Reads {z : Site | layer z ∈ Ioc s (s+H)} (shortHit s H d q F v c u R ε δ) := by
  intro ω η he hf
  constructor
  · rintro ⟨i,j,k,l,π,τ,h₁,h₂,h₃,h₄,hπ,hτ,h⟩
    exact ⟨i,j,k,l,π,τ,h₁,h₂,h₃,h₄,(near_congr he π).mp hπ,(near_congr hf τ).mp hτ,h⟩
  rintro ⟨i,j,k,l,π,τ,h₁,h₂,h₃,h₄,hπ,hτ,h⟩
  exact ⟨i,j,k,l,π,τ,h₁,h₂,h₃,h₄,(near_congr he π).mpr hπ,(near_congr hf τ).mpr hτ,h⟩

def band (H : ℤ) (i : Fin M) : Set Site :=
  {z | layer z ∈ Ioc (cutTime 0 H i.val) (cutTime 0 H i.val + H)}

theorem band_disjoint (hH : 0 < H) {i j : Fin M} (h : i ≠ j) :
    Disjoint (band H i) (band H j) := by
  have hsep {i j : Fin M} (hij : i < j) : Disjoint (band H i) (band H j) := by
    have hle := cutTime_mono 0 hH (show i.val+1 ≤ j.val from hij)
    rw [cutTime_succ] at hle
    exact Set.disjoint_left.mpr fun z hi hj => hj.1.not_ge (hi.2.trans hle)
  rcases lt_or_gt_of_ne h with h|h
  · exact hsep h
  exact (hsep h).symm

/-- An arbitrary collection of the prescribed short-interval events
has product probability. -/
theorem band_product (μ : Measure ℝ) [IsProbabilityMeasure μ] (hH : 0 < H)
    {E : Fin M → Set (ArrayEnv × ArrayEnv)}
    (he : ∀ i, MeasurableSet (E i)) (hr : ∀ i, Reads (band H i) (E i))
    (S : Finset (Fin M)) :
    ((iid μ).prod (iid μ)).real {w | ∀ i ∈ S, w ∈ E i} =
      ∏ i ∈ S, ((iid μ).prod (iid μ)).real (E i) := by
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i S hi ih =>
    have hh : {w | ∀ j ∈ insert i S, w ∈ E j} = E i ∩ {w | ∀ j ∈ S, w ∈ E j} := by
      ext w
      simp
    rw [hh,Finset.prod_insert hi,← ih]
    refine pair_inter μ (T := ⋃ j ∈ S, band H j) ?_ (he i) ?_ (hr i) ?_
    · refine Set.disjoint_left.mpr fun z hzi hzs => ?_
      obtain ⟨j,hj,hzj⟩ := Set.mem_iUnion₂.mp hzs
      exact Set.disjoint_left.mp (band_disjoint hH (show i ≠ j by rintro rfl; contradiction)) hzi hzj
    · simp only [ofPred_forall]
      exact MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ => he j
    intro ω η h₁ h₂
    exact forall_congr' fun j => forall_congr' fun hj => hr j ω η
      (fun z hz => h₁ z (Set.mem_iUnion₂.mpr ⟨j,hj,hz⟩))
      (fun z hz => h₂ z (Set.mem_iUnion₂.mpr ⟨j,hj,hz⟩))

end LPP.ShortProduct
