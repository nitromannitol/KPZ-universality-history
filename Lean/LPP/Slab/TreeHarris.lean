module

public import LPP.Slab.TreeReturn

/-! # Positive association for finitely many interval pairs, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

theorem harris_upper (μ : Measure ℝ) [IsProbabilityMeasure μ] {E G : Set (Site → ℝ)}
    (he : MeasurableSet E) (hg : MeasurableSet G) (hE : IsUpperSet E) (hG : IsUpperSet G) :
    (iid μ).real E * (iid μ).real G ≤ (iid μ).real (E ∩ G) :=
  AhlbergHoffman.Strict.Percolation.infinitePi_harris (X := fun _ : Site => ℝ)
    (fun _ => μ) hE hG he hg

/-- No independence is required between the events for distinct pairs. -/
theorem harris_upper_finset (μ : Measure ℝ) [IsProbabilityMeasure μ] {ι : Type*}
    (E : ι → Set (Site → ℝ)) {τ : ℝ} (hτ : 0 ≤ τ) (S : Finset ι)
    (h : ∀ i ∈ S, MeasurableSet (E i) ∧ IsUpperSet (E i) ∧ τ ≤ (iid μ).real (E i)) :
    τ^S.card ≤ (iid μ).real {ω | ∀ i ∈ S, ω ∈ E i} := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i S hi ih =>
    have hs (j : ι) (hj : j ∈ S) := h j (Finset.mem_insert_of_mem hj)
    let A := {ω | ∀ j ∈ S, ω ∈ E j}
    have ha : MeasurableSet A := by
      have he : A = ⋂ j : S, E j.val := by ext; simp [A]
      rw [he]
      exact MeasurableSet.iInter fun j => (hs j.val j.property).1
    have hl : IsUpperSet A := fun _ _ he hω j hj => (hs j hj).2.1 he (hω j hj)
    have he : {ω | ∀ j ∈ insert i S, ω ∈ E j} = A ∩ E i := by ext; simp [A,and_comm]
    obtain ⟨hm,hf,hb⟩ := h i (Finset.mem_insert_self _ _)
    rw [he,Finset.card_insert_of_notMem hi,pow_succ]
    exact (mul_le_mul (ih hs) hb hτ measureReal_nonneg).trans (harris_upper μ ha hm hl hf)

end LPP.Slab
