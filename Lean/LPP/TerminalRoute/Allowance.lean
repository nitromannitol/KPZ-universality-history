module

public import LPP.TerminalRoute.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Absorbing the lateral displacement costs over the entire suffix -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

variable {M N x y z e e' : ℝ}

def Allow (r : Targets.Frame) (j : ℕ) (M x y e : ℝ) : Prop :=
  e ≤ M + j*r.ξ*|x| - (1-j*r.ξ)*|x-y|

theorem Allow.one (h : Sized p r) (he : e ≤ M - |x-y| + r.ξ*|x|) :
    Allow r 1 M x y e := by
  simp only [Allow,Nat.cast_one,one_mul]
  linarith only [he,mul_nonneg h.suffix.pos.le (abs_nonneg (x-y))]

theorem Allow.weaken (he : Allow r j M x y e) (h : Sized p r)
    (hk : j ≤ k) (hM : M ≤ N) : Allow r k N x y e := by
  have ht := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hk : (j:ℝ) ≤ k) h.suffix.pos.le
  unfold Allow at *
  linarith only [hM,he,mul_le_mul_of_nonneg_right ht (abs_nonneg x),
    mul_le_mul_of_nonneg_right ht (abs_nonneg (x-y))]

theorem Allow.add (he : Allow r j M x y e) (he' : Allow r k N y z e')
    (h : Sized p r) (hj : j+k ≤ 2*r.p.N+1) : Allow r (j+k) (M+N) x z (e+e') := by
  have hp : 0 ≤ 1-((j+k:ℕ):ℝ)*r.ξ :=
    sub_nonneg.mpr ((mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hj) h.suffix.pos.le).trans h.small)
  have h₁ : |y| ≤ |x|+|x-y| := by
    rw [abs_sub_comm x y,add_comm]
    simpa using (abs_sub_le y x 0)
  have h₂ := mul_le_mul_of_nonneg_left (abs_sub_le x y z) hp
  unfold Allow at *
  rw [Nat.cast_add] at h₂ ⊢
  linarith only [he,he',h₂,
    mul_le_mul_of_nonneg_left h₁ (mul_nonneg (Nat.cast_nonneg k) h.suffix.pos.le),
    mul_nonneg (mul_nonneg (Nat.cast_nonneg j) h.suffix.pos.le) (abs_nonneg (y-z))]

structure Part (p : CommonPrefix.Plan) (r : Targets.Frame) (μ : Measure ℝ)
    (ω : ArrayEnv) (π : Trace) (u v a b : ℤ) (j : ℕ) (M : ℝ) : Prop where
  nonneg : 0 ≤ M
  upper : ∀ s t : ℤ, u ≤ s → s ≤ t → t ≤ v → a ≤ s → t ≤ b →
    (s = u ∨ s = a) → (t = v ∨ t = b) →
    Allow r j M (X p π s) (X p π t) (p.f.score μ none ω s t π)

theorem Part.join (he : Part p r μ ω π u v a b j M)
    (he' : Part p r μ ω π u v b d k N) (h : Sized p r)
    (hab : a ≤ b) (hbd : b ≤ d) (hj : j+k ≤ 2*r.p.N+1) :
    Part p r μ ω π u v a d (j+k) (M+N) := by
  refine ⟨add_nonneg he.nonneg he'.nonneg,?_⟩
  intro s t hs hst ht h₁ h₂ h₃ h₄
  by_cases hl : t ≤ b
  · exact (he.upper s t hs hst ht h₁ hl h₃ (by omega)).weaken h
      (Nat.le_add_right ..) (le_add_of_nonneg_right he'.nonneg)
  by_cases hr : b ≤ s
  · exact (he'.upper s t hs hst ht hr h₂ (by omega) h₄).weaken h
      (Nat.le_add_left ..) (le_add_of_nonneg_left he.nonneg)
  have hu := he.upper s b hs (by omega) (by omega) h₁ le_rfl h₃ (Or.inr rfl)
  have hv := he'.upper b t (by omega) (by omega) ht le_rfl h₂ (Or.inr rfl) h₄
  rw [InnerBox.Frame.score,Walk.energy_add μ none ω p.f.d p.f.b p.f.A π
    (by omega : s ≤ b) (by omega : b ≤ t)]
  exact hu.add hv h hj

theorem Part.link (h : Sized p r) (hw : ω ∈ r.S) (hp : Portion p π u v)
    (hj : j < r.p.N) :
    Part p r μ ω π u v (r.p.stop j) (r.p.start (j+1)) 1 1 := by
  refine ⟨zero_le_one,?_⟩
  intro s t hs hst ht h₁ h₂ _ _
  obtain ⟨τ,_,heq⟩ := (hp.valid.sub hs ht).ordinary hst μ ω r.d r.q r.A
  have hc := (hw.2 j hj).1.coarse τ (by rwa [Walk.layer_vertex]) (by rwa [Walk.layer_vertex])
  apply Allow.one h
  rw [h.score,heq,X,X,← h.coord,← h.coord]
  exact hc.trans (add_le_add (sub_le_sub le_rfl
    (abs_sub_le_diam _ _ _ τ τ.visits_start τ.visits_end)) le_rfl)

end LPP.TerminalRoute
