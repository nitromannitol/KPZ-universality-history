module

public import LPP.SeparationPosition.Mesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Propagating a large secant to the final annulus, pp. 112–113 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition

/-- Slope comparison data along one chain of annuli, for one sign. -/
structure Chain (x : ℕ → ℝ) (m n : ℕ) (σ low high : ℝ) : Prop where
  data : ∃ q d R : ℕ → ℝ,
    (∀ p ∈ Icc m n, Push x (2^p) σ (q p) (d p) (R p)) ∧
    (∀ p ∈ Icc m n, ∀ b ≤ 2*2^p, |x b| ≤ R p) ∧
    (∀ p ∈ Icc m n, low ≤ q p+d p) ∧
    q m + d m ≤ high ∧
    (∀ p ∈ Ico m n, q (p+1) + d (p+1) ≤ q p - d p)

variable {x : ℕ → ℝ} {m n a b : ℕ} {σ low high D : ℝ}

theorem Chain.transfer (h : Chain x m n σ low high) (hmn : m ≤ n)
    (hspan : Span (2^m) a b) (hsec : high*((b:ℝ)-a) ≤ σ*(x b-x a)) :
    ∃ i j : ℕ, Span (2^n) i j ∧ low*((j:ℝ)-i) ≤ σ*(x j-x i) := by
  obtain ⟨q,d,R,hpush,hR,hlo,hhi,hord⟩ := h.data
  have aux (p : ℕ) (hmp : m ≤ p) (hpn : p ≤ n) :
      ∃ i j : ℕ, Span (2^p) i j ∧ (q p+d p)*((j:ℝ)-i) ≤ σ*(x j-x i) := by
    induction p, hmp using Nat.le_induction with
    | base =>
      exact ⟨a,b,hspan,(mul_le_mul_of_nonneg_right hhi
        (sub_nonneg.mpr (Nat.cast_le.mpr hspan.order.le))).trans hsec⟩
    | succ p hmp ih =>
      obtain ⟨i,j,hs,hs'⟩ := ih (Nat.le_of_succ_le hpn)
      have hm : p ∈ Icc m n := ⟨hmp,Nat.le_of_succ_le hpn⟩
      have hp := hpush p hm i j hs (hR p hm j hs.right) hs'
      refine ⟨j,4*2^p,by rw [pow_succ']; exact hs.next,?_⟩
      have hpos := sub_nonneg.mpr (Nat.cast_le (α := ℝ) |>.mpr hs.next.order.le)
      rw [Nat.cast_mul,Nat.cast_ofNat] at hpos ⊢
      exact (mul_le_mul_of_nonneg_right (hord p ⟨hmp,hpn⟩) hpos).trans hp.le
  obtain ⟨i,j,hs,hj⟩ := aux n hmn le_rfl
  exact ⟨i,j,hs,(mul_le_mul_of_nonneg_right (hlo n ⟨hmn,le_rfl⟩)
    (sub_nonneg.mpr (Nat.cast_le.mpr hs.order.le))).trans hj⟩

theorem Chain.small (h : Chain x m n σ low high) (hσ : |σ| = 1) (hmn : m ≤ n)
    (hlo : 0 ≤ low) (hD : ∀ r ≤ 2*2^n, |x r| ≤ D) (hg : 4*D < low*2^n)
    (hs : Span (2^m) a b) : σ*(x b-x a) < high*((b:ℝ)-a) := by
  by_contra! hle
  obtain ⟨i,j,hs',hslope⟩ := h.transfer hmn hs hle
  have h₁ : σ*(x j-x i) ≤ D+D := by
    apply (le_abs_self _).trans
    rw [abs_mul,hσ,one_mul]
    exact (abs_sub ..).trans (add_le_add (hD _ hs'.right)
      (hD _ (hs'.order.le.trans hs'.right)))
  have hgap : (2:ℝ)^n ≤ 2*((j:ℝ)-i) := by
    rw [mul_sub,le_sub_iff_add_le]
    exact_mod_cast (show 2^n+2*i ≤ 2*j by have := hs'.gap; have := hs'.order; omega)
  linarith only [h₁,hslope,hg,mul_le_mul_of_nonneg_left hgap hlo]

theorem small_secant (h : ∀ σ : ℝ, |σ| = 1 → Chain x m n σ low high) (hmn : m ≤ n)
    (hlo : 0 ≤ low) (hD : ∀ r ≤ 2*2^n, |x r| ≤ D) (hg : 4*D < low*2^n)
    (hs : Span (2^m) a b) : |x b-x a| ≤ high*((b:ℝ)-a) := by
  have h₁ := (h 1 (by simp)).small (by simp) hmn hlo hD hg hs
  have h₂ := (h (-1) (by simp)).small (by simp) hmn hlo hD hg hs
  rw [one_mul] at h₁
  rw [neg_one_mul] at h₂
  exact abs_le.mpr ⟨neg_le.mp h₂.le,h₁.le⟩

/-- Comparing to the farther endpoint bounds every displacement from
the left endpoint, including those shorter than half the annulus. -/
theorem oscillation_of_secants {h : ℕ} (hh : 0 < h) (hhi : 0 ≤ high)
    (hsec : ∀ i j, Span h i j → |x j-x i| ≤ high*((j:ℝ)-i))
    (hb : b ∈ Icc h (2*h)) : |x b-x h| ≤ 2*high*h := by
  have step {i j : ℕ} (hs : Span h i j) (hi : h ≤ i) : |x j-x i| ≤ high*h := by
    apply (hsec i j hs).trans
    apply mul_le_mul_of_nonneg_left _ hhi
    rw [sub_le_iff_le_add]
    exact_mod_cast (show j ≤ h+i by have := hs.right; omega)
  obtain ⟨h₁,h₂⟩ := hb
  by_cases hp : h ≤ 2*(b-h)
  · have hb' := step (i := h) (j := b) (by constructor <;> omega) le_rfl
    have := mul_nonneg hhi (Nat.cast_nonneg (α := ℝ) h)
    linarith only [hb',this]
  apply (abs_sub_le _ (x (2*h)) _).trans
  rw [abs_sub_comm (x b),two_mul high,add_mul]
  exact add_le_add (step (by constructor <;> omega) h₁)
    (step (by constructor <;> omega) le_rfl)

theorem chain_oscillation (h : ∀ σ : ℝ, |σ| = 1 → Chain x m n σ low high) (hmn : m ≤ n)
    (hlo : 0 ≤ low) (hhi : 0 ≤ high)
    (hD : ∀ r ≤ 2*2^n, |x r| ≤ D) (hg : 4*D < low*2^n) (hb : b ∈ Icc (2^m) (2*2^m)) :
    |x b-x (2^m)| ≤ 2*high*2^m := by
  have h' := oscillation_of_secants (x := x) (h := 2^m) (by positivity) hhi
    (fun _ _ => small_secant h hmn hlo hD hg) hb
  simpa only [Nat.cast_pow,Nat.cast_ofNat] using h'

end LPP.SeparationPosition
