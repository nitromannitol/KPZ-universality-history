module

public import LPP.Alternation.Mark
import Mathlib.Tactic.Linarith

/-! # Exchanging segments between successive meetings, Lemma 7.6 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Alternation
open Layer LocalKernel BlockDensity

variable {a b a' b' u w : Site} {π : Path a b} {τ : Path a' b'}
    {ω : ArrayEnv} {A d q ε : ℝ}

/-- The two exchanged paths preserve the total score. Optimality of
the second path up to ε thus bounds the loss of the first path. -/
theorem exchange {S : Set Site} (hπ : Near ω d q A ε π) (hτ : Near ω d q A ε τ)
    (hu : π.Visits u) (hu' : τ.Visits u) (hw : π.Visits w) (hw' : τ.Visits w)
    (huw : layer u ≤ layer w)
    (h₁ : ∀ z : Site, π.Visits z → (layer z ≤ layer u ∨ layer w ≤ layer z) → z ∈ S)
    (h₂ : ∀ z : Site, τ.Visits z → layer u ≤ layer z → layer z ≤ layer w → z ∈ S) :
    ∃ σ : Path a b, Stays S σ ∧ Near ω d q A (2*ε) σ := by
  obtain ⟨l,m,r,he⟩ := split_visits hu hw huw
  obtain ⟨l',m',r',he'⟩ := split_visits hu' hw' huw
  refine ⟨l.append (m'.append r),?_,?_⟩
  · rw [stays_append,stays_append]
    refine ⟨?_,?_,?_⟩

    · intro z hz
      apply h₁ z _ (.inl (visit_layer hz).2)
      rw [he]
      exact visits_append_iff.mpr (.inl hz)
    · intro z hz
      apply h₂ z _ (visit_layer hz).1 (visit_layer hz).2
      rw [he']
      exact visits_append_iff.mpr (.inr (visits_append_iff.mpr (.inl hz)))
    intro z hz
    apply h₁ z _ (.inr (visit_layer hz).1)
    rw [he]
    exact visits_append_iff.mpr (.inr (visits_append_iff.mpr (.inr hz)))
  have hle := centeredArrival_le_K ω d q (l'.append (m.append r'))
  subst π τ
  unfold Near at hπ hτ ⊢
  simp only [Path.centeredArrival_append] at hπ hτ hle ⊢
  linarith only [hπ,hτ,hle]

end LPP.Alternation
