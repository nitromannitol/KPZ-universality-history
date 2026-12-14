module

public import LPP.Targets.Observed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Choosing the target after seeing the right array, p. 109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes ConnectionScale RewardTrial Routes
namespace Frame

variable {r : Frame} {zmin y₀ m b : ℝ} {P Q : ℤ → ℝ} {ω η ζ : ArrayEnv}
    {n j : ℕ} {U : Set Site} {μ : Measure ℝ} [IsProbabilityMeasure μ]
variable {I : Set ℝ} {ρ : ArrayEnv}

def requested (r : Frame) (P Q : ℤ → ℝ) (η ζ : ArrayEnv) (I : Set ℝ) :=
  lastSet I r.A (r.offer P Q η).m (r.rightScore P Q η ζ)

theorem Valid.requested_le (h : r.Valid zmin) (hp : r.Bounded P Q)
    (hy : y₀ ∈ Icc (-4*r.B) (4*r.B)) (hi : ∀ y ∈ I, |y-y₀| ≤ r.ξ)
    (he : η ∈ r.early P Q y₀ (r.p.N-1))
    (hr : (r.p.side 1 (r.p.N-1)).Restricted (r.p.stop (r.p.N-1))
      (r.p.start ((r.p.N-1)+1)) r.d r.q (r.F (r.p.N-1)) r.ξ 0 ζ)
    {t : ℝ} (ht : t ∈ r.requested P Q η ζ I) :
    |t| ≤ 10*r.B/r.p.N*r.A + 3/(r.p.N:ℝ)^2*r.A :=
  (h.scale h.end_lt).extend hy (h.base hp he.1) (lastSet_near h.long
    (h.scale h.end_lt).count hi (h.left_close he).2.1 (h.right_close he hr) ht)

theorem Valid.finish (h : r.Valid zmin) (hp : r.Bounded P Q)
    (hy : y₀ ∈ Icc (-4*r.B) (4*r.B)) (hi : ∀ y ∈ I, |y-y₀| ≤ r.ξ)
    (he : η ∈ r.early P Q y₀ (r.p.N-1)) :
    let j := r.p.N-1
    let s := r.p.stop j
    let t := r.p.start (j+1)
    (r.p.side 1 j).Restricted s t r.d r.q (r.F j) r.ξ 0 ζ →
    (∀ a ∈ (r.p.side 1 j).sites s t, ρ a = ζ a) →
    Control ρ s t r.p.v r.p.c r.p.W r.d r.q r.A (r.F j) (r.u j)
      r.p.N r.C r.c r.B r.L r.p.g →
    (r.p.side 1 j).Agree s t r.d r.q ρ →
    (r.p.side (-1) j).Agree s t r.d r.q ρ →
    (r.p.side 1 j).Flat s t r.d r.q (r.F j) r.ξ 0 ρ →
    (r.p.side (-1) j).PricedHit s t r.d r.q (r.F j) r.ξ
      (r.offer P Q η) (r.requested P Q η ζ I) ρ →
    splice (r.stations j) (η,ρ) ∈ r.S ∩ r.difference P Q ⁻¹' I := by
  intro j s t hr heq hc ha hd hf hl
  have hk := h.keep he ρ
  refine ⟨⟨hk.1,?_⟩,?_⟩
  · intro i hh
    rcases lt_or_eq_of_le (show i ≤ j by unfold j; omega) with hi' | hi'
    · exact (hk.2 i hi').1
    subst i
    exact ((r.reads_link j).splice_iff (Subset.refl _) η ρ).mpr
      ⟨hc,h.matrix_of_flat h.end_lt ha hf (h.scale h.end_lt).zero,
        h.matrix_of_flat h.end_lt hd hl.2 (h.requested_le hp hy hi he hr hl.1)⟩
  have hv : r.rightScore P Q η ρ = r.rightScore P Q η ζ :=
    splice_V 1 P Q r.d r.q h.end_lt η heq
  change (r.p.V (-1) P Q r.d r.q (splice (r.stations j) (η,ρ)) -
    r.rightScore P Q η ρ)/r.A ∈ I
  rw [(h.left_close he).2.2 ρ hd,hv]
  exact (lastSet_hit I r.A (r.offer P Q η).m _ (r.rightScore P Q η ζ)).mp hl.1

end Frame
end LPP.Targets
