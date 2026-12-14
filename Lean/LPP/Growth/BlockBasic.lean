module

public import LPP.Tube.StripBasic
import LPP.LowerTail.FreeUnique

/-!
# Exponential maximum between two blocks, p. 66

Use half-open intervals of columns. The score includes the weights up to,
but excluding, the first entrance into the top row. An empty family has
zero exponential maximum.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Growth

open LowerTail

variable {m j l x y : ℤ} {w : ℕ}

/-- From block zero on row zero to block `l` relative to `j` on row `m`. -/
def block (hm : 0 < m) (w : ℕ) (j : ℤ) (p q ξ : ℝ) (l : ℤ) (ω : Site → ℝ) : ℝ≥0∞ :=
  ⨆ x : ℤ, ⨆ _ : x ∈ Ico (0 : ℤ) (w : ℤ), ⨆ y : ℤ,
    ⨆ _ : y ∈ Ico (j + l*w) (j + (l+1)*w), ⨆ hy : x ≤ y,
      ENNReal.ofReal (Real.exp (ξ * endpointValue ω p q hm hy))

theorem measurable_block (hm : 0 < m) (w : ℕ) (j : ℤ) (p q ξ : ℝ) (l : ℤ) :
    Measurable (block hm w j p q ξ l) := by
  refine Measurable.iSup fun x => Measurable.iSup fun _ =>
    Measurable.iSup fun y => Measurable.iSup fun _ => Measurable.iSup fun hy => ?_
  have h : Measurable fun ω => endpointValue ω p q hm hy :=
    measurable_rowValue_of_rows (W := id) p q _ (fun v _ _ => measurable_pi_apply v)
  exact (measurable_const.mul h).exp.ennreal_ofReal

theorem le_block (hm : 0 < m) (p q ξ : ℝ) (ω : Site → ℝ)
    (hx : x ∈ Ico (0 : ℤ) (w : ℤ)) (hy : y ∈ Ico (j + l*w) (j + (l+1)*w)) (hxy : x ≤ y) :
    ENNReal.ofReal (Real.exp (ξ * endpointValue ω p q hm hxy)) ≤
      block hm w j p q ξ l ω := by
  refine le_iSup_of_le x (le_iSup_of_le hx (le_iSup_of_le y (le_iSup_of_le hy
    (le_iSup_of_le hxy ?_))))
  exact le_rfl

theorem block_eq_zero_of_empty (hm : 0 < m) (p q ξ : ℝ) (ω : Site → ℝ)
    (h : ∀ x ∈ Ico (0 : ℤ) (w : ℤ), ∀ y ∈ Ico (j + l*w) (j + (l+1)*w), y < x) :
    block hm w j p q ξ l ω = 0 := by
  refine le_antisymm (iSup_le fun x => iSup_le fun hx => iSup_le fun y =>
    iSup_le fun hy => iSup_le fun hxy => ?_) bot_le
  exact (not_lt_of_ge hxy (h x hx y hy)).elim

end LPP.Growth
