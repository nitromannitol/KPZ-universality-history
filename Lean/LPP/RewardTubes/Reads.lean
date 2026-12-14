module

public import LPP.RewardTubes.Free
public import LPP.Growth.BoostIndependent

/-! # Restricting reward-tube tests to their counted sites -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel

/-- A measurable test that reads only the weights in S. -/
def Reads (S : Set Site) (E : Set ArrayEnv) : Prop :=
  MeasurableSet E ∧ ∀ ω η, (∀ a ∈ S, ω a = η a) → (ω ∈ E ↔ η ∈ E)

variable {S S' : Set Site} {E F : Set ArrayEnv} {I : Set ℝ}
  {s t : ℤ} {v c W α d q A : ℝ}

theorem Reads.mono (hE : Reads S E) (h : S ⊆ S') : Reads S' E :=
  ⟨hE.1,fun ω η he => hE.2 ω η (fun a ha => he a (h ha))⟩

theorem Reads.inter (hE : Reads S E) (hF : Reads S F) : Reads S (E ∩ F) :=
  ⟨hE.1.inter hF.1,fun ω η he => and_congr (hE.2 ω η he) (hF.2 ω η he)⟩

theorem Reads.iInter {ι : Type*} [Countable ι] {E : ι → Set ArrayEnv}
    (hE : ∀ i, Reads S (E i)) : Reads S (⋂ i, E i) := by
  refine ⟨MeasurableSet.iInter (fun i => (hE i).1),?_⟩
  intro ω η he
  simp only [mem_iInter]
  exact forall_congr' fun i => (hE i).2 _ _ he

theorem Reads.splice_iff (hE : Reads S E) (h : S ⊆ S') (ω η : ArrayEnv) :
    splice S' (ω,η) ∈ E ↔ η ∈ E :=
  hE.2 _ _ (fun _ ha => ite_eq_left (h ha))

theorem Reads.inter_real (μ : Measure ℝ) [IsProbabilityMeasure μ] (hE : Reads S E)
    (hF : Reads S' F) (hd : Disjoint S S') :
    (iid μ).real (E ∩ F) = (iid μ).real E * (iid μ).real F :=
  Growth.iid_inter_disjoint_sites μ hd hE.1 hF.1 hE.2 hF.2

theorem reads_freeMax (s t : ℤ) (d q A v c W α : ℝ) (hI : MeasurableSet I) :
    Reads (counted s t v c W α) (freeMax s t d q A v c W α ⁻¹' I) := by
  refine ⟨hI.preimage (measurable_freeMax ..),?_⟩
  intro ω η he
  rw [mem_preimage,mem_preimage,freeMax_congr d q A he]

theorem freeMax_splice (d q A : ℝ) (h : counted s t v c W α ⊆ S) (ω η : ArrayEnv) :
    freeMax s t d q A v c W α (splice S (ω,η)) = freeMax s t d q A v c W α η :=
  freeMax_congr d q A (fun _ ha => ite_eq_left (h ha))

end LPP.RewardTubes
