module

public import LPP.Ancestors.Count
import Mathlib.Tactic.Linarith

/-! # The number of changes in an ordered list of ancestors, p. 96 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail

def separated (r T i : ℤ) (k : ℕ) : Set State :=
  {s | back s (site i (r+T)) r ≠ back s (site (i+k) (r+T)) r}

theorem measurableSet_separated (r T i : ℤ) (k : ℕ) :
    MeasurableSet (separated r T i k) :=
  (measurableSet_eq_fun (measurable_back ..) (measurable_back ..)).compl

theorem changes_le (r T i : ℤ) (hT : 0 < T) (n : ℕ) (s : State) :
    (∑ j ∈ Finset.range n, (separated r T (i+j) 1).indicator (fun _ => (1:ℝ)) s) ≤
      (count (Finset.Icc i (i+n)) r T s:ℝ) := by
  let a (j : ℕ) := back s (site (i+j) (r+T)) r
  have h (j : ℕ) : layer (a j) = r := layer_back s (by rw [layer_site]; omega)
  have hm (j l : ℕ) (hj : j ≤ l) : (a j).1 ≤ (a l).1 := by
    apply back_order
    · rw [layer_site,layer_site]
    change i+(j:ℤ) ≤ i+l
    omega
  let S := (Finset.range n).filter fun j : ℕ => s ∈ separated r T (i+j) 1
  have hlt {j l : ℕ} (hj : j ∈ S) (hjl : j < l) : (a j).1 < (a l).1 := by
    have hn : a j ≠ a (j+1) := by
      have h' := (Finset.mem_filter.mp hj).2
      simpa only [separated,mem_ofPred,a,Nat.cast_succ,add_assoc,Nat.cast_zero,zero_add] using h'
    refine lt_of_lt_of_le (lt_of_le_of_ne (hm j (j+1) (by omega)) ?_)
      (hm (j+1) l hjl)
    exact fun he => hn (same_layer_eq ((h j).trans (h (j+1)).symm) he)
  have hinj : Set.InjOn a ↑S := by
    intro j hj l hl he
    rcases lt_trichotomy j l with h'|h'|h'
    · exact False.elim ((hlt hj h').ne (congrArg Prod.fst he))
    · exact h'
    · exact False.elim ((hlt hl h').ne (congrArg Prod.fst he.symm))
  have hsub : S.image a ⊆ (Finset.Icc i (i+n)).image (fun j => back s (site j (r+T)) r) := by
    intro y hy
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hy
    have hn := Finset.mem_range.mp (Finset.mem_filter.mp hj).1
    exact Finset.mem_image.mpr ⟨i+j,Finset.mem_Icc.mpr (by omega),rfl⟩
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn hinj] at hc
  simp only [Set.indicator,← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul,mul_one]
  exact Nat.cast_le.mpr hc

theorem back_shift (s : State) (r T i j : ℤ) :
    back (shift (-j,j) s) (site i (r+T)) r - (-j,j) =
      back s (site (i+j) (r+T)) r := by
  have h : -site i (r+T) + (-j,j) = -site (i+j) (r+T) := by
    ext <;> simp [site] <;> omega
  rw [back,back,layer_site,layer_site]
  rw [sub_eq_add_neg,← neg_add,ray_shift,h]

theorem separated_preimage (r T i j : ℤ) (k : ℕ) :
    shift (-j,j) ⁻¹' separated r T i k = separated r T (i+j) k := by
  ext s
  simp only [mem_preimage,separated,mem_ofPred,ne_eq]
  rw [← sub_left_inj (a := (-j,j)),back_shift,back_shift,
    show i+(k:ℤ)+j = i+j+k by omega]


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}

theorem separated_eq (hν : RecoveringLaw (iidLaw μ) ν) (r T i j : ℤ) (k : ℕ) :
    (ν : Measure State).real (separated r T (i+j) k) =
      (ν : Measure State).real (separated r T i k) := by
  rw [← separated_preimage]
  exact (hν.preserving _).measureReal_preimage (measurableSet_separated ..).nullMeasurableSet

theorem expected_changes (hν : RecoveringLaw (iidLaw μ) ν) (r T i : ℤ) (hT : 0 < T) (n : ℕ)
    (h : Integrable (fun s => (count (Finset.Icc i (i+n)) r T s:ℝ)) (ν : Measure State)) :
    n * (ν : Measure State).real (separated r T i 1) ≤
      ∫ s, (count (Finset.Icc i (i+n)) r T s:ℝ) ∂(ν : Measure State) := by
  let f (j : ℕ) := (separated r T (i+j) 1).indicator (fun _ => (1:ℝ))
  have hf (j) : Integrable (f j) (ν : Measure State) :=
    (integrable_const _).indicator (measurableSet_separated ..)
  have he (j : ℕ) : (∫ s, f j s ∂(ν : Measure State)) =
      (ν : Measure State).real (separated r T i 1) := by
    unfold f
    rw [integral_indicator_const _ (measurableSet_separated ..),
      smul_eq_mul,mul_one,separated_eq hν]
  have hi : Integrable (fun s => ∑ j ∈ Finset.range n, f j s) (ν : Measure State) :=
    integrable_finsetSum _ fun j _ => hf j
  refine le_trans ?_ (integral_mono hi h (changes_le r T i hT n))
  rw [integral_finsetSum _ (fun j _ => hf j)]
  simp only [he,Finset.sum_const,Finset.card_range,nsmul_eq_mul,le_refl]

theorem separated_le (hν : RecoveringLaw (iidLaw μ) ν) (r T i : ℤ) (k : ℕ) :
    (ν : Measure State).real (separated r T i k) ≤
      k * (ν : Measure State).real (separated r T i 1) := by
  induction k with
  | zero => simp [separated]
  | succ k ih =>
    have he : separated r T i (k+1) ⊆ separated r T i k ∪ separated r T (i+k) 1 := by
      intro s hs
      by_contra hh
      simp only [separated,mem_ofPred,mem_union,not_or,ne_eq,not_not,
        Nat.cast_succ,Nat.cast_zero,add_zero,← add_assoc] at hs hh
      exact hs (hh.1.trans hh.2)
    refine (measureReal_mono he (measure_ne_top _ _)).trans
      ((measureReal_union_le _ _).trans ?_)
    rw [separated_eq hν r T i (k:ℤ) 1,Nat.cast_succ,add_mul,one_mul]
    exact add_le_add ih le_rfl

end LPP.Ancestors
