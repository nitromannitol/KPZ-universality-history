module

public import LPP.Record.EnvelopeBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Deterministic domination of scores and index differences, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Record
open Stationary LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p ρ c θ : ℝ} {H : ℤ}

private theorem transfer_displacement {X J R W : ℝ} (hW : 0 < W)
    (hx : |X| ≤ W) (y : ℝ) :
    |y-R| / W ≤ (1 + |J-R| / W) + |X+y-J| / W := by
  have h : |y-R| ≤ |X+y-J| + W + |J-R| := by
    have h₁ := (abs_sub (X+y-J) X).trans (add_le_add le_rfl hx)
    simpa only [show X+y-J-X+(J-R) = y-R by ring] using
      (abs_add_le (X+y-J-X) (J-R)).trans (add_le_add h₁ le_rfl)
  have h₂ := div_le_div_of_nonneg_right h hW.le
  rw [add_div,add_div,div_self hW.ne'] at h₂
  linarith only [h₂]

theorem endpoint_le_envelope (hH : 0 < H) (hc : 0 < c) (hθ : 0 < θ)
    (ρ : ℝ) {ω : Site → ℝ} (hf : envelopePeak μ p hH c θ ω < ∞)
    {i : ℕ} (hi : i < width μ p hH) (y : ℕ) :
    endpointValue (translate (i,0) ω) p (price μ p) hH (Int.natCast_nonneg y) /
      costScale μ p hH + c * (|(y:ℝ) - ρ*H| / width μ p hH) ≤ envelope μ p hH ρ c θ ω := by
  have hw : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (Nat.zero_lt_of_lt hi)
  have hi' : |((i:ℤ):ℝ)-0| ≤ width μ p hH := by
    rw [Int.cast_natCast,sub_zero,abs_of_nonneg (Nat.cast_nonneg _)]
    exact Nat.cast_le.mpr hi.le
  have hle := le_stripPeak hH (outerSlope μ p hH) p (price μ p)
    (θ / costScale μ p hH) (θ*c) ω hi' (show (i:ℤ) ≤ (i:ℤ)+y by omega)
  have hlog := ENNReal.toReal_mono hf.ne hle
  rw [ENNReal.toReal_ofReal (Real.exp_pos _).le] at hlog
  have hlog' := (Real.le_log_iff_exp_le
    (show 0 < 1 + (envelopePeak μ p hH c θ ω).toReal by positivity)).mpr
    (hlog.trans (le_add_of_nonneg_left zero_le_one))
  rw [Directional.endpointValue_at] at hlog'
  simp only [add_sub_cancel_left,Int.cast_add,Int.cast_natCast,sub_zero,outerSlope,
    mul_div_cancel₀ _ (show 0 < (H:ℝ) from Int.cast_pos.mpr hH).ne'] at hlog'
  rw [Int.cast_natCast,sub_zero] at hi'
  have ht := transfer_displacement (J := firstMin μ p hH) (R := H*ρ) hw hi' y
  rw [mul_comm ρ (H:ℝ),envelope,envelopeShift,← sub_le_iff_le_add',le_div_iff₀' hθ]
  have hm := mul_le_mul_of_nonneg_left ht (mul_pos hθ hc).le
  simp only [div_eq_mul_inv] at hlog' hm ⊢
  linarith only [hlog',hm]

theorem endpoint_le_Y {hH : 0 < H} (hw : 0 < width μ p hH) (hc : 0 < c) (hθ : 0 < θ)
    {l : ℕ} {k x : ℤ} {s : State}
    (hf : envelopePeak μ p hH c θ (slabField H ρ (width μ p hH) l k s) < ∞)
    (hi : slabIndex H ρ (width μ p hH) l x = k) (y : ℕ) :
    endpointValue (translate (x,(l:ℤ)*H) (weights s)) p (price μ p) hH (Int.natCast_nonneg y) /
      costScale μ p hH + c * (|(y:ℝ) - ρ*H| / width μ p hH) ≤ Y μ p hH ρ c θ l k s := by
  obtain ⟨i,hi',he⟩ := slabIndex_translate hw hi s
  rw [← he]
  exact endpoint_le_envelope hH hc hθ ρ hf hi' y

theorem rowScore_le_Y {hH : 0 < H} (hw : 0 < width μ p hH)
    (hA : 0 < costScale μ p hH) (hc : 0 < c) (hθ : 0 < θ)
    {l : ℕ} {k x : ℤ} {s : State}
    (hf : envelopePeak μ p hH c θ (slabField H ρ (width μ p hH) l k s) < ∞)
    (hi : slabIndex H ρ (width μ p hH) l x = k) (y : ℕ)
    (a : Path (x,(l:ℤ)*H) (x+y,((l:ℤ)+1)*H-1)) :
    a.rowScore (weights s) p (price μ p) / costScale μ p hH +
      c * (|(y:ℝ) - ρ*H| / width μ p hH) ≤ Y μ p hH ρ c θ l k s := by
  have ha := a.rowScore_le (weights s) p (price μ p)
  rw [rowValue_translate _ _ _ hH a.le (by dsimp; rw [add_mul,one_mul])] at ha
  simp only [add_sub_cancel_left] at ha
  exact (add_le_add (div_le_div_of_nonneg_right ha hA.le) le_rfl).trans
    (endpoint_le_Y hw hc hθ hf hi y)

end LPP.Record

