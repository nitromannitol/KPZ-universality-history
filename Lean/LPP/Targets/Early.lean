module

public import LPP.Targets.Matrix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Prescribing the first n connection matrices, p. 108 -/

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

theorem early_probability (h : r.Valid zmin) (hm : 0 < m) (hb : 0 < b)
    (ht : r.tested μ U m b ω) (hp : r.Bounded P Q)
    (hy : y₀ ∈ Icc (-4*r.B) (4*r.B)) (hn : n ≤ r.p.N) :
    m^(r.p.N+1)*(b*r.ξ^2)^n ≤ (iid μ).real (test U ω (r.early P Q y₀ n)) := by
  induction n with
  | zero =>
    have he : r.early P Q y₀ 0 = r.allRewards := by
      ext η
      simp [early]
    rw [he,pow_zero,mul_one]
    exact Successive.rewards (E:=r.reward) h.time hm.le (fun _ _ => Reward.reads_success ..) ht.1
  | succ j ih =>
    have hj : j < r.p.N := hn
    have ha : 0 ≤ b*r.ξ^2 := mul_nonneg hb.le (sq_nonneg _)
    rw [pow_succ (b*r.ξ^2),← mul_assoc]
    refine (mul_le_mul_of_nonneg_right (ih hj.le) ha).trans (Successive.step
      (D:=r.stations j) (r.measurable_early P Q y₀ j) (r.measurable_early P Q y₀ (j+1)) ha ?_)
    intro η he
    obtain ⟨G,_,hg,hc⟩ := ht.2 j hj
    have hf := h.scale hj
    have hz : |(0:ℝ)| ≤ r.F j := by simpa using hf.short.le
    refine ((hc 0 hz).1 (r.target P Q y₀ η) (hf.aim hy (h.base hp he.1))).trans
      (measureReal_mono ?_)
    rintro ζ ⟨hg',hr,hl,h₁,h₂⟩
    exact h.proceed hp hj hy he (hg _ hg') hr hl h₁ h₂

end Frame
end LPP.Targets
