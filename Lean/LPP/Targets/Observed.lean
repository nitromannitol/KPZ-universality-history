module

public import LPP.Targets.Matrix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The observed right score and the predicted left score, pp. 108–109 -/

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

theorem Valid.end_lt (h : r.Valid zmin) : r.p.N - 1 < r.p.N := by
  have := h.count
  omega

def rightScore (r : Frame) (P Q : ℤ → ℝ) (η ζ : ArrayEnv) : ℝ :=
  r.p.V 1 P Q r.d r.q (splice (r.stations (r.p.N-1)) (η,ζ))

def offer (r : Frame) (P Q : ℤ → ℝ) (η : ArrayEnv) :=
  r.p.offer (-1) P Q r.d r.q η

theorem Valid.right_close (h : r.Valid zmin)
    (he : η ∈ r.early P Q y₀ (r.p.N-1))
    (hr : (r.p.side 1 (r.p.N-1)).Restricted (r.p.stop (r.p.N-1))
      (r.p.start ((r.p.N-1)+1)) r.d r.q (r.F (r.p.N-1)) r.ξ 0 ζ) :
    |r.rightScore P Q η ζ - r.p.V0 1 P Q r.d r.q η| ≤ r.p.N*(r.ξ*r.A) := by
  let j := r.p.N-1
  let ρ := splice (r.stations j) (η,ζ)
  have hk := h.keep he ζ
  have ho := h.opens hk.1 1 (by norm_num)
  have ht : r.p.Targets 1 r.d r.q 0 (r.ξ*r.A) ρ r.p.N := by
    intro i hi
    rcases lt_or_eq_of_le (show i ≤ j by unfold j; omega) with hl | hl
    · obtain ⟨hh,hf,_⟩ := hk.2 i hl
      exact h.restrict hi hh.2.1 hf
    subst i
    refine ⟨_,_,mul_le_mul_of_nonneg_left (h.scale h.end_lt).small h.pos.le,
      restricted_of_eq hr ?_⟩
    intro z hz
    have hh : z ∈ r.stations j := hz.2
    simp only [ρ,splice,hh,ite_true]
  have hv := (Plan.V_close h.time h.space (by norm_num : |(1:ℝ)| = 1) ho P Q ht).2
  rw [mul_zero,add_zero] at hv
  unfold ρ at hv
  rw [h.splice_V0] at hv
  exact hv

theorem Valid.left_close (h : r.Valid zmin)
    (he : η ∈ r.early P Q y₀ (r.p.N-1)) :
    let j := r.p.N-1
    let X := r.offer P Q η
    (r.p.side (-1) j).Lists X ∧
    |X.m - (r.p.V0 (-1) P Q r.d r.q η + ((r.p.N:ℝ)-1)*r.target P Q y₀ η)| ≤
      ((r.p.N:ℝ)-1)*(r.ξ*r.A) ∧
    ∀ ζ : ArrayEnv, (r.p.side (-1) j).Agree (r.p.stop j) (r.p.start (j+1)) r.d r.q ζ →
      r.p.V (-1) P Q r.d r.q (splice (r.stations j) (η,ζ)) =
      value X (r.p.stop j) (r.p.start (j+1)) (r.p.link (-1) j) r.d r.q ζ := by
  intro j X
  have ho := h.opens he.1 (-1) (by norm_num)
  have ht : r.p.Targets (-1) r.d r.q (r.target P Q y₀ η) (r.ξ*r.A) η j := by
    intro i hi
    obtain ⟨hh,_,hf⟩ := he.2 i hi
    exact h.restrict (hi.trans h.end_lt) hh.2.2 hf
  obtain ⟨hd,hm,hv⟩ := Plan.offer_close h.time h.space
    (by norm_num : |(-1:ℝ)| = 1) ho P Q ht
  rw [Nat.cast_sub h.time.count,Nat.cast_one] at hm
  refine ⟨hd,hm,?_⟩
  intro ζ ha
  have hr := reads_agree (r.p.side (-1) j) (r.p.stop j) (r.p.start (j+1)) r.d r.q
  refine (hv (splice (r.stations j) (η,ζ)) ?_
    ((hr.splice_iff (Subset.refl _) η ζ).mpr ha)).2.trans ?_
  · intro z hz
    have hn : z ∉ r.stations j := hz
    simp only [splice,hn,ite_false]
  apply Plan.value_eq_of_eq
  intro z _ hz
  have hh : z ∈ r.stations j := hz
  simp only [splice,hh,ite_true]

end Frame
end LPP.Targets
