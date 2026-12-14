module

public import LPP.TwoSided.Moving
public import LPP.LimitCut.Round
public import Mathlib.MeasureTheory.Constructions.Projective
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Determination of continuous path laws by finite-dimensional restrictions -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.TwoSided
open RecoveryBox (Index)

def values {ι : Type*} (p : ι → ℝ) (w : C(ℝ,ℝ)) (i : ι) := w (p i)

@[fun_prop] theorem measurable_values {ι : Type*} (p : ι → ℝ) : Measurable (values p) :=
  Measurable.of_eval fun _ => (continuous_eval_const _).measurable

variable {ν ν' : ProbabilityMeasure C(ℝ,ℝ)}

theorem law_ext (h : ∀ (ι : Type) [Fintype ι] (p : ι → ℝ),
    ν.map (values p) = ν'.map (values p)) : ν = ν' := by
  let ev := values (id : ℝ → ℝ)
  have hev : Measurable ev := measurable_values _
  let project := fun I : Finset ℝ =>
    (ν : Measure C(ℝ,ℝ)).map (values (fun i : I => i.val))
  have h₁ (P : ProbabilityMeasure C(ℝ,ℝ)) (I : Finset ℝ) :
      ((P : Measure C(ℝ,ℝ)).map ev).map (I.restrict (π := fun _ => ℝ)) =
      (P : Measure C(ℝ,ℝ)).map (values (fun i : I => i.val)) := by
    rw [Measure.map_map]
    · rfl
    · exact Measurable.of_eval fun i => measurable_pi_apply i.val
    exact hev
  have h₂ : IsProjectiveLimit (α:=fun _ : ℝ => ℝ)
      ((ν' : Measure C(ℝ,ℝ)).map ev) project := by
    intro I
    rw [h₁]
    exact congrArg ProbabilityMeasure.toMeasure (h I (fun i => i.val)).symm
  have hf : ∀ I, IsFiniteMeasure (project I) := fun I => by unfold project; infer_instance
  have h₃ := IsProjectiveLimit.unique (show IsProjectiveLimit (α:=fun _ : ℝ => ℝ)
      ((ν : Measure C(ℝ,ℝ)).map ev) project from h₁ ν) h₂
  apply ProbabilityMeasure.toMeasure_injective
  refine Measure.ext fun A hA => ?_
  have he : (inferInstance : MeasurableSpace C(ℝ,ℝ)) =
      MeasurableSpace.comap ev (inferInstance : MeasurableSpace (ℝ → ℝ)) := by
    rw [ContinuousMap.measurableSpace_eq_iSup_comap_eval,MeasurableSpace.pi,
      MeasurableSpace.comap_iSup]
    simp_rw [MeasurableSpace.comap_comp]
    rfl
  have ha : MeasurableSet[MeasurableSpace.comap ev inferInstance] A := by rw [← he]; exact hA
  obtain ⟨B,hB,rfl⟩ := MeasurableSpace.measurableSet_comap.mp ha
  rw [← Measure.map_apply hev hB,h₃,Measure.map_apply hev hB]


section

variable {ι : Type} [Fintype ι]

theorem values_limit (ν : ProbabilityMeasure C(ℝ,ℝ)) (p : ι → ℝ) :
    Tendsto (fun k : ℕ => ν.map (values (fun i => (⌊(k:ℝ)*p i⌋:ℝ)/k))) atTop
      (𝓝 (ν.map (values p))) := by
  have he : Tendsto (fun k : ℕ => fun i => (⌊(k:ℝ)*p i⌋:ℝ)/k) atTop (𝓝 p) := by
    refine tendsto_pi_nhds.mpr fun i => ?_
    simpa only [LimitCut.layer_snap,id_eq] using
      LimitCut.tendsto_time (k:=id) tendsto_id (0:ℝ) 1 (p i) 0
  exact moving_test (P:=fun _ => ν) (Q:=ν) (F:=fun z => values z.2 z.1)
    tendsto_const_nhds he (continuous_pi (fun i =>
      continuous_fst.eval ((continuous_apply i).comp continuous_snd)))

theorem values_eq {L : ℝ} (h : ∀ n, ν.map (grid L n) = ν'.map (grid L n)) (p : ι → ℤ) :
    ν.map (values (fun i => (p i:ℝ)/L)) = ν'.map (values (fun i => (p i:ℝ)/L)) := by
  let n := Finset.univ.sup (fun i => (p i).natAbs)
  have hb (i : ι) : (p i).natAbs ≤ n :=
    Finset.le_sup (f:=fun i => (p i).natAbs) (Finset.mem_univ i)
  let f (i : ι) : Index n := ⟨p i,Finset.mem_Icc.mpr (by have := hb i; omega)⟩
  let g := fun x : Index n → ℝ => fun i => x (f i)
  have hh : (ν.map (grid L n)).map g = (ν'.map (grid L n)).map g := by rw [h]
  have hm : Measurable g := Measurable.of_eval fun _ => measurable_pi_apply _
  apply ProbabilityMeasure.toMeasure_injective
  have he := congrArg ProbabilityMeasure.toMeasure hh
  simp only [ProbabilityMeasure.toMeasure_map,Measure.map_map hm (measurable_grid ..)] at he
  exact he

end

theorem grid_ext (h : ∀ k : ℕ, 0 < k → ∀ n, ν.map (grid k n) = ν'.map (grid k n)) :
    ν = ν' := by
  refine law_ext fun ι _ p => tendsto_nhds_unique_of_eventuallyEq
    (values_limit ν p) (values_limit ν' p) ?_
  filter_upwards [eventually_gt_atTop 0] with k hk
  exact values_eq (h k hk) (fun i => ⌊(k:ℝ)*p i⌋)

theorem IsBrownian.unique (h : IsBrownian ν) (h' : IsBrownian ν') : ν = ν' := by
  refine grid_ext (fun k hk n => ProbabilityMeasure.toMeasure_injective ?_)
  exact (h (Nat.cast_pos.mpr hk) n).trans (h' (Nat.cast_pos.mpr hk) n).symm

end LPP.TwoSided
