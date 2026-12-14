module

public import LPP.Slab.LowRecord
public import LPP.Slab.DeficitScore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A finite lower bound at the tilted label, pp. 76–77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {b D x a : ℝ}

/-- At the minimizing endpoint, the expected negative part at b is at
most the scale V. If V < A, each sufficiently low score at p therefore
costs at least A in this negative part. -/
theorem tilt_loss_lower (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hb : (∫ x, x ∂μ) < b) (hH : 0 < H)
    (hprob : a ≤ (iid μ).real (lowStarts p (price μ p) hH 0
      (-(2*D+2)*costScale μ p hH) 0))
    (htransfer : ∀ ω, |endpointValue ω p (price μ p) hH
        (Int.natCast_nonneg (firstMin μ b hH)) -
        endpointValue ω b (price μ b) hH (Int.natCast_nonneg (firstMin μ b hH))| ≤
        costScale μ b hH + 2*D*costScale μ p hH) :
    min 1 a ≤ costScale μ b hH / costScale μ p hH := by
  have hA := costScale_pos hμ hp hH
  by_cases hv : costScale μ p hH ≤ costScale μ b hH
  · exact (min_le_left ..).trans ((one_le_div hA).mpr hv)
  let j := firstMin μ b hH
  let X (ω : Site → ℝ) := endpointValue ω b (price μ b) hH (Int.natCast_nonneg j)
  have hi : Integrable (fun ω ↦ (X ω)⁻) (iid μ) :=
    (integrable_endpoint hμ b (price μ b) hH (Int.natCast_nonneg j)).neg.sup (integrable_const _)
  have hm := mul_meas_ge_le_integral_of_nonneg
    (ae_of_all _ fun _ ↦ negPart_nonneg _) hi (costScale μ p hH)
  have he := endpoint_loss_le hμ hb hH (firstMin μ b hH)
  rw [firstMin_spec hμ hb] at he
  have ha : a ≤ (iid μ).real {ω | costScale μ p hH ≤ (X ω)⁻} := by
    refine hprob.trans (measureReal_mono ?_)
    intro ω hω
    have hz := hω 0 le_rfl j
    have hid : translate 0 ω = ω := by funext v; simp [translate]
    have hid' : translate (0,0) ω = ω := hid
    simp only [Nat.cast_zero, hid, hid'] at hz
    have ht := (abs_le.mp (htransfer ω)).1
    change costScale μ p hH ≤ (X ω)⁻
    refine le_trans ?_ (show -X ω ≤ (X ω)⁻ from le_sup_left)
    dsimp only [X,j] at hz ⊢
    linarith only [ht,hz,hv]
  refine (min_le_right ..).trans ((le_div_iff₀' hA).mpr ?_)
  exact (mul_le_mul_of_nonneg_left ha hA.le).trans (hm.trans he)

/-- A fixed sublevel gives a strictly positive lower bound for V/A.
The constant may depend on D and is uniform over all points in that sublevel. -/
theorem tilt_cost_lower (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ (a : ℝ) (H₀ : ℤ), 0 < a ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ {x b : ℝ}, 0 < x → b = (p + deriv (crossSection μ) x)/2 →
      H * deficit μ p x ≤ D * costScale μ p hH →
        a ≤ costScale μ b hH / costScale μ p hH := by
  obtain ⟨a,H₀,ha,hH₀,h⟩ := low_at_record hμ hp₀ hI hα hB zero_lt_one
    (show 0 < 2*D+2 by linarith)
  refine ⟨min 1 a,H₀,lt_min zero_lt_one ha,hH₀,?_⟩
  intro p hp H hH hlarge hr x b hx he hd
  have hp' := hp₀.trans_le hp.1
  have hW : (1:ℝ) ≤ width μ p hH := by
    exact_mod_cast (show 1 ≤ width μ p hH from widthAt_pos hμ hp' le_rfl)
  exact tilt_loss_lower hμ hp' (mean_lt_tilt hμ hp' hx he) hH
    (h p hp hH hlarge hr 0 (by simpa using hW) 0) (tilt_firstMin hμ hp' hx he hH hd)

end LPP.Slab
