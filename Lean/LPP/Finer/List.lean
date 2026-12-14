module

public import LPP.Finer.Use
public import LPP.Finer.Fixed
import Mathlib.Tactic.Ring

/-! # A union bound over the listed intervals and possible first tubes -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Finer.Plan
open BlockDensity InnerBox LocalKernel Layer
open ReportMarks (Data ordinaryDiff resample)

variable {P : Plan} {f : Frame} {B C d q : ℝ} {I : Set ℝ} {t₀ : ℤ}
    {k : ℕ} {μ : Measure ℝ} [IsProbabilityMeasure μ]

def Certified (P : Plan) (μ : Measure ℝ) [IsProbabilityMeasure μ] (d q C : ℝ) : Prop :=
  ∀ j : Fin P.m, ∀ u ∈ P.G, Density μ P.v (P.line u) P.w P.r d q C
    (P.cut j) (P.cut (j.val+1))

theorem Fits.hit_bound (h : P.Fits f B) (hg : f.Good) (hd : P.Certified μ d q C)
    (hl : t₀ ≤ P.s) (ht : P.s+P.H ≤ 0) (hI : MeasurableSet I)
    (k : ℕ) (z : Data) (j : Fin P.m) {u : ℝ} (hu : u ∈ P.G) :
    iid μ (resample (f.g.box f.c) z ⁻¹' P.Hit t₀ k I j u) ≤ ENNReal.ofReal C * volume I := by
  obtain ⟨ha,hb,hc⟩ := h.cuts j
  exact (hd j u hu).apply h.width h.radius.1 (hl.trans ha) hb (hc.trans ht) hI
    (P.measurableSet_hit hI ..) (fun _ hy => ⟨hy.1,hy.2.1.within h.width,hy.2.2⟩)
    (h.fresh hg j hu) z

theorem Fits.list_bound (h : P.Fits f B) (hg : f.Good) (hd : P.Certified μ d q C)
    (hl : t₀ ≤ P.s) (ht : P.s+P.H ≤ 0) (hI : MeasurableSet I) (k : ℕ) (z : Data) :
    iid μ (resample (f.g.box f.c) z ⁻¹'
      {y | ordinaryDiff t₀ k y ∈ I ∧ P.Occupied t₀ k y}) ≤
      ENNReal.ofReal ((P.m:ℝ)*P.G.card*C) * volume I := by
  let E := fun (j : Fin P.m) u => resample (f.g.box f.c) z ⁻¹' P.Hit t₀ k I j u
  have hs : resample (f.g.box f.c) z ⁻¹'
      {y | ordinaryDiff t₀ k y ∈ I ∧ P.Occupied t₀ k y} ⊆ ⋃ j, ⋃ u ∈ P.G, E j u := by
    intro η hη
    obtain ⟨j,u,hu,he⟩ := Occupied.hit hη.2 h.toReady hη.1
    exact mem_iUnion.mpr ⟨j,mem_iUnion₂.mpr ⟨u,hu,he⟩⟩
  refine (measure_mono hs).trans ((measure_iUnion_le ..).trans ?_)
  rw [tsum_fintype]
  have hu (j : Fin P.m) : iid μ (⋃ u ∈ P.G, E j u) ≤
      ∑ _u ∈ P.G, ENNReal.ofReal C * volume I :=
    (measure_biUnion_finset_le P.G (E j)).trans (Finset.sum_le_sum fun _ hi =>
      h.hit_bound hg hd hl ht hI k z j hi)
  refine (Finset.sum_le_sum (fun j _ => hu j)).trans_eq ?_
  rw [Finset.sum_const,Finset.sum_const,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul,nsmul_eq_mul,ENNReal.ofReal_mul (by positivity),
    ENNReal.ofReal_mul (by positivity),ENNReal.ofReal_natCast,ENNReal.ofReal_natCast]
  ring

end LPP.Finer.Plan

