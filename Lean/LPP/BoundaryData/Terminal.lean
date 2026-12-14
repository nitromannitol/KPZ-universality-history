module

public import LPP.BoundaryData.Selected
public import LPP.SeparationLaw.Control
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing option heights only at the two terminals, p. 120 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable [IsProbabilityMeasure μ] {σ : State} {g : Grid} {c : Cell}
    {n k : ℕ} {d b Y B A : ℝ} {i : ℤ}

theorem terminal_error (hd : ReportMarks.Represents t₀ σ z)
    (hs : ∀ x, Update x σ) (hw : ∀ a, weights σ a ∈ Icc (0:ℝ) 1)
    {O : Source} (ht : t₀ < -(O.1:ℤ)) (hc : RowControl O.1 i B σ)
    (d b : ℝ) :
    |Z μ (some (point O)) z t₀ d b (site i 0)-Z μ none z t₀ d b (site i 0)| ≤ 1+B := by
  have he := abs_Qs_sub_le_of_cone (later O.1 σ) O.1 i
    (replacement_error μ hw (o := O) hc)
  rw [initial_output hs] at he
  have hu : profile μ (some (point O)) z t₀ 0 =
      ReportMarks.output μ t₀ (point O) z := by
    rw [profile,ite_eq_left (by rw [layer_point]; omega),zero_sub]
    rfl
  rw [Z,Z,layer_site,hu,hd.output_eq hs μ ht,profile,hd.row_eq hs (by omega : t₀ ≤ 0),
    sub_sub_sub_cancel_right,sub_sub_sub_cancel_right]
  change |output μ O σ i + (H (-(O.1:ℤ)-1) σ 0 - H t₀ σ 0) -
    (H 0 σ i - H t₀ σ 0)| ≤ _
  rw [show output μ O σ i + (H (-(O.1:ℤ)-1) σ 0 - H t₀ σ 0) -
    (H 0 σ i - H t₀ σ 0) = output μ O σ i - (H 0 σ i-H (-(O.1:ℤ)-1) σ 0) by ring]
  exact he

theorem terminal_to_ordinary (hd : ReportMarks.Represents t₀ σ z)
    (hs : ∀ x, Update x σ) (hw : ∀ a, weights σ a ∈ Icc (0:ℝ) 1)
    (hg : g.Valid) (ht : Span g c t₀ n)
    (hy : -(g.bottom c:ℝ) ≤ Y) (hB : 0 ≤ B) (hc : Controlled k Y B σ)
    (ho : Candidate g c o) (hi : i = 0 ∨ i = k) (d b : ℝ) :
    |Z μ o z t₀ d b (site i 0)-Z μ none z t₀ d b (site i 0)| ≤ 1+B := by
  cases o with
  | none => rw [sub_self,abs_zero]; linarith
  | some a =>
    have ha := ho a rfl
    obtain ⟨h₁,h₂,h₃⟩ := cell_time hg ht ha
    let O : Source := ((-layer a).toNat,a.1)
    have he : -(O.1:ℤ) = layer a := by dsimp [O]; omega
    have he' : point O = a := by
      rw [point,he]
      exact site_layer a
    have hl : (O.1:ℝ) ≤ Y := by
      refine le_trans ?_ hy
      have := hg.cell_after_bottom ha
      exact_mod_cast (by omega : (O.1:ℤ) ≤ -g.bottom c)
    rw [← he']
    refine terminal_error hd hs hw (by omega) ?_ d b
    rcases hi with rfl|rfl
    · exact (hc _ hl).1
    exact (hc _ hl).2

theorem terminal_bound (hd : ReportMarks.Represents t₀ σ z)
    (hs : ∀ x, Update x σ) (hw : ∀ a, weights σ a ∈ Icc (0:ℝ) 1)
    (hg : g.Valid) (ht : Span g c t₀ n)
    (hy : -(g.bottom c:ℝ) ≤ Y) (hB : 0 ≤ B) (hc : Controlled k Y B σ)
    (hA : 2*(1+B) ≤ A)
    {sel : Option Site} (hsel : Candidate g c sel) (ho : Candidate g c o)
    (hi : i = 0 ∨ i = k) (d b : ℝ) :
    |Z μ o z t₀ d b (site i 0)-Z μ sel z t₀ d b (site i 0)| ≤ A := by
  have he {x : Option Site} (h : Candidate g c x) :=
    terminal_to_ordinary (μ := μ) hd hs hw hg ht hy hB hc h hi d b
  exact (abs_sub_le _ (Z μ none z t₀ d b (site i 0)) _).trans
    ((add_le_add (he ho) ((abs_sub_comm ..).trans_le (he hsel))).trans
      ((two_mul _).symm.trans_le hA))

end LPP.BoundaryData
