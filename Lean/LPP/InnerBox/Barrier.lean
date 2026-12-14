module

public import LPP.InnerBox.Connect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two exterior paths with uniform subinterval score bounds -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable (f : Frame)

structure Barrier (μ : Measure ℝ) (o : Option Site) (ξ : ArrayEnv) (σ : ℝ) (τ : Trace) :
    Prop where
  sign : |σ| = 1
  valid : Valid o f.l f.r τ
  side : ∀ i ∈ Icc f.l f.r, 3*f.R/2 ≤ σ*f.X (vertex τ i) ∧
    σ*f.X (vertex τ i) ≤ 5*f.R/2
  pieces : ∀ a b : ℤ, f.l ≤ a → a ≤ b → b ≤ f.r →
    -f.barrierCost ≤ f.score μ o ξ a b τ

variable {f} {μ : Measure ℝ} {o : Option Site} {ξ ω : ArrayEnv}
    {σ : ℝ} {π τ : Trace} {s t : ℤ}

theorem Completion.barrier (hc : f.Completion μ o ξ) (hg : f.Good)
    (hσ : |σ| = 1) : ∃ τ : Trace, f.Barrier μ o ξ σ τ := by
  let u := σ*(2*f.R)
  have hu : |u| = 2*f.R := by
    simp only [u,abs_mul,hσ,abs_of_pos hg.pos,abs_of_pos (by norm_num : (0:ℝ)<2),one_mul]
  obtain ⟨p,hp,hx⟩ := hg.near f.l u
  obtain ⟨q,hq,hy⟩ := hg.near f.r u
  have hm : f.m ≤ (layer q:ℝ)-layer p := by
    refine hg.gap.trans ?_
    exact_mod_cast (show f.a ≤ layer q-layer p by
      have := hg.margin
      have := hg.grid.h_pos
      rw [hp,hq,l,r]
      omega)
  obtain ⟨τ,hτ,hs,hsd⟩ := hc.side_leg hg (Or.inr hu) hp.ge hq.le hm hx hy
  have hv := hτ.valid
  rw [hp,hq] at hv hs hsd
  refine ⟨τ,hσ,hv,?_,?_⟩
  · intro i hi
    have he := abs_le.mp (hsd i hi)
    unfold u at he
    rcases (abs_eq (by norm_num : (0:ℝ)≤1)).mp hσ with h|h <;>
      rw [h] at he ⊢ <;> constructor <;> linarith only [he.1,he.2]
  intro a b ha hab hb
  have h := hc.side u (Or.inr hu)
  have hpart (j k : ℤ) (hj : f.l ≤ j) (hjk : j ≤ k) (hk : k ≤ f.r) :
      f.score μ o ξ j k τ ≤ f.C₀ + f.γ*(f.R/2) := by
    have h' := h.upper j k hj hjk hk τ (hv.sub hj hk)
      j (left_mem_Icc.mpr hjk) j (left_mem_Icc.mpr hjk)
    rw [sub_self,abs_zero,mul_zero,sub_zero] at h'
    exact h'.trans (add_le_add le_rfl
      (mul_le_mul_of_nonneg_left (hsd j ⟨hj,hjk.trans hk⟩) hg.tilt.1))
  have h₁ := hpart f.l a le_rfl ha (hab.trans hb)
  have h₂ := hpart b f.r (ha.trans hab) hb le_rfl
  unfold score at hs h₁ h₂ ⊢
  rw [Walk.energy_add _ _ _ _ _ _ τ ha (hab.trans hb),
    Walk.energy_add _ _ _ _ _ _ τ hab hb] at hs
  unfold barrierCost
  linarith only [h₁,h₂,hs,mul_nonneg hg.tilt.1 hg.pos.le]

theorem Barrier.outside (h : f.Barrier μ o ξ σ τ) (hg : f.Good)
    {i : ℤ} (hi : i ∈ Icc f.l f.r) {z : Site} (hz : σ*f.X (vertex τ i) ≤ σ*f.X z) :
    z ∉ f.small := by
  intro h'
  have hl := (h.side i hi).1.trans hz
  have he := le_abs_self (σ*f.X z)
  rw [abs_mul,h.sign,one_mul] at he
  linarith only [hl,he,h'.2,hg.radius,hg.twenty]

theorem Barrier.upper (h : f.Barrier μ o ξ σ τ)
    {i : ℤ} (hi : i ∈ Icc f.l f.r) : |f.X (vertex τ i)| ≤ 3*f.R := by
  obtain ⟨ha,hb⟩ := h.side i hi
  rw [← one_mul |f.X (vertex τ i)|,← h.sign,← abs_mul,abs_le]
  constructor <;> linarith only [ha,hb]

theorem Good.lt_iff (hg : f.Good) (π τ : Trace) (i : ℤ) :
    f.X (vertex π i) < f.X (vertex τ i) ↔ π i < τ i := by
  simp only [X,Grid.X,Grid.s,Walk.layer_vertex,Walk.fst_vertex,
    div_lt_div_iff_of_pos_right hg.grid.W_pos,sub_lt_sub_iff_right,Int.cast_lt]

private theorem reversal {i j k l : ℤ} (h : Walk.Allowed o t i j) (h' : Walk.Allowed o t k l)
    (hi : i < k) (hj : l < j) :
    ∃ a, o = some a ∧ site j t = ReportMarks.right a ∧ site l t = a := by
  cases o with
  | none => simp only [Walk.Allowed,Walk.parent] at h h'; omega
  | some a =>
    refine ⟨a,rfl,?_⟩
    simp only [Walk.Allowed,Walk.parent] at h h'
    have he : t = layer a ∧ j = a.1+1 ∧ l = a.1 := by
      split_ifs at h h' <;> omega
    rw [he.1,he.2.1,he.2.2,ReportMarks.right,site_layer]
    exact ⟨rfl,rfl⟩

theorem Barrier.ordered (h : f.Barrier μ o ξ σ τ) (hg : f.Good)
    (ho : Candidate f.g f.c o) (hp : Valid o s t π) {i : ℤ} (hi : i ∈ Ioc s t)
    (hl : f.l ≤ s) (hr : t ≤ f.r) :
    ¬ (π (i-1) < τ (i-1) ∧ τ i < π i) ∧ ¬ (τ (i-1) < π (i-1) ∧ π i < τ i) := by
  have hu := hp i hi
  have hv := h.valid i ⟨hl.trans_lt hi.1,hi.2.trans hr⟩
  have hm := h.outside hg ⟨hl.trans hi.1.le,hi.2.trans hr⟩ le_rfl
  change site (τ i) i ∉ f.small at hm
  constructor
  · rintro ⟨h₁,h₂⟩
    obtain ⟨a,ha,_,he⟩ := reversal hu hv h₁ h₂
    exact hm (he.symm ▸ (hg.marks (ho a ha)).1)
  rintro ⟨h₁,h₂⟩
  obtain ⟨a,ha,he,_⟩ := reversal hv hu h₁ h₂
  rw [he] at hm
  exact hm (hg.marks (ho a ha)).2

end LPP.InnerBox.Frame

