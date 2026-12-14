module

public import LPP.LowerTail.MedianCrossing

/-! # Decreasing events for all starts and all terminal columns, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

/-- Positive association for decreasing events in the weights. -/
theorem harris_lower (μ : Measure ℝ) [IsProbabilityMeasure μ] {E F : Set (Site → ℝ)}
    (hE : MeasurableSet E) (hF : MeasurableSet F) (he : IsLowerSet E) (hf : IsLowerSet F) :
    (iid μ).real E * (iid μ).real F ≤ (iid μ).real (E ∩ F) := by
  let : IsProbabilityMeasure (show Measure ℝᵒᵈ from μ) := (inferInstance : IsProbabilityMeasure μ)
  exact AhlbergHoffman.Strict.Percolation.infinitePi_harris (X := fun _ : Site => ℝᵒᵈ)
    (fun _ => μ) (A := E) (B := F) (fun _ _ h => he h) (fun _ _ h => hf h) hE hF

/-- A finite family of lower events, with no disjointness requirement. -/
theorem harris_lower_all (μ : Measure ℝ) [IsProbabilityMeasure μ] (E : ℕ → Set (Site → ℝ))
    {τ : ℝ} (hτ : 0 ≤ τ) (K : ℕ)
    (h : ∀ i < K, MeasurableSet (E i) ∧ IsLowerSet (E i) ∧ τ ≤ (iid μ).real (E i)) :
    τ^K ≤ (iid μ).real {ω | ∀ i < K, ω ∈ E i} := by
  induction K with
  | zero => simp
  | succ K ih =>
    have hi (i : ℕ) (hi : i < K) := h i (Nat.lt_succ_of_lt hi)
    let A := {ω | ∀ i < K, ω ∈ E i}
    have ha : MeasurableSet A := by
      have he : A = ⋂ i : Iio K, E i.val := by ext; simp [A]
      rw [he]
      exact MeasurableSet.iInter fun i => (hi i.val i.property).1
    have hl : IsLowerSet A := fun _ _ he hω i hik => (hi i hik).2.1 he (hω i hik)
    have he : {ω | ∀ i < K+1, ω ∈ E i} = A ∩ E K := by
      ext ω
      exact Nat.forall_lt_succ_right
    obtain ⟨hm,hf,hb⟩ := h K (Nat.lt_succ_self _)
    rw [he,pow_succ]
    exact (mul_le_mul (ih hi) hb hτ measureReal_nonneg).trans (harris_lower μ ha hm hl hf)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {m : ℤ}

/-- Every endpoint from each of N+1 consecutive starts has score at most Z.
Unlike a real-valued version of an infinite maximum, this event is decreasing
even on configurations with unbounded endpoint scores. -/
def lowStarts (p q : ℝ) (hm : 0 < m) (N : ℕ) (Z : ℝ) (d : Site) : Set (Site → ℝ) :=
  {ω | ∀ i : ℕ, i ≤ N → ∀ j : ℕ, endpointValue (translate (i,0) (translate d ω))
    p q hm (Int.natCast_nonneg j) ≤ Z}

theorem isLowerSet_lowStarts (p q : ℝ) (hm : 0 < m) (N : ℕ) (Z : ℝ) (d : Site) :
    IsLowerSet (lowStarts p q hm N Z d) := by
  intro η ω h hη i hi j
  have ht : translate (i,0) (translate d ω) ≤ translate (i,0) (translate d η) :=
    fun x => h _
  exact le_trans (sub_le_sub (sub_le_sub (add_le_add (monotone_passage _ ht) (ht _))
    le_rfl) le_rfl) (hη i hi j)

theorem measurableSet_lowStarts (p q : ℝ) (hm : 0 < m) (N : ℕ) (Z : ℝ) (d : Site) :
    MeasurableSet (lowStarts p q hm N Z d) := by
  simp only [lowStarts, ofPred_forall]
  refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun j => measurableSet_le ?_ measurable_const
  exact measurable_rowValue_of_rows (W := fun ω => translate (i,0) (translate d ω))
    p q _ (fun v _ _ => measurable_pi_apply _)

theorem lowStarts_ae (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (N : ℕ) (Z : ℝ) (d : Site) :
    lowStarts p (price μ p) hm N Z d =ᵐ[iid μ]
      {ω | freeStartMax p (price μ p) hm N (translate d ω) ≤ Z} := by
  have h (i : ℕ) := (iid_translate μ d).quasiMeasurePreserving.ae
    ((iid_translate μ (i,0)).quasiMeasurePreserving.ae (freeScore_spec hμ hp hm).1)
  filter_upwards [ae_all_iff.mpr h] with ω hω
  constructor
  · intro hlow
    obtain ⟨i,hi,he⟩ := freeStartMax_attained p (price μ p) hm N (translate d ω)
    exact he.trans_le ((free_le_iff (hω i) Z).mpr (hlow i hi))
  · intro hlow i hi
    exact (free_le_iff (hω i) Z).mp ((freeScore_le_freeStartMax p (price μ p) hm hi _).trans hlow)

theorem lowStarts_law (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (N : ℕ) (Z : ℝ) (d : Site) :
    (iid μ).real (lowStarts p (price μ p) hm N Z d) =
      (iid μ).real {ω | freeStartMax p (price μ p) hm N ω ≤ Z} := by
  refine (measureReal_congr (lowStarts_ae hμ hp hm N Z d)).trans ?_
  exact (iid_translate μ d).measureReal_preimage
    (measurableSet_le (measurable_freeStartMax ..) measurable_const).nullMeasurableSet

end LPP.Slab
