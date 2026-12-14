module

public import LPP.Record.Bessel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tubes at separated horizontal stations, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {q d : ℕ} {Z : ℕ → ℤ → Ω → ℝ}

private theorem separated_of_mod {z u : ℤ} (hzu : z ≠ u)
    (he : z % (d:ℤ) = u % d) : (d:ℤ) ≤ |z-u| := by
  have hd := Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he)
  apply Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hzu))
  rcases le_total 0 (z-u) with h|h
  · rw [abs_of_nonneg h]
    exact hd
  rw [abs_of_nonpos h]
  exact dvd_neg.mpr hd

/-- For every finite set of columns, split all tests into d orthogonal
families according to the residue class of the column. -/
theorem bessel_spaced (hd : 0 < d) (J : Finset ℤ) {X : Ω → ℝ} (hx : MemLp X 2 P)
    (hz : ∀ l < q, ∀ z : ℤ, MemLp (Z l z) 2 P ∧ (∫ ω, Z l z ω ^ 2 ∂P) ≤ 1)
    (ho : ∀ l < q, ∀ k < q, ∀ z u : ℤ, l ≠ k ∨ (d:ℤ) ≤ |z-u| →
      (∫ ω, Z l z ω * Z k u ω ∂P) = 0) :
    (∑ l ∈ Finset.range q, ∑ z ∈ J, (∫ ω, X ω * Z l z ω ∂P)^2) ≤
      (d:ℝ) * ∫ ω, X ω ^ 2 ∂P := by
  let S := Finset.range q ×ˢ J
  let r (x : ℕ × ℤ) := (x.2 % (d:ℤ)).toNat
  let f (x : ℕ × ℤ) := (∫ ω, X ω * Z x.1 x.2 ω ∂P)^2
  have hd' := Int.natCast_pos.mpr hd
  have hr (x) (_ : x ∈ S) : r x ∈ Finset.range d := by
    have hi := Int.emod_lt_of_pos x.2 hd'
    rw [Finset.mem_range]
    unfold r
    omega
  have hs : (∑ l ∈ Finset.range q, ∑ z ∈ J, (∫ ω, X ω * Z l z ω ∂P)^2) =
      ∑ x ∈ S, f x := (Finset.sum_product _ _ f).symm
  rw [hs,← Finset.sum_fiberwise_of_maps_to hr f]
  have hh (i : ℕ) : (∑ x ∈ S with r x = i, f x) ≤ ∫ ω, X ω ^ 2 ∂P := by
    refine finite_bessel (S.filter fun x => r x = i) hx (fun x : ℕ × ℤ => Z x.1 x.2) ?_ ?_
    · intro x hx
      exact hz _ (Finset.mem_range.mp (Finset.mem_product.mp
        (Finset.mem_filter.mp hx).1).1) _
    · rintro ⟨l,z⟩ hl ⟨k,u⟩ hk he
      obtain ⟨hl',hrl⟩ := Finset.mem_filter.mp hl
      obtain ⟨hk',hrk⟩ := Finset.mem_filter.mp hk
      apply ho _ (Finset.mem_range.mp (Finset.mem_product.mp hl').1) _
        (Finset.mem_range.mp (Finset.mem_product.mp hk').1)
      by_cases h : l = k
      · subst k
        right
        refine separated_of_mod (z:=z) (u:=u) (fun hzu => he (by rw [hzu])) ?_
        have hn : (z % (d:ℤ)).toNat = (u % (d:ℤ)).toNat := hrl.trans hrk.symm
        have hz' := Int.emod_nonneg z hd'.ne'
        have hu' := Int.emod_nonneg u hd'.ne'
        simpa only [Int.toNat_of_nonneg hz',Int.toNat_of_nonneg hu'] using
          congrArg (fun n : ℕ => (n:ℤ)) hn
      · exact Or.inl h
  simpa only [Finset.sum_const,Finset.card_range,nsmul_eq_mul] using
    Finset.sum_le_sum (s := Finset.range d) (fun i _ => hh i)

end LPP.Record
