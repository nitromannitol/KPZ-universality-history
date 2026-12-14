module

public import LPP.BarrierLength.Basic
public import LPP.Evolution.Support
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Moving an upper-barrier test through a kernel -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

theorem negate_bound (h : LinearBound b) : LinearBound (-b) := by
  obtain ⟨C,hC,hb⟩ := h
  exact ⟨C,hC,fun x => by simpa only [ContinuousMap.neg_apply,abs_neg] using hb x⟩

theorem initial_bound {w : Curve} (hw : Sublinear w) (c : ℝ) : LinearBound (initial c w) := by
  obtain ⟨C,hC,h⟩ := hw.input_bound 0
  refine ⟨C+1+|c|,by positivity,fun x => ?_⟩
  change |input 0 w x - |x| + c| ≤ _
  refine (abs_add_le ..).trans ?_
  rw [sub_eq_add_neg]
  refine (add_le_add (abs_add_le ..) le_rfl).trans ?_
  rw [abs_neg,abs_abs]
  linarith only [h x,mul_nonneg (abs_nonneg c) (abs_nonneg x)]

theorem admissible_bound (hW : IsBrownian W) (hP : Admissible W P) :
    ∀ᵐ f ∂(P : Measure Curve), LinearBound f := by
  obtain ⟨c,C,_,h⟩ := hP
  have hm : ∀ᵐ f ∂(W.map (initial c) : Measure Curve),LinearBound f := by
    rw [ProbabilityMeasure.toMeasure_map]
    exact (ae_map_iff (measurable_initial _).aemeasurable measurableSet_linearBound).mpr
      ((ae_sublinear hW).mono fun w hw => initial_bound hw c)
  rw [ae_iff] at hm ⊢
  exact nonpos_iff_eq_zero.mp ((h _ measurableSet_linearBound.compl).trans_eq
    ((congrArg (C * ·) hm).trans (mul_zero C)))

theorem neg_le_swap {b g : Curve} : b ≤ -g ↔ g ≤ -b := by
  exact le_neg

theorem dual_iff {M : Landscape.Field} (hf : LinearBound b) (hl : LinearBound l)
    (hg : ∀ hh : 0 < u, KernelGrowth hh M) :
    evolve u b M ≤ -l ↔ evolve u l (transpose u M) ≤ -b := by
  by_cases hu : 0 < u
  · rw [evolve_of_pos hu,evolve_of_pos hu]
    have hb := localized_of_growth hf.upper (hg hu)
    have hl := localized_of_growth hl.upper (hg hu).transpose
    constructor
    · intro h x
      change out hu l (transpose u M) x ≤ (-b) x
      rw [hl.out_apply]
      obtain ⟨⟨y,hy⟩,_⟩ := hl.exists_max x
      have hh : out hu b M y ≤ (-l) y := h y
      rw [hb.out_apply] at hh
      have hm := ((hb.exists_max y).2 x).trans hh
      rw [← hy,score,slice_transpose,ContinuousMap.neg_apply]
      rw [score,ContinuousMap.neg_apply] at hm
      linarith only [hm]
    · intro h y
      change out hu b M y ≤ (-l) y
      rw [hb.out_apply]
      obtain ⟨⟨x,hx⟩,_⟩ := hb.exists_max y
      have hh : out hu l (transpose u M) x ≤ (-b) x := h x
      rw [hl.out_apply] at hh
      have hm := ((hl.exists_max x).2 y).trans hh
      rw [← hx,score,ContinuousMap.neg_apply]
      rw [score,slice_transpose,ContinuousMap.neg_apply] at hm
      linarith only [hm]
  simp only [evolve,dite_eq_right hu]
  exact neg_le_swap

theorem ae_growth_all (hν : T2 ν) (u : ℝ) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), ∀ hh : 0 < u,KernelGrowth hh M := by
  by_cases hu : 0 < u
  · exact (ae_growth hν hu).mono fun _ h _ => h
  exact ae_of_all _ fun _ hh => False.elim (hu hh)

theorem le_set {Ω : Type*} [MeasurableSpace Ω] {f g : Ω → Curve} (hf : Measurable f)
    (hg : Measurable g) : MeasurableSet {w | f w ≤ g w} := by
  have hm : MeasurableSet {z : Curve × Curve | z.1 ≤ z.2} := by
    have he : {z : Curve × Curve | z.1 ≤ z.2} = ⋂ x, {z : Curve × Curve | z.1 x ≤ z.2 x} := by
      ext z
      rw [mem_iInter]
      rfl
    rw [he]
    exact (isClosed_iInter fun x => isClosed_le (by fun_prop) (by fun_prop)).measurableSet
  exact hm.preimage (hf.prodMk hg)

theorem upper_test (hW : IsBrownian W) (hP : Admissible W P) (hν : T2 ν)
    (u : ℝ) (hb : LinearBound b) :
    transition ν u (R (Cylinder.test P)) b = WK P ν {z | run u z ≤ -b} := by
  rw [transition,Measure.prod_apply_symm (le_set (measurable_run _) measurable_const)]
  apply lintegral_congr_ae
  filter_upwards [ae_growth_all hν u] with M hM
  rw [test_upper]
  apply measure_congr
  filter_upwards [admissible_bound hW hP] with l hl
  exact dual_iff hb hl hM

theorem lower_test (hW : IsBrownian W) (hP : Admissible W P) (hν : T2 ν)
    (u : ℝ) (hb : LinearBound b) :
    R (transition ν u (R (Cylinder.test P))) b = WK P ν {z | run u z ≤ b} := by
  rw [R,upper_test hW hP hν u (negate_bound hb),neg_neg]

end LPP.BarrierLength

