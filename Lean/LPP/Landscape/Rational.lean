module

public import LPP.Evolution.Adjacent
public import LPP.Evolution.Sheet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Time translation and boundedness of narrow-wedge outputs, p. 170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Landscape
open Evolution

variable {ν reference : ProbabilityMeasure Field} {s r t : ℚ} {M : Field}


/-- Shift a rational time pair back to the time origin. -/
theorem opProfile_shift (hst : s < t) (f : NW) (M : Field) :
    opProfile M hst f =
      opProfile (FieldLimit.shift s 0 M) (sub_pos.mpr hst) f := by
  ext y
  simp only [opProfile_apply,op,FieldLimit.shift_apply]
  have he (x : ℝ) : FieldLimit.shiftPoint s 0 (point (sub_pos.mpr hst) x y) =
      point hst x y := by
    apply Subtype.ext
    simp [point,FieldLimit.shiftPoint]
  simp only [he]

theorem T1.opProfile_law (ht : T1 ν) (hst : s < t) (f : NW) :
    ν.map (fun M => opProfile M hst f) =
      ν.map (fun M => opProfile M (sub_pos.mpr hst) f) := by
  conv_rhs => rw [← ht.translation s 0]
  rw [FieldIndep.map_map (FieldLimit.continuous_shift ..).measurable
    (continuous_opProfile _ _).measurable]
  exact congrArg ν.map (funext (opProfile_shift hst f))

private theorem parabola (C x y h : ℝ) (hC : 0 < C) (hh : 0 < h) :
    C*|y| ≤ C*|x| + h*C^2 + (x-y)^2/h := by
  have h₁ : |y| ≤ |x-y|+|x| := by
    rw [abs_sub_comm]
    simpa using abs_add_le (y-x) x
  have h₂ : C*|x-y| ≤ h*C^2 + (x-y)^2/h := by
    rw [← sub_le_iff_le_add',le_div_iff₀ hh]
    have hs := sq_nonneg (|x-y|-h*C)
    rw [sub_sq,sq_abs] at hs
    linarith only [hs,sq_nonneg (x-y),sq_nonneg (h*C)]
  linarith only [mul_le_mul_of_nonneg_left h₁ hC.le,h₂]

/-- The DZ growth restriction is automatic here. Each positive-time output
is bounded above, with a bound depending on the field, duration and input. -/
theorem op_bddAbove (ht : 0 < t) (f : NW)
    (hg : KernelGrowth (Rat.cast_pos.mpr ht) M) :
    BddAbove (range (op M ht f)) := by
  obtain ⟨C,hC,hg⟩ := hg
  let b (i : f.support) := (f.height i : ℝ) + C*(1+2*|((i : ℚ):ℝ)|) + (t:ℝ)*C^2
  refine ⟨f.support.attach.sup' f.nonempty.attach b,?_⟩
  rintro _ ⟨y,rfl⟩
  obtain ⟨i,hi⟩ := op_attained M ht f y
  rw [hi]
  refine le_trans ?_ (Finset.le_sup' b (Finset.mem_attach _ i))
  have he : point ht (i : ℚ) y = atTimes (Rat.cast_pos.mpr ht) ((i : ℚ),y) := by
    apply Subtype.ext
    simp [point,atTimes]
  rw [he]
  have hk := (abs_le.mp (hg (i : ℚ) y)).2
  change M (atTimes _ _) + _ ≤ _ at hk
  unfold b
  linarith only [hk,parabola C (i : ℚ) y t hC (Rat.cast_pos.mpr ht)]

theorem ae_op_bddAbove (ht : T1 ν) (hT : ParabolicBox.T2 ν) :
    ∀ᵐ M ∂(ν : Measure Field), ∀ (s t : ℚ) (hst : s < t) (f : NW),
      BddAbove (range (op M hst f)) := by
  refine ae_all_iff.mpr fun s => ae_all_iff.mpr fun t => ae_all_iff.mpr fun hst => ?_
  filter_upwards [(shift_preserving ht s 0).quasiMeasurePreserving.ae
    (ae_growth hT (Rat.cast_pos.mpr (sub_pos.mpr hst)))] with M hg
  intro f
  change BddAbove (range ⇑(opProfile M hst f))
  rw [opProfile_shift]
  exact op_bddAbove (sub_pos.mpr hst) f hg

end LPP.Landscape
