module

public import LPP.InnerBox.Excursion
public import LPP.InnerBox.Maximum
import Mathlib.Tactic.Linarith

/-! # Confinement for every filling, using the barrier paths -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy)

variable {f : Frame} {μ : Measure ℝ} {o : Option Site} {ξ ω : ArrayEnv}
    {π τ : Trace} {s t a b : ℤ}

theorem Best.compare (hp : f.Best μ o ω s t π) (hv : Valid o s t π)
    (hs : s ≤ a) (hab : a ≤ b) (ht : b ≤ t) (hτ : Valid o a b τ)
    (ha : π a = τ a) (hb : π b = τ b) :
    f.score μ o ω a b τ ≤ f.score μ o ω a b π := by
  let χ := Walk.spliceAt a π τ
  have h₁ : Valid o s b χ := (hv.sub le_rfl (hab.trans ht)).splice hτ ha
  have h₂ : χ b = π b := (Walk.right ha hab).trans hb.symm
  have h₃ := hp _ (h₁.splice (hv.sub (hs.trans hab) le_rfl) h₂)
    ((Walk.left _ _ (hs.trans hab)).trans (Walk.left π τ hs)) (Walk.right h₂ ht)
  unfold score at h₃ ⊢
  rw [Walk.energy_splice _ _ _ _ _ _ (hs.trans hab) ht h₂,
    Walk.energy_splice _ _ _ _ _ _ hs hab ha,
    Walk.energy_add _ _ _ _ _ _ π (hs.trans hab) ht,
    Walk.energy_add _ _ _ _ _ _ π hs hab] at h₃
  exact le_of_add_le_add_left (le_of_add_le_add_right h₃)

/-- No maximizer between the entry and exit windows can go beyond D. -/
theorem Completion.confined (hc : f.Completion μ o ξ) (hg : f.Good)
    (ho : Candidate f.g f.c o) (hf : f.Filling ξ ω)
    (hp : Valid o s t π) (hm : f.Best μ o ω s t π)
    (hl : f.l ≤ s) (hr : t ≤ f.r)
    (hs : |f.X (vertex π s)| ≤ f.R+1) (ht : |f.X (vertex π t)| ≤ f.R+1) :
    Within f.X s t f.g.D π := by
  intro m h
  by_contra! h'
  obtain ⟨σ,hσ,hy⟩ : ∃ σ : ℝ, |σ| = 1 ∧ f.g.D < σ*f.X (vertex π m) := by
    rcases le_total 0 (f.X (vertex π m)) with h₁|h₁
    · exact ⟨1,abs_one,by simpa only [one_mul,abs_of_nonneg h₁] using h'⟩
    exact ⟨-1,by norm_num,by simpa only [neg_one_mul,abs_of_nonpos h₁] using h'⟩
  obtain ⟨τ,hτ⟩ := hc.barrier hg hσ
  obtain ⟨a,b,ha,ham,hmb,hb,hea,heb,hu⟩ := hτ.excursion hg ho hp hl hr hs ht h hy
  have hab := ham.trans hmb
  have hl' := hl.trans ha
  have hr' := hb.trans hr
  have hx : |f.X (vertex π a)| ≤ 3*f.R := by
    rw [vertex,hea]
    exact hτ.upper ⟨hl',hab.trans hr'⟩
  have hz := le_abs_self (σ*f.X (vertex π m))
  rw [abs_mul,hσ,one_mul] at hz
  have hd : f.g.D - 3*f.R ≤ |f.X (vertex π m)-f.X (vertex π a)| :=
    (sub_le_sub (hy.le.trans hz) hx).trans (abs_sub_abs_le_abs_sub ..)
  have hcomp := hm.compare hp ha hab hb (hτ.valid.sub hl' hr') hea heb
  rw [← hf.eq hl' hr' (fun i hi => hτ.outside hg
      ⟨hl'.trans hi.1.le,hi.2.trans hr'⟩ le_rfl),
    ← hf.eq hl' hr' (fun i hi => hu i ⟨hi.1.le,hi.2⟩)] at hcomp
  have hq : f.score μ o ξ a b π ≤ f.C₁ - f.b₀* |f.X (vertex π m)-f.X (vertex π a)| +
      f.γ* |f.X (vertex π a)| :=
    hc.main.upper _ _ hl' hab hr' π (hp.sub ha hb) m ⟨ham,hmb⟩ a (left_mem_Icc.mpr hab)
  have h' := (hτ.pieces a b hl' hab hr').trans (hcomp.trans hq)
  linarith only [hg.improve,h',mul_le_mul_of_nonneg_left hx hg.tilt.1,
    mul_le_mul_of_nonneg_left hd hg.rate.le]

end LPP.InnerBox.Frame

