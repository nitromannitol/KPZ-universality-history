module

public import LPP.Directional.Entrance
public import LPP.Directional.BracketFilter
import Mathlib.Tactic.Ring

/-! # A measurable choice of entrance columns and slab scores, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Directional LowerTail Shape

/-- The selected recovering ray, taking the east step at a tie. -/
def selected (s : State) : ℕ → Site := ray s 0

theorem measurable_selected : Measurable selected :=
  Measurable.of_eval fun n => measurable_ray 0 n

@[simp] theorem selected_zero (s : State) : selected s 0 = 0 := rfl

/-- First entrance to row lH of the recovering ray from zero. -/
def K (H : ℤ) (l : ℕ) (s : State) : ℤ := entryColumn ((l:ℤ)*H) 0 s

/-- The real-valued extension uses displacement zero if an entrance
is missing and the next column is to its left. On directed states the
columns are nondecreasing and both entrances exist. -/
def R (p b : ℝ) {H : ℤ} (hH : 0 < H) (l : ℕ) (s : State) : ℝ :=
  endpointValue (translate (K H l s,(l:ℤ)*H) (weights s)) p b hH
    (Int.natCast_nonneg (K H (l+1) s - K H l s).toNat)

theorem measurable_K (H : ℤ) (l : ℕ) : Measurable (K H l) := measurable_entryColumn ..

private theorem measurable_moving_endpoint (p b : ℝ) {H : ℤ} (hH : 0 < H) (t : ℤ) :
    Measurable (fun x : State × (ℤ × ℤ) => endpointValue
      (translate (x.2.1,t) (weights x.1)) p b hH (Int.natCast_nonneg (x.2.2 - x.2.1).toNat)) := by
  apply measurable_from_prod_countable_left
  intro i
  have he : Measurable (fun ω => endpointValue ω p b hH
      (Int.natCast_nonneg (i.2-i.1).toNat)) :=
    measurable_rowValue_of_rows (W := id) p b _ (fun v _ _ => measurable_pi_apply v)
  have hw : Measurable (fun s : State => translate (i.1,t) (weights s)) :=
    Measurable.of_eval fun v => (measurable_pi_apply (v+(i.1,t))).snd
  exact he.comp hw

theorem measurable_R (p b : ℝ) {H : ℤ} (hH : 0 < H) (l : ℕ) :
    Measurable (R p b hH l) := by
  have hk : Measurable (fun s : State => (s,K H l s,K H (l+1) s)) :=
    measurable_id.prodMk ((measurable_K H l).prodMk (measurable_K H (l+1)))
  have ht := (measurable_moving_endpoint p b hH ((l:ℤ)*H)).comp hk
  simp only [Function.comp_def] at ht
  unfold R
  exact ht

@[simp] theorem entryTime_zero (s : State) : entryTime 0 0 s = 0 :=
  Nat.eq_zero_of_le_zero (firstWitness_le (P := fun n => 0 ≤ (ray s (0,0) n).2) le_rfl)

@[simp] theorem K_zero (H : ℤ) (s : State) : K H 0 s = 0 := by
  simp only [K,Nat.cast_zero,zero_mul,entryColumn,entryTime_zero]
  rfl

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {H : ℤ} {s : State}

theorem recovering_selected (hs : DirectedState μ p s) : RecoveringPath s (selected s) :=
  recovering_ray hs.1 0

theorem K_first (hs : DirectedState μ p s) (hH : 0 < H) (l : ℕ) :
    selected s (entryTime ((l:ℤ)*H) 0 s) = (K H l s,(l:ℤ)*H) ∧
    ∀ i < entryTime ((l:ℤ)*H) 0 s, (selected s i).2 < (l:ℤ)*H := by
  rcases l.eq_zero_or_pos with rfl | hl
  · simp [show ((0,0) : Site) = 0 from rfl]
  have hm := mul_pos (Int.natCast_pos.mpr hl) hH
  have hr := recovering_reaches_row hs.1 (fun γ hγ z hz => (hs.2 γ hγ z hz).1) ((l:ℤ)*H) 0
  obtain ⟨n,he,_,ht,hlt⟩ := entry_last_step hm hr
  rw [he]
  exact ⟨ht,hlt⟩

/-- Consecutive entrance columns are nondecreasing. -/
theorem K_le (hs : DirectedState μ p s) (hH : 0 < H) (l : ℕ) :
    K H l s ≤ K H (l+1) s := by
  have hl := (K_first hs hH l).1
  have hr := (K_first hs hH (l+1)).1
  have ht : entryTime ((l:ℤ)*H) 0 s ≤ entryTime ((↑(l+1:ℕ):ℤ)*H) 0 s := by
    apply firstWitness_le (P := fun i => (l:ℤ)*H ≤ (selected s i).2)
    rw [hr,Nat.cast_succ,add_mul,one_mul]
    exact le_add_of_nonneg_right hH.le
  have hmono : Monotone (selected s) := monotone_nat_of_le_succ fun n => (ray_step s 0 n).le
  have he := hmono ht
  rw [hl,hr] at he
  exact he.1

theorem R_attained_nat (p b : ℝ) (hH : 0 < H) (l : ℕ) (s : State) :
    ∃ a : Path (K H l s,(l:ℤ)*H)
      (K H l s + ((K H (l+1) s - K H l s).toNat:ℤ), ((l:ℤ)+1)*H-1),
      a.rowScore (weights s) p b = R p b hH l s := by
  have he : ((K H l s,(l:ℤ)*H) : Site) ≤
      (K H l s + ((K H (l+1) s - K H l s).toNat:ℤ), ((l:ℤ)+1)*H-1) :=
    ⟨le_add_of_nonneg_right (Int.natCast_nonneg _), by dsimp; rw [add_mul,one_mul]; omega⟩
  obtain ⟨a,ha⟩ := exists_optimal_piece (weights s) p b he
  rw [rowValue_translate _ _ _ hH he (by dsimp; rw [add_mul,one_mul])] at ha
  exact ⟨a,by simpa only [R,add_sub_cancel_left] using ha⟩

theorem R_attained (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ) (l : ℕ) :
    ∃ a : Path (K H l s,(l:ℤ)*H) (K H (l+1) s, ((l:ℤ)+1)*H-1),
      a.rowScore (weights s) p b = R p b hH l s := by
  have ht := R_attained_nat p b hH l s
  rw [Int.toNat_of_nonneg (sub_nonneg.mpr (K_le hs hH l)),add_sub_cancel] at ht
  exact ht

end LPP.Record
