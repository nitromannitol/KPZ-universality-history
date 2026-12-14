module

public import LPP.HeightChange.Proposition
public import LPP.StripLaw.Profiles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Measurability of full and truncated height changes, p. 159 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.LocalChange
open Landscape ParabolicBox Evolution HeightChange

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}


/-- Sections may be indexed by an uncountable set. The value outside
the bounded-above locus is the convention for the real supremum. -/
theorem measurable_sup {X I : Type*} [TopologicalSpace X] [MeasurableSpace X]
    [OpensMeasurableSpace X] [Nonempty I] {F : X → I → ℝ}
    (hf : ∀ i, Continuous (fun x => F x i)) :
    Measurable (fun x => sSup (range (F x))) := by
  let B := {x | BddAbove (range (F x))}
  have hb : MeasurableSet B := by
    have he : B = ⋃ n : ℕ, ⋂ i : I, {x | F x i ≤ (n:ℝ)} := by
      ext x
      simp only [B,mem_ofPred_eq,mem_iUnion,mem_iInter]
      constructor
      · rintro ⟨a,ha⟩
        obtain ⟨n,hn⟩ := exists_nat_gt a
        exact ⟨n,fun i => (ha (mem_range_self i)).trans hn.le⟩
      rintro ⟨n,hn⟩
      exact ⟨n,by rintro _ ⟨i,rfl⟩; exact hn i⟩
    rw [he]
    exact MeasurableSet.iUnion fun _ =>
      (isClosed_iInter fun i => isClosed_le (hf i) continuous_const).measurableSet
  apply measurable_of_Ioi
  intro a
  have he : (fun x => sSup (range (F x))) ⁻¹' Ioi a =
      (B ∩ ⋃ i, {x | a < F x i}) ∪ (Bᶜ ∩ {_x : X | a < 0}) := by
    ext x
    by_cases hx : x ∈ B
    · have hx' : BddAbove (range (F x)) := hx
      simp [hx,lt_csSup_iff hx' (range_nonempty _)]
    have hx' : ¬BddAbove (range (F x)) := hx
    simp [hx,Real.sSup_of_not_bddAbove hx']
  rw [he]
  exact (hb.inter (isOpen_iUnion fun i =>
    isOpen_lt continuous_const (hf i)).measurableSet).union
      (hb.compl.inter (measurableSet_lt measurable_const measurable_const))

def localScore (K : Sheet) (f : Curve) (y w : ℝ) :=
  f (y+w) - f y + K (y+w,y)

def truncated (r : ℝ) (K : Sheet) (f : Curve) (y : ℝ) :=
  max (-r) (min (sSup (range fun w : StripLaw.Interval r =>
    localScore K f y w)) r)

theorem abs_truncated (hr : 0 ≤ r) (K : Sheet) (f : Curve) (y : ℝ) :
    |truncated r K f y| ≤ r := by
  unfold truncated
  exact abs_le.mpr ⟨le_max_left ..,max_le (neg_le_self hr) (min_le_right ..)⟩

theorem measurable_D (y : ℝ) :
    Measurable (fun p : Curve × Sheet => D p.2 p.1 y) := by
  have ha : Measurable (fun p : Curve × Sheet => A p.2 p.1 y) := by
    unfold A
    apply measurable_sup
    intro x
    exact ((continuous_eval_const x).comp continuous_fst).add
      ((continuous_eval_const (x,y)).comp continuous_snd)
  exact ha.sub ((continuous_eval_const y).measurable.comp measurable_fst)

theorem measurable_truncated (hr : 0 ≤ r) (y : ℝ) :
    Measurable (fun p : Curve × Sheet => truncated r p.2 p.1 y) := by
  let _ : Nonempty (StripLaw.Interval r) := ⟨⟨0,by rw [mem_Icc]; constructor <;> linarith⟩⟩
  unfold truncated
  refine measurable_const.max (Measurable.min ?_ measurable_const)
  apply measurable_sup
  intro w
  unfold localScore
  fun_prop

end LPP.LocalChange
