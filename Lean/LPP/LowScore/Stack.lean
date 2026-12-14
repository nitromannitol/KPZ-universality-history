module

public import LPP.LowScore.Rows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A stack of prescribed score losses between two layer cuts -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowScore
open Layer Shape LowerTail Directional Slab

variable {p b Z U R G ρ c W : ℝ} {H u : ℤ} {q N : ℕ} {ω : Site → ℝ}

/-- Leftmost column and first row of a slab. -/
def left (u H : ℤ) (ρ c G : ℝ) (j : ℕ) : Site :=
  (⌊center ρ c (u+(j:ℤ)*H)-G⌋,u+(j:ℤ)*H)

/-- Add the scores through q full slabs and the final possibly empty
segment. The row scores absorb the steps entering the following slabs. -/
theorem stack_loss (hH : 0 < H) (hρ : 0 < ρ) (hW : 0 < W)
    (hN : 2*G+1 ≤ (N:ℝ)) (hG : (1+ρ)*(R*W) ≤ G)
    (hslabs : ∀ j < q, ω ∈ lowStarts p b hH N Z (left u H ρ c G j))
    {i y : Site} (hy : u+(q:ℤ)*H ≤ y.2)
    (hrest : ∀ {r : Site}, i ≤ r → r.2 = u+(q:ℤ)*H → ∀ π : Path r y, π.rowScore ω p b ≤ U)
    {j : ℕ} (hj : j ≤ q) {r : Site} (π : Path r y) (hle : i ≤ r) (hr : r.2 = u+(j:ℤ)*H)
    (hin : ∀ z, π.Visits z → |x (fraction ρ) c W z| ≤ R) :
    π.rowScore ω p b ≤ ((q:ℝ)-j)*Z + U := by
  induction hj using Nat.decreasingInduction generalizing r with
  | self =>
    rw [sub_self,zero_mul,zero_add]
    exact hrest hle hr π
  | of_succ j hj ih =>
    have he : u+(↑(j+1 : ℕ):ℤ)*H = r.2 + H := by rw [hr,Nat.cast_succ]; ring
    have hle' := mul_le_mul_of_nonneg_right
      (Int.ofNat_le.mpr (show j+1 ≤ q from hj)) hH.le
    obtain ⟨z,hz,a,b',rfl⟩ := split_first_entrance (m := u+(↑(j+1:ℕ):ℤ)*H)
      π (by omega) (by omega)
    have ha : a.rowScore ω p b ≤ Z := by
      refine lowStarts_rowScore_le (hslabs j hj) a ?_ hr (hz.trans (by rw [he]))
      have h := row_columns hρ hW hN (hin _ (Path.visits_start _)) hG
      rw [hr] at h
      exact h
    have hb : b'.rowScore ω p b ≤ ((q:ℝ)-(↑(j+1:ℕ):ℝ))*Z + U := by
      refine ih b' (hle.trans a.extendNorth.le) (by simp only [north]; omega) ?_
      rintro w ⟨l,r',rfl⟩
      exact hin w ⟨a.extendNorth.append l,r',(Path.append_assoc ..).symm⟩
    rw [Path.rowScore_append]
    exact (add_le_add ha hb).trans_eq (by rw [Nat.cast_succ]; ring)

/-- Add the two outer pieces. The row-to-layer conversion at the beginning
and end of the stack costs at most one, independently of the number of slabs. -/
theorem stack_centered (hH : 0 < H) (hρ : 0 < ρ) (hW : 0 < W)
    (hN : 2*G+1 ≤ (N:ℝ)) (hG : (1+ρ)*(R*W) ≤ G)
    (hslabs : ∀ j < q, ω ∈ lowStarts p b hH N Z (left u H ρ c G j))
    (hω : ∀ z, ω z ∈ Icc (0:ℝ) 1)
    {i y : Site} (hi : i.2 < u) (hy : u+(q:ℤ)*H ≤ y.2)
    (hfirst : ∀ {r : Site}, r ≤ y → r.2 = u → ∀ π : Path i r, π.centeredArrival ω (p-b) b ≤ U)
    (hlast : ∀ {r : Site}, i ≤ r → r.2 = u+(q:ℤ)*H → ∀ π : Path r y, π.centeredArrival ω (p-b) b ≤ U)
    (π : Path i y) (hin : ∀ z, π.Visits z → |x (fraction ρ) c W z| ≤ R) :
    π.centeredArrival ω (p-b) b ≤ 2*U + (q:ℝ)*Z + 1 := by
  have hrest {r : Site} (hle : i ≤ r) (hr : r.2 = u+(q:ℤ)*H) (a : Path r y) :
      a.rowScore ω p b ≤ U+1-b := by
    rw [Path.rowScore_eq_centeredArrival]
    exact sub_le_sub (add_le_add (hlast hle hr a) (hω _).2) le_rfl
  have hq : 0 ≤ (q:ℤ)*H := by positivity
  obtain ⟨z,hz,a,b',rfl⟩ := split_first_entrance (m := u) π hi (by omega)
  have he : (north z).2 = u := by simp only [north]; omega
  have ha := hfirst b'.le he a.extendNorth
  have hb := stack_loss hH hρ hW hN hG hslabs hy hrest (Nat.zero_le q) b' a.extendNorth.le (by simp [he])
    (by
      rintro w ⟨l,r,rfl⟩
      exact hin w ⟨a.extendNorth.append l,r,(Path.append_assoc ..).symm⟩)
  rw [Path.centeredArrival_append]
  rw [Path.rowScore_eq_centeredArrival,Nat.cast_zero] at hb
  linarith only [ha,hb,(hω (north z)).1]

end LPP.LowScore
