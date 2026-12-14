module

public import LPP.Walk.Small
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Concatenating short connections and the stay at a modified step -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

def Connect (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (X : Site → ℝ)
    (d b A : ℝ) (s t : ℤ) (π : Trace) (D : ℝ) :=
  Valid o s t π ∧ -D ≤ energy μ o ω d b A s t π ∧ Span X π s t D

variable {μ : Measure ℝ} {ω : ArrayEnv} {v c W d b A D E : ℝ}
    {s t u i : ℤ} {π τ : Trace} {o : Option Site} {X : Site → ℝ} {a : Site}

theorem Connect.append (h : Connect μ o ω X d b A s u π D)
    (h' : Connect μ o ω X d b A u t τ E) (hs : s ≤ u) (ht : u ≤ t) (he : π u = τ u) :
    Connect μ o ω X d b A s t (spliceAt u π τ) (D+E) := by
  refine ⟨h.1.splice h'.1 he,?_,?_⟩
  · rw [energy_splice μ o ω d b A hs ht he,neg_add]
    exact add_le_add h.2.1 h'.2.1
  have hl : Span X (spliceAt u π τ) s u D := by
    intro p hp q hq
    rw [vertex,vertex,left π τ hp.2,left π τ hq.2]
    exact h.2.2 p hp q hq
  refine hl.add ?_ hs ht
  intro p hp q hq
  rw [vertex,vertex,right he hp.1,right he hq.1]
  exact h'.2.2 p hp q hq

theorem Connect.stay (μ : Measure ℝ) (o : Option Site)
    (hv : |v| ≤ 1) (c : ℝ) (hW : 0 < W) (hA : 0 < A)
    (hw : ∀ z, ω z ∈ Icc (0:ℝ) 1)
    (he : (1+|d|+|b|)/A ≤ D) (hx : 2/W ≤ D) (s i : ℤ) :
    Connect μ o ω (Layer.x v c W) d b A s (s+1) (fun _ => i) D := by
  have h := Walk.stay o s i
  exact ⟨h,(abs_le.mp ((step_energy h hA μ (hw _) d b).trans he)).1,fun u hu w hw =>
    (span_one _ _ _ u hu w hw).trans ((step_x h hv c hW).trans hx)⟩

theorem Small.clean (h : Small μ none ω X d b A s t a D) (hc : Clean o s t) :
    ∃ π, Connect μ o ω X d b A s t π D ∧ π (layer a) = a.1 := by
  obtain ⟨π,hπ,hp,he,hd⟩ := h
  exact ⟨π,⟨hc.valid.mpr hπ,by rw [hc.energy]; exact he,hd⟩,hp⟩

theorem Connect.small (h : Connect μ o ω X d b A s t π D) (he : π (layer a) = a.1) :
    Small μ o ω X d b A s t a D :=
  ⟨π,h.1,he,h.2⟩

theorem Connect.radius (h : Connect μ o ω X d b A s t π D)
    (hi : i ∈ Icc s t) (ha : layer a ∈ Icc s t) (he : π (layer a) = a.1) :
    |X (vertex π i)| ≤ |X a|+D := by
  have hh := h.2.2 i hi (layer a) ha
  rw [show vertex π (layer a) = a by rw [vertex,he,site_layer]] at hh
  linarith only [(abs_sub_abs_le_abs_sub _ _).trans hh]

end LPP.Walk
