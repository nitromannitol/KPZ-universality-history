module

public import LPP.Density.Volume
public import Mathlib.MeasureTheory.Constructions.Pi

/-! # Only the number of changed height coordinates enters the distortion -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal ENNReal

namespace LPP.Density

variable {ι : Type*} [Fintype ι] {L : ℝ≥0} {A : ℝ}

/-- Decompose height space into frozen and moving coordinates. The
exponential loss involves only the moving dimension, times the Lipschitz
constant of the perturbation. -/
theorem map_shift_le (p : ι → Prop) [DecidablePred p]
    {g : (ι → ℝ) → ι → ℝ} (hg : LipschitzWith L g)
    (hfix : ∀ y i, p i → g y i = 0) (hL : (L:ℝ) ≤ 1/2)
    (hA : (Fintype.card {i // ¬ p i}:ℝ)*L ≤ A) :
    volume.map (fun y => y + g y) ≤
      ENNReal.ofReal (Real.exp (2*A)) • (volume : Measure (ι → ℝ)) := by
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : ι => ℝ) p
  let U := Subtype p → ℝ
  let V := {i // ¬ p i} → ℝ
  have he : MeasurePreserving e volume volume :=
    volume_preserving_piEquivPiSubtypeProd (fun _ : ι => ℝ) p
  let f (z : U × V) : V := (e (g (e.symm z))).2
  have hm : Measurable f :=
    (e.measurable.comp (hg.continuous.measurable.comp e.symm.measurable)).snd
  have hf (x : U) : LipschitzWith L (fun y => f (x,y)) := by
    refine LipschitzWith.of_dist_le_mul fun y z => ?_
    have h : dist (e.symm (x,y)) (e.symm (x,z)) ≤ dist y z := by
      refine (dist_pi_le_iff dist_nonneg).mpr fun i => ?_
      change dist (if h : p i then x ⟨i,h⟩ else y ⟨i,h⟩)
        (if h : p i then x ⟨i,h⟩ else z ⟨i,h⟩) ≤ _

      by_cases hi : p i
      · simp [hi]
      rw [dite_eq_right hi,dite_eq_right hi]
      exact dist_le_pi_dist _ _ _
    refine (dist_pi_le_iff (by positivity)).mpr fun i => ?_
    exact (dist_le_pi_dist (g (e.symm (x,y))) (g (e.symm (x,z))) i.val).trans
      ((hg.dist_le_mul _ _).trans (mul_le_mul_of_nonneg_left h L.coe_nonneg))
  let F (z : U × V) := (z.1,z.2 + f z)
  have hF : Measurable F := measurable_fst.prodMk (measurable_snd.add hm)
  have hb : (volume : Measure (U × V)).map F ≤
      ENNReal.ofReal (Real.exp (2*A)) • volume := map_fiber_shift_le volume hm hf hL hA
  have heq (y : ι → ℝ) : F (e y) = e (y + g y) := by
    apply Prod.ext
    · funext i
      change y i = y i + g y i
      rw [hfix _ _ i.property,add_zero]
    · simp only [F,f,MeasurableEquiv.symm_apply_apply]
      rfl
  refine Measure.le_iff.mpr fun s hs => ?_
  have hs' := hs.preimage e.symm.measurable
  have h := hb (e.symm ⁻¹' s)
  rw [Measure.map_apply hF hs', smul_apply, smul_eq_mul,
    he.symm.measure_preimage hs.nullMeasurableSet,
    ← he.measure_preimage (hs'.preimage hF).nullMeasurableSet] at h
  rw [Measure.map_apply (show Measurable (fun y => y + g y) from measurable_id.add hg.continuous.measurable) hs,
    smul_apply,smul_eq_mul]
  simpa only [preimage_preimage,Function.comp_def,heq,MeasurableEquiv.symm_apply_apply] using h

/-- Weighted change of variables with an exceptional set. The density
comparison is required only at retained points in the original event.
Put the target event indicator into q. -/
theorem shift_density_bound (p : ι → Prop) [DecidablePred p]
    {g : (ι → ℝ) → ι → ℝ} (hg : LipschitzWith L g)
    (hfix : ∀ y i, p i → g y i = 0) (hL : (L:ℝ) ≤ 1/2)
    (hA : (Fintype.card {i // ¬ p i}:ℝ)*L ≤ A)
    {f q : (ι → ℝ) → ℝ≥0∞} (hq : Measurable q)
    (bad : Set (ι → ℝ)) (C : ℝ≥0∞) (he : ∀ y, y ∉ bad → f y ≤ C*q (y + g y)) :
    (∫⁻ y, f y) ≤ C * ENNReal.ofReal (Real.exp (2*A)) * (∫⁻ y, q y) +
      ∫⁻ y, bad.indicator f y := by
  have hm : Measurable (fun y => y + g y) := measurable_id.add hg.continuous.measurable
  have hb := map_shift_le p hg hfix hL hA
  have hh (y) : f y ≤ C*q (y+g y) + bad.indicator f y := by
    by_cases h : y ∈ bad
    · rw [indicator_of_mem h]
      exact le_add_self
    rw [indicator_of_notMem h, add_zero]
    exact he y h
  refine (lintegral_mono hh).trans ?_
  have hm' : Measurable (fun y => q (y + g y)) := hq.comp hm
  have hm'' : Measurable (fun y => C * q (y + g y)) := measurable_const.mul hm'
  rw [lintegral_add_left hm'', lintegral_const_mul _ hm',
    ← lintegral_map hq hm, mul_assoc]
  have hh' := lintegral_mono' hb (le_refl q)
  rw [lintegral_smul_measure,smul_eq_mul] at hh'
  exact add_le_add (mul_le_mul_right hh' _) le_rfl

end LPP.Density
