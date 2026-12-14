module

public import LPP.Evolution.Compose

/-! # Factoring the measurable update through the kernel on a single time slice -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

variable {u v : ℝ} {N : Landscape.Field}

def extendSheet (S : Sheet) : Landscape.Field :=
  S.comp ⟨fun z : Domain => (z.val.1.2,z.val.2.2),by fun_prop⟩

@[fun_prop] theorem continuous_extendSheet : Continuous extendSheet :=
  ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_fst.eval (by fun_prop))

@[simp] theorem slice_extendSheet (hh : 0 < h) (S : Sheet) :
    slice hh (extendSheet S) = S := by
  ext ⟨x,y⟩
  rfl

theorem out_congr (hh : 0 < h) (f : Curve) (he : slice hh M = slice hh N) :
    out hh f M = out hh f N := by
  have hl : Localized hh f M ↔ Localized hh f N := by
    simp only [Localized,score,he]
  by_cases hM : Localized hh f M
  · ext y
    rw [hM.out_apply,(hl.mp hM).out_apply]
    simp only [value,score,he]
  have hN := mt hl.mpr hM
  simp [out,hM,hN]

def sheetOut (hh : 0 < h) (f : Curve) (S : Sheet) : Curve :=
  out hh f (extendSheet S)

@[simp] theorem sheetOut_slice (hh : 0 < h) (f : Curve) (M : Landscape.Field) :
    sheetOut hh f (slice hh M) = out hh f M :=
  out_congr hh f (slice_extendSheet hh _)

theorem measurable_sheetOut (hh : 0 < h) :
    Measurable (fun z : Curve × Sheet => sheetOut hh z.1 z.2) :=
  (measurable_out hh).comp
    (measurable_fst.prodMk (continuous_extendSheet.measurable.comp measurable_snd))

theorem measurable_sheetOut_pair (hu : 0 < u) (hv : 0 < v) (f : Curve) :
    Measurable (fun z : Sheet × Sheet => sheetOut hv (sheetOut hu f z.1) z.2) :=
  (measurable_sheetOut hv).comp (((measurable_sheetOut hu).comp
    (measurable_const.prodMk measurable_fst)).prodMk measurable_snd)

end LPP.Evolution
