module

public import LPP.Walk.Exit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Short connections with one prescribed endpoint, p. 117 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory Layer LowerTail Directional Contact Slab
open Real (log)
open Stationary Ancestors
open scoped Classical

def Small (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (X : Site → ℝ)
    (d b A : ℝ) (s t : ℤ) (a : Site) (D : ℝ) :=
  ∃ π : Trace, Valid o s t π ∧ π (layer a) = a.1 ∧ -D ≤ energy μ o ω d b A s t π ∧ Span X π s t D

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c X Y d θ η R r G : ℝ}
    {l U s t : ℤ} {hU : 0 < U} {σ : State} {a : Site}

theorem ShortSetup.terminal (h : ShortSetup μ p hU l c X Y d θ η R r G σ)
    (hl : l ≤ s) (ht : s ≤ layer a) (ha : layer a ≤ l+U)
    (hτ : ((layer a:ℝ)-s)/U ≤ r) (hx : |coord μ p hU c a| ≤ R)
    {D : ℝ} (h₁ : Y*(r+G)^η ≤ D) (h₂ : G+G ≤ D) :
    Small μ none (environment σ) (coord μ p hU c)
      (Shape.slope μ p) (Shape.price μ p) (costScale μ p hU) s (layer a) a D := by
  refine ⟨retreat σ a,retreat_valid h.update ht,by simp [retreat],?_,?_⟩
  · obtain ⟨π,hπ,he⟩ := retreat_station h.update ht
    rw [← energy_congr _ _ _ _ _ _ ht he]
    have hw := energy_station μ (environment σ) (Shape.slope μ p) (Shape.price μ p)
      (costScale μ p hU) π
    rw [layer_back σ ht,arrival_Z hπ] at hw
    rw [hw]
    exact (neg_le_neg h₁).trans (h.modulus hl ht ha hτ hx (by linarith only [h.drift.2])
      (h.no_exit hl ht ha hτ hx))
  have hU' : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have hh (i : ℤ) (hi : i ∈ Icc s (layer a)) :
      |coord μ p hU c (vertex (retreat σ a) i)-coord μ p hU c a| ≤ G := by
    rw [retreat_vertex σ hi.2]
    exact h.no_exit (hl.trans hi.1) hi.2 ha
      ((div_le_div_of_nonneg_right (sub_le_sub le_rfl (Int.cast_le.mpr hi.1)) hU'.le).trans hτ) hx
  intro i hi j hj
  exact (abs_sub_le _ (coord μ p hU c a) _).trans ((add_le_add
    (hh i hi) ((abs_sub_comm ..).trans_le (hh j hj))).trans h₂)

variable {ω : ArrayEnv} {d' b A D D' v W : ℝ} {o : Option Site} {V : Site → ℝ}

omit [IsProbabilityMeasure μ] in
theorem Small.mono (h : Small μ o ω V d' b A s t a D) (hD : D ≤ D') :
    Small μ o ω V d' b A s t a D' := by
  obtain ⟨π,hπ,hp,hs,hd⟩ := h
  exact ⟨π,hπ,hp,(neg_le_neg hD).trans hs,fun i hi j hj => (hd i hi j hj).trans hD⟩

omit [IsProbabilityMeasure μ] in
theorem Small.rescale {A' W' K : ℝ} (h : Small μ o ω (x v c W') d' b A' s t a D)
    (hk : Comparable A W A' W' K) (hD : 0 ≤ D) :
    Small μ o ω (x v c W) d' b A s t a (K*D) := by
  obtain ⟨π,hπ,hp,hs,hd⟩ := h
  refine ⟨π,hπ,hp,?_,fun i hi j hj => (hk.span v c _ _).trans
    (mul_le_mul_of_nonneg_left (hd i hi j hj) (zero_le_one.trans hk.one))⟩
  rw [energy,le_div_iff₀ hk.cost]
  rw [energy,le_div_iff₀ hk.cost'] at hs
  exact le_trans (by linarith only [mul_le_mul_of_nonneg_left hk.up hD]) hs

end LPP.Walk
