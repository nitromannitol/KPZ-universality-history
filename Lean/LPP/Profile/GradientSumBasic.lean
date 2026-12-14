module

public import LPP.Profile.GradientControl
public import LPP.Profile.TranslationFreeze
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Ring

/-!
# One common majorant for all spatial differences in a window, pp. 57–58

An edge estimate is chosen before the profile and the lift. Summing
these estimates keeps the same order of quantifiers, and bounds every
pair of stations in the interval, including pairs in reverse order.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary

theorem abs_sub_sub_le_sum_steps {j l : ℤ} {f g b : Row}
    (hb : ∀ t ∈ Ico j l, 0 ≤ b t)
    (hf : ∀ t ∈ Ico j l, |(f (t+1)-f t) - (g (t+1)-g t)| ≤ b t)
    {i k : ℤ} (hi : i ∈ Icc j l) (hk : k ∈ Icc j l) :
    |(f i - f k) - (g i - g k)| ≤ ∑ t ∈ Finset.Ico j l, b t := by
  have h {u v : ℤ} (hu : j ≤ u) (huv : u ≤ v) (hv : v ≤ l) :
      |(f v - f u) - (g v - g u)| ≤ ∑ t ∈ Finset.Ico j l, b t := by
    have hsub : Finset.Ico u v ⊆ Finset.Ico j l := by
      intro t ht
      have hh := Finset.mem_Ico.mp ht
      exact Finset.mem_Ico.mpr ⟨hu.trans hh.1, hh.2.trans_le hv⟩
    rw [← sum_Ico_step f huv, ← sum_Ico_step g huv, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs ..).trans ?_
    refine (Finset.sum_le_sum fun t ht => hf t (Finset.mem_Ico.mp (hsub ht))).trans ?_
    exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun t ht _ => hb t (Finset.mem_Ico.mp ht)
  rcases le_total k i with he | he
  · exact h hk.1 he hi.2
  · rw [show (f i - f k) - (g i - g k) = -((f k - f i) - (g k - g i)) by ring, abs_neg]
    exact h hi.1 he hk.2

variable {ν : ProbabilityMeasure State} {d R : ℝ} {n : ℕ}

/-- The same error works for any two output stations and all middle inputs.
The norm bound depends on the interval length, not on where the interval lies. -/
theorem GradientControl.interval (hc : GradientControl ν d n R) (hR : 0 ≤ R)
    {j : ℤ} {r : ℕ} (hw : ∀ i ∈ Ico j (j+r), 2 * |i| + 2 ≤ (n:ℤ)) :
    ∃ E : State → ℝ, Measurable E ∧ (∀ σ, 0 ≤ E σ) ∧
      eLpNorm E 2 (ν : Measure State) ≤ ENNReal.ofReal ((r:ℝ)*R) ∧
      ∀ᵐ σ ∂(ν : Measure State), ∀ a : ℝ, |a| ≤ 1/8 →
        ∀ m : Row, Middle d a (pinned (-(n:ℤ)) σ) m →
        ∀ i ∈ Icc j (j+r), ∀ k ∈ Icc j (j+r),
          |(Qs (later n σ) n m i - Qs (later n σ) n m k) -
            (Qs (later n σ) n (pinned (-(n:ℤ)) σ) i -
             Qs (later n σ) n (pinned (-(n:ℤ)) σ) k)| ≤ E σ := by
  choose! e hm hn hb he using fun i (hi : i ∈ Ico j (j+r)) => hc i (hw i hi)
  let S := Finset.Ico j (j+r)
  refine ⟨∑ i ∈ S, e i, ?_, ?_, ?_, ?_⟩
  · rw [show ∑ i ∈ S, e i = fun σ => ∑ i ∈ S, e i σ by funext σ; rw [Finset.sum_apply]]
    exact Finset.measurable_sum _ fun i hi => hm i (Finset.mem_Ico.mp hi)
  · intro σ
    rw [Finset.sum_apply]
    exact Finset.sum_nonneg fun i hi => hn i (Finset.mem_Ico.mp hi) σ
  · refine (eLpNorm_sum_le (by norm_num : (1:ℝ≥0∞) ≤ 2)).trans ?_
    refine (Finset.sum_le_sum fun i hi => hb i (Finset.mem_Ico.mp hi)).trans_eq ?_
    have hcard : S.card = r := by rw [show S = Finset.Ico j (j+r) by rfl, Int.card_Ico]; omega
    rw [Finset.sum_const, hcard, nsmul_eq_mul,
      mul_comm (r:ℝ), ENNReal.ofReal_mul hR, ENNReal.ofReal_natCast, mul_comm]
  · filter_upwards [ae_all_iff.mpr (fun i => ae_all_iff.mpr (he i))] with σ hσ
    intro a ha m hm' i hi k hk
    rw [Finset.sum_apply]
    exact abs_sub_sub_le_sum_steps (b := fun t => e t σ) (fun t ht => hn t ht σ)
      (fun t ht => hσ t ht a ha m hm') hi hk

end LPP.Profile
