module

public import LPP.TestPieces.Join
import Mathlib.Tactic.Linarith

/-! # A finite covering by pieces suffices for concatenation -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open BlockDensity Walk

variable {μ : Measure ℝ} {o : Option Site} {ω : ArrayEnv} {X : Site → ℝ}
    {d b A b₀ B T : ℝ} {s t : ℤ}

/-- Peel off the interval containing the first counted layer. After its
last layer has been used, all remaining layers are covered by the other pieces. -/
theorem combine {ι : Type*} [DecidableEq ι] {S : Finset ι} {l r : ι → ℤ}
    {δ Z : ι → ℝ} (hT : 0 ≤ T) (hs : s ≤ t)
    (hp : ∀ i ∈ S, 0 ≤ δ i ∧ 0 ≤ Z i)
    (hc : ∀ u ∈ Ioc s t, ∃ i ∈ S, u ∈ Ioc (l i) (r i))
    (h : ∀ i ∈ S, ∀ a b' : ℤ, s ≤ a → a ≤ b' → b' ≤ t → l i ≤ a → b' ≤ r i →
      Control μ o ω X d b A b₀ B T a b' (δ i) (Z i)) :
    Control μ o ω X d b A b₀ B T s t (∑ i ∈ S, δ i) (∑ i ∈ S, Z i) := by
  induction S using Finset.strongInductionOn generalizing s with
  | _ S ih =>
    rcases hs.eq_or_lt with rfl|hs'
    · exact Control.nil _ hT (Finset.sum_nonneg fun i hi => (hp i hi).1)
        (Finset.sum_nonneg fun i hi => (hp i hi).2)
    obtain ⟨i,hi,h₁,h₂⟩ := hc (s+1) ⟨by omega,by omega⟩
    let u := min t (r i)
    have hsu : s ≤ u := by unfold u; omega
    have hut : u ≤ t := min_le_left ..
    have hh := h i hi s u le_rfl hsu hut (by omega) (min_le_right ..)
    have hrest : ∀ v ∈ Ioc u t, ∃ j ∈ S.erase i, v ∈ Ioc (l j) (r j) := by
      intro v hv
      obtain ⟨j,hj,hv'⟩ := hc v ⟨hsu.trans_lt hv.1,hv.2⟩
      have hn : j ≠ i := by
        rintro rfl
        obtain ⟨h₃,h₄⟩ := hv
        unfold u at h₃
        have h₅ := hv'.2
        omega
      exact ⟨j,Finset.mem_erase.mpr ⟨hn,hj⟩,hv'⟩
    have h' := ih (S.erase i) (Finset.erase_ssubset hi) hut
      (fun j hj => hp j (Finset.mem_of_mem_erase hj)) hrest
      (fun j hj a b' ha => h j (Finset.mem_of_mem_erase hj) a b' (hsu.trans ha))
    rw [← Finset.add_sum_erase _ δ hi,← Finset.add_sum_erase _ Z hi]
    exact hh.join h' hsu hut

end LPP.TestPieces
