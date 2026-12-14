module

public import LPP.InnerBox.Frame

/-! # Finite sets of trajectory scores in either option -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy)

variable (f : Frame) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv)

def scores (s t j : ℤ) : Set ℝ :=
  {e | ∃ π : Trace, Valid o s t π ∧ π t = j ∧ e = f.score μ o ω s t π}

private theorem scores_next (s t j : ℤ) (hs : s ≤ t) :
    let cost := fun (i : ℤ) (y : ℝ) =>
      y + (Walk.value μ o ω (site j (t+1)) - f.d*((j:ℝ)-i) - f.b)/f.A
    let step := fun i => cost i '' (f.scores μ o ω s t i)
    let i := Walk.parent o (t+1) j
    f.scores μ o ω s (t+1) j ⊆ step (i-1) ∪ step i := by
  rintro cost step i e ⟨π,hp,hj,rfl⟩
  have h : f.score μ o ω s (t+1) π ∈ step (π t) := by
    refine ⟨_,⟨π,hp.sub le_rfl (by omega),rfl,rfl⟩,?_⟩
    unfold score cost
    rw [Walk.energy_add _ _ _ _ _ _ _ hs (by omega : t ≤ t+1),Walk.energy_one,vertex,hj]
  have he := hp (t+1) ⟨by omega,le_rfl⟩
  rw [add_sub_cancel_right,hj,Walk.Allowed] at he
  rcases he with he|he
  · rw [he] at h
    exact Or.inl h
  rw [he] at h
  exact Or.inr h

theorem scores_finite {s t : ℤ} (ht : s ≤ t) (j : ℤ) : (f.scores μ o ω s t j).Finite := by
  obtain ⟨n,rfl⟩ : ∃ n : ℕ, t = s+n := ⟨(t-s).toNat,by omega⟩
  clear ht
  induction n generalizing j with
  | zero =>
    rw [Nat.cast_zero,add_zero]
    refine (Set.finite_singleton (0:ℝ)).subset ?_
    rintro e ⟨π,_,_,rfl⟩
    simp [score]
  | succ n ih =>
    rw [Nat.cast_succ,← add_assoc]
    exact Set.Finite.subset ((Set.Finite.image _ (ih _)).union
      (Set.Finite.image _ (ih _))) (f.scores_next μ o ω s (s+n) j (by omega))

def Best (s t : ℤ) (π : Trace) : Prop :=
  ∀ τ : Trace, Valid o s t τ → τ s = π s → τ t = π t →
    f.score μ o ω s t τ ≤ f.score μ o ω s t π

theorem exists_best {s t : ℤ} (ht : s ≤ t) {π : Trace} (hp : Valid o s t π) :
    ∃ τ : Trace, Valid o s t τ ∧ τ s = π s ∧ τ t = π t ∧ f.Best μ o ω s t τ := by
  let F := {e | ∃ τ : Trace, Valid o s t τ ∧ τ s = π s ∧ τ t = π t ∧
    e = f.score μ o ω s t τ}
  have hn : F.Nonempty := ⟨_,π,hp,rfl,rfl,rfl⟩
  have hf : F.Finite := by
    refine (f.scores_finite μ o ω ht (π t)).subset ?_
    rintro e ⟨τ,hτ,_,ha,he⟩
    exact ⟨τ,hτ,ha,he⟩
  obtain ⟨τ,hτ,ha,hb,he⟩ := hn.csSup_mem hf
  refine ⟨τ,hτ,ha,hb,?_⟩
  intro σ hσ hs ht
  rw [← he]
  exact le_csSup hf.bddAbove ⟨σ,hσ,hs.trans ha,ht.trans hb,rfl⟩

end LPP.InnerBox.Frame

