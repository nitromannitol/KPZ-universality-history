module

public import LPP.BrownianSupport.Translation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Exponential changes of density and their composition, pp. 165–166 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianTilt

open Evolution TwoSided BrownianSupport

variable {Ω Ψ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ψ]
  {P : Measure Ω} {Q : Measure Ψ}
  {T S : ℝ → Ω → Ω} {X Y : Ω → ℝ} {D E : ℝ}

def weight (q D x : ℝ) : ℝ≥0∞ := ENNReal.ofReal (Real.exp (q*x - q^2*D/2))

@[fun_prop] theorem measurable_weight (q D : ℝ) : Measurable (weight q D) := by
  unfold weight
  fun_prop

theorem weight_add (q D E x y : ℝ) :
    weight q (D+E) (x+y) = weight q D x * weight q E y := by
  unfold weight
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le,← Real.exp_add]
  congr 2
  ring

structure Tilt (P : Measure Ω) (T : ℝ → Ω → Ω) (X : Ω → ℝ) (D : ℝ) : Prop where
  act (q : ℝ) : Measurable (T q)
  score : Measurable X
  law (q : ℝ) (F : Ω → ℝ≥0∞) (hF : Measurable F) :
    (∫⁻ w, F (T q w) ∂P) = ∫⁻ w, weight q D (X w) * F w ∂P

theorem Tilt.id (P : Measure Ω) : Tilt P (fun _ w => w) (fun _ => 0) 0 where
  act _ := measurable_id
  score := measurable_const
  law _ _ _ := by simp [weight]

theorem Tilt.scale (h : Tilt P T X D) (k : ℝ) :
    Tilt P (fun q => T (q*k)) (fun w => k*X w) (k^2*D) where
  act _ := h.act _
  score := measurable_const.mul h.score
  law q F hF := by
    rw [h.law _ _ hF]
    apply lintegral_congr
    intro w
    unfold weight
    congr 3
    ring

theorem Tilt.compose (h : Tilt P T X D) (h' : Tilt P S Y E) (hi : ∀ q w, Y (T q w) = Y w) :
    Tilt P (fun q w => T q (S q w)) (fun w => X w + Y w) (D+E) where
  act q := (h.act q).comp (h'.act q)
  score := h.score.add h'.score
  law q F hF := by
    calc
      _ = ∫⁻ w, weight q E (Y w) * F (T q w) ∂P :=
        h'.law q (fun w => F (T q w)) (hF.comp (h.act q))
      _ = ∫⁻ w, weight q E (Y (T q w)) * F (T q w) ∂P := by simp_rw [hi]
      _ = ∫⁻ w, weight q D (X w) * (weight q E (Y w) * F w) ∂P :=
        h.law q (fun w => weight q E (Y w) * F w)
          (((measurable_weight ..).comp h'.score).mul hF)
      _ = _ := by simp_rw [weight_add,mul_assoc]

theorem Tilt.left [SFinite P] (h : Tilt P T X D) (Q : Measure Ψ) [SFinite Q] :
    Tilt (P.prod Q) (fun q z => (T q z.1,z.2)) (fun z => X z.1) D where
  act q := ((h.act q).comp measurable_fst).prodMk measurable_snd
  score := h.score.comp measurable_fst
  law q F hF := by
    have ht : Measurable (fun z : Ω × Ψ => F (T q z.1,z.2)) :=
      hF.comp (((h.act q).comp measurable_fst).prodMk measurable_snd)
    have hu : Measurable (fun z : Ω × Ψ => weight q D (X z.1) * F z) :=
      ((measurable_weight q D).comp (h.score.comp measurable_fst)).mul hF
    rw [lintegral_prod_symm _ ht.aemeasurable,
      lintegral_prod_symm _ hu.aemeasurable]
    exact lintegral_congr fun y => h.law q (fun x => F (x,y)) (hF.comp measurable_prodMk_right)

theorem Tilt.right [SFinite Q] {U : ℝ → Ψ → Ψ} {Z : Ψ → ℝ}
    (h : Tilt Q U Z D) (P : Measure Ω) :
    Tilt (P.prod Q) (fun q z => (z.1,U q z.2)) (fun z => Z z.2) D where
  act q := measurable_fst.prodMk ((h.act q).comp measurable_snd)
  score := h.score.comp measurable_snd
  law q F hF := by
    have ht : Measurable (fun z : Ω × Ψ => F (z.1,U q z.2)) :=
      hF.comp (measurable_fst.prodMk ((h.act q).comp measurable_snd))
    have hu : Measurable (fun z : Ω × Ψ => weight q D (Z z.2) * F z) :=
      ((measurable_weight q D).comp (h.score.comp measurable_snd)).mul hF
    rw [lintegral_prod _ ht.aemeasurable,lintegral_prod _ hu.aemeasurable]
    exact lintegral_congr fun x => h.law q (fun y => F (x,y)) (hF.comp measurable_prodMk_left)

theorem Tilt.prod [SFinite P] [SFinite Q] {U : ℝ → Ψ → Ψ} {Z : Ψ → ℝ}
    (h : Tilt P T X D) (h' : Tilt Q U Z E) :
    Tilt (P.prod Q) (fun q z => (T q z.1,U q z.2)) (fun z => X z.1 + Z z.2) (D+E) :=
  (h.left Q).compose (h'.right P) (fun _ _ => rfl)

end LPP.BrownianTilt
