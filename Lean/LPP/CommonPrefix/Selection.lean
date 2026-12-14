module

public import LPP.CommonPrefix.Chosen
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Reading ordinary and marked choices from prefix optimizers -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes
namespace Plan
variable {p : Plan}

open ReportMarks (Data)
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

variable {α δ : Bool → Trace}

def Meet (p : Plan) (α : Bool → Trace) (x : Site) :=
  α false (layer x) = x.1 ∧ α true (layer x) = x.1 ∧
    ∀ t ∈ Ioc (layer x) p.t₃, α false t ≠ α true t

def Mark (α : Bool → Trace) (x : Site) :=
  α false (layer x) = x.1 ∧ α true (layer x) = x.1 + 1

theorem Uses.eq_future (hd : p.Uses μ o z t₀ k δ) (hu : Unique μ o z t₀)
    (hs : t₀ ≤ s) (ho : Past o s) (i : Bool) :
    EqOn (δ i) (future μ o z t₀ (if i then k else 0)) (Icc s 0) := by
  exact hu.eqOn ((hd i).1.sub hs le_rfl) (future_tight ho hs μ z _) le_rfl hs
    (by rw [future_zero,(hd i).2.1])

theorem Uses.ordinary (hd : p.Uses μ none z t₀ k δ) (hu : Unique μ none z t₀)
    (ht : t ∈ Icc t₀ 0) (i : Bool) :
    ReportMarks.station t₀ t (if i then (k:ℤ) else 0) z = δ i t :=
  (hd.eq_future hu le_rfl (by simp [Past]) i ht).symm

theorem Uses.meeting (hd : p.Uses μ none z t₀ k δ) (h : p.Ready μ none z t₀ P₀)
    (ha : p.RefPaths μ none z t₀ α) (hm : p.LastFlat μ z.2)
    (ht : p.s₁ ≤ 0) (hu : Unique μ none z t₀) (hsep : 2*p.α < p.z₀)
    (hx : x ∈ p.f.g.cell p.f.c) :
    ReportMarks.meeting t₀ k x z ↔ p.Meet α x := by
  obtain ⟨hl,hr⟩ := h.tested.size.cell_time hx
  have h₁ := h.tested.size.times
  have h₀ := h.input.before
  have hs (t : ℤ) (h' : t ∈ Icc (layer x) 0) (i : Bool) :
      ReportMarks.station t₀ t (if i then (k:ℤ) else 0) z = δ i t :=
    hd.ordinary hu ⟨by have := h'.1; omega,h'.2⟩ i
  have he (t : ℤ) (h' : t ∈ Icc (layer x) p.t₃) (i : Bool) :
      ReportMarks.station t₀ t (if i then (k:ℤ) else 0) z = α i t := by
    rw [mem_Icc] at h'
    exact (hs t ⟨h'.1,by omega⟩ i).trans (hd.follows h ha hm ht hu i ⟨by omega,h'.2⟩)
  have ha₁ := he _ ⟨le_rfl,hr⟩ false
  have ha₂ := he _ ⟨le_rfl,hr⟩ true
  simp only [Bool.false_eq_true,↓reduceIte] at ha₁ ha₂
  rw [ReportMarks.meeting,Meet,ha₁,ha₂]
  constructor
  · rintro ⟨_,_,hf,hg,hn⟩
    refine ⟨hf,hg,fun t h' => ?_⟩
    rw [mem_Ioc] at h'
    rw [← he t ⟨h'.1.le,h'.2⟩ false,← he t ⟨h'.1.le,h'.2⟩ true]
    exact hn _ ⟨h'.1,by omega⟩
  rintro ⟨hf,hg,hn⟩
  refine ⟨by omega,by omega,hf,hg,fun t h' => ?_⟩
  have hv : t ∈ Icc (layer x) 0 := ⟨h'.1.le,h'.2⟩
  by_cases hb : t ≤ p.t₃
  · have he₁ := he t ⟨h'.1.le,hb⟩ false
    have he₂ := he t ⟨h'.1.le,hb⟩ true
    simp only [Bool.false_eq_true,↓reduceIte] at he₁ he₂
    rw [he₁,he₂]
    exact hn t ⟨h'.1,hb⟩
  have he₁ := hs t hv false
  have he₂ := hs t hv true
  simp only [Bool.false_eq_true,↓reduceIte] at he₁ he₂
  rw [he₁,he₂]
  exact hd.apart h ht hu hsep t (le_of_not_ge hb) hv.2

theorem Uses.success (hd : p.Uses μ (some x) z t₀ k δ) (h : p.Ready μ (some x) z t₀ P₀)
    (ha : p.RefPaths μ (some x) z t₀ α) (hm : p.LastFlat μ z.2)
    (ht : p.s₁ ≤ 0) (hu : Unique μ (some x) z t₀)
    (hx : x ∈ p.f.g.cell p.f.c) :
    ReportMarks.success μ t₀ k x z ↔ Mark α x := by
  obtain ⟨hl,hr⟩ := h.tested.size.cell_time hx
  have h₁ := h.tested.size.times
  have h₀ := h.input.before
  have he (i : Bool) :
      ReportMarks.markedStation μ t₀ x (if i then k else 0) z = α i (layer x) := by
    have hf := hd.eq_future hu (by omega : t₀ ≤ layer x)
      (by simp [Past]) i (show layer x ∈ Icc (layer x) 0 from ⟨le_rfl,by omega⟩)
    rw [future,profile_marked] at hf
    exact hf.symm.trans (hd.follows h ha hm ht hu i ⟨by omega,hr⟩)
  have he₁ := he false
  have he₂ := he true
  simp only [Bool.false_eq_true,↓reduceIte] at he₁ he₂
  rw [ReportMarks.success,Mark,he₁,he₂]

end Plan
end LPP.CommonPrefix
