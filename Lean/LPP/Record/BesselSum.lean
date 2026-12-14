module

public import LPP.Record.BesselWindow
public import LPP.Record.BesselSpaced
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Bessel lower bound from good slabs, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record

variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {P : Measure Ω} {Q : Measure Ω'} [IsProbabilityMeasure Q]
    {D : ℤ → Ω → ℝ} {Z : ℕ → ℤ → Ω → ℝ}
    {G : ℕ → Set Ω'} {K : ℕ → Ω' → ℤ} {c B : ℝ} {q W d : ℕ}

/-- Cauchy's inequality over the full rectangle of q slabs and 2M
columns. Its cardinality is exactly twice the number of translated terms
times the number of slabs. -/
theorem bessel_upper (hd : 0 < d) {M : ℕ} {J : Finset ℤ} (hj : J.card = 2*M)
    {X : Ω → ℝ} (hx : MemLp X 2 P) (hb : (∫ ω, X ω ^ 2 ∂P) ≤ M * B)
    (hz : ∀ l < q, ∀ z : ℤ, MemLp (Z l z) 2 P ∧ (∫ ω, Z l z ω ^ 2 ∂P) ≤ 1)
    (ho : ∀ l < q, ∀ k < q, ∀ z u : ℤ, l ≠ k ∨ (d:ℤ) ≤ |z-u| →
      (∫ ω, Z l z ω * Z k u ω ∂P) = 0) :
    (∑ l ∈ Finset.range q, ∑ z ∈ J, ∫ ω, X ω * Z l z ω ∂P) ^ 2 ≤
      (q:ℝ) * (2*M) * ((d:ℝ) * (M * B)) := by
  have h := sum_sq_le_count (Finset.range q ×ˢ J)
    (fun x => ∫ ω, X ω * Z x.1 x.2 ω ∂P)
  rw [Finset.sum_product,Finset.sum_product,Finset.card_product,Finset.card_range,hj] at h
  push_cast at h
  exact h.trans (mul_le_mul_of_nonneg_left
    ((bessel_spaced hd J hx hz ho).trans (mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg _)))
    (by positivity))

/-- Sum over all translations in the finite interval. The lower bound
uses no equality in law between different translated observables. -/
theorem bessel_lower (hc : 0 < c) {N : ℕ}
    (hD : ∀ i, MemLp (D i) 2 P)
    (hz : ∀ l < q, ∀ z : ℤ, MemLp (Z l z) 2 P ∧ (∫ ω, Z l z ω ^ 2 ∂P) ≤ 1)
    (hm : ∀ l < q, MeasurableSet (G l) ∧ Measurable (K l))
    (hg : (q:ℝ)/4 ≤ ∑ l ∈ Finset.range q, Q.real {s | s ∈ G l ∧ |K l s| ≤ (N:ℤ)})
    (hgain : ∀ i : ℤ, ∀ l < q, ∀ z : ℤ,
      c * Q.real {s | s ∈ G l ∧ K l s ∈ Ico (z-i) (z-i+W)} ≤
        ∫ ω, D i ω * Z l z ω ∂P) :
    let M := 2*(N+W)
    let J := Finset.Ico (-((N+W:ℕ):ℤ)) (3*((N+W:ℕ):ℤ))
    (M:ℝ) * (c * (W * ((q:ℝ)/4))) ≤
      ∑ l ∈ Finset.range q, ∑ z ∈ J,
        ∫ ω, (∑ i ∈ Finset.range M, D i ω) * Z l z ω ∂P := by
  intro M J
  let f (l : ℕ) (z : ℤ) (i : ℕ) := ∫ ω, D i ω * Z l z ω ∂P
  have hl (i) (hi : i ∈ Finset.range M) :
      c * (W * ((q:ℝ)/4)) ≤ ∑ l ∈ Finset.range q, ∑ z ∈ J, f l z i := by
    refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hg
      (Nat.cast_nonneg W)) hc.le).trans ?_
    rw [Finset.mul_sum,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro l h
    have hl := Finset.mem_range.mp h
    have hw := window_count (Q := Q) (N := N) (W := W) (Finset.mem_range.mp hi)
      (hm l hl).1 (hm l hl).2
    refine (mul_le_mul_of_nonneg_left hw hc.le).trans ?_
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun z _ => hgain i l hl z
  have h := Finset.sum_le_sum hl
  rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul,Finset.sum_comm] at h
  refine h.trans_eq (Finset.sum_congr rfl ?_)
  intro l hl'
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro z _
  have hi (i : ℕ) (_ : i ∈ Finset.range M) :
      Integrable (fun ω => D i ω * Z l z ω) P :=
    (hD i).integrable_mul (hz l (Finset.mem_range.mp hl') z).1
  simp only [Finset.sum_mul]
  exact (integral_finsetSum _ hi).symm

/-- The factor 32 accounts for the quarter of good entrances retained
in the finite cutoff and the interval of length 2M. -/
theorem bessel_sum (hq : 0 < q) (hw : 0 < W) (hd : 0 < d) (hc : 0 < c)
    (hD : ∀ i, MemLp (D i) 2 P)
    (hb : ∀ M : ℕ, 0 < M → (∫ ω, (∑ i ∈ Finset.range M, D i ω)^2 ∂P) ≤ M * B)
    (hz : ∀ l < q, ∀ z : ℤ, MemLp (Z l z) 2 P ∧ (∫ ω, Z l z ω ^ 2 ∂P) ≤ 1)
    (ho : ∀ l < q, ∀ k < q, ∀ z u : ℤ, l ≠ k ∨ (d:ℤ) ≤ |z-u| →
      (∫ ω, Z l z ω * Z k u ω ∂P) = 0)
    (hm : ∀ l < q, MeasurableSet (G l) ∧ Measurable (K l))
    (hg : (q:ℝ)/2 ≤ ∑ l ∈ Finset.range q, Q.real (G l))
    (hgain : ∀ i : ℤ, ∀ l < q, ∀ z : ℤ,
      c * Q.real {s | s ∈ G l ∧ K l s ∈ Ico (z-i) (z-i+W)} ≤
        ∫ ω, D i ω * Z l z ω ∂P) :
    (q:ℝ) * c^2 * (W:ℝ)^2 ≤ 32 * d * B := by
  obtain ⟨N,hN⟩ := good_cutoff hq K hg
  let M := 2*(N+W)
  let J := Finset.Ico (-((N+W:ℕ):ℤ)) (3*((N+W:ℕ):ℤ))
  have hM : 0 < M := by unfold M; omega
  have hJ : J.card = 2*M := by unfold J M; rw [Int.card_Ico]; omega
  have hx : MemLp (fun ω => ∑ i ∈ Finset.range M, D i ω) 2 P :=
    memLp_finsetSum (Finset.range M) (f := fun i : ℕ => D i) (fun _ _ => hD _)
  have hu := bessel_upper hd hJ hx (hb M hM) hz ho
  have hl := bessel_lower hc hD hz hm hN hgain
  have he := (pow_le_pow_left₀ (by positivity) hl 2).trans hu
  apply le_of_mul_le_mul_left _ (show 0 < (M:ℝ)^2 * q / 16 by positivity)
  calc
    _ = ((M:ℝ) * (c * (W * ((q:ℝ)/4))))^2 := by ring
    _ ≤ _ := he.trans_eq (by ring)

/-- Undo the normalization by the scale at T. The constant L bounds the
number of tube colors per unit of width. -/
theorem bessel_scale {w : ℕ} {A V C L : ℝ}
    (hw : 0 < W) (hV : 0 < V) (hc : 0 < c) (hC : 0 ≤ C)
    (hd : (d:ℝ) ≤ L * W)
    (hb : (q:ℝ) * (c * A / V)^2 * (W:ℝ)^2 ≤ 32 * d * (C * w)) :
    (q:ℝ) * W * A^2 ≤ (32 * L * C / c^2) * w * V^2 := by
  have hs := hb.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hd (by norm_num : (0:ℝ) ≤ 32)) (by positivity))
  apply le_of_mul_le_mul_left _ (show 0 < c^2 * W / V^2 by positivity)
  calc
    _ = (q:ℝ) * (c * A / V)^2 * (W:ℝ)^2 := by ring
    _ ≤ _ := hs.trans_eq (by field_simp)

end LPP.Record
