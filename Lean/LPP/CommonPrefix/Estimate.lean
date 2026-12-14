module

public import LPP.InnerBox.Upper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summing estimates on arbitrary fragments of the seven prefix intervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

def Estimate (f : Frame) (j : ℕ) (M x y e : ℝ) : Prop :=
  e ≤ M + j*f.γ*|x| - (f.b₀-j*f.γ)*|x-y|

variable {x y z e e' : ℝ}

theorem absorb (hg : f.Good) (hk : k ≤ 7) : f.b₀/2 ≤ f.b₀-k*f.γ := by
  have ht := hg.tilt
  have hh : (k:ℝ) ≤ 7 := by exact_mod_cast hk
  linarith only [hg.rate,ht.2,mul_le_mul_of_nonneg_right hh ht.1]

theorem Estimate.one (hg : f.Good) (h : e ≤ M - f.b₀*|x-y| + f.γ*|x|) :
    Estimate f 1 M x y e := by
  simp only [Estimate,Nat.cast_one,one_mul]
  linarith only [h,mul_nonneg hg.tilt.1 (abs_nonneg (x-y))]

theorem Estimate.weaken (he : Estimate f j M x y e) (hg : f.Good)
    (hk : j ≤ k) (hM : M ≤ N) : Estimate f k N x y e := by
  have ht := mul_le_mul_of_nonneg_right (show (j:ℝ) ≤ k by exact_mod_cast hk) hg.tilt.1
  unfold Estimate at *
  linarith only [hM,he,mul_le_mul_of_nonneg_right ht (abs_nonneg x),
    mul_le_mul_of_nonneg_right ht (abs_nonneg (x-y))]

theorem Estimate.add (he : Estimate f j M x y e) (he' : Estimate f k N y z e')
    (hg : f.Good) (hj : j+k ≤ 7) : Estimate f (j+k) (M+N) x z (e+e') := by
  have hp : 0 ≤ f.b₀-((j+k:ℕ):ℝ)*f.γ :=
    (half_pos hg.rate).le.trans (absorb hg hj)
  have h₁ : |y| ≤ |x|+|x-y| := by
    rw [abs_sub_comm x y,add_comm]
    simpa using (abs_sub_le y x 0)
  have h₂ := mul_le_mul_of_nonneg_left (abs_sub_le x y z) hp
  unfold Estimate at *
  rw [Nat.cast_add] at h₂ ⊢
  linarith only [he,he',h₂,
    mul_le_mul_of_nonneg_left h₁ (mul_nonneg (Nat.cast_nonneg k) hg.tilt.1),
    mul_nonneg (mul_nonneg (Nat.cast_nonneg j) hg.tilt.1) (abs_nonneg (y-z))]

/-- On the overlap with [u,v], an estimate is required only for the
actual overlap. In particular an interior cut must be u or v. -/
structure Piece (f : Frame) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (π : Trace)
    (u v a b : ℤ) (j : ℕ) (M : ℝ) : Prop where
  nonneg : 0 ≤ M
  upper : ∀ s t : ℤ, u ≤ s → s ≤ t → t ≤ v → a ≤ s → t ≤ b →
    (s = u ∨ s = a) → (t = v ∨ t = b) →
    Estimate f j M (f.X (vertex π s)) (f.X (vertex π t)) (f.score μ o ω s t π)

theorem Piece.join (h : Piece f μ o ω π u v a b j M)
    (h' : Piece f μ o ω π u v b c k N) (hg : f.Good) (hab : a ≤ b) (hbc : b ≤ c)
    (hj : j+k ≤ 7) : Piece f μ o ω π u v a c (j+k) (M+N) := by
  refine ⟨add_nonneg h.nonneg h'.nonneg,?_⟩
  intro s t hs hst ht h₁ h₂ h₃ h₄
  by_cases hl : t ≤ b
  · exact (h.upper s t hs hst ht h₁ hl h₃ (by omega)).weaken hg
      (Nat.le_add_right ..) (le_add_of_nonneg_right h'.nonneg)
  by_cases hr : b ≤ s
  · exact (h'.upper s t hs hst ht hr h₂ (by omega) h₄).weaken hg
      (Nat.le_add_left ..) (le_add_of_nonneg_left h.nonneg)
  have hu := h.upper s b hs (by omega) (by omega) h₁ le_rfl h₃ (Or.inr rfl)
  have hv := h'.upper b t (by omega) (by omega) ht le_rfl h₂ (Or.inr rfl) h₄
  rw [Frame.score,Walk.energy_add μ o ω f.d f.b f.A π (by omega : s ≤ b) (by omega : b ≤ t)]
  exact hu.add hv hg hj

theorem Piece.conclude (h : Piece f μ o ω π u v a b j M) (hg : f.Good) (hj : j ≤ 7)
    (hu : a ≤ u) (huv : u ≤ v) (hv : v ≤ b) (hx : |f.X (vertex π u)| ≤ f.g.D+1) :
    f.score μ o ω u v π ≤ M+7*f.γ*(f.g.D+1) -
      f.b₀/2*|f.X (vertex π u)-f.X (vertex π v)| := by
  have he := (h.upper u v le_rfl huv le_rfl hu hv (Or.inl rfl)
    (Or.inl rfl)).weaken hg hj le_rfl
  have hf := absorb hg (le_refl 7)
  simp only [Estimate,Nat.cast_ofNat] at he hf
  exact he.trans (sub_le_sub (add_le_add le_rfl (mul_le_mul_of_nonneg_left hx
    (mul_nonneg (by norm_num) hg.tilt.1))) (mul_le_mul_of_nonneg_right hf (abs_nonneg _)))

theorem regular_piece {B m : ℝ}
    (h : Regular μ o ω f.X f.d f.b f.A f.b₀ f.γ M B m a b)
    (hg : f.Good) (hM : 0 ≤ M) (hπ : Valid o u v π) :
    Piece f μ o ω π u v a b 1 M := by
  refine ⟨hM,?_⟩
  intro s t hs hst ht h₁ h₂ _ _
  exact Estimate.one hg (h.upper s t h₁ hst h₂ π (hπ.sub hs ht)
    s ⟨le_rfl,hst⟩ t ⟨hst,le_rfl⟩)

end LPP.CommonPrefix
