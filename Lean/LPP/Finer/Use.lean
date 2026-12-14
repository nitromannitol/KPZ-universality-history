module

public import LPP.Finer.Plan
public import LPP.Finer.Height
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Testing a single tube in the deterministic list -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer.Plan
open BlockDensity BoundaryData ReportGrid InnerBox Priced LocalKernel Layer
open ReportMarks (Data ordinaryDiff)
open Walk (Trace vertex)

variable (P : Plan)

def Hit (t₀ : ℤ) (k : ℕ) (I : Set ℝ) (j : ℕ) (u : ℝ) : Set Data :=
  {z | ordinaryDiff t₀ k z ∈ I ∧ P.Uses j u (chosen t₀ 0 z) ∧
    Avoid (tube P.v (P.line u) P.w P.r) (P.cut j) (P.cut (j+1)) (chosen t₀ k z)}

variable {P} {f : Frame} {B u v : ℝ} {π : Trace} {I : Set ℝ} {t₀ : ℤ}
    {k j : ℕ} {z : Data}

theorem Ready.cuts (h : P.Ready) (i : Fin P.m) :
    P.s ≤ P.cut i ∧ P.cut i ≤ P.cut (i.val+1) ∧ P.cut (i.val+1) ≤ P.s+P.H := by
  have h₁ := (Tubes.time_inside h.height h.mesh i.isLt.le).1
  have h₂ := (Tubes.time_inside (i:=i.val+1) h.height h.mesh i.isLt).2
  have h₃ := Tubes.time_mono h.height P.m (Nat.le_succ i.val)
  simp only [cut,add_le_add_iff_left,le_add_iff_nonneg_right]
  exact ⟨h₁,h₃,h₂⟩

theorem Fits.fresh (h : P.Fits f B) (hg : f.Good) (j : Fin P.m) (hu : u ∈ P.G) :
    tube P.v (P.line u) P.w P.r ∩ layers (P.cut j) (P.cut (j.val+1)) ⊆ f.g.box f.c := by
  intro a ha
  have h₁ := h.cuts j
  have h₂ := ((hg.times.1.trans hg.times.2.1).trans hg.times.2.2.1).trans_le h.start
  have h₃ : |P.X a-u| ≤ P.r := by
    rw [X,← RewardTubes.x_origin P.v P.c u h.width]
    exact ha.1
  refine ⟨((h₂.trans_le h₁.1).trans ha.2.1),ha.2.2.trans (h₁.2.2.trans h.stop),?_⟩
  have h₄ := h.grid u hu
  have h₅ : |P.X a| ≤ P.D+2 := by
    linarith only [(abs_sub_abs_le_abs_sub ..).trans h₃,h₄]
  change |f.X a| ≤ f.g.D
  apply le_of_mul_le_mul_right _ hg.grid.W_pos
  rw [← abs_of_pos hg.grid.W_pos,← abs_mul,← h.position hg,abs_mul,abs_of_pos h.width,
    abs_of_pos hg.grid.W_pos]
  exact (mul_le_mul_of_nonneg_right h₅ h.width.le).trans h.outer

theorem Uses.within (h : P.Uses j u π) (hw : 0 < P.w) :
    Within (x P.v (P.line u) P.w) (P.cut j) (P.cut (j+1)) (P.r/2) π := by
  intro i hi
  rw [line,RewardTubes.x_origin _ _ _ hw]
  exact h i hi

theorem Uses.avoid (h : P.Uses j v π) (hr : P.Ready) (hu : 2*P.r < |u-v|) :
    Avoid (tube P.v (P.line u) P.w P.r) (P.cut j) (P.cut (j+1)) π := by
  intro i hi he
  have h₁ := h i ⟨hi.1.le,hi.2⟩
  have h₂ : |P.X (vertex π i)-u| ≤ P.r := by
    rw [X,← RewardTubes.x_origin _ _ _ hr.width]
    exact he
  rw [abs_sub_comm] at h₂
  linarith only [hu,h₂,h₁,hr.radius.1,abs_sub_le u (P.X (vertex π i)) v]

theorem Occupied.hit (h : P.Occupied t₀ k z) (hr : P.Ready) (he : ordinaryDiff t₀ k z ∈ I) :
    ∃ j : Fin P.m, ∃ u ∈ P.G, z ∈ P.Hit t₀ k I j u := by
  obtain ⟨j,u,hu,v,_,hd,h₁,h₂⟩ := h
  exact ⟨j,u,hu,he,h₁,h₂.avoid hr hd⟩

theorem measurableSet_uses (P : Plan) (t₀ i : ℤ) (j : ℕ) (u : ℝ) :
    MeasurableSet {z | P.Uses j u (chosen t₀ i z)} := by
  simp only [Uses,ofPred_forall]
  refine MeasurableSet.iInter fun a => MeasurableSet.iInter fun _ => ?_
  let f := fun m : ℤ => |P.X (site m a)-u|
  exact measurableSet_le ((measurable_of_countable f).comp
    (ReportMarks.measurable_station t₀ a i)) measurable_const

theorem measurableSet_hit (P : Plan) (hI : MeasurableSet I) (t₀ : ℤ) (k j : ℕ) (u : ℝ) :
    MeasurableSet (P.Hit t₀ k I j u) := by
  rw [Hit,ofPred_and,ofPred_and]
  refine (hI.preimage (ReportMarks.measurable_ordinaryDiff t₀ k)).inter
    ((P.measurableSet_uses t₀ 0 j u).inter ?_)
  simp only [Avoid,ofPred_forall]
  refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ => ?_
  let S := {m : ℤ | site m i ∉ tube P.v (P.line u) P.w P.r}
  exact (Set.to_countable S).measurableSet.preimage (ReportMarks.measurable_station t₀ i k)

end LPP.Finer.Plan

