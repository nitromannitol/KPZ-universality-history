module

public import LPP.ParabolicBox.Proposition

/-! # The compact maximum and its strict tail events -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

@[fun_prop] theorem continuous_kh (hh : 0 < h) : Continuous (kh hh) :=
  (continuous_scaleSheet _).comp (continuous_slice hh)

/-- Every strict violation on a full rectangle occurs in an open set of fields. -/
theorem isOpen_violation (hh : 0 < h) (u v a : ℝ) :
    IsOpen {M : Landscape.Field | ∃ x ∈ Icc u (u+1), ∃ y ∈ Icc v (v+1),
      a < |kh hh M (x,y) + (x-y)^2|} := by
  rw [isOpen_iff_mem_nhds]
  rintro M ⟨x,hx,y,hy,he⟩
  have hc : Continuous (fun L => |kh hh L (x,y)+(x-y)^2|) :=
    (((continuous_kh hh).eval continuous_const).add continuous_const).abs
  filter_upwards [hc.continuousAt.eventually (lt_mem_nhds he)] with L hl
  exact ⟨x,hx,y,hy,hl⟩

def peak (hh : 0 < h) (u v : ℝ) (M : Landscape.Field) : ℝ :=
  sSup ((fun z : ℝ × ℝ => |kh hh M z + (z.1-z.2)^2|) ''
    (Icc u (u+1) ×ˢ Icc v (v+1)))

theorem lt_peak_iff (hh : 0 < h) (u v a : ℝ) (M : Landscape.Field) :
    a < peak hh u v M ↔ ∃ x ∈ Icc u (u+1), ∃ y ∈ Icc v (v+1),
      a < |kh hh M (x,y) + (x-y)^2| := by
  let S := Icc u (u+1) ×ˢ Icc v (v+1)
  let f (z : ℝ × ℝ) := |kh hh M z + (z.1-z.2)^2|
  have hs : IsCompact S := isCompact_Icc.prod isCompact_Icc
  have hn : S.Nonempty := ⟨(u,v),⟨le_rfl,(lt_add_one u).le⟩,⟨le_rfl,(lt_add_one v).le⟩⟩
  have hf : Continuous f := ((kh hh M).continuous.add
    ((continuous_fst.sub continuous_snd).pow 2)).abs
  obtain ⟨⟨x,y⟩,hz,hm⟩ := hs.exists_isMaxOn hn hf.continuousOn
  have hmax : IsGreatest (f '' S) (f (x,y)) := ⟨⟨(x,y),hz,rfl⟩, by
    rintro _ ⟨z,hz',rfl⟩
    exact hm hz'⟩
  change a < sSup (f '' S) ↔ _
  rw [hmax.csSup_eq]
  constructor
  · exact fun he => ⟨x,hz.1,y,hz.2,he⟩
  rintro ⟨x',hx',y',hy',he⟩
  exact he.trans_le (hm (show (x',y') ∈ S from ⟨hx',hy'⟩))

theorem measurable_peak (hh : 0 < h) (u v : ℝ) : Measurable (peak hh u v) := by
  apply measurable_of_Ioi
  intro a
  change MeasurableSet {M | a < peak hh u v M}
  simp only [lt_peak_iff]
  exact (isOpen_violation hh u v a).measurableSet

theorem T2.peak_bound (hT : T2 ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h) (u v a : ℝ), 1 ≤ a →
      (ν : Measure Landscape.Field).real {M | a < peak hh u v M} ≤ C*Real.exp (-c*a) := by
  simpa only [T2,lt_peak_iff] using hT

end LPP.ParabolicBox
