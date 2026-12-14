module

public import LPP.ReportMartingale.Ordinary

/-! # Bin restriction and copying the hidden part of a finer report -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {t₀ : ℤ} {g : Grid}
  {n k : ℕ} {c : Cell} {ℓ : ℝ} {E : Set Data} {C : ℝ≥0∞}

def inBin (t₀ : ℤ) (k : ℕ) (ℓ : ℝ) (E : Set Data) (j : ℤ) : Set Data :=
  E ∩ ordinaryDiff t₀ k ⁻¹' bin ℓ j

theorem fresh_bin (he : MeasurableSet E)
    (hs : ∀ z y : Data, Same t₀ z y → (z ∈ E ↔ y ∈ E))
    (hh : ∀ z, ∀ I : Set ℝ, MeasurableSet I →
      iid μ (resample (g.box c) z ⁻¹' (E ∩ ordinaryDiff t₀ k ⁻¹' I)) ≤ C * volume I)
    (j : ℤ) : FreshBound μ t₀ g c (C*ENNReal.ofReal ℓ) (inBin t₀ k ℓ E j) where
  measurable := he.inter ((measurableSet_bin ..).preimage (measurable_ordinaryDiff ..))
  reads r ω η h := by
    have ha : Same t₀ (r,ω) (r,η) := ⟨rfl,fun a ha _ => h a ha⟩
    simp only [inBin,mem_inter_iff,mem_preimage,hs _ _ ha,ha.ordinaryDiff]
  bound z := by
    have h := hh z _ (measurableSet_bin ℓ j)
    rw [bin,Real.volume_Ico,add_sub_cancel_left] at h
    exact h

theorem refill_of_expose {D S : Set Site} {z y : Data} (hd : D ⊆ S)
    (he : expose t₀ D z = expose t₀ D y) :
    EqOn z.2 (resample D z y.2).2 Sᶜ ∧ Same t₀ (resample D z y.2) y := by
  have hx := congrArg Prod.fst he
  refine ⟨?_,⟨hx,?_⟩⟩
  · intro a ha
    have hm : a ∉ D := fun h => ha (hd h)
    simp [resample,BlockDensity.splice,hm]
  intro a ha hb
  by_cases hm : a ∈ D
  · simp [resample,BlockDensity.splice,hm]
  have hh : a ∈ Priced.layers t₀ 0 \ D := ⟨⟨ha,hb⟩,hm⟩
  simpa [resample,expose,BlockDensity.splice,hh,hm] using congrFun (congrArg Prod.snd he) a

end LPP.ReportMartingale
