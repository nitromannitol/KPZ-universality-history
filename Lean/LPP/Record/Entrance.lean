module

public import LPP.Record.EntranceSum
public import LPP.Paths.Influence
import Mathlib.Tactic.Linarith

/-! # Replacing one segment between entrance stations, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Directional LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b : ℝ} {H : ℤ} {s s' : State}

/-- Join arbitrary pieces with the prescribed endpoints by north steps. -/
theorem assemble {f : ℕ → ℝ} {ω : Site → ℝ} (q : ℕ) (hq : 0 < q)
    (h : ∀ l < q, ∃ a : Path (K H l s,(l:ℤ)*H) (K H (l+1) s,((l:ℤ)+1)*H-1),
      f l ≤ a.rowScore ω p b) :
    ∃ a : Path 0 (K H q s,(q:ℤ)*H-1), ∑ l ∈ Finset.range q, f l ≤ a.rowScore ω p b := by
  induction q with
  | zero => omega
  | succ q ih =>
    rw [Finset.sum_range_succ,Nat.cast_succ]
    rcases q.eq_zero_or_pos with rfl|hq
    · have hz := h 0 (by decide)
      rw [K_zero,Nat.cast_zero,zero_mul] at hz
      rw [Finset.sum_range_zero,zero_add (f 0),Nat.cast_zero]
      exact hz
    · obtain ⟨u,hu⟩ := ih hq (fun l hl => h l (by omega))
      have ht : ∃ v : Path (north (K H q s,(q:ℤ)*H-1)) (K H (q+1) s,((q:ℤ)+1)*H-1),
          f q ≤ v.rowScore ω p b := by
        rw [show north (K H q s,(q:ℤ)*H-1) = (K H q s,(q:ℤ)*H) by simp [north]]
        exact h q (Nat.lt_succ_self _)
      obtain ⟨v,hv⟩ := ht
      exact ⟨u.extendNorth.append v,
        (add_le_add hu hv).trans_eq (Path.rowScore_append ω p b u v).symm⟩

theorem R_attained_mono (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ)
    {ω : Site → ℝ} (hw : weights s ≤ ω) (l : ℕ) :
    ∃ a : Path (K H l s,(l:ℤ)*H) (K H (l+1) s,((l:ℤ)+1)*H-1),
      R p b hH l s ≤ a.rowScore ω p b := by
  obtain ⟨a,ha⟩ := R_attained hs hH b l
  refine ⟨a,ha.ge.trans ?_⟩
  exact sub_le_sub (sub_le_sub (add_le_add (a.monotone_departure hw) (hw _)) le_rfl) le_rfl

/-- Replacing one slab and keeping all other pieces gives a full path
whose score increases by at least the realized gain in the chosen slab. -/
theorem replacement_path (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ)
    {q l : ℕ} (hl : l < q) {ω : Site → ℝ} (hw : weights s ≤ ω) {Z : ℝ}
    (hhigh : ∃ a : Path (K H l s,(l:ℤ)*H) (K H (l+1) s,((l:ℤ)+1)*H-1),
      Z ≤ a.rowScore ω p b) :
    ∃ a : Path 0 (K H q s,(q:ℤ)*H-1),
      (∑ i ∈ Finset.range q, R p b hH i s) + (Z - R p b hH l s) ≤ a.rowScore ω p b := by
  let f := fun i : ℕ => R p b hH i s + if i = l then Z - R p b hH l s else 0
  have he : (∑ i ∈ Finset.range q, f i) =
      (∑ i ∈ Finset.range q, R p b hH i s) + (Z - R p b hH l s) := by
    simp [f, Finset.sum_add_distrib, hl]
  rw [← he]
  apply assemble q (by omega)
  intro i _
  by_cases hi : i = l
  · subst i
    simpa [f] using hhigh
  · simpa [f,hi] using R_attained_mono hs hH b hw i

/-- In a new field with the same horizontal profile at row qH, the gain
in the selected slab is a lower bound for the change of X₀. -/
theorem centered_replacement (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ)
    {q l : ℕ} (hl : l < q) (hu : ∀ v, Update v s') (hw : weights s ≤ weights s')
    (j : ℤ) (htop : ∀ i : ℤ, centered p b (i,(q:ℤ)*H) (j,(q:ℤ)*H) s =
      centered p b (i,(q:ℤ)*H) (j,(q:ℤ)*H) s')
    {Z : ℝ} (hhigh : ∃ a : Path (K H l s,(l:ℤ)*H) (K H (l+1) s,((l:ℤ)+1)*H-1),
      Z ≤ a.rowScore (weights s') p b) :
    centered p b 0 (j,(q:ℤ)*H) s + (Z - R p b hH l s) ≤ centered p b 0 (j,(q:ℤ)*H) s' := by
  obtain ⟨a,ha⟩ := replacement_path hs hH b hl hw hhigh
  have hq : 0 < q := by omega
  have ht : 0 < (q:ℤ)*H := mul_pos (Int.natCast_pos.mpr hq) hH
  have hk : 0 ≤ K H q s := entryColumn_ge ..
  have he := ha.trans ((a.rowScore_le (weights s') p b).trans (endpoint_le_centered hu p b ht hk))
  rw [sum_R hs hH b q j,htop,show ((0,0):Site) = 0 from rfl] at he
  have hc := centered_add p b s' 0 (K H q s,(q:ℤ)*H) (j,(q:ℤ)*H)
  linarith only [he,hc]

theorem centered_mono (hs : DirectedState μ p s) (hH : 0 < H) (b : ℝ)
    (q : ℕ) (hu : ∀ v, Update v s') (hw : weights s ≤ weights s')
    (j : ℤ) (htop : ∀ i : ℤ, centered p b (i,(q:ℤ)*H) (j,(q:ℤ)*H) s =
      centered p b (i,(q:ℤ)*H) (j,(q:ℤ)*H) s') :
    centered p b 0 (j,(q:ℤ)*H) s ≤ centered p b 0 (j,(q:ℤ)*H) s' := by
  rcases q.eq_zero_or_pos with rfl | hq
  · simpa [show ((0,0):Site) = 0 from rfl] using (htop 0).le
  simpa using centered_replacement hs hH b hq hu hw j htop (R_attained_mono hs hH b hw 0)

end LPP.Record
