module

public import LPP.DVWindow.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Borel measurability of the full sequential statement -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.DV
open FieldLimit LimitCut Window
variable {ν : ProbabilityMeasure Landscape.Field} {p : Sample}
  {k : ℕ → ℕ} {a z : ℕ → Site} {m : ℕ}

private theorem extract (h : ∀ i, Window.feasible m (k i) (a i) (z i)) :
    ∃ (s t x y : ℝ) (j : ℕ → ℕ), StrictMono j ∧
      Approaches (k ∘ j) (1/2) 1 (a ∘ j) (s,x) ∧
      Approaches (k ∘ j) (1/2) 1 (z ∘ j) (t,y) := by
  let I := Icc (-(m:ℝ)) (m:ℝ)
  have hi : IsCompact I := isCompact_Icc
  let pts (i : ℕ) := ((time (k i) (a i),space (k i) (a i)),
    (time (k i) (z i),space (k i) (z i)))
  have hm (i : ℕ) : pts i ∈ (I ×ˢ I) ×ˢ (I ×ˢ I) :=
    ⟨⟨abs_le.mp (h i).2.2.1.1,abs_le.mp (h i).2.2.1.2⟩,
      abs_le.mp (h i).2.2.2.1,abs_le.mp (h i).2.2.2.2⟩
  obtain ⟨⟨⟨s,x⟩,⟨t,y⟩⟩,_,j,hj,hq⟩ := ((hi.prod hi).prod (hi.prod hi)).tendsto_subseq hm
  exact ⟨s,t,x,y,j,hj,⟨hq.fst_nhds.fst_nhds,hq.fst_nhds.snd_nhds⟩,
    hq.snd_nhds.fst_nhds,hq.snd_nhds.snd_nhds⟩

theorem Converges.windows (hp : Converges p.1 p.2) : Windows p := by
  constructor
  · intro m r
    rw [eventually_atTop]
    by_contra! h
    choose k hk a z hf hd he using h
    obtain ⟨s,t,x,y,j,hj,ha,hz⟩ := extract hf
    have hk' : Tendsto (k ∘ j) atTop atTop :=
      (tendsto_atTop_mono hk tendsto_id).comp hj.tendsto_atTop
    have hst : s < t := sub_pos.mp ((tol_pos m).trans_le
      (ge_of_tendsto (hz.1.sub ha.1) (.of_forall fun i => hd (j i))))
    have hs := hp.ordered hk' hst ha hz (.of_forall fun i => ⟨(hf (j i)).1,(hf (j i)).2.1⟩)
    have hg := (p.2.continuous.tendsto _).comp (tendsto_gridPoint hst ha.1 hz.1 ha.2 hz.2)
    have hh := (hs.sub hg).abs
    rw [sub_self,abs_zero] at hh
    obtain ⟨i,hi⟩ := (hh.eventually (gt_mem_nhds (tol_pos r))).exists
    exact (he (j i)).not_ge hi.le
  · intro m r
    simp only [eventually_atTop]
    by_contra! h
    choose k hk a z hf hd ht he using fun l => h l l
    obtain ⟨s,t,x,y,j,hj,ha,hz⟩ := extract hf
    have hk' : Tendsto (k ∘ j) atTop atTop :=
      (tendsto_atTop_mono hk tendsto_id).comp hj.tendsto_atTop
    have ht' := hz.1.sub ha.1
    have h₁ : 0 ≤ t - s := by
      refine ge_of_tendsto ht' (.of_forall fun i => sub_nonneg.mpr ?_)
      exact div_le_div_of_nonneg_right
        (Int.cast_le.mpr (hf (j i)).2.1.le) (Nat.cast_nonneg _)
    have h₂ : t - s ≤ 0 :=
      le_of_tendsto_of_tendsto' ht' (tendsto_tol.comp hj.tendsto_atTop) (fun i => ht (j i))
    have hxy : x ≠ y := (sub_ne_zero.mp (abs_pos.mp ((tol_pos m).trans_le
      (ge_of_tendsto (hz.2.sub ha.2).abs (.of_forall fun i => hd (j i)))))).symm
    obtain rfl : t = s := sub_eq_zero.mp (le_antisymm h₂ h₁)
    have hs := hp.horizontal hk' hxy ha hz
      (.of_forall fun i => ⟨(hf (j i)).1,(hf (j i)).2.1⟩)
    obtain ⟨i,hi⟩ := (hs.eventually (eventually_le_atBot (-(r:ℝ)))).exists
    exact (he (j i)).not_ge hi

theorem windows_iff_converges (p : Sample) : Windows p ↔ Converges p.1 p.2 :=
  ⟨Windows.converges,Converges.windows⟩

theorem measurableSet_converges :
    MeasurableSet {p : Sample | Converges p.1 p.2} := by
  simpa only [windows_iff_converges] using measurableSet_windows

theorem windowInput_iff_input : WindowInput ν ↔ Input ν := by
  refine ⟨WindowInput.input,?_⟩
  rintro ⟨P,h⟩
  exact ⟨P,h.environment,h.landscape,h.convergence.mono fun _ hp => hp.windows⟩

end LPP.DV
