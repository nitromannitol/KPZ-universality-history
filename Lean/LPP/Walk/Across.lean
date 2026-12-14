module

public import LPP.Walk.Connect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Crossing a cut with prescribed endpoints in a moving window -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

def Across (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (d b A : ℝ) (a z : Site) (D : ℝ) :=
  ∃ π, Valid o (layer a) (layer z) π ∧ π (layer a) = a.1 ∧ π (layer z) = z.1 ∧
    -D ≤ energy μ o ω d b A (layer a) (layer z) π

variable {μ : Measure ℝ} {ω : ArrayEnv} {d b A D E : ℝ}
    {s t : ℤ} {o : Option Site} {X : Site → ℝ} {a y z : Site}

theorem Across.mono (h : Across μ o ω d b A a z D) (he : D ≤ E) :
    Across μ o ω d b A a z E := by
  obtain ⟨π,hπ,ha,hz,hp⟩ := h
  exact ⟨π,hπ,ha,hz,(neg_le_neg he).trans hp⟩

theorem Across.clean (h : Across μ none ω d b A a z D) (hc : Clean o (layer a) (layer z)) :
    Across μ o ω d b A a z D := by
  obtain ⟨π,hπ,ha,hz,hp⟩ := h
  exact ⟨π,hc.valid.mpr hπ,ha,hz,by rw [hc.energy]; exact hp⟩

theorem Across.join (h : Across μ o ω d b A a y D) (h' : Across μ o ω d b A y z E)
    (hl : layer a ≤ layer y) (hr : layer y ≤ layer z) :
    Across μ o ω d b A a z (D+E) := by
  obtain ⟨π,hπ,ha,hp,he⟩ := h
  obtain ⟨τ,hτ,hq,hz,hf⟩ := h'
  have hy := hp.trans hq.symm
  refine ⟨_,hπ.splice hτ hy,(left π τ hl).trans ha,(right hy hr).trans hz,?_⟩
  rw [energy_splice μ o ω d b A hl hr hy,neg_add]
  exact add_le_add he hf

theorem Small.next (h : Small μ none ω X d b A (layer a) t a D) (ht : layer a ≤ t) :
    ∃ z, layer z = t ∧ |X z| ≤ |X a|+D ∧ Across μ none ω d b A a z D := by
  obtain ⟨π,hπ,hp⟩ := h.clean (o:=none) (by simp [Clean])
  refine ⟨vertex π t,layer_vertex ..,hπ.radius ⟨ht,le_rfl⟩ ⟨le_rfl,ht⟩ hp,?_⟩
  rw [Across,layer_vertex]
  exact ⟨π,hπ.1,hp,rfl,hπ.2.1⟩

theorem Small.prev (h : Small μ none ω X d b A s (layer a) a D) (ht : s ≤ layer a) :
    ∃ z, layer z = s ∧ |X z| ≤ |X a|+D ∧ Across μ none ω d b A z a D := by
  obtain ⟨π,hπ,hp⟩ := h.clean (o:=none) (by simp [Clean])
  refine ⟨vertex π s,layer_vertex ..,hπ.radius ⟨le_rfl,ht⟩ ⟨ht,le_rfl⟩ hp,?_⟩
  rw [Across,layer_vertex]
  exact ⟨π,hπ.1,rfl,hp,hπ.2.1⟩

/-- Ordinary tests at two overlapping duration ranges. -/
structure Bridges (μ : Measure ℝ) (ω : ArrayEnv) (X : Site → ℝ) (d b A B M Z : ℝ)
    (l r : ℤ) : Prop where
  window : 0 ≤ B
  time : 1 ≤ M
  cost : 1 ≤ Z
  middle : ∀ t : ℤ, ∃ p, layer p = t ∧ |X p| ≤ 1
  short : ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r → (t:ℝ)-s ≤ M →
    ∀ a : Site, (layer a = s ∨ layer a = t) → |X a| ≤ B → Small μ none ω X d b A s t a 1
  long : ∀ a z, l ≤ layer a → layer z ≤ r → M ≤ (layer z:ℝ)-layer a →
    |X a| ≤ B+2 → |X z| ≤ B+2 → Across μ none ω d b A a z Z

end LPP.Walk
