module

public import LPP.PieceTest.Decay
public import LPP.PieceTest.Stationary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Choosing a common exponent for the short-interval test -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

def multiplier (R η ξ : ℝ) (j : ℕ) := decay (-ξ) j * (R+3)^(2+η)

structure Budget (θ d η R K ξ τ : ℝ) (j : ℕ) : Prop where
  gain : (decay (-ξ) j * log (2+R) + multiplier R η ξ j * 4^η)*(decay 1 j)^θ ≤ d*decay τ j
  energy : multiplier R η ξ j * (decay 1 j + decay τ j)^η ≤ decay (2*ξ) j
  span : decay τ j + decay τ j ≤ decay (2*ξ) j
  time : K*decay (2*ξ) j ≤ (1/6)*decay ξ j

variable {θ d η R K ξ τ κ : ℝ}

theorem budget (h : Rates θ η κ ξ τ) (hd : 0 < d) (hη : 0 < η) (hR : 0 ≤ R) (K : ℝ) :
    ∀ᶠ j : ℕ in atTop, Budget θ d η R K ξ τ j := by
  have hξ := h.small.1
  filter_upwards [faster h.first (log (2+R)+(R+3)^(2+η)*4^η) hd,
    faster h.second ((R+3)^(2+η)*2^η) zero_lt_one,
    faster h.movement 2 zero_lt_one,
    faster (by linarith only [hξ] : ξ < 2*ξ) K (by norm_num : (0:ℝ) < 1/6)] with j hg he hs ht
  refine ⟨?_,?_,?_,ht⟩
  · rw [decay_pow,one_mul,multiplier]
    rw [show θ-ξ = -ξ+θ by ring,← decay_mul] at hg
    linarith only [hg]
  · simp only [one_mul] at he
    have hx : (decay 1 j + decay τ j)^η ≤ (2*decay τ j)^η :=
      Real.rpow_le_rpow (add_nonneg (decay_pos ..).le (decay_pos ..).le)
        (by linarith only [decay_mono h.drift.2 j]) hη.le
    have hp : 0 < multiplier R η ξ j := mul_pos (decay_pos ..) (by positivity)
    refine (mul_le_mul_of_nonneg_left hx hp.le).trans ?_
    rw [Real.mul_rpow (by norm_num) (decay_pos ..).le,decay_pow,multiplier]
    rw [show τ*η-ξ = -ξ+τ*η by ring,← decay_mul] at he
    linarith only [he]
  · linarith only [hs]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c : ℝ} {l U : ℤ}
    {hU : 0 < U} {σ : State} {j : ℕ}

theorem setup (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (h : Rates θ η κ ξ τ) (hθ : 0 < θ) (hd : 0 < d) (hη : 0 < η) (hR : 0 ≤ R)
    (hb : Budget θ d η R K ξ τ j) (hi : Input μ p hU l c R θ d η (decay (-ξ) j) σ) :
    ShortSetup μ p hU l c (decay (-ξ) j) (multiplier R η ξ j) d θ η R
      (decay 1 j) (decay τ j) σ := by
  have hv := fraction_mem (Contact.ρ_pos hμ hp)
  have hw : 0 < width μ p hU := widthAt_pos hμ hp le_rfl
  refine ⟨hi.1,?_,?_,hi.2.1,hi.2.2,hθ,hη,(decay_pos ..).le,?_,hd,
    ⟨decay_pos ..,decay_le_one zero_le_one _⟩,⟨(decay_pos ..).le,decay_le_one h.drift.1.le _⟩,
    hb.gain⟩
  · exact (abs_of_pos hv.1).le.trans hv.2.le
  · exact_mod_cast (show 1 ≤ width μ p hU from hw)
  exact mul_nonneg (decay_pos ..).le (by positivity)

end LPP.PieceTest
