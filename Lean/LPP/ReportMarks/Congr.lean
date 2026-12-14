module

public import LPP.ReportMarks.Basic
public import LPP.Profile.AncestorComposition

/-! # The observations depend only on the input and the sampled strip -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportMarks
open Profile BlockDensity

variable {t₀ t i : ℤ} {k : ℕ} {o o' : Site} {z z' : Data}

theorem meeting.unique (h : meeting t₀ k o z) (h' : meeting t₀ k o' z) : o = o' := by
  obtain ⟨_,ht,hl,hr,he⟩ := h
  obtain ⟨_,ht',hl',hr',he'⟩ := h'
  have htime : layer o = layer o' := by
    rcases lt_trichotomy (layer o) (layer o') with h|h|h
    · exact (he _ ⟨h,ht'⟩ (hl'.trans hr'.symm)).elim
    · exact h
    · exact (he' _ ⟨h,ht⟩ (hl.trans hr.symm)).elim
  rw [htime,hl'] at hl
  exact (site_layer o).symm.trans (by rw [htime,← hl,site_layer])

structure Same (t₀ : ℤ) (z z' : Data) : Prop where
  input : z.1 = z'.1
  weights : ∀ a, t₀ < layer a → layer a ≤ 0 → z.2 a = z'.2 a

namespace Same

theorem row (h : Same t₀ z z') (ht : t ≤ 0) :
    ReportMarks.row t₀ t z = ReportMarks.row t₀ t z' := by
  funext i
  exact (Qs_ancestor_congr (fun n hn a _ => h.weights (site a (t₀+n+1))
    (by rw [layer_site]; omega) (by rw [layer_site]; omega)) (fun j _ => congrFun h.input j)
    (s := (t-t₀).toNat) (i := i)).1

theorem later (h : Same t₀ z z') (ht : t₀ ≤ t) (n : ℕ) (hn : n < (-t).toNat) :
    rows t z n = rows t z' n := by
  funext j
  apply h.weights <;> rw [layer_site] <;> omega


theorem station (h : Same t₀ z z') (ht : t₀ ≤ t) (ht' : t ≤ 0) (j : ℤ) :
    ReportMarks.station t₀ t j z = ReportMarks.station t₀ t j z' := by
  unfold ReportMarks.station
  refine (Qs_ancestor_congr ?_ ?_).2
  · exact fun n hn a _ => congrFun (h.later ht n hn) a
  · exact fun a _ => congrFun (h.row ht') a

theorem meeting (h : Same t₀ z z') (m : ℕ) (a : Site) :
    ReportMarks.meeting t₀ m a z ↔ ReportMarks.meeting t₀ m a z' := by
  unfold ReportMarks.meeting
  refine and_congr_right fun h₁ => and_congr_right fun h₂ => ?_
  rw [h.station h₁ h₂,h.station h₁ h₂]
  refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun u =>
    forall_congr' fun hu => ?_
  rw [h.station (h₁.trans hu.1.le) hu.2,h.station (h₁.trans hu.1.le) hu.2]

theorem ordinaryDiff (h : Same t₀ z z') (m : ℕ) :
    ReportMarks.ordinaryDiff t₀ m z = ReportMarks.ordinaryDiff t₀ m z' := by
  rw [ReportMarks.ordinaryDiff,ReportMarks.ordinaryDiff,h.row le_rfl]

variable (μ : Measure ℝ)

theorem marks (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0) :
    ReportMarks.marks μ o z = ReportMarks.marks μ o z' := by
  rw [ReportMarks.marks,ReportMarks.marks,h.weights _ ho hu,
    h.weights (right o) (by rwa [layer_right]) (by rwa [layer_right])]

theorem markedRow (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0) :
    ReportMarks.markedRow μ t₀ o z = ReportMarks.markedRow μ t₀ o z' := by
  have hr : (fun i => z.2 (site i (layer o))) = (fun i => z'.2 (site i (layer o))) := by
    funext i
    exact h.weights _ (by rwa [layer_site]) (by rwa [layer_site])
  rw [ReportMarks.markedRow,ReportMarks.markedRow,h.row (t := layer o-1) (by omega),hr,h.marks μ ho hu]


theorem markedStation (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0)
    (j : ℤ) : ReportMarks.markedStation μ t₀ o j z = ReportMarks.markedStation μ t₀ o j z' := by
  unfold ReportMarks.markedStation
  refine (Qs_ancestor_congr ?_ ?_).2
  · exact fun n hn a _ => congrFun (h.later ho.le n hn) a
  · exact fun a _ => congrFun (h.markedRow μ ho hu) a

theorem success (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0)
    (m : ℕ) : ReportMarks.success μ t₀ m o z ↔ ReportMarks.success μ t₀ m o z' := by
  rw [ReportMarks.success,ReportMarks.success,h.markedStation μ ho hu,h.markedStation μ ho hu]

theorem output (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0) :
    ReportMarks.output μ t₀ o z = ReportMarks.output μ t₀ o z' := by
  funext i
  unfold ReportMarks.output
  refine (Qs_ancestor_congr ?_ ?_).1
  · exact fun n hn a _ => congrFun (h.later ho.le n hn) a
  · exact fun a _ => congrFun (h.markedRow μ ho hu) a

theorem markedDiff (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0)
    (m : ℕ) : ReportMarks.markedDiff μ t₀ m o z = ReportMarks.markedDiff μ t₀ m o z' := by
  rw [ReportMarks.markedDiff,ReportMarks.markedDiff,h.output μ ho hu]

variable [IsProbabilityMeasure μ]

theorem weight (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0) :
    ReportMarks.weight μ o z = ReportMarks.weight μ o z' := by
  rw [ReportMarks.weight,ReportMarks.weight,h.marks μ ho hu]

theorem sourcePayoff (h : Same t₀ z z') (ho : t₀ < layer o) (hu : layer o ≤ 0)
    (m : ℕ) (E : Set ℝ) :
    ReportMarks.sourcePayoff μ t₀ m o E z = ReportMarks.sourcePayoff μ t₀ m o E z' := by
  classical
  simp only [ReportMarks.sourcePayoff,indicator_apply,mem_ofPred_eq,h.success μ ho hu,
    h.markedDiff μ ho hu,h.weight μ ho hu]

end Same
end LPP.ReportMarks

