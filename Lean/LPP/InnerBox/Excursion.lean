module

public import LPP.InnerBox.Barrier
import Mathlib.Tactic.Linarith

/-! # Detecting the two crossings around an outward excursion -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy)

private theorem crossing_times {s t m : ℤ} {Y : ℤ → ℝ}
    (hs : Y s ≤ 0) (ht : Y t ≤ 0) (hm : m ∈ Icc s t) (hy : 0 < Y m)
    (h : ∀ i ∈ Ioc s t, ¬ (Y (i-1) < 0 ∧ 0 < Y i) ∧ ¬ (0 < Y (i-1) ∧ Y i < 0)) :
    ∃ a b : ℤ, s ≤ a ∧ a ≤ m ∧ m ≤ b ∧ b ≤ t ∧ Y a = 0 ∧ Y b = 0 ∧
      ∀ i ∈ Icc a b, 0 ≤ Y i := by
  let L := (Finset.Icc s m).filter (fun i => Y i ≤ 0)
  let H := (Finset.Icc m t).filter (fun i => Y i ≤ 0)
  have hL : L.Nonempty := ⟨s,Finset.mem_filter.mpr
    ⟨Finset.mem_Icc.mpr ⟨le_rfl,hm.1⟩,hs⟩⟩
  have hH : H.Nonempty := ⟨t,Finset.mem_filter.mpr
    ⟨Finset.mem_Icc.mpr ⟨hm.2,le_rfl⟩,ht⟩⟩
  let a := L.max' hL
  let b := H.min' hH
  have ha : a ∈ L := L.max'_mem hL
  have hb : b ∈ H := H.min'_mem hH
  obtain ⟨ha,ha'⟩ := Finset.mem_filter.mp ha
  obtain ⟨hb,hb'⟩ := Finset.mem_filter.mp hb
  obtain ⟨has,ham⟩ := Finset.mem_Icc.mp ha
  obtain ⟨hmb,hbt⟩ := Finset.mem_Icc.mp hb
  have ha₁ : a < m := ham.lt_of_ne (fun he => hy.not_ge ((congrArg Y he).symm.le.trans ha'))
  have hb₁ : m < b := hmb.lt_of_ne (fun he => hy.not_ge ((congrArg Y he).le.trans hb'))
  have he (i : ℤ) (hi : i ∈ Ioo a b) : 0 < Y i := by
    by_contra h'
    obtain ⟨hl,hr⟩ := hi
    rcases le_total i m with h₁|h₁
    · exact hl.not_ge (L.le_max' i (Finset.mem_filter.mpr
        ⟨Finset.mem_Icc.mpr ⟨by omega,h₁⟩,le_of_not_gt h'⟩))
    exact hr.not_ge (H.min'_le i (Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨h₁,by omega⟩,le_of_not_gt h'⟩))
  have h₁ : Y a = 0 := by
    refine ha'.eq_or_lt.resolve_right ?_
    intro h'
    have h'' := (h (a+1) ⟨by omega,by omega⟩).1
    rw [add_sub_cancel_right] at h''
    exact h'' ⟨h',he _ ⟨by omega,by omega⟩⟩
  have h₂ : Y b = 0 := by
    refine hb'.eq_or_lt.resolve_right ?_
    exact fun h' => (h b ⟨by omega,hbt⟩).2 ⟨he _ ⟨by omega,by omega⟩,h'⟩
  refine ⟨a,b,has,ham,hmb,hbt,h₁,h₂,?_⟩
  intro i hi
  rcases hi.1.eq_or_lt with rfl|hl
  · exact h₁.ge
  rcases hi.2.eq_or_lt with rfl|hr
  · exact h₂.ge
  exact (he _ ⟨hl,hr⟩).le

variable {f : Frame} {μ : Measure ℝ} {o : Option Site} {ξ ω : ArrayEnv}
    {σ : ℝ} {π τ : Trace} {s t m : ℤ}

theorem Barrier.excursion (h : f.Barrier μ o ξ σ τ) (hg : f.Good)
    (ho : Candidate f.g f.c o) (hp : Valid o s t π) (hl : f.l ≤ s) (hr : t ≤ f.r)
    (hs : |f.X (vertex π s)| ≤ f.R+1) (ht : |f.X (vertex π t)| ≤ f.R+1)
    (hm : m ∈ Icc s t) (hy : f.g.D < σ*f.X (vertex π m)) :
    ∃ a b : ℤ, s ≤ a ∧ a ≤ m ∧ m ≤ b ∧ b ≤ t ∧ π a = τ a ∧ π b = τ b ∧
      ∀ i ∈ Icc a b, vertex π i ∉ f.small := by
  let Y := fun i => σ*f.X (vertex π i) - σ*f.X (vertex τ i)
  have hle : s ≤ t := hm.1.trans hm.2
  have he (i : ℤ) (hi : i ∈ Icc s t) (hx : |f.X (vertex π i)| ≤ f.R+1) : Y i ≤ 0 := by
    have hu := le_abs_self (σ*f.X (vertex π i))
    rw [abs_mul,h.sign,one_mul] at hu
    have hv := (h.side i ⟨hl.trans hi.1,hi.2.trans hr⟩).1
    unfold Y
    linarith only [hv,hx,hu,hg.twenty]
  have hY : 0 < Y m := by
    have hv := (h.side m ⟨hl.trans hm.1,hm.2.trans hr⟩).2
    unfold Y
    linarith only [hv,hy,hg.wide,hg.pos]
  have heq (i : ℤ) (hi : Y i = 0) : π i = τ i := by
    have hσ : σ ≠ 0 := abs_pos.mp (by rw [h.sign]; norm_num)
    have hn := mul_left_cancel₀ hσ (sub_eq_zero.mp hi)
    exact le_antisymm (le_of_not_gt (by rw [← hg.lt_iff,hn]; exact lt_irrefl _))
      (le_of_not_gt (by rw [← hg.lt_iff,hn]; exact lt_irrefl _))
  have hstep (i : ℤ) (hi : i ∈ Ioc s t) :
      ¬ (Y (i-1) < 0 ∧ 0 < Y i) ∧ ¬ (0 < Y (i-1) ∧ Y i < 0) := by
    have hv := h.ordered hg ho hp hi hl hr
    rcases (abs_eq (by norm_num : (0:ℝ)≤1)).mp h.sign with h'|h'
    · simpa only [Y,h',one_mul,sub_neg,sub_pos,hg.lt_iff] using hv
    · simp only [Y,h',neg_one_mul,sub_neg,sub_pos,neg_lt_neg_iff,hg.lt_iff]
      exact hv.symm
  obtain ⟨a,b,h₁,h₂,h₃,h₄,ha,hb,hu⟩ :=
    crossing_times (he s (left_mem_Icc.mpr hle) hs) (he t (right_mem_Icc.mpr hle) ht)
      hm hY hstep
  refine ⟨a,b,h₁,h₂,h₃,h₄,heq a ha,heq b hb,?_⟩
  intro i hi
  exact h.outside hg ⟨(hl.trans h₁).trans hi.1,hi.2.trans (h₄.trans hr)⟩
    (sub_nonneg.mp (hu i hi))

end LPP.InnerBox.Frame

