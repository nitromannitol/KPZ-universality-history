module

public import LPP.InnerBox.Dependence
public import LPP.InnerBox.Probability
import Mathlib.Tactic.Linarith

/-! # The actual four cuts for the ordinary meeting test in §10.3 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open Layer Contact LowerTail Shape Directional Slab BlockDensity ReportMarks

namespace Frame
variable {f : Frame}

def Good.cuts (hg : f.Good) : Cuts where
  l := f.l
  u := f.l + 8*f.a
  v := f.r - 8*f.a
  r := f.r
  lu := by have := hg.margin; omega
  uv := by have := hg.margin; have := hg.short; unfold l r; omega
  vr := by have := hg.margin; omega

theorem Good.length (hg : f.Good) :
    hg.cuts.r-hg.cuts.l ≤ f.g.T ∧ f.g.T ≤ 32*(hg.cuts.v-hg.cuts.u) := by
  have := hg.margin
  have := hg.short
  have := hg.grid.T_eq
  have := hg.grid.h_even
  simp only [Good.cuts,l,r]
  omega

theorem X_eq (f : Frame) : f.X = x f.g.v (f.g.intercept f.c) f.g.W := by
  exact funext (f.g.X_eq f.c)

theorem Good.force_cell (hg : f.Good) {C δ σ : ℝ} {t₀ : ℤ} {k : ℕ} {z : Data}
    {ξ : ArrayEnv} (hC : 1 ≤ C) (hΛ : 10*(C+1) ≤ (f.g.Λ:ℝ))
    (h : Auxiliary f.X hg.cuts C δ ξ) (he : Agrees f.X f.l f.r f.g.D ξ z.2)
    (hl : t₀ ≤ f.l) (hr : f.r ≤ 0)
    (hδ : δ ∈ Ioo (0:ℝ) (1/4)) (hσ : σ < δ/8)
    (h₁ : Within f.X f.l f.r f.g.D (chosen t₀ 0 z))
    (h₂ : Within f.X f.l f.r f.g.D (chosen t₀ k z))
    (hw : Windows f.X hg.cuts δ σ (chosen t₀ 0 z) (chosen t₀ k z)) :
    ∃ a ∈ f.g.cell f.c, meeting t₀ k a z := by
  have hΛ' : C ≤ f.g.D := by linarith only [hg.grid.radius,hg.grid.Λ_two,hΛ]
  refine Auxiliary.force_cell hg.grid h he hΛ' hl hr hδ hσ h₁ h₂ hw ?_ ?_ ?_
  · have := hg.margin
    simp only [Good.cuts,l]
    omega
  · have := hg.margin
    simp only [Good.cuts,r]
    omega
  have he : (2+2* |f.g.v-f.g.vn| * f.g.T)/f.g.W ≤ 3 :=
    (div_le_iff₀ hg.grid.W_pos).mpr (by linarith only [hg.grid.drift,hg.width])
  linarith only [he,hΛ,hC]

end Frame

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

theorem frame_probability (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (C δ ε : ℝ) (T₀ : ℤ), 1 ≤ C ∧ δ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < ε ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ (f : Frame) (hg : f.Good), T₀ ≤ f.g.T →
      IsRecord μ p hg.grid.time α B → f.g.v = fraction (ρ μ p) →
      f.g.W = width μ p hg.grid.time → 8*(f.a:ℝ) ≤ ε*f.g.T →
      9/10 ≤ (iid μ).real {ω | Auxiliary f.X hg.cuts C δ ω} := by
  obtain ⟨C,δ,ε,T₀,hC,hδ,hε,hT₀,h⟩ := auxiliary_probability hμ hp₀ hI hα hB
  refine ⟨C,δ,ε,T₀,hC,hδ,hε,hT₀,?_⟩
  intro p hp f hg hT hr hv hw he
  rw [f.X_eq,hv,hw]
  refine h p hp hg.grid.time hT hr _ hg.cuts hg.length.1 hg.length.2 ?_ ?_
  · simpa only [Frame.Good.cuts,add_sub_cancel_left,Int.cast_mul,Int.cast_ofNat] using he
  · simpa only [Frame.Good.cuts,sub_sub_cancel,Int.cast_mul,Int.cast_ofNat] using he

end LPP.InnerBox

