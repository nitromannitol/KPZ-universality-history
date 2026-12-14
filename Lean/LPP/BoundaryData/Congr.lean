module

public import LPP.BoundaryData.Measurable

/-! # Locality of the old realization test on the sampled strip -/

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

variable {z' : Data} {g : Grid} {c : Cell} {A d b P₀ ZY B : ℝ} {Y : Site}

theorem profile_congr (μ : Measure ℝ) (h : ReportMarks.Same t₀ z z')
    (ho : Begins o t₀) (ht : t ≤ 0) :
    profile μ o z t₀ t = profile μ o z' t₀ t := by
  cases o with
  | none => exact h.row ht
  | some a =>
    simp only [profile]
    split
    · rename_i ha
      have hw := ho a rfl
      funext i
      refine (Qs_ancestor_congr ?_ ?_).1
      · exact fun n hn i _ => congrFun (h.later hw.le n (by omega)) i
      exact fun j _ => congrFun (h.markedRow μ hw (ha.trans ht)) j
    exact h.row ht

theorem Z_congr (μ : Measure ℝ) (h : ReportMarks.Same t₀ z z')
    (ho : Begins o t₀) (ht : layer p ≤ 0) (d b : ℝ) :
    Z μ o z t₀ d b p = Z μ o z' t₀ d b p := by
  rw [Z,Z,profile_congr μ h ho ht]

theorem R_same (μ : Measure ℝ) (h : ReportMarks.Same t₀ z z')
    (ht : t₀ ≤ s) (hu : t ≤ 0) (o : Option Site) (d b A P₀ ZY : ℝ) (π : Trace) :
    R μ o z d b A P₀ ZY s t π = R μ o z' d b A P₀ ZY s t π := by
  have he : Walk.arrival μ o z.2 s t π = Walk.arrival μ o z'.2 s t π := by
    refine Finset.sum_congr rfl fun j hj => ?_
    obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hj
    have h₃ := h.weights (vertex π j) (by rw [Walk.layer_vertex]; omega)
      (by rw [Walk.layer_vertex]; omega)
    cases o <;> simp only [Walk.value,h₃]
  rw [R,R,energy,energy,he]

theorem future_congr (μ : Measure ℝ) (h : ReportMarks.Same t₀ z z')
    (ho : Begins o t₀) (hl : t₀ ≤ t) (ht : t ≤ 0) (i : ℤ) :
    future μ o z t₀ i t = future μ o z' t₀ i t := by
  unfold future
  refine (Qs_ancestor_congr ?_ ?_).2
  · exact fun n hn i _ => congrFun (h.later hl n hn) i
  exact fun j _ => congrFun (profile_congr μ h ho ht) j

theorem Bounds.congr (h : Bounds μ o z t₀ g c d b A P₀ ZY B Y)
    (hs : ReportMarks.Same t₀ z z') (ho : Begins o t₀)
    (hl : t₀ ≤ g.bottom c) (hu : g.top c ≤ 0) (hy : layer Y ≤ 0) :
    Bounds μ o z' t₀ g c d b A P₀ ZY B Y := by
  constructor
  · intro p hp
    have he := h.heights p hp
    rwa [P,Z_congr μ hs ho (hp.2.1.trans hu)] at he
  · intro p hp π he
    rw [← R_same μ hs (hl.trans hp.1) hy]
    exact h.continuations p hp π he
  · intro p hp
    obtain ⟨π,hπ,hh⟩ := h.reaches p hp
    exact ⟨π,hπ,hh.trans_eq (R_same μ hs (hl.trans hp.1) hy ..)⟩
  rw [← Z_congr μ hs ho hy]
  exact h.terminal


variable {k : ℕ} {L D z₀ ℓ : ℝ}

theorem Good.congr (h : Good μ o z t₀ k g c d b A L D z₀ ℓ) (hg : g.Valid)
    (hs : ReportMarks.Same t₀ z z') (hl : t₀ ≤ g.bottom c) (hu : g.top c ≤ 0) :
    Good μ o z' t₀ k g c d b A L D z₀ ℓ := by
  have ht : t₀ ≤ g.top c := by
    have := hg.time
    unfold Grid.bottom at hl
    unfold Grid.top
    omega
  have ho := h.candidate.begins hg hl
  have hf := future_congr μ hs ho ht hu
  refine ⟨h.candidate,?_,?_,?_,?_⟩
  · rw [vertex,← hf]; exact h.first
  · rw [vertex,← hf]; exact h.last
  · rw [←hf,←hf]
    exact h.slack.congr (fun a h₁ h₂ => hs.weights a (ht.trans_lt h₁) h₂)
  obtain ⟨a,ha,he⟩ := h.common
  refine ⟨a,ha,?_⟩
  intro x hx i hi
  have h₀ : layer a ≤ 0 := by
    rw [ha]
    have := hg.time
    unfold Grid.top at hu
    unfold lower
    omega
  have hy : layer (site i 0) ≤ 0 := by simp
  rw [← Z_congr μ hs ho h₀,← Z_congr μ hs ho hy]
  exact (he x hx i hi).congr hs (hx.begins hg hl) hl hu hy

theorem good_congr (hg : g.Valid) (hl : t₀ ≤ g.bottom c) (hu : g.top c ≤ 0)
    (hs : ReportMarks.Same t₀ z z') : Good μ o z t₀ k g c d b A L D z₀ ℓ ↔
    Good μ o z' t₀ k g c d b A L D z₀ ℓ :=
  ⟨fun h => h.congr hg hs hl hu,
    fun h => h.congr hg ⟨hs.input.symm,fun a h₁ h₂ => (hs.weights a h₁ h₂).symm⟩ hl hu⟩

end LPP.BoundaryData
