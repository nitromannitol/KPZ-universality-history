module

public import LPP.LandscapeBounds.Proposition
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The Borel exit event and the sharper logarithmic exit estimate -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LandscapeBounds
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h s t u v x y z r a c C : ℝ} {hh : 0 < h}

private abbrev Choice := ℝ × ℝ × Ioo (0:ℝ) 1

private def matchSet (r : ℝ) : Set (Landscape.Field × Choice) :=
  {p | |p.2.1| ≤ r/2 ∧ |p.2.2.1| = r ∧
    p.1 (atTimes zero_lt_one (p.2.1,0)) =
    p.1 (atTimes p.2.2.2.property.1 (p.2.1,p.2.2.1)) +
    p.1 (atTimes p.2.2.2.property.2 (p.2.2.1,0))}

private theorem closed_match (r : ℝ) : IsClosed (matchSet r) := by
  have h₁ : Continuous (fun p : Landscape.Field × Choice =>
      atTimes p.2.2.2.property.1 (p.2.1,p.2.2.1)) := by
    unfold atTimes
    fun_prop
  have h₂ : Continuous (fun p : Landscape.Field × Choice =>
      atTimes p.2.2.2.property.2 (p.2.2.1,0)) := by
    unfold atTimes
    fun_prop
  have h₃ : Continuous (fun p : Landscape.Field × Choice => |p.2.1|) := by fun_prop
  have h₄ : Continuous (fun p : Landscape.Field × Choice => |p.2.2.1|) := by fun_prop
  exact (isClosed_le h₃ continuous_const).inter
    ((isClosed_eq h₄ continuous_const).inter
      (isClosed_eq (continuous_fst.eval
        ((continuous_atTimes zero_lt_one).comp (continuous_snd.fst.prodMk continuous_const)))
        ((continuous_fst.eval h₁).add (continuous_fst.eval h₂))))

theorem measurableSet_exit (r : ℝ) : MeasurableSet (exit r) := by
  let _ : LocallyCompactSpace (Ioo (0:ℝ) 1) := isOpen_Ioo.locallyCompactSpace
  let E (n : ℕ) := {M : Landscape.Field | ∃ u ∈ compactCovering Choice n,
    (M,u) ∈ matchSet r}
  have he : exit r = ⋃ n : ℕ, E n := by
    ext M
    rw [mem_iUnion]
    constructor
    · rintro ⟨x,z,u,hx,hz,hu,ht,h⟩
      let p : Choice := (x,z,⟨u,hu,ht⟩)
      obtain ⟨n,hn⟩ := exists_mem_compactCovering p
      exact ⟨n,p,hn,hx,hz,h⟩
    · rintro ⟨_,⟨x,z,⟨u,hu,ht⟩⟩,_,hx,hz,h⟩
      exact ⟨x,z,u,hx,hz,hu,ht,h⟩
  rw [he]
  refine MeasurableSet.iUnion fun n => IsClosed.measurableSet
    (isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_))
  intro M hM
  have h : ∀ᶠ N in 𝓝 M, ∀ u ∈ compactCovering Choice n, (N,u) ∉ matchSet r := by
    refine (isCompact_compactCovering Choice n).eventually_forall_of_forall_eventually ?_
    intro u hu
    exact (closed_match r).isOpen_compl.mem_nhds
      (show (M,u) ∉ matchSet r from fun ht => hM ⟨u,hu,ht⟩)
  filter_upwards [h] with N hN
  rintro ⟨u,hu,ht⟩
  exact hN u hu ht

open Real

theorem Bounds.sharp_exit_tail (hb : Bounds ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ r : ℝ, 1 ≤ r → ∀ y : ℝ,
      (ν : Measure Landscape.Field).real ((FieldLimit.shift 0 y) ⁻¹' exit r) ≤
        C * exp (-c*(r/log (2+r))^3) := by
  obtain ⟨C,c,hC,hc,he⟩ := corrected_tail hb
  refine ⟨C,c/4^(3/2:ℝ),hC,by positivity,?_⟩
  intro r hr y
  have hr₀ := zero_lt_one.trans_le hr
  have hL := log_pos (by linarith only [hr] : 1 < 2+r)
  let a := (r/log (2+r))^2 / 4
  have ha : 0 < a := by unfold a; positivity
  have hsub : exit r ⊆ {M | ¬ corrected r a M} := by
    intro M hM hg
    have h₁ := exit_cost hr hM hg
    have h₂ : 3*a*log (2+r)^2 = 3*r^2/4 := by unfold a; field_simp
    linarith only [h₁,h₂,sq_pos_of_pos hr₀]
  have hp := hb.shift_preserving y
  rw [← map_measureReal_apply hp.measurable (measurableSet_exit r),hp.map_eq]
  refine (measureReal_mono hsub).trans ((he r hr _ ha).trans_eq ?_)
  have h₁ : ((r/log (2+r))^2)^(3/2:ℝ) = (r/log (2+r))^3 := by
    rw [← rpow_natCast_mul (by positivity : 0 ≤ r/log (2+r)),
      show ((2:ℕ):ℝ)*(3/2) = ((3:ℕ):ℝ) by norm_num,rpow_natCast]
  unfold a
  rw [div_rpow (by positivity) (by norm_num),h₁]
  congr 2
  ring

end LPP.LandscapeBounds
