module

public import LPP.StripLaw.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # T4 for functions on the compact interval of starting offsets -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

open ParabolicBox

abbrev Interval (r : ℝ) := ↥(Icc (- (r/2)) (r/2))

def curve (hh : 0 < h) (r y : ℝ) (M : Landscape.Field) : C(Interval r, ℝ) :=
  (kh hh M).comp ⟨fun z => (y+(z:ℝ),y),by fun_prop⟩

theorem continuous_curve (hh : 0 < h) (r y : ℝ) : Continuous (curve hh r y) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact ((continuous_kh hh).comp continuous_fst).eval (show Continuous
    (fun p : Landscape.Field × Interval r => (y+(p.2:ℝ),y)) by fun_prop)

theorem matches_iff (hh : 0 < h) (r : ℝ) (y : S) (M : Family S) :
    Matches hh r y M ↔ curve hh r y (M none) = curve hh r y (M (some y)) := by
  constructor
  · intro he
    apply ContinuousMap.ext
    intro z
    exact he z (abs_le.mpr z.property)
  intro he z hz
  exact DFunLike.congr_fun he (⟨z,abs_le.mp hz⟩ : Interval r)

variable {ν : ProbabilityMeasure Landscape.Field} {Q : ProbabilityMeasure (Family S)}
    {hh : 0 < h} {ε : ℝ}

theorem Coupled.curve_law (hg : Coupled ν hh r ε Q) (y : S) (i : Option ↥S) :
    Q.map (fun M => curve hh r y (M i)) = ν.map (curve hh r y) := by
  rw [← hg.law i,FieldIndep.map_map (measurable_pi_apply i) (continuous_curve ..).measurable]
  rfl

theorem Coupled.disagreement (hg : Coupled ν hh r ε Q) (y : S) :
    (Q : Measure (Family S)).real
      {M | curve hh r y (M none) ≠ curve hh r y (M (some y))} ≤ ε := by
  simpa only [matches_iff] using hg.error y

theorem Coupled.independent_curves (hg : Coupled ν hh r ε Q)
    {ι : Type} (G : ι → Set ↥S)
    (hd : Pairwise (fun i j => Disjoint (zones r (G i)) (zones r (G j)))) :
    iIndepFun (fun i M (y : G i) => curve hh r y.val (M (some y.val)))
      (Q : Measure (Family S)) := by
  let g (i : ι) (F : ↥(G i) → Landscape.Field) (y : G i) :=
    curve hh r y.val (F y)
  have hm (i : ι) : Measurable (g i) :=
    Measurable.of_eval fun y => (continuous_curve ..).measurable.comp (measurable_pi_apply y)
  exact (hg.independent G hd).comp g hm

end LPP.StripLaw
