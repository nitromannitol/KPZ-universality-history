module

public import LPP.BlockDensity.Condition
public import LPP.BlockDensity.Sites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A finite family of possible maximizing segments, p. 92

After conditioning, two maximizing paths with the same segment give
the same additive offset from the sum along that segment. No measurable
selection of the maximizing exterior pieces is needed.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {k : ℕ}
    {S : Set Site} {G H : Set ArrayEnv} {A : ℝ} {E : Set ℝ}

private theorem single_segment (hμ : ConditionB μ) (hk : Regular μ k)
    {u : Fin k → Site} (hu : Function.Injective u) (hA : 0 < A) (hE : MeasurableSet E)
    {V : ArrayEnv → ℝ} {F : Set ArrayEnv}
    (hh : ∀ η ∈ F, V η ∈ E)
    (h : ∀ η ∈ F, ∀ ξ ∈ F,
      A * V η - (∑ i, η (u i)) ≤ A * V ξ - (∑ i, ξ (u i))) :
    iid μ F ≤ ENNReal.ofReal (bound μ k * A) * volume E := by
  rcases F.eq_empty_or_nonempty with he | ⟨ξ,hξ⟩
  · rw [he,measure_empty]
    exact bot_le
  let c := A * V ξ - ∑ i, ξ (u i)
  refine le_trans (measure_mono ?_) (normalized_density hμ hk hu c hA hE)
  intro η hη
  have hf : A * V η - ∑ i, η (u i) = c := le_antisymm (h η hη ξ hξ) (h ξ hξ η hη)
  rw [mem_ofPred,← hf,show
      ((∑ i, η (u i)) + (A * V η - ∑ i, η (u i)))/A = V η by
        rw [div_eq_iff hA.ne']; ring]
  exact hh η hη

/-- An active affine summand at ω. Only comparison with arrays in H
having the same exposed exterior is needed. -/
def Active (S : Set Site) (H : Set ArrayEnv) (V : ArrayEnv → ℝ) (A : ℝ)
    (u : Fin k → Site) (ω : ArrayEnv) : Prop :=
  (∀ i, u i ∈ S) ∧ ∀ ξ ∈ H, (∀ v, v ∉ S → ω v = ξ v) →
    A * V ω - (∑ i, ω (u i)) ≤ A * V ξ - (∑ i, ξ (u i))

/-- Conditional union bound. The finite family can include segments
which cannot be used by any admissible path. -/
theorem active_density (hμ : ConditionB μ) (hk : Regular μ k)
    {ι : Type*} [Fintype ι] (u : ι → Fin k → Site) (hu : ∀ j, Function.Injective (u j))
    (hA : 0 < A) (hE : MeasurableSet E) (hG : Outside S G) (hH : MeasurableSet H)
    (V : ArrayEnv → ℝ)
    (h : ∀ ω ∈ H, V ω ∈ E ∧ ∃ j, Active S H V A (u j) ω) :
    iid μ (G ∩ H) ≤ ENNReal.ofReal (bound μ k * Fintype.card ι * A) * volume E * iid μ G := by
  apply splice_le hG hH
  intro ω _
  let w := fun η => splice S (ω,η)
  let F := fun j => {η | w η ∈ H ∧ Active S H V A (u j) (w η)}
  have hex : {η | splice S (ω,η) ∈ H} ⊆ ⋃ j, F j := by
    intro η hη
    obtain ⟨j,hj⟩ := (h (w η) hη).2
    exact mem_iUnion.mpr ⟨j,hη,hj⟩
  have hb (j : ι) : iid μ (F j) ≤ ENNReal.ofReal (bound μ k * A) * volume E := by
    apply single_segment (F := F j) hμ hk (hu j) hA hE (V := V ∘ w) (fun η hη => (h _ hη.1).1)
    intro η hη ξ hξ
    have h₁ := hη.2.2 (w ξ) hξ.1 (fun v hv => by simp [w,splice,hv])
    have he (ζ : ArrayEnv) : (∑ i, w ζ (u j i)) = ∑ i, ζ (u j i) :=
      Finset.sum_congr rfl (fun i _ => ite_eq_left (hη.2.1 i))
    rw [he,he] at h₁
    exact h₁
  refine ((measure_mono hex).trans (measure_iUnion_le _)).trans ?_
  rw [tsum_fintype]
  refine (Finset.sum_le_sum (fun j _ => hb j)).trans_eq ?_
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,← mul_assoc,
    ← ENNReal.ofReal_natCast,← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
  congr 2
  ring

end LPP.BlockDensity
