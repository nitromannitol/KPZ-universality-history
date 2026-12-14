module

public import LPP.Annulus.Track
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reading a chronological track in either orientation, pp. 111–112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

def first (e t : ℤ) (h : ℕ) : ℤ := if e = 1 then t + (h/2:ℕ) else t - 4*(h:ℤ)
def duration (h : ℕ) : ℕ := 4*h - h/2

def start (v : ℝ) (e t i : ℤ) (h : ℕ) (σ q z : ℝ) : ℝ :=
  i + (v+σ*q)*((first e t h:ℝ)-t) + e*σ*z

def line (v : ℝ) (e t i : ℤ) (h : ℕ) (σ q z w : ℝ) : Set ArrayEnv :=
  track (site ⌊start v e t i h σ q z⌋ (first e t h)) (duration h) (v+σ*q) (w-1)

variable {e t i : ℤ} {h : ℕ} {v σ q z w : ℝ} {ω : ArrayEnv}

theorem first_bounds (he : |e| = 1) (t : ℤ) {r : ℕ} (hr : r ∈ Icc (h/2) (4*h)) :
    t + e*r ∈ Icc (first e t h) (first e t h+duration h) := by
  obtain ⟨hr₁,hr₂⟩ := hr
  rcases orientation he with rfl|rfl <;>
    simp only [first,duration,ite_true,one_mul,neg_one_mul,mem_Icc] <;>
    norm_num <;> omega

theorem reads_line (v : ℝ) (e t i : ℤ) (h : ℕ) (σ q z w : ℝ) :
    Reads (layers (first e t h) (first e t h+duration h)) (line v e t i h σ q z w) := by
  unfold line
  simpa only [layer_site] using reads_track
    (site ⌊start v e t i h σ q z⌋ (first e t h)) (duration h) (v+σ*q) (w-1)

theorem line_error (he : |e| = 1) (hσ : |σ| = 1)
    (v q z y i t s r : ℝ) :
    |σ*((e:ℝ)*(y-i)-v*r)-(z+q*r)| =
      |y-(i+(v+σ*q)*(s-t)+e*σ*z)-(v+σ*q)*(t+e*r-s)| := by
  have he' : |(e:ℝ)| = 1 := by exact_mod_cast he
  have ha (x : ℝ) : |x| = |(e:ℝ)*(σ*x)| := by rw [abs_mul,abs_mul,he',hσ,one_mul,one_mul]
  conv_rhs => rw [ha]
  congr 1
  rcases orientation he with rfl|rfl <;>
    rcases (abs_eq (show (0:ℝ) ≤ 1 by norm_num)).mp hσ with rfl | rfl <;>
    push_cast <;> ring

theorem test_of_line (he : |e| = 1) (hσ : |σ| = 1)
    (hh : ω ∈ line v e t i h σ q z w) : Test v e t i h σ q z w ω := by
  obtain ⟨b,π,hb,hg,hp⟩ := hh
  rw [layer_site] at hb
  have hc : Covers π e t (h/2) (4*h) := by
    intro r hr
    rw [layer_site,hb]
    exact first_bounds he t hr
  refine ⟨_,_,π,hg,hc,?_⟩
  intro r hr
  obtain ⟨hl,hu⟩ := first_bounds he t hr
  let k := (t+e*r-first e t h).toNat
  have hk : k ≤ duration h := by unfold k; omega
  have he' : first e t h+k = t+e*r := by unfold k; omega
  have he'' : (k:ℝ) = t+e*(r:ℝ)-(first e t h:ℝ) := by
    have hi : (k:ℤ) = t+e*r-first e t h := by omega
    exact_mod_cast hi
  have hq := hp k hk
  rw [layer_site,he',he''] at hq
  let x := start v e t i h σ q z
  change |(station π (t+e*r):ℝ) - (⌊x⌋:ℝ) -
    (v+σ*q)*((t:ℝ)+e*(r:ℝ)-first e t h)| ≤ w-1 at hq
  rw [X,line_error he hσ v q z _ _ _ (first e t h)]
  change |(station π (t+e*r):ℝ) - x -
    (v+σ*q)*((t:ℝ)+e*(r:ℝ)-first e t h)| ≤ w
  rw [abs_le] at hq ⊢
  constructor <;> linarith only [hq,Int.floor_le x,Int.lt_floor_add_one x]

end LPP.Annulus
