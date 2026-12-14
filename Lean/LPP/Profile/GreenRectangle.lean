module

public import LPP.Profile.GreenSlice
import Mathlib.Tactic.Linarith

/-!
# Green's formula on rectangles, p. 54

Both coordinate orders of the formula for a single slice have the same
integral over the switching line. Subtraction cancels that term exactly.
Only the first derivatives of the Lipschitz test and the output occur.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile

variable {L M : ℝ≥0} {F J : ℝ × ℝ → ℝ} {a b c d : ℝ}

theorem measurable_curl (hf : Continuous F) (hj : Continuous J) : Measurable (curl F J) :=
  ((measurable_du hf).mul (measurable_dv hj)).sub ((measurable_dv hf).mul (measurable_du hj))

theorem norm_curl_le (hf : LipschitzWith L F) (hj : LipschitzWith M J) (z : ℝ × ℝ) :
    ‖curl F J z‖ ≤ (L:ℝ) * M + (L:ℝ) * M := by
  refine (norm_sub_le ..).trans (add_le_add ?_ ?_)
  · rw [norm_mul]
    exact mul_le_mul (norm_du_le hf z) (norm_dv_le hj z) (norm_nonneg _) (by positivity)
  · rw [norm_mul]
    exact mul_le_mul (norm_dv_le hf z) (norm_du_le hj z) (norm_nonneg _) (by positivity)

theorem intervalIntegrable_curl (hf : LipschitzWith L F) (hj : LipschitzWith M J)
    (u c d : ℝ) : IntervalIntegrable (fun v => curl F J (u,v)) volume c d := by
  rw [intervalIntegrable_iff, uIoc]
  exact Integrable.of_bound ((measurable_curl hf.continuous hj.continuous).comp
    measurable_prodMk_left).aestronglyMeasurable _ (ae_of_all _ fun v => norm_curl_le hf hj (u,v))

namespace Green

theorem split_curl (hf : LipschitzWith L F) (hj : LipschitzWith M J)
    (hab : a ≤ b) (hcd : c ≤ d) :
    (∫ u in a..b, ∫ v in c..d, curl F J (u,v)) =
      (∫ v in c..d, ∫ u in a..b, du F (u,v) * dv J (u,v)) -
      (∫ u in a..b, ∫ v in c..d, dv F (u,v) * du J (u,v)) := by
  let μ := volume.restrict (Ioc a b)
  let ν := volume.restrict (Ioc c d)
  have h₁ : Integrable (fun z => du F z * dv J z) (μ.prod ν) := by
    refine Integrable.of_bound
      ((measurable_du hf.continuous).mul (measurable_dv hj.continuous)).aestronglyMeasurable
      ((L:ℝ) * M) (ae_of_all _ fun z => ?_)
    rw [norm_mul]
    exact mul_le_mul (norm_du_le hf z) (norm_dv_le hj z) (norm_nonneg _) (by positivity)
  have h₂ : Integrable (fun z => dv F z * du J z) (μ.prod ν) := by
    refine Integrable.of_bound
      ((measurable_dv hf.continuous).mul (measurable_du hj.continuous)).aestronglyMeasurable
      ((L:ℝ) * M) (ae_of_all _ fun z => ?_)
    rw [norm_mul]
    exact mul_le_mul (norm_dv_le hf z) (norm_du_le hj z) (norm_nonneg _) (by positivity)
  simp only [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hcd]
  rw [← integral_integral_swap (f := fun u v => du F (u,v) * dv J (u,v)) h₁,
    ← integral_sub h₁.integral_prod_left h₂.integral_prod_left]
  apply integral_congr_ae
  filter_upwards [h₁.prod_right_ae, h₂.prod_right_ae] with u hu hu'
  exact integral_sub hu hu'

def switchTerm (F : ℝ × ℝ → ℝ) (r p q a b c d : ℝ) : ℝ :=
  ∫ t in Ioc (a+p) (b+p) ∩ (Ioc (c+q) (d+q) ∩ Ioi r), F (t-p,t-q)

theorem switchTerm_swap (F : ℝ × ℝ → ℝ) (r p q a b c d : ℝ) :
    switchTerm (F ∘ Prod.swap) r q p c d a b = switchTerm F r p q a b c d := by
  unfold switchTerm
  rw [inter_left_comm]
  rfl

theorem slice_sum (hf : LipschitzWith L F) (hab : a ≤ b) (hcd : c ≤ d) (r p q : ℝ) :
    (∫ u in a..b, ∫ v in c..d, dv F (u,v) * du (roof r p q) (u,v)) =
      horizontalLine F (roof r p q) a b d - horizontalLine F (roof r p q) a b c +
        switchTerm F r p q a b c d := by
  have hi (v : ℝ) : IntervalIntegrable
      (fun u => F (u,v) * du (roof r p q) (u,v)) volume a b :=
    lineIntegrable (lipschitz_horizontal hf v).continuous
      (lipschitz_horizontal (lipschitz_roof r p q) v) a b
  have hd : IntervalIntegrable (fun u => diagonal F r p q c d (u+p)) volume a b :=
    (IntervalIntegrable.comp_add_right_iff).mpr
      (diagonal_integrable hf.continuous r p q c d).intervalIntegrable
  simp_rw [slice_formula hf hcd]
  rw [intervalIntegral.integral_add ((hi d).sub (hi c)) hd,
    intervalIntegral.integral_sub (hi d) (hi c),
    intervalIntegral.integral_comp_add_right (diagonal F r p q c d) p,
    intervalIntegral.integral_of_le (add_le_add_left hab p)]
  unfold diagonal
  rw [setIntegral_indicator (measurableSet_Ioc.inter measurableSet_Ioi)]
  rfl

theorem green_roof (hf : LipschitzWith L F) (hab : a ≤ b) (hcd : c ≤ d) (r p q : ℝ) :
    horizontalLine F (roof r p q) a b c + verticalLine F (roof r p q) c d b -
      horizontalLine F (roof r p q) a b d - verticalLine F (roof r p q) c d a =
      ∫ u in a..b, ∫ v in c..d, curl F (roof r p q) (u,v) := by
  have hswap : LipschitzWith L (F ∘ Prod.swap) := by
    have h : LipschitzWith 1 (@Prod.swap ℝ ℝ) := by
      simpa using! (LipschitzWith.prod_snd.prodMk LipschitzWith.prod_fst :
        LipschitzWith (max 1 1) (fun z : ℝ × ℝ => (z.2,z.1)))
    simpa using hf.comp h
  have h := slice_sum hswap hcd hab r q p
  rw [switchTerm_swap] at h
  have hs : roof r q p = roof r p q ∘ Prod.swap := by
    funext z
    simp [roof, max_comm]
  rw [hs] at h
  change (∫ v in c..d, ∫ u in a..b, du F (u,v) * dv (roof r p q) (u,v)) =
    verticalLine F (roof r p q) c d b - verticalLine F (roof r p q) c d a +
      switchTerm F r p q a b c d at h
  rw [split_curl hf (lipschitz_roof r p q) hab hcd, h, slice_sum hf hab hcd]
  ring

end Green


theorem horizontalLine_congr {G K : ℝ × ℝ → ℝ} (hab : a ≤ b)
    (hf : ∀ u ∈ Ioo a b, F (u,c) = G (u,c)) (hj : ∀ u ∈ Ioo a b, J (u,c) = K (u,c)) :
    horizontalLine F J a b c = horizontalLine G K a b c :=
  lineIntegral_congr (by rw [uIoo_of_le hab]; exact hf) (by rw [uIoo_of_le hab]; exact hj)

theorem verticalLine_congr {G K : ℝ × ℝ → ℝ} (hcd : c ≤ d)
    (hf : ∀ v ∈ Ioo c d, F (a,v) = G (a,v)) (hj : ∀ v ∈ Ioo c d, J (a,v) = K (a,v)) :
    verticalLine F J c d a = verticalLine G K c d a :=
  lineIntegral_congr (by rw [uIoo_of_le hcd]; exact hf) (by rw [uIoo_of_le hcd]; exact hj)

/-- Green's formula (4.10) in the two varying inputs, with all switching
lines allowed to meet the boundary or to intersect one another. -/
theorem green_rectangle (hf : LipschitzWith L F) (hj : MaxOutput J)
    (hab : a ≤ b) (hcd : c ≤ d) :
    horizontalLine F J a b c + verticalLine F J c d b -
      horizontalLine F J a b d - verticalLine F J c d a =
      ∫ u in a..b, ∫ v in c..d, curl F J (u,v) := by
  obtain ⟨r,p,q,h⟩ := hj a b c d hab hcd
  have hh (v : ℝ) (hv : v ∈ Icc c d) :
      horizontalLine F J a b v = horizontalLine F (roof r p q) a b v :=
    horizontalLine_congr hab (fun _ _ => rfl) (fun u hu => h u (Ioo_subset_Icc_self hu) v hv)
  have hv (u : ℝ) (hu : u ∈ Icc a b) :
      verticalLine F J c d u = verticalLine F (roof r p q) c d u :=
    verticalLine_congr hcd (fun _ _ => rfl) (fun v hx => h u hu v (Ioo_subset_Icc_self hx))
  rw [hh c (left_mem_Icc.mpr hcd), hh d (right_mem_Icc.mpr hcd), hv a (left_mem_Icc.mpr hab),
    hv b (right_mem_Icc.mpr hab), Green.green_roof hf hab hcd]
  apply intervalIntegral.integral_congr_Ioo_of_le hab
  intro u hu
  apply intervalIntegral.integral_congr_Ioo_of_le hcd
  intro v hv'
  have h₁ : (fun t => J (t,v)) =ᶠ[𝓝 u] (fun t => roof r p q (t,v)) :=
    (isOpen_Ioo.eventually_mem hu).mono fun t ht =>
      h t (Ioo_subset_Icc_self ht) v (Ioo_subset_Icc_self hv')
  have h₂ : (fun t => J (u,t)) =ᶠ[𝓝 v] (fun t => roof r p q (u,t)) :=
    (isOpen_Ioo.eventually_mem hv').mono fun t ht =>
      h u (Ioo_subset_Icc_self hu) t (Ioo_subset_Icc_self ht)
  simp only [curl, du, dv, h₁.deriv_eq, h₂.deriv_eq]

end LPP.Profile
