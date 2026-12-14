module

public import LPP.BoundaryData.MeasurableBounds
public import LPP.BoundaryData.Realize

/-! # The good old realizations form a measurable set -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

@[fun_prop] theorem measurable_future (μ : Measure ℝ) (o : Option Site) (t₀ i t : ℤ) :
    Measurable (fun z => future μ o z t₀ i t) :=
  measurable_ancestor_comp (ReportMarks.measurable_rows t) (measurable_profile ..) _ i

theorem measurableSet_slack (t : ℤ) (k : ℕ) (z₀ ℓ : ℝ) {f g : Data → ℤ}
    (hf : Measurable f) (hg : Measurable g) :
    MeasurableSet {z | StrictCut.DataSlack t k (f z) (g z) z₀ ℓ z} := by
  have he : {z | StrictCut.DataSlack t k (f z) (g z) z₀ ℓ z} =
      ⋃ l : ℤ, ⋃ r : ℤ, {z | f z = l} ∩ {z | g z = r} ∩
        {z | StrictCut.DataSlack t k l r z₀ ℓ z} := by
    ext z
    simp only [mem_iUnion,mem_inter_iff,mem_ofPred]
    exact ⟨fun h => ⟨_,_,⟨rfl,rfl⟩,h⟩,by rintro ⟨_,_,⟨rfl,rfl⟩,h⟩; exact h⟩
  rw [he]
  exact MeasurableSet.iUnion fun l => MeasurableSet.iUnion fun r =>
    ((measurableSet_eq_fun hf measurable_const).inter
      (measurableSet_eq_fun hg measurable_const)).inter
        (StrictCut.measurableSet_dataSlack ..)

theorem measurableSet_good (μ : Measure ℝ) (sel : Option Site) (t₀ : ℤ) (k : ℕ)
    (g : Grid) (c : Cell) (d b A L D z₀ ℓ : ℝ) :
    MeasurableSet {z | Good μ sel z t₀ k g c d b A L D z₀ ℓ} := by
  have h₁ (i : ℤ) :
      MeasurableSet {z | |g.X c (vertex (future μ sel z t₀ i) (g.top c))| ≤ L} :=
    (Set.to_countable {j : ℤ | |g.X c (site j (g.top c))| ≤ L}).measurableSet.preimage
      (measurable_future μ sel t₀ i (g.top c))
  have h₂ : MeasurableSet {_z : Data | Candidate g c sel} := by
    by_cases h : Candidate g c sel <;> simp [h]
  have h₃ : MeasurableSet {z | ∃ a : Site, layer a = lower g c ∧ ∀ o, Candidate g c o → ∀ i : ℤ, i = 0 ∨ i = k →
      Bounds μ o z t₀ g c d b A (Z μ sel z t₀ d b a) (Z μ sel z t₀ d b (site i 0)) D
        (site i 0)} := by
    simp only [ofPred_exists,ofPred_forall,ofPred_and]
    have hl (a : Site) : MeasurableSet {_z : Data | layer a = lower g c} := by
      by_cases h : layer a = lower g c <;> simp [h]
    exact MeasurableSet.iUnion fun a => (hl a).inter <| MeasurableSet.iInter fun o =>
      MeasurableSet.iInter fun _ => MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
        measurableSet_bounds μ o t₀ g c d b A D (site i 0)
          (measurable_Z μ sel t₀ d b a) (measurable_Z μ sel t₀ d b _)
  have h₄ := measurableSet_slack (g.top c) k z₀ ℓ
    (measurable_future μ sel t₀ 0 (g.top c)) (measurable_future μ sel t₀ k (g.top c))
  convert h₂.inter ((h₁ 0).inter ((h₁ k).inter (h₄.inter h₃))) using 1
  ext z
  exact ⟨fun h => ⟨h.candidate,h.first,h.last,h.slack,h.common⟩,
    fun h => ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2⟩⟩

end LPP.BoundaryData
