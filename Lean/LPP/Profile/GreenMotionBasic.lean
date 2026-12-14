module

public import LPP.Profile.GreenPair
public import LPP.Profile.TranslationIntegrable
public import LPP.Profile.RelabelPair
public import LPP.Profile.Endpoint
import Mathlib.Tactic.Ring

/-!
# Motion at a single station after the first update, pp. 54–55

The noise at the moving station is supplied through its endpoints. All
other entries are frozen for the full oriented motion. This parameterization
works for the directly translated row and for the replacement path.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal Interval

namespace LPP.Profile
open Stationary

def motionRow (h w : Row) (r : ℤ) (a z : ℝ) : Row := fun i =>
  if i < r then base h (i+1) + w i + a else if i = r then z else base h i + w i

def motion (h : Row) (V : ℕ → Row) (w : Row) (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ)
    (T : Row → ℝ) (b c : ℝ) : ℝ :=
  lineIntegral (fun z => T (Qs V s (motionRow h w r a z)))
    (fun z => Qs V s (motionRow h w r a z) j) b c

def middle (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) (T : Row → ℝ)
    (h : Row) (V : ℕ → Row) (w : Row) : ℝ :=
  motion h V w j s r a T (base h r) (base h (r+1)+a)

/-- Noise coordinates for the pair of endpoint pieces between two motions. -/
def motionPair (s : ℕ) (x : ℤ) (a : ℝ) (h : Row) (V : ℕ → Row) (w : Row)
    (z : ℝ × ℝ) : Row := Qs V s (marked h w x a (z.1+a) z.2)

/-- In the direct translation, the noise to the left has moved one
station. In the replacement it keeps its original station. -/
def motionNoise (direct : Bool) (w : Row) (r : ℤ) :=
  if direct then relabel r w else w

def finalNoise (direct : Bool) (w : Row) (r : ℤ) :=
  if direct then w (r+1) else w r

def wholeMotion (direct : Bool) (h : Row) (V : ℕ → Row) (w : Row)
    (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) (T : Row → ℝ) : ℝ :=
  motion h V (motionNoise direct w r) j s r a T (base h r + w r)
    (base h (r+1) + a + finalNoise direct w r)

variable (h : Row) (V : ℕ → Row) (w : Row) (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ)
  {T : Row → ℝ}

theorem middle_offSite (T : Row → ℝ) : OffSite r (middle j s r a T h V) := by
  intro w w' he
  have hh : motionRow h w r a = motionRow h w' r a := by
    funext z i
    by_cases hi : i = r
    · simp [motionRow,hi]
    simp [motionRow,he i hi]
  simp only [middle,motion,hh]

theorem motionPair_offPair (T : Row → ℝ) :
    OffPair r (fun u z => T (motionPair s r a h V u z)) := by
  intro w w' he
  funext z
  have hh : marked h w r a (z.1+a) z.2 = marked h w' r a (z.1+a) z.2 := by
    funext i
    by_cases hi : i = r
    · simp [hi]
    by_cases hi' : i = r+1
    · simp [hi']
    simp only [marked,he i hi hi']
  simp only [motionPair,hh]

@[fun_prop] theorem continuous_motionRow {Ω : Type*} [TopologicalSpace Ω]
    {h w : Ω → Row} {z : Ω → ℝ} (r : ℤ) (a : ℝ)
    (hh : Continuous h) (hw : Continuous w) (hz : Continuous z) :
    Continuous fun u => motionRow (h u) (w u) r a (z u) := by
  refine continuous_pi fun i => ?_
  simp only [motionRow,base]
  split_ifs <;> fun_prop

@[fun_prop] theorem continuous_motionPair {Ω : Type*} [TopologicalSpace Ω]
    {h w : Ω → Row} {V : Ω → ℕ → Row} {z : Ω → ℝ × ℝ} (s : ℕ) (r : ℤ) (a : ℝ)
    (hh : Continuous h) (hV : Continuous V) (hw : Continuous w) (hz : Continuous z) :
    Continuous fun u => motionPair s r a (h u) (V u) (w u) (z u) := by
  apply continuous_Qs_comp hV _ s
  refine continuous_pi fun i => ?_
  simp only [marked,base]
  split_ifs <;> fun_prop

theorem motion_lipschitz :
    LipschitzWith 1 (fun z => Qs V s (motionRow h w r a z) j) := by
  have hm (z y : ℝ) : Qs V s (motionRow h w r a z) j ≤
      Qs V s (motionRow h w r a y) j + |z-y| := by
    have hs : motionRow h w r a z ≤ fun i => motionRow h w r a y i + |z-y| := by
      intro i
      by_cases hi : i = r
      · simp only [motionRow,hi,lt_self_iff_false,ite_false,ite_true]
        linarith only [le_abs_self (z-y)]
      simp [motionRow, hi]
    have hh := Qs_mono V s hs j
    rwa [Qs_add_const] at hh
  apply LipschitzWith.of_dist_le_mul
  intro z y
  rw [Real.dist_eq, Real.dist_eq, NNReal.coe_one, one_mul, abs_le]
  have h := hm y z
  rw [abs_sub_comm] at h
  constructor <;> linarith only [h,hm z y]

theorem motion_add (ht : Continuous T) (b c d : ℝ) :
    motion h V w j s r a T b c + motion h V w j s r a T c d = motion h V w j s r a T b d :=
  lineIntegral_add (ht.comp (continuous_Qs_comp continuous_const
    (continuous_motionRow r a continuous_const continuous_const continuous_id) s))
    (motion_lipschitz h V w j s r a) _ _ _

theorem motion_symm (T : Row → ℝ) (b c : ℝ) :
    motion h V w j s r a T b c = -motion h V w j s r a T c b := lineIntegral_symm _ _ _ _

theorem motion_outside (hr : r ∉ Finset.Icc (j - s) j) (T : Row → ℝ) (b c : ℝ) :
    motion h V w j s r a T b c = 0 := by
  have he : (fun z => Qs V s (motionRow h w r a z) j) =
      fun _ : ℝ => Qs V s (motionRow h w r a 0) j := by
    funext z
    refine (Qs_ancestor_congr (fun _ _ => Set.eqOn_refl ..) ?_).1
    intro i hi
    have hne : i ≠ r := by rintro rfl; exact hr (Finset.mem_Icc.mpr hi)
    simp [motionRow,hne]
  rw [motion,he,lineIntegral_const]

theorem directMotion (T : Row → ℝ) :
    wholeMotion true h V w j s r a T = segmentIntegral V (update w h) j s r a T := by
  have hh (z : ℝ) : segment (update w h) r a z = motionRow h (relabel r w) r a z := by
    funext i
    simp only [segment,motionRow,relabel,update,base]
    split_ifs <;> ring
  simp only [wholeMotion, motion, segmentIntegral, motionNoise, finalNoise, ite_true, hh]
  rw [show update w h r = base h r + w r from add_comm ..,
    show update w h (r+1) + a = base h (r+1) + a + w (r+1) by
      unfold update base; ring]

end LPP.Profile
