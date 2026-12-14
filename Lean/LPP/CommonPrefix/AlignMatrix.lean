module

public import LPP.CommonPrefix.Align
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The additive matrix depends only on weights inside the shared box -/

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

variable {q : Plan} {w : Site} {η : ArrayEnv} {x : ℝ}
    {A B : ℤ → ℝ} {m n s' t' : ℤ}

theorem Matrix.lower (h : p.Matrix μ ω s t x A B)
    (hm : p.cut s x m) (hn : p.cut t x n)
    (ha : p.Leg μ none ω (site m s) (site n t) (-M)) :
    -M ≤ A m+B n := by
  obtain ⟨π,hπ,hp⟩ := ha
  have hv := hπ.valid
  have h₁ := hπ.first
  have h₂ := hπ.last
  simp only [layer_site] at hv h₁ h₂ hp
  exact hp.trans ((h m n hm hn).2 π hv h₁ h₂)

theorem Matrix.relocate (h : p.Matrix μ ω s t x A B)
    (hp : p.Sized) (hq : q.Sized) (ha : p.Aligned q w)
    (hs : s' = s+layer w) (ht : t' = t+layer w) (hω : p.Same w ω η s t)
    (h₁ : p.Control μ ω s t M) (h₂ : q.Control μ η s' t' M)
    (hr₁ : 2*M+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2))
    (hr₂ : 2*M+2*q.f.γ ≤ q.f.b₀*(q.f.g.D-2))
    (hx : |x| ≤ 1) (hst : s ≤ t)
    (hl : ∀ i j, p.cut s x i → p.cut t x j → p.Leg μ none ω (site i s) (site j t) (-M)) :
    q.Matrix μ η s' t' x (fun i => A (i-w.1)) (fun j => B (j-w.1)) := by
  subst s' t'
  intro i j hi hj
  obtain ⟨m,rfl⟩ : ∃ n, i = n+w.1 := ⟨i-w.1,by omega⟩
  obtain ⟨n,rfl⟩ : ∃ k, j = k+w.1 := ⟨j-w.1,by omega⟩
  simp only [add_sub_cancel_right]
  have hm := ha.cut.mp hi
  have hn := ha.cut.mp hj
  have hb := h.lower hm hn (hl m n hm hn)
  obtain ⟨⟨π,hπ,he,hf,hu⟩,hmax⟩ := h m n hm hn
  constructor
  · have hh : |p.f.X (vertex π s)| ≤ 2 := by rw [vertex,he]; exact hp.near hx hm
    have hc := h₁.confined hp hr₁ hπ hst hh (hb.trans hu)
    refine ⟨shifted w π,valid_shifted hπ w,by rw [shifted_eval,he],
      by rw [shifted_eval,hf],?_⟩
    exact hu.trans_eq (hω.score ha hc μ none)
  intro τ hτ hfirst hlast
  by_contra! hbig
  have hh : |q.f.X (vertex τ (s+layer w))| ≤ 2 := by rw [vertex,hfirst]; exact hq.near hx hi
  have hc := h₂.confined hq hr₂ hτ (by omega) hh (hb.trans hbig.le)
  have hv := valid_shifted hτ (-w)
  have hy := (hω.symm ha).score ha.symm hc μ none
  simp only [layer_neg,add_neg_cancel_right,moved,Option.map_none] at hv hy
  have hfirst' : shifted (-w) τ s = m := by simp [shifted,sub_neg_eq_add,hfirst]
  have hlast' : shifted (-w) τ t = n := by simp [shifted,sub_neg_eq_add,hlast]
  exact hbig.not_ge (hy.le.trans (hmax _ hv hfirst' hlast'))

end Plan
end LPP.CommonPrefix
