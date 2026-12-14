module

public import LPP.Record.EnvelopeScore

/-! # Applying the slab envelopes to the selected ray, pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Record
open Stationary LowerTail Shape Directional

def index (H : ℤ) (ρ : ℝ) (w l : ℕ) (s : State) : ℤ := slabIndex H ρ w l (K H l s)

@[simp] theorem index_zero (H : ℤ) (ρ : ℝ) (w : ℕ) (s : State) :
    index H ρ w 0 s = 0 := by simp [index]

theorem measurable_index (H : ℤ) (ρ : ℝ) (w l : ℕ) :
    Measurable (index H ρ w l) := measurable_slabIndex_K ..

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p ρ c θ D : ℝ} {H : ℤ}
  {hH : 0 < H} {s : State}

theorem R_le_Y (hw : 0 < width μ p hH) (hc : 0 < c) (hθ : 0 < θ)
    (hf : ∀ (l : ℕ) (k : ℤ), envelopePeak μ p hH c θ
      (slabField H ρ (width μ p hH) l k s) < ∞) (l : ℕ) :
    R p (price μ p) hH l s / costScale μ p hH ≤
      Y μ p hH ρ c θ l (index H ρ (width μ p hH) l s) s := by
  have hi : slabIndex H ρ (width μ p hH) l (K H l s) =
      index H ρ (width μ p hH) l s := rfl
  refine le_trans ?_
    (endpoint_le_Y hw hc hθ (hf l _) hi (K H (l+1) s - K H l s).toNat)
  exact le_add_of_nonneg_right (by positivity)

theorem R_step_le_Y (hw : 0 < width μ p hH) (hc : 0 < c) (hθ : 0 < θ)
    (hf : ∀ (l : ℕ) (k : ℤ), envelopePeak μ p hH c θ
      (slabField H ρ (width μ p hH) l k s) < ∞) (hs : DirectedState μ p s) (l : ℕ) :
    R p (price μ p) hH l s / costScale μ p hH +
      c * (|(index H ρ (width μ p hH) (l+1) s:ℝ) - index H ρ (width μ p hH) l s| - 1) ≤
      Y μ p hH ρ c θ l (index H ρ (width μ p hH) l s) s := by
  have hi : slabIndex H ρ (width μ p hH) l (K H l s) =
      index H ρ (width μ p hH) l s := rfl
  refine le_trans ?_ (endpoint_le_Y hw hc hθ (hf l _) hi (K H (l+1) s - K H l s).toNat)
  refine add_le_add le_rfl (mul_le_mul_of_nonneg_left ?_ hc.le)
  rw [← Int.cast_natCast, Int.toNat_of_nonneg (sub_nonneg.mpr (K_le hs hH l)), Int.cast_sub]
  exact slabIndex_step hw H ρ l _ _

theorem Z_eq_one {l : ℕ} (hw : 0 < width μ p hH)
    (hd : D * costScale μ p hH ≤ H * deficit μ p ((↑(K H (l+1) s - K H l s).toNat:ℝ)/H))
    (hr : -(D * costScale μ p hH)/4 ≤ R p (price μ p) hH l s) :
    Z μ p hH ρ D l (index H ρ (width μ p hH) l s) s = 1 := by
  have hi : slabIndex H ρ (width μ p hH) l (K H l s) =
      index H ρ (width μ p hH) l s := rfl
  obtain ⟨i,hi',he⟩ := slabIndex_translate hw hi s
  rw [Z,Function.comp_apply,indicator_of_mem]
  exact ⟨i,hi',_,hd,by rw [he]; exact hr⟩

end LPP.Record

