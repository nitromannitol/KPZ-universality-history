module

public import LPP.Layer.PrescribedGeometry
public import LPP.Layer.PrescribedTail
public import LPP.Frequency.LongCost
public import LPP.Slab.RecordCompare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The prescribed-pair assertion of Proposition 7.1, pp. 88–89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

private theorem correction (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ D : ℝ, 0 < D ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      1 + |price μ p| ≤ D * costScale μ p hT := by
  have hs := weightSpread_pos hμ
  refine ⟨(1+(|price μ p₀| + |price μ p₁|))/weightSpread μ,by positivity,?_⟩
  intro p hp T hT
  have hp' := hp₀.trans_le hp.1
  have h₁ := price_antitone hμ hp₀ hp' hp.1
  have h₂ := price_antitone hμ hp' (hp₀.trans_le hI) hp.2
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (costScale_lower hμ hp' hT).2 (by positivity))
  rw [div_mul_cancel₀ _ hs.ne',add_le_add_iff_left,abs_le]
  constructor
  · linarith only [h₂,abs_nonneg (price μ p₀),neg_le_abs (price μ p₁)]
  · linarith only [h₁,le_abs_self (price μ p₀),abs_nonneg (price μ p₁)]

private theorem endpoint_polynomial {A R D N U V P a b d L t : ℝ}
    (hA : 0 < A) (hR : 1 ≤ R) (hD : 0 < D) (hN : 1 ≤ N) (hU : 0 < U)
    (hV : 0 < V) (hP : 1 ≤ P) (ht : 0 ≤ t) (hl : t ≤ D*R^2)
    (ha : a ≤ U*A*t^P) (hb : b ≤ N*A) (hd : d ≤ V*A)
    (hL : 2*P ≤ L) :
    a + 2*b + d ≤ (U*D^P + 2*N + V)*R^L*A := by
  have hR' := zero_lt_one.trans_le hR
  have h₁ := Real.rpow_le_rpow ht hl (zero_le_one.trans hP)
  rw [Real.mul_rpow hD.le (by positivity), ← Real.rpow_two, ← Real.rpow_mul hR'.le] at h₁
  have h₂ := Real.rpow_le_rpow_of_exponent_le hR hL
  have h₃ := Real.one_le_rpow hR (by linarith only [hL,hP] : 0 ≤ L)
  have h₄ := ha.trans (mul_le_mul_of_nonneg_left
    (h₁.trans (mul_le_mul_of_nonneg_left h₂ (by positivity))) (by positivity))
  have hN' := zero_lt_one.trans_le hN
  linarith only [h₄,hb,hd,le_mul_of_one_le_right (mul_pos hN' hA).le h₃,
    le_mul_of_one_le_right (mul_pos hV hA).le h₃]

/-- In the moving window and with time gap at least T/R, the pair
communicates and the centered kernel has an exponential two-sided tail
on the scale R^P A. The sites are deterministic. -/
theorem prescribed (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ P C c : ℝ, 1 ≤ P ∧ 1 ≤ C ∧ 0 < c ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
    ∀ {R : ℝ}, 2 ≤ R → C*R^P ≤ (T:ℝ) →
    ∀ (c₀ : ℝ) {a z : Site}, layer z - layer a ≤ T →
      (T:ℝ)/R ≤ (layer z:ℝ)-layer a →
      |x (fraction (Contact.ρ μ p)) c₀ (width μ p hT) a| ≤ R →
      |x (fraction (Contact.ρ μ p)) c₀ (width μ p hT) z| ≤ R →
      ∃ h : a ≤ z, ∀ y : ℝ, 1 ≤ y →
        (iid μ).real {ω | C*R^P*y*costScale μ p hT <
          |K ω (Shape.slope μ p) (price μ p) h|} ≤ C * Real.exp (-c*y) := by
  obtain ⟨Q,G,D,hQ,hG,hD,hg⟩ := prescribed_geometry hμ hp₀ hI
  obtain ⟨P,U,hP,hU,hl⟩ := Frequency.long_cost hμ hp₀ hI hα hB
  obtain ⟨N,hN,hn⟩ := scales_of_height_le hμ hp₀ hI 1
  obtain ⟨V,hV,hv⟩ := correction hμ hp₀ hI
  obtain ⟨c,F,hc,_,hf⟩ := K_tail hμ hp₀ hI
  let L := max Q (2*P)
  let C := max (max 1 G) (max F (U*D^P + 2*N + V))
  have hGC : G ≤ C := (le_max_right ..).trans (le_max_left ..)
  have hFC : F ≤ C := (le_max_left ..).trans (le_max_right ..)
  have hUC : U*D^P + 2*N + V ≤ C := (le_max_right ..).trans (le_max_right ..)
  refine ⟨L,C,c,hQ.trans (le_max_left ..),
    (le_max_left ..).trans (le_max_left ..),hc,?_⟩
  intro p hp T hT hrec R hR hlarge c₀ a z hspan hgap ha hz
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hR₁ : 1 ≤ R := by linarith only [hR]
  have hR' := zero_lt_one.trans_le hR₁
  have hρ := Contact.ρ_mem hμ hp'
  have hlarge' : G*R^Q ≤ (T:ℝ) :=
    (mul_le_mul hGC (Real.rpow_le_rpow_of_exponent_le hR₁ (le_max_left Q (2*P)))
      (by positivity) (hG.le.trans hGC)).trans hlarge
  obtain ⟨h,hm,hmt,hq⟩ := hg p hp _ hρ hT hR₁ hlarge' c₀ hspan hgap ha hz
  obtain ⟨j,hj⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.mpr h.1)
  have hj' : (j:ℝ) = (z.1:ℝ)-a.1 := by exact_mod_cast hj.symm
  rw [← hj'] at hq
  have hcost := hl p hp _ hρ hT hm hmt hrec j
  have hscale := (hn p hp hT hm (by rw [one_mul];exact_mod_cast hmt)).2
  have hsum := endpoint_polynomial hA hR₁ hD hN hU hV hP (by positivity) hq
    hcost hscale (hv p hp hT) (le_max_right Q (2*P))
  have hbound := hsum.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right hUC (by positivity : 0 ≤ R^L)) hA.le)
  refine ⟨h,fun y hy => ?_⟩
  rw [show C*R^L*y*costScale μ p hT = y*(C*R^L*costScale μ p hT) by ring]
  exact (hf p hp h hm (by ring) hj.symm hbound y hy).trans
    (mul_le_mul_of_nonneg_right hFC (Real.exp_pos _).le)

end LPP.Layer
