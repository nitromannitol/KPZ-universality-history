module

public import LPP.StrictCut.Boxes
public import LPP.ReportMarks.Meeting
public import LPP.ReportMarks.Option

/-! # Reading the comparison and the selected stations from report data -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open ReportMarks (Represents Data rows markedRow ordinaryDiff markedDiff)

/-- The continuation difference only uses the output-side rows of the cut. -/
def dataΔ (t : ℤ) (k : ℕ) (l : ℤ) (d : Data) : ℝ :=
  routeWeight (rows t d) (-t).toNat 0 l - routeWeight (rows t d) (-t).toNat k l

/-- Marked ancestor at an intermediate time strictly above the mark. -/
def markedPick (μ : Measure ℝ) (t₀ t : ℤ) (a : Site) (i : ℤ) (d : Data) :=
  ancestor (rows t d) (-t).toNat
    (Qs (rows (layer a) d) (t-layer a).toNat (markedRow μ t₀ a d)) i

structure DataSlack (t : ℤ) (k : ℕ) (l r : ℤ) (z ℓ : ℝ) (d : Data) : Prop where
  distinct : l < r
  feasible : Feasible (-t).toNat k l r
  left : z + ℓ < dataΔ t k l d
  right : dataΔ t k r d < z

variable {μ : Measure ℝ} {s k : ℕ} {σ : State} {o : Source} {d d' : Data}
    {t₀ t : ℤ} {z ℓ : ℝ}

theorem dataΔ_eq (hd : Represents t₀ σ d) (ht : t₀ ≤ t) (hu : t ≤ 0) (k : ℕ) (l : ℤ) :
    dataΔ t k l d = Δ (-t).toNat k l σ := by
  have he : rows t d = later (-t).toNat σ := by
    funext n
    rw [hd.rows_eq ht,later,show -((-t).toNat:ℤ) = t by omega]
  rw [dataΔ,he]
  rfl

theorem ordinaryPick_eq (hd : Represents t₀ σ d) (hs : ∀ x, Update x σ)
    (ht : t₀ ≤ t) (hu : t ≤ 0) (μ : Measure ℝ) (i : ℤ) :
    ReportMarks.station t₀ t i d = pick μ (-t).toNat none i σ := by
  have he := back_pick hs μ (-t).toNat i
  rw [show -((-t).toNat:ℤ) = t by omega,hd.back_eq hs ht hu] at he
  exact congrArg Prod.fst he

theorem markedPick_eq (hd : Represents t₀ σ d) (hs : ∀ x, Update x σ)
    (ho : t₀ < -(o.1:ℤ)) (ht : -(o.1:ℤ) < t) (hu : t ≤ 0)
    (μ : Measure ℝ) (i : ℤ) :
    markedPick μ t₀ t (point o) i d = pick μ (-t).toNat (some o) i σ := by
  have he : rows t d = later (-t).toNat σ := by
    funext n
    rw [hd.rows_eq (ho.trans ht).le,later,show -((-t).toNat:ℤ) = t by omega]
  rw [markedPick,he,hd.rows_later ho,hd.markedRow_eq hs μ ho,Qs_add_const,
    ancestor_add_const,layer_point,show (t - -(o.1:ℤ)).toNat = o.1-(-t).toNat by omega,
    pick,cut_some (by omega : (-t).toNat < o.1)]
  rfl

theorem Strict.ordinarySlack (h : Strict μ k (-t).toNat none ℓ σ)
    (hd : Represents t₀ σ d) (hs : ∀ x, Update x σ) (ht : t₀ ≤ t) (hu : t ≤ 0)
    (hz : ordinaryDiff t₀ k d ∈ Ico z (z+ℓ)) :
    DataSlack t k (ReportMarks.station t₀ t 0 d) (ReportMarks.station t₀ t k d) z ℓ d := by
  rw [hd.ordinaryDiff_eq hs (ht.trans hu)] at hz
  have hh := h.bin hz
  rw [ordinaryPick_eq hd hs ht hu μ,ordinaryPick_eq hd hs ht hu μ]
  exact ⟨h.distinct,h.feasible,by rw [dataΔ_eq hd ht hu]; exact hh.1,
    by rw [dataΔ_eq hd ht hu]; exact hh.2⟩

theorem Strict.markedSlack (h : Strict μ k (-t).toNat (some o) ℓ σ)
    (hd : Represents t₀ σ d) (hs : ∀ x, Update x σ) (ho : t₀ < -(o.1:ℤ))
    (ht : -(o.1:ℤ) < t) (hu : t ≤ 0)
    (hz : markedDiff μ t₀ k (point o) d ∈ Ico z (z+ℓ)) :
    DataSlack t k (markedPick μ t₀ t (point o) 0 d)
      (markedPick μ t₀ t (point o) k d) z ℓ d := by
  rw [hd.markedDiff_eq hs μ k ho] at hz
  have hh := h.bin hz
  rw [markedPick_eq hd hs ho ht hu,markedPick_eq hd hs ho ht hu]
  exact ⟨h.distinct,h.feasible,by rw [dataΔ_eq hd (ho.trans ht).le hu]; exact hh.1,
    by rw [dataΔ_eq hd (ho.trans ht).le hu]; exact hh.2⟩

end LPP.StrictCut
