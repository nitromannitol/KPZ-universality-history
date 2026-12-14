module

public import LPP.Layer.UniformReference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A common reference path and upper bound with exponential tails -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B c R F R' F' : ℝ} {s T : ℤ} {hT : 0 < T} {ω : Site → ℝ}

theorem CrossCuts.mono (h : CrossCuts μ p hT s c R F ω)
    (hA : 0 ≤ costScale μ p hT) (hr : R ≤ R') (hf : F ≤ F') :
    CrossCuts μ p hT s c R' F' ω := by
  intro r t h₁ h₂ h₃
  obtain ⟨a,b,ha,hb,hea,heb,k,hk⟩ := h r t h₁ h₂ h₃
  exact ⟨a,b,ha.mono hr,hb.mono hr,hea,heb,k,
    (mul_le_mul_of_nonneg_right (neg_le_neg hf) hA).trans hk⟩

/-- An integer station within distance one of the moving center. -/
theorem exists_center (v c : ℝ) {W : ℝ} (hw : 1 ≤ W) (s : ℤ) :
    ∃ a : Site, layer a = s ∧ |x v c W a| ≤ 1 := by
  let x₀ := v*s+c
  refine ⟨site ⌊x₀⌋ s,layer_site ..,?_⟩
  have hw' := zero_lt_one.trans_le hw
  rw [x,layer_site,abs_div,abs_of_pos hw',div_le_one hw']
  change |(⌊x₀⌋:ℝ) - v*s - c| ≤ W
  rw [abs_le]
  constructor <;> linarith only [hw,Int.floor_le x₀,Int.lt_floor_add_one x₀]

theorem crossCuts_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ N θ d D c : ℝ, 1 ≤ N ∧ 0 < θ ∧ 0 < d ∧ 0 < D ∧ 0 < c ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → N ≤ (T:ℝ) →
    ∀ (s : ℤ) (c₀ : ℝ) (R : ℝ), 1 ≤ R →
      (iid μ).real {ω | ¬ (CrossCuts μ p hT s c₀ (N*R) (N*R) ω ∧
        Upper μ p hT s c₀ θ d R ω)} ≤ D * Real.exp (-c*R) := by
  obtain ⟨P,K,b,_,hK,hb,hp⟩ := prescribed hμ hp₀ hI hα hB
  obtain ⟨θ,d,D,c,hθ,hd,hD,hc,hu⟩ := upper_variable hμ hp₀ hI hα hB
  let F := K*(2:ℝ)^P
  let N := max (1+(F+2)/d) (F+4)
  have hK' := zero_lt_one.trans_le hK
  have hF : 0 < F := by unfold F; positivity
  have hN₁ : 1+(F+2)/d ≤ N := le_max_left ..
  have hN₂ : F+4 ≤ N := le_max_right ..
  refine ⟨N,θ,d,K+D,min b c,by linarith only [hF,hN₂],hθ,hd,by positivity,lt_min hb hc,?_⟩
  intro p hm T hT hrec hn s c₀ R hR
  have hm' := hp₀.trans_le hm.1
  have hA := costScale_pos hμ hm' hT
  have hR' := zero_le_one.trans hR
  have hw : 1 ≤ (width μ p hT:ℝ) := by
    exact_mod_cast widthAt_pos hμ hm' (hm := hT) le_rfl
  obtain ⟨a,ha,hx⟩ := exists_center (fraction (Contact.ρ μ p)) c₀ hw s
  obtain ⟨b',hb',hy⟩ := exists_center (fraction (Contact.ρ μ p)) c₀ hw (s+T)
  have hgap : (T:ℝ)/2 ≤ (layer b':ℝ)-layer a := by
    rw [ha,hb',Int.cast_add]
    linarith only [(Int.cast_pos.mpr hT : 0 < (T:ℝ))]
  have hlarge : F ≤ (T:ℝ) := by linarith only [hN₂,hn]
  obtain ⟨h,hf⟩ := hp p hm hT hrec le_rfl hlarge c₀ (a := a) (z := b')
    (by omega) hgap (hx.trans one_le_two) (hy.trans one_le_two)
  obtain ⟨X,_,_,hX,hxt⟩ := hu p hm hT hrec s c₀
  have h₁ := (hf R hR).trans (mul_le_mul_of_nonneg_left
    (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_left b c)) hR')) hK'.le)
  have h₂ := (hxt R hR').trans (mul_le_mul_of_nonneg_left
    (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_right b c)) hR')) hD.le)
  rw [add_mul]
  refine le_trans ?_ ((measureReal_union_le _ _).trans (add_le_add h₁ h₂))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [hX] with ω hω
  intro hbad
  by_contra hist
  simp only [mem_union,mem_ofPred,not_or,not_lt] at hist
  have hupper : Upper μ p hT s c₀ θ d R ω := hω.mono hist.2
  have hl : -(F*R)*costScale μ p hT ≤ Layer.K ω (Shape.slope μ p) (price μ p) h := by
    rw [neg_mul]
    exact (abs_le.mp hist.1).1
  exact hbad ⟨(crossCuts_of_long hA hupper hθ hd hR ha hb' hx hy h hl).mono hA.le
    (mul_le_mul_of_nonneg_right hN₁ hR') (mul_le_mul_of_nonneg_right hN₂ hR'),hupper⟩

end LPP.Layer
