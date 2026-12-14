module

public import LPP.StartLaw.Basic
public import LPP.Layer.Prescribed
public import LPP.Layer.Bounded
public import LPP.Slab.LocalizationUnion
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Two-sided tail for all feasible pairs near the characteristic, (11.9) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.StartLaw
open Layer hiding Z
open Stationary Directional Shape Landscape LowerTail Contact NeighborWidth
open Profile (Z H pinned Row Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T i j k : ℤ} {s : State}
  {ω : Site → ℝ} {d q v R C c z : ℝ}

theorem prescribed_scaled (hμ : ConditionB μ) (hR : 0 ≤ R) (D : ℝ) :
    ∃ B C c : ℝ, 0 < B ∧ 0 < C ∧ 0 < c ∧
      ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T), ∀ {i j : ℤ} (hi : Feasible T j i),
      |(j:ℝ)-i-velocity μ d*T| ≤ D * W μ d hT →
      ∀ y : ℝ, 1 ≤ y → (iid μ).real {ω |
        B*y*A μ d hT < |K ω d (intercept (simplex μ) d) hi|} ≤ C*Real.exp (-c*y) := by
  have hI := label_interval hμ hR
  have hp := mean_lt_label hμ (-R)
  obtain ⟨B,hB,hb⟩ := slope_records hμ hR
  obtain ⟨P,C,c,hP,hC,hc,hl⟩ := prescribed hμ hp hI
    (by norm_num : (1/4:ℝ) ∈ Ioo (0:ℝ) 1) hB
  let U := max 2 D
  have hu : 2 ≤ U := le_max_left ..
  have hu' := zero_lt_two.trans_le hu
  let J := C*U^P
  let N := 2+label μ R+price μ (label μ (-R))
  have hn : 0 < N :=
    add_pos (add_pos zero_lt_two (label_pos hμ (mean_lt_label hμ R)))
      (label_pos hμ (mean_lt_price hμ hp))
  have hs := weightSpread_pos hμ
  have hC' := zero_lt_one.trans_le hC
  have hJ : 0 < J := by unfold J; positivity
  let F := max J (N*J/weightSpread μ)
  have hF : 0 < F := hJ.trans_le (le_max_left ..)
  refine ⟨F,C,c,hF,hC',hc,?_⟩
  intro d hd T hT i j hi hnear y hy
  have hw := W_pos hμ d hT
  have hA := A_pos hμ d hT
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hy' := zero_lt_one.trans_le hy
  have hlabel := label_mem hμ hd
  have hk (ω : Site → ℝ) : K ω d (intercept (simplex μ) d) hi =
      K ω (Shape.slope μ (label μ d)) (price μ (label μ d)) hi := by
    rw [slope_label hμ,price_label hμ]
  simp only [hk]
  rcases le_total J (T:ℝ) with hbig | hsmall
  · have hx : |x (velocity μ d) i (W μ d hT) (site i 0)| ≤ U := by
      simpa [x,site,layer] using hu'.le
    have hz : |x (velocity μ d) i (W μ d hT) (site j T)| ≤ U := by
      rw [x,layer_site,abs_div,abs_of_pos hw,div_le_iff₀ hw]
      change |(j:ℝ) - velocity μ d*T - i| ≤ _
      rw [sub_right_comm]
      exact hnear.trans (mul_le_mul_of_nonneg_right (le_max_right ..) hw.le)
    obtain ⟨_,hf⟩ := hl _ hlabel hT (hb d hd hT) hu hbig i (by simp only [layer_site,sub_zero];exact le_rfl)
      (by simp only [layer_site,Int.cast_zero,sub_zero]
          exact div_le_self ht.le (one_le_two.trans hu)) hx hz
    refine (measureReal_mono ?_).trans (hf y hy)
    intro ω he
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_left J (N*J/weightSpread μ)) hy'.le) hA.le) he
  have hf : N*J ≤ F*weightSpread μ := (div_le_iff₀ hs).mp (le_max_right ..)
  have he : N*T ≤ F*y*A μ d hT :=
    ((mul_le_mul_of_nonneg_left hsmall hn.le).trans hf).trans (mul_le_mul
      (le_mul_of_one_le_right hF.le hy)
      (costScale_lower hμ (mean_lt_label hμ d) hT).2 hs.le (by positivity))
  have hnull : iid μ {ω | F*y*A μ d hT <
      |K ω (Shape.slope μ (label μ d)) (price μ (label μ d)) hi|} = 0 := by
    apply measure_mono_null _ (ae_iff.mp hμ.ae_weights)
    exact fun ω hw' ha => not_lt_of_ge ((bounded_K hμ hp hlabel hT ha hi (by simp)).trans he) hw'
  rw [measureReal_def,hnull,ENNReal.toReal_zero]
  positivity

theorem pair_tail (hμ : ConditionB μ) (hR : 0 ≤ R) (D : ℝ) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T), ∀ {i j : ℤ} (hi : Feasible T j i),
      |(j:ℝ)-i-velocity μ d*T| ≤ D * W μ d hT →
      ∀ y : ℝ, 0 ≤ y → (iid μ).real {ω |
        y*A μ d hT < |K ω d (intercept (simplex μ) d) hi|} ≤ C*Real.exp (-c*y) := by
  obtain ⟨B,C,c,hB,hC,hc,h⟩ := prescribed_scaled hμ hR D
  refine ⟨max C (Real.exp c),c/B,by positivity,by positivity,?_⟩
  intro d hd T hT i j hi hnear y hy
  simpa only [Real.rpow_one] using Slab.rescale_stretched_tail (D:=C) hB hc zero_lt_one
    (fun z => (iid μ).real {ω | z*A μ d hT < |K ω d (intercept (simplex μ) d) hi|})
    (fun _ => measureReal_le_one)
    (fun z hz => by rw [Real.rpow_one]; exact h d hd hT hi hnear z hz) y hy

end LPP.StartLaw
