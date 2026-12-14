module

public import LPP.Finer.Basic
public import LPP.BoundaryData.Good
public import LPP.ReportRadius.Bridge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transferring the earlier boundary estimates to the current level, p. 123 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Finer
open InnerBox BoundaryData ReportGrid ReportMarks

variable {μ : Measure ℝ} {g h : Grid} {c : Cell} {f : Frame} {z : Data} {t₀ : ℤ}
    {k : ℕ} {d b A A' B B' C β L z₀ ℓ : ℝ}

theorem nested_of_width (hg : g.Valid) (href : h.Refines g) (ht : 8*h.T ≤ g.T)
    (hw : h.D*h.W ≤ (g.W:ℝ)) : h.Nested g := by
  refine ⟨href,ht,le_trans (mul_le_mul_of_nonneg_left hw (by norm_num : (0:ℝ) ≤ 4)) ?_⟩
  exact mul_le_mul_of_nonneg_right (by linarith only [hg.radius,hg.Λ_two]) hg.W_pos.le

theorem window_subset (hh : h.Valid) (hg : g.Valid) (hn : h.Nested g)
    {x : Site} (hx : Window h c x) : Window g (h.ancestor g c) x := by
  obtain ⟨hl,hu⟩ := hn.time_inner hh hg c
  refine ⟨hl.le.trans hx.1,hx.2.1.trans hu.le,?_⟩
  have hmid := hg.half_radius (hn.center_mem hh hg c)
  let e := h.ancestor g c
  have he : g.X e x*g.W = g.X e (h.center c)*g.W + h.X c x*h.W := by
    simp only [Grid.X,Grid.s,h.center_layer,h.center_fst,div_mul_cancel₀ _ hg.W_pos.ne',
      div_mul_cancel₀ _ hh.W_pos.ne',Int.cast_sub,hn.velocity]
    ring
  apply le_of_mul_le_mul_right _ hg.W_pos
  rw [← abs_of_pos hg.W_pos,← abs_mul]
  change |g.X e x*g.W| ≤ _
  rw [he,abs_of_pos hg.W_pos]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul,abs_of_pos hg.W_pos,abs_of_pos hh.W_pos]
  have h₁ : |g.X e (h.center c)| ≤ g.D/2 := by
    unfold e
    linarith only [hmid]
  have h₂ : |h.X c x| ≤ 2*h.D := by linarith only [hx.2.2,hh.radius,hh.Λ_two]
  linarith only [mul_le_mul_of_nonneg_right h₁ hg.W_pos.le,
    mul_le_mul_of_nonneg_right h₂ hh.W_pos.le,hn.small,hg.W_pos]

private theorem scale_le {x : ℝ} (hA' : 0 < A') (hA : 0 < A) (h : x/A' ≤ B)
    (hm : B*(A'/A) ≤ B') : x/A ≤ B' := by
  rw [← mul_div_assoc] at hm
  exact (div_le_div_of_nonneg_right ((div_le_iff₀ hA').mp h) hA.le).trans hm

theorem bounds_scale (hh : h.Valid) (hg : g.Valid) (hn : h.Nested g)
    {o : Option Site} {P₀ ZY : ℝ} {Y : Site}
    (ho : Bounds μ o z t₀ g (h.ancestor g c) d b A' P₀ ZY B Y)
    (hY : Z μ o z t₀ d b Y = ZY) (hA' : 0 < A') (hA : 0 < A)
    (hm : B*(A'/A) ≤ B') : Bounds μ o z t₀ h c d b A P₀ ZY B' Y := by
  constructor
  · intro x hx
    have h₁ := ho.heights x (window_subset hh hg hn hx)
    rw [P,abs_div,abs_of_pos hA'] at h₁
    rw [P,abs_div,abs_of_pos hA]
    exact scale_le hA' hA h₁ hm
  · intro x hx π hπ
    have h₁ := ho.continuations x (window_subset hh hg hn hx) π hπ
    rw [R,Walk.energy,← add_div] at h₁ ⊢
    exact scale_le hA' hA h₁ hm
  · intro x hx
    obtain ⟨π,hπ,h₁⟩ := ho.reaches x (window_subset hh hg hn hx)
    refine ⟨π,hπ,?_⟩
    rw [R,Walk.energy,← add_div,neg_le,← neg_div] at h₁ ⊢
    exact scale_le hA' hA h₁ hm
  · simpa only [hY,sub_self,abs_zero] using hA.le

theorem source_of_good (hf : f.Good) (hg : g.Valid) (hn : f.g.Nested g)
    (ho : BoundaryData.Good μ none z t₀ k g (f.g.ancestor g f.c) f.d f.b A L B z₀ ℓ)
    (hA : 0 < A) (hfA : 0 < f.A) (hB : 0 ≤ B) (hr : A/f.A ≤ C*f.g.D^β)
    (hinner : f.Completion μ none z.2)
    (hreg : Walk.Regular μ none z.2 f.X f.d f.b f.A f.b₀ f.γ f.C₁ 2 f.m
      (f.g.bottom f.c) (f.g.top f.c)) :
    Source μ z t₀ k f ((B*C)*f.g.D^β) := by
  obtain ⟨a,_,h⟩ := ho.common
  refine ⟨hinner,hreg,?_⟩
  intro i hi
  exact ⟨_,_,bounds_scale hf.grid hg hn (h none ho.candidate i hi) rfl hA hfA
    (by rw [mul_assoc B C]; exact mul_le_mul_of_nonneg_left hr hB)⟩

end LPP.Finer
