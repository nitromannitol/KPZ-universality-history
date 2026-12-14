module

public import LPP.Slab.RecordCompare
public import LPP.Slab.Nearby

/-! # A common comparison height for nearby labels, (6.12) on p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

/-- The height where the two labels are compared, together with the
estimates needed to pass back to H. The same exponent β applies to both
labels. -/
structure CompareHeight (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b : ℝ) {H h : ℤ}
    (hH : 0 < H) (hh : 0 < h) (α β c C : ℝ) : Prop where
  le : h ≤ H
  dyadic : ∃ j : ℕ, h = 2^j
  cost_b : costScale μ b hh ≤ C * costScale μ p hh
  cost_p : costScale μ p hh ≤ C * costScale μ b hh
  width_b : (width μ b hh:ℝ) ≤ C * width μ p hh
  width_p : (width μ p hh:ℝ) ≤ C * width μ b hh
  cost_delta : costScale μ p hh ≤ C * (|p-b| * width μ b hh)
  power : costScale μ b hH ≤ C * ((width μ b hH:ℝ) / width μ b hh)^β * costScale μ b hh
  ratio_lower : c * ((width μ p hh:ℝ) / width μ p hH)^β ≤ costScale μ p hh / costScale μ p hH
  ratio_upper : costScale μ p hh / costScale μ p hH ≤ C * ((width μ p hh:ℝ) / width μ p hH)^α
  label_lower : c * (|p-b| * width μ p hH / costScale μ p hH *
    ((width μ p hh:ℝ) / width μ p hH)) ≤ costScale μ p hh / costScale μ p hH
  label_upper : costScale μ p hh / costScale μ p hH ≤ C * (|p-b| * width μ p hH /
    costScale μ p hH * ((width μ p hh:ℝ) / width μ p hH))
  small_lower : c * (1 + |p-b| * width μ p hH / costScale μ p hH)^(-1/(1-β)) ≤
    (width μ p hh:ℝ) / width μ p hH
  width_lower : c * (1 + |p-b| * width μ p hH / costScale μ p hH)^(-1/(1-β)) ≤
    (width μ b hH:ℝ) / width μ p hH
  cost_upper : costScale μ p hh / costScale μ p hH ≤
    C * (1 + |p-b| * width μ p hH / costScale μ p hH)^(-α/(1-α))

end LPP.Slab
