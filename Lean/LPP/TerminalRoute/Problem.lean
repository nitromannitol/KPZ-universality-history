module

public import LPP.TerminalRoute.Price
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Boundary prices and the optimization through a prescribed side -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

structure Problem (p : CommonPrefix.Plan) (r : Targets.Frame) (μ : Measure ℝ)
    (o : Option Site) (z z' : Data) (t₀ : ℤ) (P₀ ZY : ℝ) (i : ℤ) : Prop where
  size : Sized p r
  ready : p.Ready μ o z' t₀ P₀
  event : z'.2 ∈ r.S
  replace : Replacement p.f.g p.f.c z z'
  past : top p < 0
  bounds : Bounds μ o z t₀ p.f.g p.f.c p.f.d p.f.b p.f.A P₀ ZY p.B₀ (site i 0)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data}

def newHeight (p : CommonPrefix.Plan) (μ : Measure ℝ) (o : Option Site) (z' : Data)
    (t₀ : ℤ) (ZY : ℝ) (i : ℤ) := (Z μ o z' t₀ p.f.d p.f.b (site i 0)-ZY)/p.f.A

def sign (e : Bool) : ℝ := if e then 1 else -1

theorem sign_abs (e : Bool) : |sign e| = 1 := by cases e <;> norm_num [sign]

theorem exists_sign (hσ : |σ| = 1) : ∃ e : Bool, σ = sign e := by
  rcases (abs_eq zero_le_one).mp hσ with h|h
  · exact ⟨true,h⟩
  exact ⟨false,h⟩

variable {e : Bool} {a' b' : Site}

theorem Sized.input (h : Sized p r) (ha : layer a' = r.p.start 0)
    (hm : a' ∈ r.p.reward (sign e) 0) : p.cut p.s₁ (p.side e) a'.1 := by
  have h₁ := h.suffix.space.rounded_window hm
  have hs : sign e * p.z₀ = p.side e := by cases e <;> simp [sign,CommonPrefix.Plan.side]
  rw [h.coord,Routes.Plan.z_zero,h.first,hs] at h₁
  rw [CommonPrefix.Plan.cut,CommonPrefix.Plan.Window,← ha.trans h.begin,site_layer]
  exact h₁.trans (by linarith only [h.band])

theorem Sized.output (h : Sized p r) (hb : layer b' = r.p.stop r.p.N)
    (hm : b' ∈ r.p.reward (sign e) r.p.N) :
    Window p.f.g p.f.c (site b'.1 (top p)) := by
  have h₁ := h.tube le_rfl (sign_abs e) hm
  rw [show site b'.1 (top p) = b' from by rw [top,← hb.trans h.finish,site_layer]]
  have h₂ := h.early.times
  exact ⟨by rw [hb,h.finish]; change p.bottom ≤ _; omega,(hb.trans h.finish).le,
    h₁.le.trans (by linarith)⟩

namespace Problem

variable (h : Problem p r μ o z z' t₀ P₀ ZY i)
include h

theorem times : t₀ < p.s₁ ∧ p.s₁ < top p ∧ top p < 0 := by
  have := h.size.early.times
  have := h.ready.input.before
  exact ⟨by omega,h.size.early.times.2.2.2.2.2.2.2,h.past⟩

theorem feasible (hw : Window p.f.g p.f.c (site l (top p))) : site l (top p) ≤ site i 0 := by
  obtain ⟨π,hπ,_⟩ := h.bounds.reaches _ hw
  exact leg_order h.size.early h.ready.tested.candidate hπ

theorem upper_price (hw : Window p.f.g p.f.c (site l (top p))) :
    |price p z P₀ ZY i l / p.f.A| ≤ p.B₀ := by
  obtain ⟨τ,hτ,he⟩ := attains_price h.size.early h.ready.tested.candidate h.past.le
    (h.feasible hw) z μ P₀ ZY
  have hh := h.bounds.continuations _ hw τ hτ
  rw [layer_site,layer_site,he] at hh
  refine abs_le.mpr ⟨?_,hh⟩
  obtain ⟨π,hπ,h₁⟩ := h.bounds.reaches _ hw
  have hv := hπ.valid
  have hf := hπ.first
  have hl := hπ.last
  rw [layer_site,layer_site] at hv h₁
  rw [layer_site] at hf hl
  have h₂ := price_upper h.size.early h.ready.tested.candidate h.past.le hv z μ P₀ ZY
  simp only [site] at hf hl
  rw [hf,hl] at h₂
  exact h₁.trans h₂

theorem portion {π : Trace} (hv : Valid o t₀ 0 π) : Portion p π p.s₁ (top p) := by
  have ht := h.size.early.times
  exact ⟨(clean h.size.early.good h.ready.tested.candidate
      (Or.inr (by omega))).valid.mp (hv.sub h.times.1.le h.past.le),
    le_rfl,h.times.2.1.le,le_rfl,.inl rfl,.inl rfl⟩

theorem old_score (π : Trace) :
    energy μ o z'.2 p.f.d p.f.b p.f.A (top p) 0 π =
      energy μ o z.2 p.f.d p.f.b p.f.A (top p) 0 π :=
  h.replace.energy_eq μ o _ _ _ fun u hu he =>
    hu.1.not_ge (by simpa only [Walk.layer_vertex,top] using he.2.1)

theorem upper {π : Trace} (hπ : Tight μ o z' t₀ t₀ 0 π) (he : π 0 = i) :
    newHeight p μ o z' t₀ ZY i ≤
      p.height μ o z' t₀ P₀ (vertex π p.s₁) + p.f.score μ none z'.2 p.s₁ (top p) π +
        price p z P₀ ZY i (π (top p))/p.f.A := by
  have hg := h.size.early
  have ht := hg.times
  have hs := h.times
  have hc := h.ready.tested.candidate
  have h₁ := hπ.sub hs.1.le le_rfl
  have h₂ := h₁.energy_eq (by omega) p.f.d p.f.b p.f.A
  have h₃ := price_upper hg hc h.past.le (hπ.1.sub (by omega) le_rfl) z μ P₀ ZY
  have h₄ := clean hg.good hc (Or.inr (by omega : p.f.r ≤ p.s₁) :
    top p ≤ p.f.l ∨ p.f.r ≤ p.s₁)
  rw [R,he] at h₃
  rw [Walk.energy_add μ o z'.2 p.f.d p.f.b p.f.A π hs.2.1.le h.past.le,
    h.old_score,h₄.energy,show vertex π 0 = site i 0 by rw [vertex,he]] at h₂
  unfold newHeight CommonPrefix.Plan.height P InnerBox.Frame.score
  simp only [sub_div] at h₂ h₃ ⊢
  linarith only [h₂,h₃]

end Problem
end LPP.TerminalRoute
