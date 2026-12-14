module

public import LPP.Profile.GreenMotionEnds
import Mathlib.Tactic.Linarith

/-! # Bounds and measurability for the individual oriented pieces, p. 54 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal Interval

namespace LPP.Profile
open Stationary

@[fun_prop] theorem continuous_motionNoise {Ω : Type*} [TopologicalSpace Ω] {w : Ω → Row}
    (direct : Bool) (r : ℤ) (hw : Continuous w) :
    Continuous (fun u => motionNoise direct (w u) r) := by
  refine continuous_pi fun i => ?_
  cases direct
  · exact (continuous_apply i).comp hw
  · change Continuous (fun u => if i < r then w u (i+1) else w u i)
    split_ifs <;> fun_prop

theorem measurable_motion {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω]
    [OpensMeasurableSpace Ω] {h w : Ω → Row} {V : Ω → ℕ → Row} {b c : Ω → ℝ}
    (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) {T : Row → ℝ} (ht : Measurable T)
    (hh : Continuous h) (hV : Continuous V) (hw : Continuous w)
    (hb : Measurable b) (hc : Measurable c) :
    Measurable (fun u => motion (h u) (V u) (w u) j s r a T (b u) (c u)) := by
  have hq : Continuous (fun y : Ω × ℝ =>
      Qs (V y.1) s (motionRow (h y.1) (w y.1) r a y.2)) :=
    continuous_Qs_comp (hV.comp continuous_fst)
      (continuous_motionRow r a (hh.comp continuous_fst) (hw.comp continuous_fst) continuous_snd) s
  exact measurable_lineIntegral (F := fun u x => T (Qs (V u) s (motionRow (h u) (w u) r a x)))
    (J := fun u x => Qs (V u) s (motionRow (h u) (w u) r a x) j)
    (ht.comp hq.measurable) ((continuous_apply j).comp hq) hb hc

theorem measurable_middle (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) {T : Row → ℝ} (ht : Measurable T) :
    Measurable (fun u : UpdateData => middle j s r a T u.1.1 u.1.2 u.2) :=
  measurable_motion j s r a ht continuous_fst.fst continuous_fst.snd continuous_snd
    (b := fun u : UpdateData => base u.1.1 r) (c := fun u : UpdateData => base u.1.1 (r+1)+a)
    (by unfold base; fun_prop) (by unfold base; fun_prop)

theorem motionNoise_bound (direct : Bool) (r : ℤ) {w : Row}
    (hw : ∀ i, |w i| ≤ 1) (i : ℤ) : |motionNoise direct w r i| ≤ 1 := by
  cases direct
  · exact hw i
  · change |if i < r then w (i+1) else w i| ≤ 1
    split_ifs <;> apply hw

variable {ι : Type*} [Fintype ι]

def motionCone (s : ℕ) (r : ℤ) (i : ι → ℤ) : Finset ℤ := insert (r-1) (segmentCone (s+1) r i)

def motionMax (s : ℕ) (r : ℤ) (i : ι → ℤ) (a : ℝ) (h : Row) :=
  rowMax (motionCone s r i) h + 1 + |a|

theorem motionMax_nonneg (s : ℕ) (r : ℤ) (i : ι → ℤ) (a : ℝ) (h : Row) :
    0 ≤ motionMax s r i a h :=
  add_nonneg (add_nonneg (rowMax_nonneg ..) zero_le_one) (abs_nonneg _)

theorem base_le_rowMax {r : ℤ} {S : Finset ℤ} (h : Row)
    (hr : r ∈ S) (hl : r-1 ∈ S) : |base h r| ≤ rowMax S h := by
  unfold base
  rcases le_total (h (r-1)) (h r) with hle | hle
  · rw [max_eq_right hle]
    exact le_rowMax hr h
  · rw [max_eq_left hle]
    exact le_rowMax hl h

theorem motion_start_bound (s : ℕ) (r : ℤ) (i : ι → ℤ) (a : ℝ) (h : Row)
    {z : ℝ} (hz : |z| ≤ 1) : |base h r + z| ≤ motionMax s r i a h :=
  (abs_add_le ..).trans ((add_le_add (base_le_rowMax h
    (by simp [motionCone,segmentCone]) (by simp [motionCone])) hz).trans
      (le_add_of_nonneg_right (abs_nonneg _)))

theorem motion_end_bound (s : ℕ) (r : ℤ) (i : ι → ℤ) (a : ℝ) (h : Row)
    {z : ℝ} (hz : |z| ≤ 1) : |base h (r+1) + a + z| ≤ motionMax s r i a h := by
  rw [add_right_comm]
  exact (abs_add_le ..).trans (add_le_add (abs_add_le .. |>.trans (add_le_add
    (base_le_rowMax h (by simp [motionCone,segmentCone]) (by simp [motionCone,segmentCone])) hz))
    le_rfl)

theorem abs_motionRow_le (s : ℕ) (r : ℤ) (i : ι → ℤ) (a : ℝ) (h w : Row)
    (hw : ∀ n, |w n| ≤ 1) {z : ℝ} (hz : |z| ≤ motionMax s r i a h)
    (k : ι) (n : ℤ) (hn : n ∈ Icc (i k - s) (i k)) :
    |motionRow h w r a z n| ≤ motionMax s r i a h := by
  have hm (l : ℤ) (hl : i k - s - 1 ≤ l) (hu : l ≤ i k + 1) : l ∈ motionCone s r i :=
    Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
      (Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, Finset.mem_Icc.mpr ⟨by omega,hu⟩⟩)))
  rw [mem_Icc] at hn
  unfold motionRow
  split
  · exact (abs_add_le ..).trans (add_le_add
      ((abs_add_le ..).trans (add_le_add (base_le_rowMax h (hm _ (by omega) (by omega))
        (hm _ (by omega) (by omega))) (hw n))) le_rfl)
  split
  · exact hz
  · exact (abs_add_le ..).trans ((add_le_add
      (base_le_rowMax h (hm _ (by omega) (by omega)) (hm _ (by omega) (by omega)))
      (hw n)).trans (le_add_of_nonneg_right (abs_nonneg _)))

variable {T : (ι → ℝ) → ℝ} {L : ℝ≥0}

theorem abs_motion_bound (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ)
    (i : ι → ℤ) (ht : LipschitzWith L T)
    (h : Row) (V : ℕ → Row) (w : Row) (hw : ∀ n, |w n| ≤ 1)
    (hV : ∀ n < s, ∀ l, |V n l| ≤ 1)
    {b c : ℝ} (hb : |b| ≤ motionMax s r i a h) (hc : |c| ≤ motionMax s r i a h) :
    |motion h V w j s r a (fun f => T (fun k => f (i k))) b c| ≤
      (|T 0| + L * (motionMax s r i a h + s)) * (2 * motionMax s r i a h) := by
  have hm := motionMax_nonneg s r i a h
  have hf (z : ℝ) (hz : z ∈ [[b,c]]) :
      |T (fun k => Qs V s (motionRow h w r a z) (i k))| ≤
        |T 0| + L * (motionMax s r i a h + s) := by
    have h₀ : |z| ≤ motionMax s r i a h := by
      rw [abs_le] at hb hc ⊢
      rcases mem_uIcc.mp hz with h' | h'
      · exact ⟨hb.1.trans h'.1,h'.2.trans hc.2⟩
      · exact ⟨hc.1.trans h'.1,h'.2.trans hb.2⟩
    exact abs_test_of_bound ht (by positivity) (fun k =>
      abs_Qs_le V s _ _ hV (abs_motionRow_le s r i a h w hw h₀ k))
  have he := abs_lineIntegral_le (motion_lipschitz h V w j s r a) hf
  rw [NNReal.coe_one,mul_one] at he
  exact he.trans (mul_le_mul_of_nonneg_left (by linarith only [abs_sub c b,hb,hc]) (by positivity))

end LPP.Profile
