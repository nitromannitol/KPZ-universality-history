module

public import LPP.Layer.GridFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A dyadic test containing a prescribed path and either endpoint, p. 88 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail Slab Growth Frequency
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c c₀ z : ℝ} {s T : ℤ}
    {a b y : Site} {ω : Site → ℝ}

theorem test_at_endpoint (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hT : 0 < T) (hω : ω ∉ allFailures μ p hT s c₀ c z)
    (π : Path a b) (hs : s ≤ layer a) (hb : layer b ≤ s+T)
    (hab : layer a < layer b) (hy : y = a ∨ y = b) :
    ∃ u : ℤ, ∃ hu : 0 < u, u ≤ layer b-layer a ∧
      ∃ l : ℤ, |(l:ℝ)| ≤ |x (fraction (ρ μ p)) c₀ (width μ p hT) y|+1 ∧
        π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p (triplePos hu) +
          c * diam (fraction (ρ μ p)) (width μ p (triplePos hu)) π ≤
          4/c*z*Real.log ((2+|(l:ℝ)|)^2*((T:ℝ)/u)) := by
  let k := dyadicIndex (layer b-layer a)
  let u := (2:ℤ)^k
  have hu : 0 < u := dyadic_pos k
  have hk : k ∈ Finset.range (dyadicIndex T+1) :=
    Finset.mem_range.mpr (Nat.lt_succ_of_le (dyadicIndex_mono (by omega)))
  obtain ⟨hlo,hhi⟩ := dyadicIndex_bounds (sub_pos.mpr hab)
  obtain ⟨i,hi,hstart,hend⟩ := cut_cover hu hs (show layer a ≤ s+T by omega) hhi
  have hw {N : ℤ} (hN : 0 < N) : 0 < (width μ p hN:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  obtain ⟨l,hl,j,hj,hx⟩ := center_cover (fraction (ρ μ p)) c₀ (hw hT) (hw (triplePos hu)) y
  refine ⟨u,hu,hlo,l,hl,le_of_not_gt fun hbad => hω ?_⟩
  refine mem_iUnion₂.mpr ⟨k,hk,mem_iUnion.mpr ⟨l,?_⟩⟩
  refine mem_iUnion₂.mpr ⟨i,hi,mem_iUnion₂.mpr ⟨j,hj,?_⟩⟩
  refine ⟨a,b,π,hstart,hend,?_,hbad⟩
  rcases hy with rfl | rfl
  · exact Or.inl hx
  · exact Or.inr hx

end LPP.Layer
