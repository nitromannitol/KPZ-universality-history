module

public import LPP.Targets.Keep
public import LPP.Targets.Price
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Prescriptions imply the two matrix bounds in condition (ii) -/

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

theorem Valid.matrix_of_flat (h : r.Valid zmin) (hj : j < r.p.N) {σ t : ℝ}
    (ha : (r.p.side σ j).Agree (r.p.stop j) (r.p.start (j+1)) r.d r.q ω)
    (hf : (r.p.side σ j).Flat (r.p.stop j) (r.p.start (j+1)) r.d r.q (r.F j) r.ξ t ω)
    (ht : |t| ≤ 10*r.B/r.p.N*r.A + 3/(r.p.N:ℝ)^2*r.A) :
    ω ∈ r.matrix j σ := by
  refine ⟨ha,?_⟩
  intro i hi k hk he
  rw [sub_zero,one_mul]
  exact (h.scale hj).entries ht (hf i hi k hk he)

theorem Valid.restrict (h : r.Valid zmin) (hj : j < r.p.N) {σ t : ℝ}
    (ha : ω ∈ r.matrix j σ)
    (hf : (r.p.side σ j).Flat (r.p.stop j) (r.p.start (j+1)) r.d r.q (r.F j) r.ξ t ω) :
    ∃ F ξ : ℝ, ξ*F ≤ r.ξ*r.A ∧
      (r.p.side σ j).Restricted (r.p.stop j) (r.p.start (j+1)) r.d r.q F ξ t ω :=
  ⟨_,_,mul_le_mul_of_nonneg_left (h.scale hj).small h.pos.le, restricted ha.1 hf⟩

theorem Valid.proceed (h : r.Valid zmin) (hp : r.Bounded P Q) (hj : j < r.p.N)
    (hy : y₀ ∈ Icc (-4*r.B) (4*r.B)) (he : η ∈ r.early P Q y₀ j)
    (hc : Control ζ (r.p.stop j) (r.p.start (j+1)) r.p.v r.p.c r.p.W r.d r.q
      r.A (r.F j) (r.u j) r.p.N r.C r.c r.B r.L r.p.g)
    (hr : (r.p.side 1 j).Agree (r.p.stop j) (r.p.start (j+1)) r.d r.q ζ)
    (hl : (r.p.side (-1) j).Agree (r.p.stop j) (r.p.start (j+1)) r.d r.q ζ)
    (hf : (r.p.side 1 j).Flat (r.p.stop j) (r.p.start (j+1)) r.d r.q (r.F j) r.ξ 0 ζ)
    (hg : (r.p.side (-1) j).Flat (r.p.stop j) (r.p.start (j+1)) r.d r.q (r.F j) r.ξ
      (r.target P Q y₀ η) ζ) : splice (r.stations j) (η,ζ) ∈ r.early P Q y₀ (j+1) := by
  have hh := h.keep he ζ
  refine ⟨hh.1,?_⟩
  intro i hi
  rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hij | hij
  · exact hh.2 i hij
  subst i
  rw [h.splice_target]
  have ht : |r.target P Q y₀ η| ≤ 10*r.B/r.p.N*r.A + 3/(r.p.N:ℝ)^2*r.A := by
    refine (h.scale hj).extend hy (h.base hp he.1) ?_
    simp only [target,sub_self,abs_zero]
    have ha := h.long
    positivity
  have hu := (r.reads_link j).inter
    ((reads_flat (r.p.side 1 j) _ _ r.d r.q (r.F j) r.ξ 0).inter
    (reads_flat (r.p.side (-1) j) _ _ r.d r.q (r.F j) r.ξ (r.target P Q y₀ η)))
  exact (hu.splice_iff (Subset.refl _) η ζ).mpr
    ⟨⟨hc,h.matrix_of_flat hj hr hf (h.scale hj).zero,h.matrix_of_flat hj hl hg ht⟩,hf,hg⟩

end Frame
end LPP.Targets
