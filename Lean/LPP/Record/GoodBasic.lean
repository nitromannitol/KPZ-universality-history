module

public import LPP.Record.EntranceBasic

/-! # Slabs with bounded shape cost and bounded score, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary LowerTail Shape

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
  (D F : ℝ) (l : ℕ)

/-- The actual segment between entrances has moderate displacement cost and score. -/
def G : Set State :=
  {s | H * deficit μ p (((K H (l+1) s - K H l s : ℤ):ℝ)/H) ≤ D * costScale μ p hH ∧
    R p (price μ p) hH l s ≤ F * costScale μ p hH}

theorem measurableSet_G : MeasurableSet (G μ p hH D F l) := by
  have hd : Measurable (fun s =>
      H * deficit μ p (((K H (l+1) s - K H l s : ℤ):ℝ)/H)) :=
    (measurable_of_countable (fun k : ℤ => H * deficit μ p ((k:ℝ)/H))).comp
      ((measurable_K H (l+1)).sub (measurable_K H l))
  exact (measurableSet_le hd measurable_const).inter
    (measurableSet_le (measurable_R p (price μ p) hH l) measurable_const)

end LPP.Record
