module

public import LPP.CommonPrefix.Input
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Constructing the first and final height competitors -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes
namespace Plan
variable {p : Plan}

open ReportMarks (Data)
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

theorem Tested.three (h : p.Tested μ o ω) (hl : p.Links μ ω)
    (hx : layer x = p.bottom) (hs : |p.f.X x| ≤ 1)
    (hy : layer y = p.s₀) (hw : p.Window 0 y) :
    p.Leg μ o ω x y (-p.C+p.f₀ ω+ -p.C) := by
  have ht := h.size.times
  obtain ⟨a,b,ha,hb,h₁,h₂,he⟩ := reward_leg (μ := μ) (w := 0) (a := p.t₁) (b := p.t₂)
    h.size h.candidate (Or.inl (by omega)) (h.size.F_pos.trans_le h.lower₀)
  have hi := (hl.initial x a hx ha hs h₁).mark h.size h.candidate (Or.inl (by omega))
  have hj := (hl.first b y hb hy h₂ hw).mark h.size h.candidate (Or.inl (by omega))
  exact (hi.join he).join hj

theorem Input.first_lower (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hl : p.Links μ z.2) (hy : layer y = p.s₀) (hw : p.Window 0 y) :
    p.f₀ z.2 - 2*p.C-p.B₀ ≤ p.height μ o z t₀ P₀ y := by
  obtain ⟨x,hx,hs⟩ := ht.size.good.near p.bottom 0
  rw [sub_zero] at hs
  exact le_trans (by ring_nf; rfl) (hi.competitor ht hx hs (ht.three hl hx hs hy hw))

theorem Input.last_lower (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hl : p.Links μ z.2) (hy : layer y = p.s₁) (hw : p.Window (p.side i) y) :
    p.total μ o z.2 - 3*p.C-p.B₀-2 ≤ p.height μ o z t₀ P₀ y := by
  have hg := ht.size
  have h := hg.times
  obtain ⟨x,hx,hs⟩ := hg.good.near p.bottom 0
  rw [sub_zero] at hs
  obtain ⟨a,b,ha,hb,h₁,h₂,hfirst⟩ := reward_leg (μ := μ) (w := 0) (a := p.s₀) (b := p.f.l)
    hg ht.candidate (Or.inl le_rfl) (hg.F_pos.trans_le ht.lower₁)
  obtain ⟨c,d,hc,hd,h₃,h₄,hlast⟩ := reward_leg (μ := μ) (w := p.side i) (a := p.f.r)
    (b := p.t₃) hg ht.candidate (Or.inr le_rfl) (hg.F_pos.trans_le (ht.lower₂ i))
  have hm := ht.middle hb hc (hg.near (by norm_num) h₂) (hg.near (hg.side_le i) h₃)
  have he := (hl.last i d y hd hy h₄ hw).mark hg ht.candidate (Or.inr (by omega))
  have ha' := ht.three hl hx hs ha h₁
  have hf := hi.competitor ht hx hs ((((ha'.join hfirst).join hm).join hlast).join he)
  have hh := (abs_le.mp (ht.diff false i)).2
  unfold total
  unfold f₁ f₂ y₁ y₂ at *
  linarith only [hf,hh]

end Plan
end LPP.CommonPrefix
