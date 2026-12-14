module

public import LPP.Slab.TubeBasic
public import LPP.Tube.Comparison

/-! # Simultaneous high connections, Lemma 6.6, pp. 78–79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Tube LowerTail Shape

/-- The tube in the H counted rows, including the initial and final vertices. -/
def highRegion (H z : ℤ) (ρ R : ℝ) (w : ℕ) : Set Site :=
  {v | 0 ≤ v.2 ∧ v.2 < H ∧ |position ρ v - z| ≤ R*w}

theorem highRegion_finite (H z : ℤ) (ρ R : ℝ) (w : ℕ) : (highRegion H z ρ R w).Finite := by
  refine (tube_finite H ρ z R w).subset ?_
  rintro v ⟨h₀,hH,hd⟩
  exact ⟨h₀,by omega,hd⟩

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
  (D F : ℝ) (z : ℤ) (ρ R : ℝ)

/-- A single event for all admissible starts and displacements. -/
def highConnections : Set (Site → ℝ) :=
  {ω | ∀ i ∈ Ico z (z + (width μ p hH:ℤ)), ∀ y : ℕ,
    H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
    ∃ a : Path (i,0) (i+y,H-1), F * costScale μ p hH ≤ a.rowScore ω p (price μ p)}

/-- Every pair has a high-scoring connection inside the prescribed tube. -/
def highTube : Set (Site → ℝ) :=
  {ω | ∀ i ∈ Ico z (z + (width μ p hH:ℤ)), ∀ y : ℕ,
    H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
    ∃ a : Path (i,0) (i+y,H-1), F * costScale μ p hH ≤ a.rowScore ω p (price μ p) ∧
      ∀ v, a.Visits v → v ∈ highRegion H z ρ R (width μ p hH)}

theorem measurableSet_highConnections : MeasurableSet (highConnections μ p hH D F z) := by
  simp only [highConnections,ofPred_forall,ofPred_exists]
  exact MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
      MeasurableSet.iUnion fun a => measurableSet_le measurable_const (measurable_rowScore _ _ a)

theorem measurableSet_highTube : MeasurableSet (highTube μ p hH D F z ρ R) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} := by
    by_cases h : P <;> simp [h]
  simp only [highTube,ofPred_forall,ofPred_exists,ofPred_and]
  refine MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
      MeasurableSet.iUnion fun a => (measurableSet_le measurable_const
        (measurable_rowScore _ _ a)).inter ?_
  exact MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ => hc _

theorem isUpperSet_highConnections : IsUpperSet (highConnections μ p hH D F z) := by
  intro ω η h hω i hi y hy
  obtain ⟨a,ha⟩ := hω i hi y hy
  exact ⟨a,ha.trans (monotone_rowScore _ _ a h)⟩

theorem isUpperSet_highTube : IsUpperSet (highTube μ p hH D F z ρ R) := by
  intro ω η h hω i hi y hy
  obtain ⟨a,ha,hv⟩ := hω i hi y hy
  exact ⟨a,ha.trans (monotone_rowScore _ _ a h),hv⟩

theorem highTube_subset : highTube μ p hH D F z ρ R ⊆ highConnections μ p hH D F z := by
  intro ω hω i hi y hy
  obtain ⟨a,ha,_⟩ := hω i hi y hy
  exact ⟨a,ha⟩

end LPP.Slab

