module

public import LPP.Slab.RowsBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A longer interval with a prescribed endpoint, Lemma 6.2, pp. 72–73 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Slab
open Stationary Directional

/-- The end opposite the specified endpoint x. -/
def movingEnd (σ : ℝ) (x : Site) (k : ℕ) : Site :=
  if σ = 1 then (x.1 - (k:ℤ),x.2) else (x.1 + (k:ℤ),x.2)

/-- Signed centered increment. The positive sign specifies the right endpoint,
the negative sign the left endpoint. -/
def signedS (p σ : ℝ) (x : Site) (k : ℕ) (s : State) : ℝ :=
  centered p 0 (movingEnd σ x k) x s

/-- The prescribed translation of the endpoint, independent of the input length. -/
def rowJump (σ : ℝ) (a d : ℕ) (m : ℤ) : Site :=
  ((if σ = 1 then (d:ℤ) else (a:ℤ)),m)

theorem measurable_signedS (p σ : ℝ) (x : Site) (k : ℕ) : Measurable (signedS p σ x k) :=
  measurable_centered ..

theorem signedS_shift (p σ : ℝ) (x y : Site) (k : ℕ) (s : State) :
    signedS p σ x k (shift y s) = signedS p σ (x+y) k s := by
  have he : movingEnd σ x k + y = movingEnd σ (x+y) k := by
    unfold movingEnd
    split <;> ext <;> simp <;> omega
  rw [signedS, centered_shift, he, signedS]

theorem signedS_eq (p σ q : ℝ) (x : Site) (k : ℕ) (s : State) :
    signedS p σ x k s = centered p q (movingEnd σ x k) x s := by
  simp [signedS, centered, movingEnd, apply_ite Prod.snd]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p σ b q z t : ℝ} {s : State}
  {m : ℤ} {hm : 0 < m} {a d k w : ℕ}

theorem signedS_tilt (hσ : |σ| = 1) (p q t : ℝ) (x : Site) (k : ℕ) (s : State) :
    centered (p + σ*t) q (movingEnd σ x k) x s = signedS p σ x k s - k*t := by
  rw [signedS_eq p σ q]
  rcases abs_eq (by norm_num : (0:ℝ) ≤ 1) |>.mp hσ with rfl | rfl <;>
    norm_num [movingEnd,centered] <;> ring

/-- The good score event covers both orientations and every input length
up to w at this same specified endpoint. -/
def rowGood (b q : ℝ) (hm : 0 < m) (a d w : ℕ) (z : ℝ) (s : State) : Prop :=
  lowScore b q hm 0 a z s ∧ lowScore b q hm 0 d z s ∧
    ∀ x : ℤ, |x| ≤ (w:ℤ) → upperScore b q hm x z s

theorem rows_signed (hs : DirectedState μ p s) (hσ : |σ| = 1) (had : a ≤ d) (hw : w = d+1-a)
    (hk : k ≤ w) (hb : b = p + σ*t) (h : rowGood b q hm a d w z s)
    (hg : 2*z + (k:ℝ)*t < signedS p σ 0 k s) :
    ∃ l : ℕ, w ≤ l ∧ l*t < signedS p σ (rowJump σ a d m) l s := by
  subst b
  have hg' : 2*z < centered (p + σ*t) q (movingEnd σ 0 k) 0 s := by
    rw [signedS_tilt hσ]
    linarith only [hg]
  suffices ∃ l : ℕ, w ≤ l ∧ 0 < centered (p + σ*t) q
      (movingEnd σ (rowJump σ a d m) l) (rowJump σ a d m) s by
    obtain ⟨l,hl,hg'⟩ := this
    rw [signedS_tilt hσ] at hg'
    exact ⟨l,hl,sub_pos.mp hg'⟩
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl | rfl
  · have hx : -(k:ℤ) ≤ 0 := by omega
    obtain ⟨hy,hc⟩ := rows_pos hs hx (h.2.2 _ (abs_le.mpr ⟨by omega,by omega⟩)) h.1 h.2.1
      (by simpa [movingEnd] using! hg')
    let l := ((d:ℤ) - entryColumn m (-(k:ℤ)) s).toNat
    have he : (d:ℤ) - (l:ℤ) = entryColumn m (-(k:ℤ)) s := by unfold l; omega
    refine ⟨l,by omega,?_⟩
    simpa [rowJump, movingEnd, he] using hc
  · have hn : (-1:ℝ) ≠ 1 := by norm_num
    have hx : 0 ≤ (k:ℤ) := by omega
    obtain ⟨hy,hc⟩ := rows_neg hs hx (h.2.2 _ (abs_le.mpr ⟨by omega,by omega⟩)) h.1 h.2.1
      (by simpa [movingEnd,hn] using! hg')
    let l := (entryColumn m k s - (a:ℤ)).toNat
    have he : (a:ℤ) + (l:ℤ) = entryColumn m k s := by unfold l; omega
    refine ⟨l,by omega,?_⟩
    simpa [rowJump, movingEnd, he, hn] using hc

end LPP.Slab
