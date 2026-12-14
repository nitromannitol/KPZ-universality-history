module

public import LPP.InitialRatio.First
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Restoring zero weights in the unobserved box, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.RecoveryBox
open BlockDensity ReportGrid Priced Layer Stationary Profile ReportMarks
open scoped Classical


open ReportAges Reports ReportLaw InitialRatio
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ t : ℤ} {D : Set Site} {z : Data} {σ : State}
    {K b v : ℝ} {n : ℕ}

/-- The number of layers in the box at or before t. -/
def elapsed (g : Grid) (c : Cell) (t : ℤ) := min (4*g.T) (max 0 (t-g.bottom c))

theorem increase (g : Grid) (c : Cell) (t : ℤ) : elapsed g c t ≤ elapsed g c (t+1) := by
  unfold elapsed
  omega

theorem successor {i : ℤ} (h : site i (t+1) ∈ g.box c) :
    elapsed g c (t+1) = elapsed g c t + 1 := by
  obtain ⟨hl,hu,_⟩ := h
  rw [layer_site,Grid.bottom] at hl
  rw [layer_site,Grid.top] at hu
  unfold elapsed Grid.bottom
  omega

theorem weight (hs : D ⊆ g.box c) (hw : ∀ a, z.2 a ∈ Icc (0:ℝ) 1)
    (j : ℕ) (hj : t₀+j+1 ≤ 0) (i : ℤ) :
    |rows t₀ (expose t₀ D z) j i - rows t₀ z j i| ≤
      (elapsed g c (t₀+j+1):ℝ) - elapsed g c (t₀+j) := by
  have he : site i (t₀+j+1) ∈ layers t₀ 0 :=
    ⟨by rw [layer_site]; omega,by rw [layer_site]; exact hj⟩
  by_cases ha : site i (t₀+j+1) ∈ D
  · rw [successor (hs ha),Int.cast_add,Int.cast_one]
    have hx := hw (site i (t₀+j+1))
    simp only [rows,expose,splice,Set.mem_sdiff,ha,not_true_eq_false,and_false,↓reduceIte,
      Pi.zero_apply,zero_sub,abs_neg,abs_of_nonneg hx.1]
    linarith only [hx.2]
  have hb : site i (t₀+j+1) ∈ layers t₀ 0 \ D := ⟨he,ha⟩
  simp only [rows,expose,splice,hb,↓reduceIte,sub_self,abs_zero]
  exact sub_nonneg.mpr (Int.cast_le.mpr (increase ..))

theorem partial_bound (hg : g.Valid) (hs : D ⊆ g.box c)
    (hw : ∀ a, z.2 a ∈ Icc (0:ℝ) 1) (j : ℕ) (hj : t₀+j ≤ 0) (i : ℤ) :
    |Qs (rows t₀ (expose t₀ D z)) j z.1 i - Qs (rows t₀ z) j z.1 i| ≤
      (elapsed g c (t₀+j):ℝ) := by
  induction j generalizing i with
  | zero =>
    rw [Qs_zero,Qs_zero,sub_self,abs_zero]
    have := hg.time
    exact_mod_cast (show 0 ≤ elapsed g c (t₀+↑(0:ℕ)) by unfold elapsed; omega)
  | succ j ih =>
    rw [Qs_succ,Qs_succ,update,update,add_sub_add_comm, Nat.cast_succ,← add_assoc]
    refine le_trans (abs_add_le ..) ?_
    have ht := weight (t₀:=t₀) hs hw j (by omega) i
    have hm := max_le (ih (by omega) (i-1)) (ih (by omega) i)
    exact (add_le_add ht ((abs_max_sub_max_le_max ..).trans hm)).trans_eq (sub_add_cancel ..)

theorem zero_fill (hg : g.Valid) (hs : D ⊆ g.box c)
    (hw : ∀ a, z.2 a ∈ Icc (0:ℝ) 1) (t₀ i : ℤ) :
    |row t₀ 0 (expose t₀ D z) i - row t₀ 0 z i| ≤ 4*(g.T:ℝ) := by
  by_cases ht : t₀ ≤ 0
  · have hh := partial_bound (t₀:=t₀) hg hs hw (0-t₀).toNat (by omega) i
    refine hh.trans ?_
    rw [← Int.cast_ofNat (R:=ℝ) (n:=4),← Int.cast_mul]
    exact Int.cast_le.mpr (min_le_left ..)
  have hz : (0-t₀).toNat = 0 := by omega
  simp only [row,hz,Qs_zero,expose,sub_self,abs_zero]
  have := hg.time
  positivity

end LPP.RecoveryBox
