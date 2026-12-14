module

public import LPP.Layer.Kernel
public import LPP.Shape.Duality
public import LPP.LowerTail.FreeUnique
public import LPP.LowerTail.ScalesRegular
public import LPP.Directional.Envelope
import Mathlib.Tactic.Linarith

/-! # Tails for the centered kernel between any two communicating sites -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p V : ℝ} {m : ℤ} {a z : Site}

/-- Express the centered arrival kernel through the endpoint score in
the array translated to the initial site. -/
theorem K_eq_endpoint (ω : Site → ℝ) (p b : ℝ) (h : a ≤ z) (hm : 0 < m)
    (he : z.2 = a.2+m-1) {j : ℕ} (hj : (j:ℤ) = z.1-a.1) :
    K ω (p-b) b h =
      endpointValue (translate a ω) p b hm (Int.natCast_nonneg j) - ω a + b := by
  rw [K_eq_rowValue, rowValue_translate ω p b hm h he]
  simp only [hj]

private theorem endpoint_abs_tail (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (j : ℕ)
    (hV : endpointCost μ p hm j + 2*costScale μ p hm ≤ V)
    (y : ℝ) (hy : 0 ≤ y) :
    (iid μ).real {ω | y*V <
      |endpointValue ω p (price μ p) hm (Int.natCast_nonneg j)|} ≤
      Real.exp (1/4) * Real.exp (-y/16) +
      (iid μ).real {ω | y < |freeScore p (price μ p) hm ω| / costScale μ p hm} := by
  let E := fun ω => endpointValue ω p (price μ p) hm (Int.natCast_nonneg j)
  let F := freeScore p (price μ p) hm
  let M := absMean (iid μ) E
  let A := costScale μ p hm
  have hA : 0 < A := costScale_pos hμ hp hm
  have hAV : A ≤ V := by linarith only [hA,hV,endpointCost_nonneg hμ hp hm j]
  have hMV : M ≤ V := (endpoint_absMean_le hμ hp hm j).trans
    ((add_le_add le_rfl (mul_le_mul_of_nonneg_left (freeAbsMean_le_scale hμ hp hm)
      (by norm_num : (0:ℝ) ≤ 2))).trans hV)
  refine le_trans (b := (iid μ).real
    ({ω | E ω ≤ -y*M} ∪ {ω | y < |F ω| / A})) ?_
    ((measureReal_union_le _ _).trans
      (add_le_add ((endpoint_bounds hμ p (price μ p) hm (Int.natCast_nonneg j)).2 y) le_rfl))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [(freeScore_spec hμ hp hm).1] with ω he
  intro h
  change y*V < |E ω| at h
  change E ω ≤ -y*M ∨ y < |F ω| / A
  rcases lt_abs.mp h with h | h
  · right
    rw [lt_div_iff₀ hA]
    exact (mul_le_mul_of_nonneg_left hAV hy).trans_lt
      (h.trans_le (((free_le_iff he _).mp le_rfl j).trans (le_abs_self _)))
  · left
    linarith only [h,mul_le_mul_of_nonneg_left hMV hy]

/-- The fixed endpoint lower tail and the free upper tail together
give a two-sided estimate at the scale of the endpoint cost, with the
correction for the initial weight included. -/
theorem K_tail (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {a z : Site} (h : a ≤ z) {m : ℤ} (hm : 0 < m), z.2 = a.2+m-1 →
      ∀ {j : ℕ}, (j:ℤ) = z.1-a.1 → ∀ {V : ℝ},
      endpointCost μ p hm j + 2*costScale μ p hm + (1+|price μ p|) ≤ V →
      ∀ y : ℝ, 1 ≤ y →
        (iid μ).real {ω | y*V < |K ω (Shape.slope μ p) (price μ p) h|} ≤
          C * Real.exp (-c*y) := by
  obtain ⟨c,C,hc,hC,hf⟩ := uniform_freeScore_tail hμ hp₀ hI
  refine ⟨min (1/16) c,Real.exp (1/4)+C,by positivity,by positivity,?_⟩
  intro p hp a z h m hm he j hj V hV y hy
  have hp' := hp₀.trans_le hp.1
  have hy' := zero_le_one.trans hy
  let E := fun ω => endpointValue ω p (price μ p) hm (Int.natCast_nonneg j)
  let B := endpointCost μ p hm j + 2*costScale μ p hm
  have hme : Measurable E :=
    measurable_rowValue_of_rows (W := id) p (price μ p) _ fun v _ _ => measurable_pi_apply v
  have ha : MeasurableSet {ω | y*B < |E ω|} := measurableSet_lt measurable_const (by simpa only [Real.norm_eq_abs] using hme.norm)
  refine le_trans (b := (iid μ).real (translate a ⁻¹' {ω | y*B < |E ω|})) ?_ ?_
  · apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono_ae
    filter_upwards [hμ.ae_weights] with ω hω
    intro hk
    change y*V < |K ω (Shape.slope μ p) (price μ p) h| at hk
    rw [Shape.slope, K_eq_endpoint ω p _ h hm he hj] at hk
    change y*B < |E (translate a ω)|
    have hv : B + (1+|price μ p|) ≤ V := hV
    have h₁ := mul_le_mul_of_nonneg_left hv hy'
    have h₂ := le_mul_of_one_le_left (by positivity : 0 ≤ 1+|price μ p|) hy
    rcases lt_abs.mp hk with hk | hk
    · exact lt_abs.mpr (.inl (by linarith only [hk,h₁,h₂,(hω a).1,le_abs_self (price μ p)]))
    · exact lt_abs.mpr (.inr (by linarith only [hk,h₁,h₂,(hω a).2,neg_le_abs (price μ p)]))
  rw [(iid_translate μ a).measureReal_preimage ha.nullMeasurableSet]
  refine (endpoint_abs_tail hμ hp' hm j le_rfl y hy').trans ?_
  rw [add_mul]
  refine add_le_add (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by positivity))
    ((hf p hp hm y hy').trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hC.le))
  · linarith only [mul_le_mul_of_nonneg_right (min_le_left (1/16) c) hy']
  · linarith only [mul_le_mul_of_nonneg_right (min_le_right (1/16) c) hy']

end LPP.Layer
