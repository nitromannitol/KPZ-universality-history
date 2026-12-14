module

public import LPP.Record.Bessel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A finite window capturing the good entrance stations, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Record

variable {Ω' : Type*} [MeasurableSpace Ω'] {Q : Measure Ω'} [IsProbabilityMeasure Q]

/-- A common cutoff captures at least one quarter of the total number
of slabs in good entrances. The entrance columns may depend on all slabs. -/
theorem good_cutoff {q : ℕ} (hq : 0 < q)
    {G : ℕ → Set Ω'} (K : ℕ → Ω' → ℤ)
    (hg : (q:ℝ)/2 ≤ ∑ l ∈ Finset.range q, Q.real (G l)) :
    ∃ N : ℕ, (q:ℝ)/4 ≤
      ∑ l ∈ Finset.range q, Q.real {s | s ∈ G l ∧ |K l s| ≤ (N:ℤ)} := by
  let E (l N : ℕ) := {s | s ∈ G l ∧ |K l s| ≤ (N:ℤ)}
  have ht (l) : Tendsto (fun N => Q.real (E l N)) atTop (𝓝 (Q.real (G l))) := by
    have hm : Monotone (E l) := by
      intro n m h s hs
      exact ⟨hs.1,hs.2.trans (Int.ofNat_le.mpr h)⟩
    have he : ⋃ N, E l N = G l := by
      ext s
      rw [mem_iUnion]
      exact ⟨fun ⟨_,hs⟩ => hs.1,fun hs => ⟨|K l s|.toNat,hs,by omega⟩⟩
    have hu := tendsto_measure_iUnion_atTop (μ := Q) hm
    rw [he] at hu
    exact (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp hu
  have hq' : 0 < (q:ℝ) := Nat.cast_pos.mpr hq
  have hl : (q:ℝ)/4 < ∑ l ∈ Finset.range q, Q.real (G l) := by linarith
  obtain ⟨N,hN⟩ := ((tendsto_finsetSum (Finset.range q) (fun l _ => ht l)).eventually
    (lt_mem_nhds hl)).exists
  exact ⟨N,le_of_lt hN⟩

/-- Exactly W integer intervals contain the shifted station. All W left
endpoints are inside the chosen finite window whenever the cutoff holds. -/
theorem window_count {N W i : ℕ} (hi : i < 2 * (N+W))
    {G : Set Ω'} (hG : MeasurableSet G) {K : Ω' → ℤ} (hK : Measurable K) :
    W * Q.real {s | s ∈ G ∧ |K s| ≤ (N:ℤ)} ≤
      ∑ z ∈ Finset.Ico (-((N+W:ℕ):ℤ)) (3*((N+W:ℕ):ℤ)),
        Q.real {s | s ∈ G ∧ K s ∈ Ico (z-i) (z-i+W)} := by
  let E := {s | s ∈ G ∧ |K s| ≤ (N:ℤ)}
  let F (z : ℤ) := {s | s ∈ G ∧ K s ∈ Ico (z-i) (z-i+W)}
  let J := Finset.Ico (-((N+W:ℕ):ℤ)) (3*((N+W:ℕ):ℤ))
  have he : MeasurableSet E := hG.inter (hK (Set.to_countable {x : ℤ | |x| ≤ N}).measurableSet)
  have hf (z) : MeasurableSet (F z) := hG.inter (hK (Set.to_countable (Ico (z-i) (z-i+W))).measurableSet)
  have hl (s) : (W:ℝ) * E.indicator (fun _ => (1:ℝ)) s ≤
      ∑ z ∈ J, (F z).indicator (fun _ => (1:ℝ)) s := by
    by_cases hs : s ∈ E
    · have hs' := abs_le.mp hs.2
      let I := Finset.Ioc (K s + i - W) (K s + i)
      have hI : I ⊆ J := by
        intro z hz
        obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hz
        exact Finset.mem_Ico.mpr ⟨by omega,by omega⟩
      rw [indicator_of_mem hs,mul_one]
      refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg hI
        (f := fun z => (F z).indicator (fun _ => (1:ℝ)) s)
        (fun _ _ _ => indicator_nonneg (fun _ _ => zero_le_one) _))
      have heq : I.card = W := by
        unfold I
        rw [Int.card_Ioc]
        omega
      have hx (z) (hz : z ∈ I) : s ∈ F z := by
        obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hz
        exact ⟨hs.1,by omega,by omega⟩
      rw [Finset.sum_congr rfl (fun z hz => indicator_of_mem (hx z hz) _),
        Finset.sum_const,heq,nsmul_eq_mul,mul_one]
    · rw [indicator_of_notMem hs,mul_zero]
      exact Finset.sum_nonneg fun _ _ => indicator_nonneg (fun _ _ => zero_le_one) _
  have hfi (z) (_ : z ∈ J) : Integrable ((F z).indicator (fun _ => (1:ℝ))) Q :=
    (integrable_const _).indicator (hf z)
  have h := integral_mono (((integrable_const _).indicator he).const_mul (W:ℝ))
    (integrable_finsetSum _ hfi) hl
  have h₁ : (∫ s, E.indicator (fun _ => (1:ℝ)) s ∂Q) = Q.real E := integral_indicator_one he
  have h₂ (z) : (∫ s, (F z).indicator (fun _ => (1:ℝ)) s ∂Q) = Q.real (F z) :=
    integral_indicator_one (hf z)
  rw [integral_const_mul,h₁,integral_finsetSum _ hfi] at h
  simp_rw [h₂] at h
  exact h

end LPP.Record
