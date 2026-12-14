module

public import LPP.Priced.StripUpper
public import LPP.Priced.StripPenalty
public import LPP.Priced.StripAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Joint probability of a half-sample event and a bounded priced hit -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Priced
open Layer BlockDensity Shape Directional LowerTail Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R D : ℝ}

theorem strip_numerator (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hD : 2 ≤ D) :
    ∃ (K : ℝ) (T₀ : ℤ), 0 < K ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s → ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D →
        ∀ {G : Set ArrayEnv}, OnLayers s (midpoint s t) G ∨ OnLayers (midpoint s t) t G →
        (iid μ).real (G ∩ X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT) E)
          ≤ K * Real.sqrt ((iid μ).real G) * volume.real E := by
  obtain ⟨C,P,T₀,hC,hP,hT₀,hu⟩ := strip_upper hμ hp₀ hI hα hB hR
  obtain ⟨M,b,hM,hb,hp⟩ := strip_penalty hμ hp₀ hI hα hB hR D
  have hR' : 0 < R := by linarith
  have hC' := zero_lt_one.trans_le hC
  obtain ⟨F,hF,hf⟩ := strip_decay hR' (zero_le_one.trans hP) (half_pos hb)
  have hmass := stripMass_pos
  refine ⟨C*Real.sqrt (2*M)*F*stripMass,T₀,by positivity,hT₀,?_⟩
  intro p hpi T hT hsize hr s₀ s t c X hw hg E hE hED G hG
  have hv : volume E ≠ ∞ := ne_of_lt (lt_of_le_of_lt (measure_mono hED)
    (isCompact_Icc.measure_lt_top))
  have hp' := hp₀.trans_le hpi.1
  have hW : 0 < (width μ p hT : ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA := costScale_pos hμ hp' hT
  have hst : s ≤ t := by
    have h' := (div_pos (Int.cast_pos.mpr hT) hR').le.trans hg
    exact_mod_cast (sub_nonneg.mp h')
  obtain ⟨hl,hr'⟩ := midpoint_bounds hst
  obtain ⟨hs,ht⟩ := hw.ends
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  let A := costScale μ p hT
  let d := Shape.slope μ p
  let q := price μ p
  let m := midpoint s t
  let S := strip v c W m
  let Y := fun l => X.stripHit s m t (S l) d q A E
  have hcover : G ∩ X.hit s t d q A E ⊆ ⋃ l, G ∩ Y l := by
    rw [← inter_iUnion]
    exact inter_subset_inter (Subset.refl _) (Prices.hit_subset_strips d q A hl hr' S
      (strip_cover v c hW m) E)
  have hg' : 0 ≤ (iid μ).real G := measureReal_nonneg
  have he' : 0 ≤ volume.real E := measureReal_nonneg
  let z := C*Real.sqrt (2*M)*F*Real.sqrt ((iid μ).real G)*volume.real E
  refine (measureReal_mono hcover (measure_ne_top _ _)).trans ((strip_bound (iid μ)
    (fun l => G ∩ Y l) (show 0 ≤ z by unfold z; positivity) ?_).trans ?_)
  swap
  · unfold z
    exact le_of_eq (by ring)
  intro l
  let a := C*(stripRadius R l)^P*volume.real E
  have hrad : 0 < stripRadius R l := by unfold stripRadius; positivity
  have ha : 0 ≤ a := by unfold a; positivity
  have h₁ {H : Set ArrayEnv} (h : OnLayers s m H ∨ OnLayers m t H) :
      (iid μ).real (H ∩ Y l) ≤ a*(iid μ).real H := by
    have h' := hu p hpi hT hsize hr hw hg l hE h
    have h'' := ENNReal.toReal_mono (ENNReal.mul_ne_top
      (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hv) (measure_ne_top (iid μ) H)) h'
    rw [ENNReal.toReal_mul,ENNReal.toReal_mul,ENNReal.toReal_ofReal (by positivity)] at h''
    exact h''
  have hy : Y l ⊆ stripAlarm v c W R D l s m d q A ∪ stripAlarm v c W R D l m t d q A :=
    Prices.stripHit_subset hw hW hA (by linarith) hED
  have h₂ := strip_average hM.le ha l hy (h₁ hG)
    (h₁ (.inl (onLayers_stripAlarm ..))) (h₁ (.inr (onLayers_stripAlarm ..)))
    (hp p hpi hT hr l hs (hr'.trans ht) c) (hp p hpi hT hr l (hs.trans hl) ht c)
  refine h₂.trans ?_
  have h₃ := mul_le_mul_of_nonneg_left (hf l)
    (show 0 ≤ C*Real.sqrt (2*M)*Real.sqrt ((iid μ).real G)*volume.real E by positivity)
  unfold a z
  linarith only [h₃]

end LPP.Priced
