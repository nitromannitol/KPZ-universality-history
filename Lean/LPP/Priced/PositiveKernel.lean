module

public import LPP.Layer.Prescribed
public import LPP.Layer.UniformBasic
public import LPP.Slab.HighRecord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A positive upper tail for a prescribed kernel entry, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Shape Layer LowerTail Contact Directional Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B R D : ℝ}

private theorem translated_positive {a z : Site} {m : ℤ} {j : ℕ} {A F : ℝ}
    (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (h : a ≤ z) (hm : 0 < m)
    (he : z.2 = a.2 + m - 1) (hj : (j:ℤ) = z.1-a.1) (hA : 0 < A)
    (hF : D*A+1 ≤ F) :
    (iid μ).real {ω | F < endpointValue ω p (price μ p) hm (Int.natCast_nonneg j)} ≤
      (iid μ).real {ω | D < K ω (Shape.slope μ p) (price μ p) h / A} := by
  have hs : ∀ᵐ x ∂μ, x ∈ Icc (0:ℝ) 1 := by
    rw [← hμ.support]
    exact Measure.support_mem_ae
  have hq := (integral_nonneg_of_ae (hs.mono fun _ hs => hs.1)).trans
    (mean_lt_price hμ hp).le
  let E := {ω | F < endpointValue ω p (price μ p) hm (Int.natCast_nonneg j)}
  have hmE : MeasurableSet E :=
    measurableSet_lt measurable_const (measurable_rowValue_of_rows
      (W := id) p (price μ p) _ fun v _ _ => measurable_pi_apply v)
  rw [← (iid_translate μ a).measureReal_preimage hmE.nullMeasurableSet]
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [hμ.ae_weights] with ω hω
  intro hx
  change F < endpointValue (translate a ω) p (price μ p) hm (Int.natCast_nonneg j) at hx
  rw [lt_div_iff₀ hA,Shape.slope,K_eq_endpoint ω p _ h hm he hj]
  linarith only [hx,(hω a).2,hq,hF]

/-- The record comparison is made at the number of visited rows.
For large T every pair across the two windows communicates. -/
theorem kernel_positive (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hD : 2 ≤ D) :
    ∃ (c : ℝ) (T₀ : ℤ), 0 < c ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ : ℤ} {c₀ : ℝ} {a z : Site},
        inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T a →
        inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T z →
        (T:ℝ)/R ≤ (layer z:ℝ)-layer a →
        ∃ h : a ≤ z, c ≤ (iid μ).real
          {ω | D < K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT} := by
  obtain ⟨Q,G,J,_,hG,hJ,hg⟩ := prescribed_geometry hμ hp₀ hI
  obtain ⟨P,U,hP,hU,hl⟩ := Frequency.long_cost hμ hp₀ hI hα hB
  let L := max 1 (J*R^2)
  have hL : 1 ≤ L := le_max_left ..
  have hLp := zero_lt_one.trans_le hL
  obtain ⟨N,hN,hn⟩ := scales_of_height_le hμ hp₀ hI L
  obtain ⟨B',hB',hr⟩ := record_comparable hμ hp₀ hI hα.1.le hB L
  let F := D*N + (weightSpread μ)⁻¹
  let M := max 1 (U*N*L^P)
  have hM : 1 ≤ M := le_max_left ..
  obtain ⟨c,H₀,hc,hH₀,hhigh⟩ := high_at_record hμ hp₀ hI hα hB' hM F
  have hR₁ := one_le_two.trans hR
  have hR' := zero_lt_one.trans_le hR₁
  obtain ⟨T₀,ht₀⟩ := exists_int_gt (max (G*R^Q) (L*H₀))
  have h₁ := (le_max_left ..).trans ht₀.le
  have h₂ := (le_max_right ..).trans ht₀.le
  refine ⟨c,T₀,hc,Int.cast_pos.mp (lt_of_lt_of_le (by positivity) h₁),?_⟩
  intro p hp T hT hbig hrec s₀ c₀ a z ha hz hgap
  have hp' := hp₀.trans_le hp.1
  have hρ := ρ_mem hμ hp'
  have hbig' : (T₀:ℝ) ≤ T := Int.cast_le.mpr hbig
  obtain ⟨h,hm,hmt,hq⟩ := hg p hp _ hρ hT hR₁ (h₁.trans hbig') c₀
    ((le_abs_self _).trans (ha.layer_sub hz)) hgap ha.2.2 hz.2.2
  let m := z.2-a.2+1
  have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hA := costScale_pos hμ hp' hT
  have hAm := costScale_pos hμ hp' hm
  obtain ⟨j,hj⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.mpr h.1)
  have hj' : (j:ℝ) = (z.1:ℝ)-a.1 := by exact_mod_cast hj.symm
  rw [← hj'] at hq
  have ht : (T:ℝ) ≤ L*m := by
    rw [← div_le_iff₀ hm']
    exact (le_mul_of_one_le_right (div_pos hT' hm').le
      (le_add_of_nonneg_right (by positivity))).trans (hq.trans (le_max_right ..))
  have hlarge : H₀ ≤ m :=
    Int.cast_le.mp ((mul_le_mul_iff_right₀ hLp).mp ((h₂.trans hbig').trans ht))
  have hscale := (hn p hp hm hT ht).2
  have hrec' := hr p hp hT hm hrec
    ((Int.cast_le.mpr hmt).trans (le_mul_of_one_le_left hT'.le hL)) ht
  have hdef : m * deficit μ p ((j:ℝ)/m) ≤ M * costScale μ p hm := by
    have hd := (cost_deficit hμ hp' hm (Int.natCast_nonneg j)).2
    rw [Int.cast_natCast] at hd
    refine hd.trans ((hl p hp _ hρ hT hm hmt hrec j).trans ?_)
    have ht' := Real.rpow_le_rpow (by positivity) (hq.trans
      (show J*R^2 ≤ L from le_max_right ..)) (zero_le_one.trans hP)
    refine (mul_le_mul (mul_le_mul_of_nonneg_left hscale hU.le) ht'
      (by positivity) (by positivity)).trans ?_
    exact le_trans (by ring_nf; exact le_rfl)
      (mul_le_mul_of_nonneg_right (show U*N*L^P ≤ M from le_max_right ..) hAm.le)
  refine ⟨h,(hhigh p hp hm hlarge hrec' j hdef).trans
    (translated_positive hμ hp' h hm (by ring) hj.symm hA ?_)⟩
  have hcost : 1 ≤ (weightSpread μ)⁻¹ * costScale μ p hm := by
    rw [le_inv_mul_iff₀ (weightSpread_pos hμ),mul_one]
    exact (costScale_lower hμ hp' hm).2
  unfold F
  linarith only [hcost,mul_le_mul_of_nonneg_left hscale (by linarith only [hD] : 0 ≤ D)]

end LPP.Priced
