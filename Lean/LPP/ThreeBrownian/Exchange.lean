module

public import LPP.ThreeBrownian.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Exchanging a Brownian increment without changing the law -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

open scoped NNReal

def blend (a b : ℝ) (w v : Curve) := BrownianSupport.join a b (increment a b v,residual a b w)

theorem blend_inc (hab : a < b) (w v : Curve) :
    blend a b w v b - blend a b w v a = v b - v a := by
  have hd := sub_ne_zero.mpr hab.ne'
  have hl : clip a b a = a := by rw [clip,max_self,min_eq_right hab.le]
  have hr : clip a b b = b := by rw [clip,max_eq_right hab.le,min_self]
  change w b - (ramp a b b / (b-a)) * increment a b w + (increment a b v / (b-a)) * ramp a b b -
    (w a - (ramp a b a / (b-a)) * increment a b w + (increment a b v / (b-a)) * ramp a b a) = _
  simp only [ramp_apply,hl,hr,increment]
  field_simp
  ring

theorem blend_fixed {y : ℝ} (he : clip a b y = clip a b x) (w v : Curve) :
    blend a b w v y - blend a b w v x = w y - w x := by
  change w y - (ramp a b y / (b-a)) * increment a b w + (increment a b v / (b-a)) * ramp a b y -
    (w x - (ramp a b x / (b-a)) * increment a b w + (increment a b v / (b-a)) * ramp a b x) = _
  rw [ramp_apply,ramp_apply,he]
  ring

def exchange (a b : ℝ) (z : Curve × Curve) :=
  (blend a b z.1 z.2,blend a b z.2 z.1)

theorem exchange_preserving (hW : IsBrownian W) (hab : a < b) :
    MeasurePreserving (exchange a b) ((W : Measure Curve).prod (W : Measure Curve))
      ((W : Measure Curve).prod (W : Measure Curve)) := by
  let F (w : Curve) := (increment a b w,residual a b w)
  let P := gaussianReal 0 ‖b-a‖₊
  let Q := (W : Measure Curve).map (residual a b)
  have hf : MeasurePreserving F (W : Measure Curve) (P.prod Q) :=
    ⟨(continuous_increment ..).measurable.prodMk (continuous_residual ..).measurable,joint_law hW hab⟩
  have hg : MeasurePreserving (BrownianSupport.join a b) (P.prod Q) (W : Measure Curve) := by
    have hm := (continuous_join a b).measurable
    refine ⟨hm,?_⟩
    rw [← hf.map_eq,Measure.map_map hm hf.measurable]
    have he : BrownianSupport.join a b ∘ F = id := by
      funext w
      simpa only [Function.comp_apply,F,id_eq,zero_mul,zero_smul,add_zero] using join_shift hab 0 w
    rw [he,Measure.map_id]
  have h₁ := (interleave_preserving P Q P Q).comp (hf.prod hf)
  have h₂ := ((show MeasurePreserving Prod.swap (P.prod P) (P.prod P)
    from Measure.measurePreserving_swap).prod (MeasurePreserving.id (Q.prod Q))).comp h₁
  exact (hg.prod hg).comp ((interleave_preserving P P Q Q).comp h₂)

def swap (a b : ℝ) (i : Bool) (z : Trio Curve) : Trio Curve :=
  if i then ((z.1.1,blend a b z.1.2 z.2),blend a b z.2 z.1.2)
  else ((blend a b z.1.1 z.2,z.1.2),blend a b z.2 z.1.1)

theorem swap_preserving (hW : IsBrownian W) (hab : a < b) (i : Bool) :
    MeasurePreserving (swap a b i) (law W) (law W) := by
  let P := (W : Measure Curve)
  have h := measurePreserving_prodAssoc P P P
  have hs : MeasurePreserving (swap a b true) (law W) (law W) :=
    (h.symm MeasurableEquiv.prodAssoc).comp
      (((MeasurePreserving.id P).prod (exchange_preserving hW hab)).comp h)
  cases i
  · exact (outer_preserving P).comp (hs.comp (outer_preserving P))
  exact hs

end LPP.ThreeBrownian
