module

public import LPP.ThreeBrownian.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Pairing contributions at the first open detection time -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {F : Ω → ℝ} {ι : Type*}

theorem mean_preserved {Ω' : Type*} [MeasurableSpace Ω'] {Q : Measure Ω'}
    {f : Ω' → Ω} (hf : MeasurePreserving f Q P) (hF : Integrable F P) :
    (∫ w, F (f w) ∂Q) = ∫ w,F w ∂P := by
  have hm := hF.aestronglyMeasurable
  rw [← hf.map_eq] at hm
  rw [← integral_map hf.measurable.aemeasurable hm,hf.map_eq]

theorem pair_integral {B : Set Ω} (hB : MeasurableSet B) {f : Ω → Ω}
    (hf : MeasurePreserving f P P) (he : f ⁻¹' B = B) (hF : Integrable F P)
    (hp : ∀ w ∈ B, 0 ≤ F w + F (f w)) : 0 ≤ ∫ w in B, F w ∂P := by
  have hh := hf.restrict_preimage hB
  rw [he] at hh
  have hi : Integrable F (P.restrict B) := hF.integrableOn
  have hj : Integrable (fun w => F (f w)) (P.restrict B) :=
    hh.integrable_comp_of_integrable hi
  have hn : 0 ≤ ∫ w in B, F w + F (f w) ∂P :=
    integral_nonneg_of_ae ((ae_restrict_mem hB).mono hp)
  rw [integral_add hi hj,mean_preserved hh hi] at hn
  linarith

theorem finite_pairing (E : ι → Set Ω) (t : ι → ℝ) (T : ι → Ω → Ω)
    (hm : ∀ i, MeasurableSet (E i)) (hT : ∀ i, MeasurePreserving (T i) P P)
    (he : ∀ i j, t j ≤ t i → ∀ w, T i w ∈ E j ↔ w ∈ E j)
    (hF : Integrable F P) (hp : ∀ i, ∀ w ∈ E i, 0 ≤ F w + F (T i w)) (s : Finset ι) :
    0 ≤ ∫ w in ⋃ i ∈ s,E i, F w ∂P := by
  classical
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with rfl|hs
    · simp
    obtain ⟨i,hi,hmax⟩ := s.exists_max_image t hs
    let A := ⋃ j ∈ s.erase i, E j
    have ha : MeasurableSet A := Finset.measurableSet_biUnion _ fun j _ => hm j
    have hu : (⋃ j ∈ s,E j) = A ∪ (E i \ A) := by
      have h : (⋃ j ∈ s,E j) = E i ∪ A := by
        conv_lhs => rw [← Finset.insert_erase hi]
        ext w
        simp only [A,mem_iUnion,Finset.mem_insert,mem_union]
        constructor
        · rintro ⟨j,(rfl|hj),hw⟩
          · exact Or.inl hw
          · exact Or.inr ⟨j,hj,hw⟩
        · rintro (hw|⟨j,hj,hw⟩)
          · exact ⟨i,Or.inl rfl,hw⟩
          · exact ⟨j,Or.inr hj,hw⟩
      rw [h]
      exact Set.ext fun w => by simp only [mem_union,Set.mem_sdiff]; tauto
    have hA : ∀ w, T i w ∈ A ↔ w ∈ A := by
      intro w
      simp only [A,mem_iUnion]
      exact exists_congr fun j => exists_congr fun hj =>
        he i j (hmax j (Finset.mem_of_mem_erase hj)) w
    have heq : T i ⁻¹' (E i \ A) = E i \ A := by
      ext w
      simp only [mem_preimage,Set.mem_sdiff,hA,he i i le_rfl]
    rw [hu,setIntegral_union (by exact disjoint_sdiff_self_right) ((hm i).diff ha)
      hF.integrableOn hF.integrableOn]
    exact add_nonneg (ih _ (Finset.erase_ssubset hi))
      (pair_integral ((hm i).diff ha) (hT i) heq hF (fun w hw => hp i w hw.1))

variable [TopologicalSpace Ω] [SecondCountableTopology Ω]
  [OpensMeasurableSpace Ω]

theorem open_pairing (E : ι → Set Ω) (t : ι → ℝ) (T : ι → Ω → Ω)
    (ho : ∀ i, IsOpen (E i)) (hT : ∀ i, MeasurePreserving (T i) P P)
    (he : ∀ i j, t j ≤ t i → ∀ w, T i w ∈ E j ↔ w ∈ E j)
    (hF : Integrable F P) (hp : ∀ i, ∀ w ∈ E i, 0 ≤ F w + F (T i w))
    (hn : ∀ w, (∀ i, w ∉ E i) → 0 ≤ F w) : 0 ≤ ∫ w,F w ∂P := by
  classical
  obtain ⟨J,hc,hj⟩ := TopologicalSpace.isOpen_iUnion_countable E ho
  have := hc.to_subtype
  let G : Finset J → Set Ω := fun s => ⋃ i ∈ s.image Subtype.val,E i
  have hm : Monotone G := by
    intro s u hsu w hw
    obtain ⟨i,hi,h⟩ := mem_iUnion₂.mp hw
    exact mem_iUnion₂.mpr ⟨i,Finset.image_mono _ hsu hi,h⟩
  have hg : ∀ s, MeasurableSet (G s) := fun s =>
    Finset.measurableSet_biUnion _ fun i _ => (ho i).measurableSet
  have hu : (⋃ i, E i) ⊆ ⋃ s,G s := by
    rw [← hj]
    intro w hw
    obtain ⟨i,hi,h⟩ := mem_iUnion₂.mp hw
    exact mem_iUnion.mpr ⟨{⟨i,hi⟩},mem_iUnion₂.mpr ⟨i,by simp,h⟩⟩
  have hg' := MeasurableSet.iUnion hg
  rw [← integral_add_compl hg' hF]
  refine add_nonneg (ge_of_tendsto (tendsto_setIntegral_of_monotone hg hm hF.integrableOn)
    (.of_forall fun _ => finite_pairing E t T (fun i => (ho i).measurableSet) hT he hF hp _)) ?_
  exact integral_nonneg_of_ae ((ae_restrict_mem hg'.compl).mono fun w hw =>
    hn w fun i hi => hw (hu (mem_iUnion.mpr ⟨i,hi⟩)))

end LPP.ThreeBrownian

