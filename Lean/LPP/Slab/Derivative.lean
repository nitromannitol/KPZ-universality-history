module

public import LPP.Slab.TiltInterval
public import LPP.Slab.TiltCost
public import LPP.Slab.TiltLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The derivative on a shape sublevel, Lemma 6.5, pp. 76–77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D : ℝ}

/-- Equation (6.10). Apply the lower bound from the low-score event
and the power upper bound to the same midpoint label. -/
theorem deriv_at_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ (C : ℝ) (H₀ : ℤ), 0 < C ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ x : ℝ, 0 ≤ x → H * deficit μ p x ≤ D * costScale μ p hH →
        |deriv (crossSection μ) x - p| ≤ C * costScale μ p hH / width μ p hH := by
  obtain ⟨q₀,q₁,r,hq₀,hJ,hr,hm⟩ := label_margin hp₀ hI
  obtain ⟨ε,_,C,β,hε,_,_,hβ,hub⟩ := tilt_cost_midpoint hμ hq₀ hJ hα hB zero_lt_one
  obtain ⟨H₁,hH₁,hi⟩ := midpoint_interval hμ hp₀ hI hD hε hr hm
  obtain ⟨a,H₂,ha,_,hlb⟩ := tilt_cost_lower hμ hp₀ hI hα.1 hB hD
  obtain ⟨M,hM,hbound⟩ := tilt_parameter_bound (C*D^β) ha (tiltExponent_pos hα hβ.2)
  refine ⟨2*M,max H₁ H₂,by positivity,hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hlarge hrec x hx hd
  let b := (p + deriv (crossSection μ) x)/2
  have he : b = (p + deriv (crossSection μ) x)/2 := rfl
  obtain ⟨hpos,hb,hclose⟩ := hi p hp hH ((le_max_left ..).trans hlarge) hx he hd
  have hlo := hlb p hp hH ((le_max_right ..).trans hlarge) hrec hpos he hd
  have hL := hbound (|p-b| * width μ p hH / costScale μ p hH) fun hl =>
    hlo.trans (hub p (hm p hp).1 b hb hH hrec hclose hl hpos he hD hd).1
  have hp' := hp₀.trans_le hp.1
  have hw : (0:ℝ) < width μ p hH := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  rw [midpoint_delta he, le_div_iff₀ hw]
  linarith only [(div_le_iff₀ (costScale_pos hμ hp' hH)).mp hL]

end LPP.Slab
