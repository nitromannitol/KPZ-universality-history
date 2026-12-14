module

public import LPP.Slab.ShellSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Finite dyadic nets for the two moving coordinates, pp. 89–90 -/

@[expose] public section
noncomputable section

namespace LPP.Layer.Chain

variable {ι : Type*} {R : ℝ}

def dist (X Y : ι → ℝ) (i j : ι) : ℝ := |X i-X j|+|Y i-Y j|

theorem dist_nonneg (X Y : ι → ℝ) (i j : ι) : 0 ≤ dist X Y i j :=
  add_nonneg (abs_nonneg _) (abs_nonneg _)

theorem dist_comm (X Y : ι → ℝ) (i j : ι) : dist X Y i j = dist X Y j i := by
  rw [dist,dist,abs_sub_comm (X i),abs_sub_comm (Y i)]

theorem dist_triangle (X Y : ι → ℝ) (i j k : ι) :
    dist X Y i k ≤ dist X Y i j + dist X Y j k := by
  unfold dist
  linarith only [abs_sub_le (X i) (X j) (X k),abs_sub_le (Y i) (Y j) (Y k)]

private def cell (N : ℕ) (R t : ℝ) := ⌊t*N/R⌋

private theorem cell_mem {N : ℕ} {t : ℝ} (hR : 0 < R) (ht : |t| ≤ R) :
    cell N R t ∈ Finset.Icc (-(N:ℤ)) (N:ℤ) := by
  obtain ⟨hl,hu⟩ := abs_le.mp ht
  refine Finset.mem_Icc.mpr ⟨Int.le_floor.mpr ?_,Int.floor_le_floor ?_ |>.trans
    (Int.floor_intCast (N:ℤ)).le⟩
  · push_cast
    rw [le_div_iff₀ hR]
    exact le_trans (by ring_nf; exact le_rfl) (mul_le_mul_of_nonneg_right hl (Nat.cast_nonneg N))
  · push_cast
    rw [div_le_iff₀ hR]
    exact (mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg N)).trans_eq (by ring)

private theorem cell_close {N : ℕ} {t s : ℝ} (hR : 0 < R) (hN : 0 < (N:ℝ))
    (h : cell N R t = cell N R s) : |t-s| ≤ R/N := by
  have aux (x y : ℝ) (he : cell N R x = cell N R y) : x-y ≤ R/N := by
    unfold cell at he
    have hx := Int.lt_floor_add_one (x*N/R)
    rw [he] at hx
    have hy := Int.floor_le (y*N/R)
    have hs : (x-y)*N/R ≤ 1 := by
      rw [sub_mul,sub_div]
      linarith only [hx,hy]
    exact (le_div_iff₀ hN).mpr (((div_le_iff₀ hR).mp hs).trans_eq (one_mul R))
  exact abs_sub_le_iff.mpr ⟨aux t s h,aux s t h.symm⟩

/-- Use every point once the cardinality permits. This also handles
different indices with identical coordinates. -/
theorem net (S : Finset ι) (X Y : ι → ℝ) (hR : 0 < R)
    (hX : ∀ i ∈ S, |X i| ≤ R) (hY : ∀ i ∈ S, |Y i| ≤ R) (k : ℕ) :
    ∃ T : Finset ι, T ⊆ S ∧ (T.card:ℝ) ≤ 9*((2:ℝ)^k)^2 ∧
      (S.card ≤ (2:ℕ)^k → T = S) ∧
      ∀ i ∈ S, ∃ j ∈ T, dist X Y i j ≤ 2*R/(2:ℝ)^k := by
  classical
  let N := (2:ℕ)^k
  have hn : 1 ≤ (N:ℝ) := by unfold N; push_cast; exact one_le_pow₀ (by norm_num)
  have hN := zero_lt_one.trans_le hn
  by_cases hS : S.card ≤ N
  · have hs : (S.card:ℝ) ≤ (N:ℝ) := Nat.cast_le.mpr hS
    have hb : (N:ℝ) ≤ 9*(N:ℝ)^2 := by nlinarith only [hn]
    refine ⟨S,Finset.Subset.refl _,by simpa [N] using hs.trans hb,fun _ => rfl,?_⟩
    intro i hi
    refine ⟨i,hi,?_⟩
    simp only [dist,sub_self,abs_zero,add_zero]
    positivity
  let key (i : ι) := (cell N R (X i),cell N R (Y i))
  let U := S.image key
  let I := Finset.Icc (-(N:ℤ)) (N:ℤ)
  have hu : U ⊆ I ×ˢ I := by
    intro z hz
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hz
    exact Finset.mem_product.mpr ⟨cell_mem hR (hX i hi),cell_mem hR (hY i hi)⟩
  have hc : (U.card:ℝ) ≤ 9*((2:ℝ)^k)^2 := by
    have hI : I.card = 2*N+1 := by unfold I; rw [Int.card_Icc]; omega
    have h := Finset.card_le_card hu
    rw [Finset.card_product,hI] at h
    have hb : ((2*N+1:ℕ):ℝ) ≤ 3*N := by push_cast; linarith only [hn]
    refine (Nat.cast_le.mpr h).trans ?_
    rw [Nat.cast_mul]
    exact (mul_le_mul hb hb (by positivity) (by positivity)).trans_eq
      (by unfold N; push_cast; ring)
  have hex (z : U) : ∃ i ∈ S, key i = z.val := Finset.mem_image.mp z.property
  choose f hf he using hex
  refine ⟨U.attach.image f,?_,?_,fun h => (hS h).elim,?_⟩
  · intro y hy
    obtain ⟨z,_,rfl⟩ := Finset.mem_image.mp hy
    exact hf z
  · have ha := Finset.card_image_le (s := U.attach) (f := f)
    rw [Finset.card_attach] at ha
    exact (Nat.cast_le.mpr ha).trans hc
  intro i hi
  let z : U := ⟨key i,Finset.mem_image_of_mem key hi⟩
  refine ⟨f z,Finset.mem_image_of_mem f (Finset.mem_attach _ z),?_⟩
  have h : key i = key (f z) := (he z).symm
  have hx := cell_close hR hN (congrArg Prod.fst h)
  have hy := cell_close hR hN (congrArg Prod.snd h)
  refine (add_le_add hx hy).trans_eq ?_
  unfold N
  push_cast
  ring

end LPP.Layer.Chain
