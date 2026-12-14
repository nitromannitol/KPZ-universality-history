module

public import LPP.BrownianMax.First
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Brownian interval oscillations and reflection estimates, p. 159 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianMax

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x u : ℝ}

theorem maximal (hW : IsBrownian W) (a b u : ℝ) :
    (W : Measure Curve).real (⋃ x ∈ Icc a b, above a u x) ≤
      2 * (W : Measure Curve).real (above a u b) := by
  classical
  obtain ⟨J,hJ,hc,he⟩ := TopologicalSpace.isOpen_biUnion_countable (Icc a b) (above a u)
    (fun _ _ => isOpen_above ..)
  let G : Finset J → Set Curve := fun s => ⋃ x ∈ s.image Subtype.val, above a u x
  have hm : Monotone G := by
    intro s t hst w hw
    obtain ⟨x,hx,h⟩ := mem_iUnion₂.mp hw
    exact mem_iUnion₂.mpr ⟨x,Finset.image_mono _ hst hx,h⟩
  have ht : (⋃ x ∈ J, above a u x) ⊆ ⋃ s, G s := by
    intro w hw
    obtain ⟨x,hx,h⟩ := mem_iUnion₂.mp hw
    exact mem_iUnion.mpr ⟨{⟨x,hx⟩},mem_iUnion₂.mpr ⟨x,by simp,h⟩⟩
  have := hc.to_subtype
  rw [← he,← ENNReal.ofReal_le_ofReal_iff (by positivity),ofReal_measureReal (measure_ne_top _ _)]
  refine (measure_mono ht).trans ?_
  rw [hm.measure_iUnion]
  refine iSup_le fun s => ?_
  rw [← ofReal_measureReal (measure_ne_top (W:Measure Curve) (G s))]
  exact ENNReal.ofReal_le_ofReal (finite_max hW _ (fun x hx => by
    obtain ⟨y,_,rfl⟩ := Finset.mem_image.mp hx
    exact hJ y.property) u)

theorem terminal (hW : IsBrownian W) (hab : a < b) (hu : 0 ≤ u) :
    (W : Measure Curve).real (above a u b) ≤ Real.exp (-(u^2)/(2*(b-a))) := by
  have hd := sub_pos.mpr hab
  have hl := hW.increments a b
  let t := u/(b-a)
  have hm : 0 ≤ t := by unfold t; positivity
  have hi : Integrable (fun w : Curve => Real.exp (t * (w b - w a))) (W : Measure Curve) := by
    rw [← mgf_pos_iff,mgf_gaussianReal hl]
    exact Real.exp_pos _
  refine (measureReal_mono (fun w (hw : w ∈ above a u b) =>
    (show u ≤ w b - w a from le_of_lt hw))).trans ((measure_ge_le_exp_mul_mgf u hm hi).trans_eq ?_)
  rw [mgf_gaussianReal hl,coe_nnNorm,Real.norm_eq_abs,abs_of_pos hd,← Real.exp_add]
  congr 1
  unfold t
  field_simp
  ring

theorem modulus (hW : IsBrownian W) (hab : a < b) (hu : 0 ≤ u) :
    (W : Measure Curve).real {w | ∃ x ∈ Icc a b, u < |w x - w a|} ≤
      4*Real.exp (-(u^2)/(2*(b-a))) := by
  let S := ⋃ x ∈ Icc a b, above a u x
  have ho : IsOpen S := isOpen_biUnion (fun _ _ => isOpen_above ..)
  have hn : (W : Measure Curve).real (Neg.neg ⁻¹' S) = (W : Measure Curve).real S := by
    rw [measureReal_def,measureReal_def,← Measure.map_apply measurable_neg ho.measurableSet,
      (ProfileMeasure.neg_brownian hW).map_eq]
  have hh : {w : Curve | ∃ x ∈ Icc a b, u < |w x - w a|} ⊆ S ∪ (Neg.neg ⁻¹' S) := by
    rintro w ⟨x,hx,ht⟩
    rcases lt_abs.mp ht with h|h
    · exact Or.inl (mem_iUnion₂.mpr ⟨x,hx,h⟩)
    exact Or.inr (mem_iUnion₂.mpr ⟨x,hx,show u < -w x - -w a by linarith⟩)
  refine (measureReal_mono hh).trans ((measureReal_union_le ..).trans ?_)
  rw [hn]
  unfold S
  linarith only [maximal hW a b u,terminal hW hab hu]

theorem oscillation (hW : IsBrownian W) (hab : a < b) (hu : 0 ≤ u) :
    (W : Measure Curve).real {w | ∃ x ∈ Icc a b, ∃ y ∈ Icc a b,
      u < |input 0 w x - input 0 w y|} ≤ 4*Real.exp (-(u^2)/(16*(b-a))) := by
  have hd := sub_pos.mpr hab
  have hs : 0 < Real.sqrt 2 := by positivity
  let t := u/(2*Real.sqrt 2)
  have hh : {w : Curve | ∃ x ∈ Icc a b, ∃ y ∈ Icc a b, u < |input 0 w x - input 0 w y|} ⊆
      {w : Curve | ∃ x ∈ Icc a b, t < |w x - w a|} := by
    rintro w ⟨x,hx,y,hy,he⟩
    by_contra hc
    simp only [mem_ofPred_eq,not_exists,not_and,not_lt] at hc
    rw [input_apply,input_apply,zero_mul,zero_mul,add_zero,add_zero,← mul_sub,abs_mul,abs_of_pos hs] at he
    have hh : |w x - w y| ≤ t + t :=
      (abs_sub_le _ (w a) _).trans (add_le_add (hc x hx) (by rw [abs_sub_comm]; exact hc y hy))
    have ht : Real.sqrt 2 * (t+t) = u := by unfold t; field_simp; ring
    exact he.not_ge ((mul_le_mul_of_nonneg_left hh hs.le).trans_eq ht)
  refine (measureReal_mono hh).trans ((modulus hW hab (show 0 ≤ t by unfold t; positivity)).trans_eq ?_)
  congr 2
  unfold t
  rw [div_pow,mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  field_simp
  ring

end LPP.BrownianMax
