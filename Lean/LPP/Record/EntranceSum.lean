module

public import LPP.Record.EntranceBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Additivity of the scores cut at first entrances, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Directional LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {H : ℤ} {s : State}

/-- The terminal weight of the counted piece is recovered by the last
north step. Every other site weight is accounted for by the passage. -/
theorem K_segment (hs : DirectedState μ p s) (hH : 0 < H) (l : ℕ) :
    ∃ hxy : ((K H l s,(l:ℤ)*H) : Site) ≤ (K H (l+1) s, (↑(l+1:ℕ):ℤ)*H-1),
      passage (weights s) hxy + weights s (K H (l+1) s, (↑(l+1:ℕ):ℤ)*H-1) =
        increment s (K H l s,(l:ℤ)*H) (K H (l+1) s, (↑(l+1:ℕ):ℤ)*H) := by
  let m := ((↑(l+1:ℕ):ℤ)*H)
  have he : m = (l:ℤ)*H + H := by unfold m; rw [Nat.cast_succ,add_mul,one_mul]
  have hm : 0 < m := mul_pos (by positivity) hH
  have hr := recovering_reaches_row hs.1 (fun γ hγ z hz => (hs.2 γ hγ z hz).1) m 0
  obtain ⟨n,_,hb,ht,_⟩ := entry_last_step hm hr
  change selected s n = (K H (l+1) s,m-1) at hb
  change selected s (n+1) = (K H (l+1) s,m) at ht

  let k := entryTime ((l:ℤ)*H) 0 s
  have hkn : k ≤ n := by
    apply firstWitness_le (P := fun i => (l:ℤ)*H ≤ (selected s i).2)
    rw [hb]
    dsimp only
    omega
  have h := ray_segment hs.1 0 k (n-k)
  rw [Nat.sub_add_cancel hkn] at h
  change ∃ hxy : selected s k ≤ selected s n, passage (weights s) hxy =
    increment s (selected s k) (selected s n) at h
  have hk : selected s k = (K H l s,(l:ℤ)*H) := (K_first hs hH l).1
  rw [hk,hb] at h
  obtain ⟨hxy,ha⟩ := h
  have h₁ := (recovering_selected hs n).2
  rw [hb,ht] at h₁
  refine ⟨hxy,?_⟩
  change passage (weights s) hxy + weights s (K H (l+1) s,m-1) =
    increment s (K H l s,(l:ℤ)*H) (K H (l+1) s,m)
  rw [ha,← h₁,increment_add]

theorem R_eq_centered (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ) (l : ℕ) :
    R p b hH l s = centered p b (K H l s,(l:ℤ)*H)
      (K H (l+1) s,(↑(l+1:ℕ):ℤ)*H) s := by
  obtain ⟨hxy,he⟩ := K_segment hs hH l
  have hf : R p b hH l s = rowValue (weights s) p b hxy := by
    rw [rowValue_translate _ _ _ hH hxy (by dsimp; rw [add_mul,one_mul])]
    simp only [R, Int.toNat_of_nonneg (sub_nonneg.mpr (K_le hs hH l))]
  rw [hf,rowValue,he,centered]
  simp only [Prod.fst_sub,Prod.snd_sub,Int.cast_sub,Int.cast_one]
  ring

theorem sum_R_to_K (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ) (q : ℕ) :
    (∑ l ∈ Finset.range q, R p b hH l s) = centered p b 0 (K H q s,(q:ℤ)*H) s := by
  induction q with
  | zero => simp [show ((0,0):Site) = 0 from rfl]
  | succ q ih => rw [Finset.sum_range_succ,ih,R_eq_centered hs hH b,centered_add]

/-- The score collected in all slabs differs from the centered increment to
the reference column only by the top horizontal boundary term. -/
theorem sum_R (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ) (q : ℕ) (j : ℤ) :
    (∑ l ∈ Finset.range q, R p b hH l s) =
      centered p b 0 (j,(q:ℤ)*H) s -
      centered p b (K H q s,(q:ℤ)*H) (j,(q:ℤ)*H) s := by
  rw [sum_R_to_K hs hH b]
  exact eq_sub_iff_add_eq.mpr (centered_add p b s ..)

end LPP.Record
