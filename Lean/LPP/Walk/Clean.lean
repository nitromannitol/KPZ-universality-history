module

public import LPP.Walk.Ordinary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Ordinary subintervals before and after the marked step -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

variable {μ : Measure ℝ} {ω : ArrayEnv} {s t u : ℤ} {a : Site}
    {o : Option Site} {π : Trace} {X : Site → ℝ} {D E : ℝ}

def Clean (o : Option Site) (s t : ℤ) : Prop :=
  ∀ a, o = some a → layer a ∉ Ioc s t

theorem Clean.value_eq (h : Clean o s t) (μ : Measure ℝ) (ω : ArrayEnv)
    {p : Site} (hp : layer p ∈ Ioc s t) : value μ o ω p = ω p := by
  cases o with
  | none => rfl
  | some a =>
    have h₁ : p ≠ a := by rintro rfl; exact h p rfl hp
    have h₂ : p ≠ ReportMarks.right a := by
      rintro rfl
      rw [ReportMarks.layer_right] at hp
      exact h a rfl hp
    simp [value,h₁,h₂]

theorem Clean.valid (h : Clean o s t) : Valid o s t π ↔ Valid none s t π := by
  cases o with
  | none => rfl
  | some a =>
    have hm (u : ℤ) (hu : u ∈ Ioc s t) (j : ℤ) : parent (some a) u j = parent none u j := by
      have hn : u ≠ layer a := fun hx => h a rfl (hx ▸ hu)
      simp [parent,hn]
    exact forall_congr' fun u => forall_congr' fun hu => by simp only [Allowed,hm u hu]

theorem Clean.energy (h : Clean o s t) (μ : Measure ℝ) (ω : ArrayEnv)
    (d b A : ℝ) (π : Trace) :
    Walk.energy μ o ω d b A s t π = Walk.energy μ none ω d b A s t π := by
  have he : arrival μ o ω s t π = arrival μ none ω s t π := by
    refine Finset.sum_congr rfl fun i hi => ?_
    exact h.value_eq μ ω (by rw [layer_vertex]; exact Finset.mem_Ioc.mp hi)
  rw [Walk.energy,Walk.energy,he]

theorem clean_or_split (o : Option Site) (s t : ℤ) :
    Clean o s t ∨ ∃ r : ℤ, s ≤ r ∧ r+1 ≤ t ∧ Clean o s r ∧ Clean o (r+1) t := by
  by_cases h : Clean o s t
  · exact Or.inl h
  unfold Clean at h
  push Not at h
  obtain ⟨a,rfl,h₁,h₂⟩ := h
  refine Or.inr ⟨layer a-1,by omega,by omega,?_,?_⟩ <;>
    rintro z hz <;> cases hz <;> simp only [mem_Ioc] <;> omega

def Span (X : Site → ℝ) (π : Trace) (s t : ℤ) (D : ℝ) : Prop :=
  ∀ i ∈ Icc s t, ∀ j ∈ Icc s t, |X (vertex π i)-X (vertex π j)| ≤ D

theorem Span.nonneg (h : Span X π s t D) (hs : s ≤ t) : 0 ≤ D :=
  (abs_nonneg _).trans (h s ⟨le_rfl,hs⟩ t ⟨hs,le_rfl⟩)

theorem span_one (X : Site → ℝ) (π : Trace) (s : ℤ) :
    Span X π s (s+1) |X (vertex π s) - X (vertex π (s+1))| := by
  intro i hi j hj
  rw [mem_Icc] at hi hj
  rcases (show i = s ∨ i = s+1 by omega) with hi'|hi' <;> subst i <;>
    rcases (show j = s ∨ j = s+1 by omega) with rfl|rfl <;>
    simp [abs_sub_comm]

theorem Span.add (h : Span X π s u D) (h' : Span X π u t E) (hs : s ≤ u) (ht : u ≤ t) :
    Span X π s t (D+E) := by
  intro i hi j hj
  rcases le_or_gt i u with ha|ha <;> rcases le_or_gt j u with hb|hb
  · exact (h i ⟨hi.1,ha⟩ j ⟨hj.1,hb⟩).trans (le_add_of_nonneg_right (h'.nonneg ht))
  · exact (abs_sub_le _ (X (vertex π u)) _).trans (add_le_add
      (h i ⟨hi.1,ha⟩ u ⟨hs,le_rfl⟩) (h' u ⟨le_rfl,ht⟩ j ⟨hb.le,hj.2⟩))
  · rw [abs_sub_comm]
    exact (abs_sub_le _ (X (vertex π u)) _).trans (add_le_add
      (h j ⟨hj.1,hb⟩ u ⟨hs,le_rfl⟩) (h' u ⟨le_rfl,ht⟩ i ⟨ha.le,hi.2⟩))
  exact (h' i ⟨ha.le,hi.2⟩ j ⟨hb.le,hj.2⟩).trans (le_add_of_nonneg_left (h.nonneg hs))

end LPP.Walk
