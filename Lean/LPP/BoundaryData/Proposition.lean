module

public import LPP.BoundaryData.Congr
public import LPP.BoundaryData.Apply

/-! # Arbitrary fillings and both alternatives in the boundary comparison -/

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

variable {z' : Data} {g : Grid} {c : Cell} {A d b P₀ ZY B : ℝ} {Y : Site}


/-- If the closed box is missed the new score is at most one. Otherwise
it is bounded by the energy of the interior segment, plus the two old
boundary terms at its entrance and exit. -/
def Comparison (μ : Measure ℝ) (o : Option Site) (z z' : Data)
    (t₀ : ℤ) (g : Grid) (c : Cell) (d b A P₀ ZY B : ℝ) (t : ℤ) (π : Trace) : Prop :=
  (¬ Visits g c π t₀ t ∧ value μ o z' t₀ d b A ZY t π ≤ 1) ∨
    ∃ u w : ℤ, Contact g c π t₀ t u w ∧
      |P μ o z t₀ d b A P₀ (vertex π u)| ≤ B ∧
      R μ o z d b A P₀ ZY w t π ≤ B ∧
      value μ o z' t₀ d b A ZY t π ≤ P μ o z t₀ d b A P₀ (vertex π u) +
        energy μ o z'.2 d b A u w π + R μ o z d b A P₀ ZY w t π

theorem Bounds.compare (h : Bounds μ o z t₀ g c d b A P₀ ZY B (vertex π t))
    (hg : g.Valid) (hv : |g.v| ≤ 1) (hs : t₀ < g.bottom c) (ht : t₀ ≤ t)
    (hA : 0 < A) (ho : Begins o t₀) (hd : Replacement g c z z') (hπ : Valid o t₀ t π) :
    Comparison μ o z z' t₀ g c d b A P₀ ZY B t π := by
  by_cases hh : Visits g c π t₀ t
  · obtain ⟨u,w,hc⟩ := exists_contact hg hv hs hπ hh
    refine Or.inr ⟨u,w,hc,h.heights _ hc.entry,?_,hc.value_le hd ho hA hπ d b P₀ ZY⟩
    have he : Connects o (vertex π w) (vertex π t) π := by
      constructor <;> simp only [Walk.layer_vertex]
      · exact hc.stop
      · exact hπ.sub (hc.start.trans hc.middle) le_rfl
      · rfl
      · rfl
    have hr := h.continuations _ (window_of_closed hc.exit) π he
    rwa [Walk.layer_vertex,Walk.layer_vertex] at hr
  exact Or.inl ⟨hh,miss_le hd ho hA ht hπ (abs_le.mp h.terminal).2 hh⟩

variable {k : ℕ} {L D z₀ ℓ : ℝ}

/-- A single old reference height works simultaneously for the two
terminals, all marks, all replacements and all feasible new paths. -/
theorem Good.scores (h : Good μ o z t₀ k g c d b A L D z₀ ℓ) (hg : g.Valid)
    (hv : |g.v| ≤ 1) (hl : t₀ < g.bottom c) (ht : t₀ ≤ 0) (hA : 0 < A) :
    ∃ P₀ : ℝ, ∀ x, Candidate g c x → ∀ i : ℤ, i = 0 ∨ i = k →
      ∀ z' : Data, Replacement g c z z' → ∀ π : Trace, Valid x t₀ 0 π → π 0 = i →
      Comparison μ x z z' t₀ g c d b A P₀ (Z μ o z t₀ d b (site i 0)) D 0 π := by
  obtain ⟨a,_,ha⟩ := h.common
  refine ⟨Z μ o z t₀ d b a,?_⟩
  intro x hx i hi z' hd π hπ he
  have hb := ha x hx i hi
  have hf : site i 0 = vertex π 0 := by rw [vertex,he]
  exact (show Bounds μ x z t₀ g c d b A (Z μ o z t₀ d b a)
    (Z μ o z t₀ d b (site i 0)) D (vertex π 0) from by rw [← hf]; exact hb).compare
      hg hv hl ht hA (hx.begins hg hl.le) hd hπ

end LPP.BoundaryData
