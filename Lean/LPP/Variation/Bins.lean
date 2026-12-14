module

public import LPP.Variation.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The unit bins and the initial station bound -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Variation
open Layer Deficit Alternation

variable {M : ℕ} {s H T : ℤ} {a z : Site} {v W u c B K : ℝ} {π : Path a z}

/-- A total sequence of indices, constant after the last marked layer. -/
def idx (k : Fin (M+1) → ℤ) (n : ℕ) : ℤ :=
  k ⟨min n M, Nat.lt_succ_of_le (min_le_right ..)⟩

theorem idx_eq (k : Fin (M+1) → ℤ) {n : ℕ} (hn : n ≤ M) :
    idx k n = k ⟨n,Nat.lt_succ_of_le hn⟩ :=
  congrArg k (Fin.ext (min_eq_left hn))

def bin (v c u : ℝ) (s j : ℤ) : Finset ℤ :=
  Finset.Icc ⌈v*s+c+u*j-u⌉ ⌊v*s+c+u*j+u⌋

def bins (H : ℤ) (v c u : ℝ) (k : Fin (M+1) → ℤ) (n : ℕ) : Finset ℤ :=
  bin v c u (cutTime 0 H n) (idx k n)

theorem mem_bin {i j : ℤ} :
    i ∈ bin v c u s j ↔ |(i:ℝ)-(v*s+c+u*j)| ≤ u := by
  rw [bin,Finset.mem_Icc,Int.ceil_le,Int.le_floor,abs_le]
  constructor <;> intro hh <;> constructor <;> linarith only [hh.1,hh.2]

theorem bin_abs {i j l : ℤ} (hu : 0 < u) (hi : i ∈ bin v c u s j) :
    |x v (c+u*l) u (site i s) - ((j:ℝ)-l)| ≤ 1 := by
  have he : x v (c+u*l) u (site i s) - ((j:ℝ)-l) =
      ((i:ℝ)-(v*s+c+u*j))/u := by
    rw [x,layer_site]
    simp only [site]
    field_simp
    ring
  rw [he,abs_div,abs_of_pos hu,div_le_one hu]
  exact mem_bin.mp hi

theorem bins_mem (hW : 0 < W) (hu : 0 < u) (M : ℕ) (H : ℤ) (v c : ℝ)
    (π : Path a z) (n : ℕ) (hn : n ≤ M) :
    station π (cutTime 0 H n) ∈ bins H v c u (b M H v c W u π) n := by
  rw [bins,idx_eq _ hn,mem_bin]
  let r := cutTime 0 H n
  let i := station π r
  let y := ((i:ℝ)-v*r-c)/u
  have he : W*pos v c W π r/u = y := by
    rw [pos,x,layer_site,mul_div_cancel₀ _ hW.ne']
    rfl

  change |(i:ℝ)-(v*r+c+u*↑⌊W*pos v c W π r/u⌋)| ≤ u
  rw [he,abs_le]
  have hl : (⌊y⌋:ℝ)*u ≤ (i:ℝ)-v*r-c := (le_div_iff₀ hu).mp (Int.floor_le y)
  have hr : (i:ℝ)-v*r-c < ((⌊y⌋:ℝ)+1)*u := (div_lt_iff₀ hu).mp (Int.lt_floor_add_one y)
  constructor <;> linarith only [hl,hr,hu]

theorem initial_bin (hW : 0 < W) (hu : 0 < u) (hm : 0 < M)
    (hK : W/u ≤ K*M) (ha : layer a = 0) (hx : |x v c W a| ≤ B) :
    |(b M H v c W u π 0:ℝ)| ≤ (K*B+1)*M := by
  have hp : pos v c W π (cutTime 0 H 0) = x v c W a := by
    rw [cutTime_zero,← ha,pos_visit v c W π.visits_start]
  have he : |W*pos v c W π (cutTime 0 H 0)/u| ≤ K*M*B := by
    rw [hp,abs_div,abs_mul,abs_of_pos hW,abs_of_pos hu,mul_div_right_comm]
    exact mul_le_mul hK hx (abs_nonneg _) ((div_pos hW hu).le.trans hK)
  have hm' : (1:ℝ) ≤ M := by exact_mod_cast hm
  let y := W*pos v c W π (cutTime 0 H 0)/u
  have hy := abs_le.mp (show |y| ≤ K*M*B from he)
  change |(⌊y⌋:ℝ)| ≤ _
  rw [abs_le]
  constructor <;> linarith only [hm',hy.1,hy.2,Int.floor_le y,Int.lt_floor_add_one y]

theorem hit_bins (hW : 0 < W) (hu : 0 < u) {ω : Site → ℝ} {d q A : ℝ}
    (ha : layer a = 0) (hz : layer z = T) (hs : -B*A ≤ π.centeredArrival ω d q) :
    ω ∈ listHit 0 T H M d q (B*A) (bins H v c u (b M H v c W u π)) :=
  ⟨a,z,π,ha,hz.trans (zero_add T).symm,bins_mem hW hu M H v c π,by rwa [← neg_mul]⟩

end LPP.Variation
