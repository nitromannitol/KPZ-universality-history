module

public import LPP.FourierBox.Limit
public import LPP.FourierBox.Approx
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # From the mixed characteristic transform to total variation -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.FourierBox

variable {E : Type*} [MeasurableSpace E] {P Q : Measure ((ℝ × ℝ) × E)}
  {δ r : ℝ}

def clip (x : ℝ) := max 0 (min 1 x)

@[fun_prop] theorem continuous_clip : Continuous clip := by unfold clip; fun_prop

theorem clip_mem (x : ℝ) : clip x ∈ Icc (0:ℝ) 1 :=
  ⟨le_max_left _ _,max_le zero_le_one (min_le_left _ _)⟩

private theorem clip_sub_le (x : ℝ) {y : ℝ} (hy : y ∈ Icc (0:ℝ) 1) :
    |clip x - y| ≤ |x-y| := by
  rcases le_total 1 x with hx | hx
  · rw [clip,min_eq_left hx,max_eq_right zero_le_one,
      abs_of_nonneg (sub_nonneg.mpr hy.2),abs_of_nonneg (sub_nonneg.mpr (hy.2.trans hx))]
    linarith
  rw [clip,min_eq_right hx]
  rcases le_total 0 x with hp|hp
  · rw [max_eq_right hp]
  rw [max_eq_left hp,abs_of_nonpos (sub_nonpos.mpr hy.1),
    abs_of_nonpos (sub_nonpos.mpr (hp.trans hy.1))]
  linarith

theorem mem_square (x : ℝ × ℝ) : x ∈ square r ↔ ‖x‖ ≤ r := by
  simp only [square,mem_prod,mem_Icc,Prod.norm_def,max_le_iff,Real.norm_eq_abs,abs_le]

def taper (r : ℝ) (F : ((ℝ × ℝ) × E) → ℝ) (w : (ℝ × ℝ) × E) :=
  clip (2 - ‖w.1‖ / r) * clip (F w)

variable {F : ((ℝ × ℝ) × E) → ℝ} {G : Set ((ℝ × ℝ) × E)}

omit [MeasurableSpace E] in
private theorem taper_mem (r : ℝ) (F : ((ℝ × ℝ) × E) → ℝ) (w : (ℝ × ℝ) × E) :
    taper r F w ∈ Icc (0:ℝ) 1 :=
  ⟨mul_nonneg (clip_mem _).1 (clip_mem _).1,
   (mul_le_of_le_one_right (clip_mem _).1 (clip_mem _).2).trans (clip_mem _).2⟩

omit [MeasurableSpace E] in
private theorem abs_taper (r : ℝ) (F : ((ℝ × ℝ) × E) → ℝ) (w : (ℝ × ℝ) × E) :
    |taper r F w| ≤ 1 := by
  rw [abs_of_nonneg (taper_mem r F w).1]
  exact (taper_mem r F w).2

omit [MeasurableSpace E] in
private theorem taper_support (hr : 0 < r) (F : ((ℝ × ℝ) × E) → ℝ)
    (w : (ℝ × ℝ) × E) (hw : w.1 ∉ square (2*r)) : taper r F w = 0 := by
  rw [mem_square, not_le] at hw
  have hv : 2 - ‖w.1‖ / r ≤ 0 := sub_nonpos.mpr ((le_div_iff₀ hr).mpr hw.le)
  rw [taper,clip,max_eq_left ((min_le_right _ _).trans hv),zero_mul]

omit [MeasurableSpace E] in
private theorem taper_error (hr : 0 < r) (F : ((ℝ × ℝ) × E) → ℝ)
    (G : Set ((ℝ × ℝ) × E)) (w : (ℝ × ℝ) × E) :
    |taper r F w - mark G w| ≤ |F w - mark G w| + mark (outside r) w := by
  have hy : mark G w ∈ Icc (0:ℝ) 1 := by by_cases hw : w ∈ G <;> simp [mark,hw]
  by_cases hw : w.1 ∈ square r
  · have ht : 1 ≤ 2 - ‖w.1‖ / r := by
      linarith only [(div_le_one hr).mpr ((mem_square w.1).mp hw)]
    have ho : mark (outside r) w = 0 := indicator_of_notMem (not_not.mpr hw) _
    rw [taper,clip,min_eq_left ht,max_eq_right zero_le_one,one_mul,ho,add_zero]
    exact clip_sub_le _ hy
  have ho : mark (outside r) w = 1 := indicator_of_mem hw _
  obtain ⟨hl,hu⟩ := taper_mem r F w
  rw [ho,abs_le]
  constructor <;> linarith only [hy.1,hy.2,hl,hu,abs_nonneg (F w - mark G w)]

variable [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

private theorem taper_loss (hr : 0 < r) (hm : Measurable F) (hi : Integrable F P)
    (hg : MeasurableSet G) :
    |(∫ w, taper r F w ∂P) - P.real G| ≤
      (∫ w, |F w - mark G w| ∂P) + P.real (outside r) := by
  have ht : Integrable (taper r F) P :=
    (integrable_const (1:ℝ)).mono' (by unfold taper clip; fun_prop)
      (ae_of_all _ fun w => by rw [Real.norm_eq_abs]; exact abs_taper r F w)
  have hv : Integrable (fun w => |F w - mark G w|) P := (hi.sub (mark_integrable P hg)).abs
  rw [← mark_integral P hg, ← integral_sub ht (mark_integrable P hg),
    ← mark_integral P (measurableSet_outside r), ← integral_add hv
      (mark_integrable P (measurableSet_outside r)), ← Real.norm_eq_abs]
  exact norm_integral_le_of_norm_le (hv.add (mark_integrable P (measurableSet_outside r)))
    (ae_of_all _ fun w => by rw [Real.norm_eq_abs]; exact taper_error hr F G w)

/-- No topology is required on the mark space. The same total variation
bound applies to any jointly measurable event, even if its sections vary
arbitrarily with the two positions. -/
theorem Compares.bound (h : Compares P Q δ) (hδ : 0 ≤ δ) (hr : 0 < r)
    (hg : MeasurableSet G) :
    |P.real G - Q.real G| ≤ P.real (outside r) + Q.real (outside r) + 16*δ*r^2 := by
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨F,hm,hi,hc,he⟩ := approx (P+Q) hg ε hε
  obtain ⟨hp,hq⟩ := integrable_add_measure.mp hi
  have hp' : Integrable (fun w => |F w - mark G w|) P := (hp.sub (mark_integrable P hg)).abs
  have hq' : Integrable (fun w => |F w - mark G w|) Q := (hq.sub (mark_integrable Q hg)).abs
  rw [integral_add_measure hp' hq'] at he
  have h₁ := taper_loss hr hm hp hg
  have h₂ := taper_loss hr hm hq hg
  have h₃ := h.compact hδ (show 0 ≤ 2*r by positivity) (F := taper r F)
    (by unfold taper clip; fun_prop) (abs_taper r F) (taper_support hr F) (by
      intro z
      exact (continuous_clip.comp (continuous_const.sub (continuous_norm.div_const r))).mul
        (continuous_clip.comp (hc z)))
  rw [abs_le] at h₁ h₂ h₃ ⊢
  constructor <;> linarith only [he,h₁.1,h₁.2,h₂.1,h₂.2,h₃.1,h₃.2]

theorem uniform :
    ∃ K : ℝ, 0 < K ∧ ∀ {E : Type*} [MeasurableSpace E] {P Q : Measure ((ℝ × ℝ) × E)}
      [IsProbabilityMeasure P] [IsProbabilityMeasure Q] {δ : ℝ}, 0 ≤ δ →
      Compares P Q δ → ∀ {r : ℝ}, 0 < r → ∀ {G : Set ((ℝ × ℝ) × E)}, MeasurableSet G →
        |P.real G - Q.real G| ≤ P.real (outside r) + Q.real (outside r) + K*δ*r^2 := by
  refine ⟨16, by norm_num, ?_⟩
  intro E m P Q hP hQ δ hδ h r hr G hG
  exact h.bound hδ hr hG

end LPP.FourierBox
