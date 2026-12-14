module

public import LPP.BoundaryData.Geodesic
import Mathlib.Tactic.Linarith

/-! # A common optimal prefix on the lower auxiliary cut -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Deviation
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable {σ : State} {g : Grid} {c : Cell} {r n : ℕ} {B : ℝ}

theorem Tight.before (h : Tight μ none z t₀ s t π) (ho : Begins o t) :
    Tight μ o z t₀ s t π := by
  cases o with
  | none => exact h
  | some a =>
    have h₀ := ho a rfl
    constructor <;> intro i hi <;> obtain ⟨hl,hr⟩ := hi
    · have hv := h.1 i ⟨hl,hr⟩
      simp only [Walk.Allowed,Walk.parent] at hv ⊢
      rw [ite_eq_right (by omega)]
      exact hv
    have he (j : ℤ) (hj : j ≤ t) : Begins (some a) j := by
      intro p hp
      rw [← Option.some.inj hp]
      omega
    have hn : ¬(vertex π i = a ∨ vertex π i = ReportMarks.right a) := by
      rintro (h'|h') <;> apply_fun layer at h'
      · rw [Walk.layer_vertex] at h'; omega
      rw [Walk.layer_vertex,ReportMarks.layer_right] at h'
      omega
    rw [profile_before (he i hr),profile_before (he (i-1) (by omega)),Walk.value,ite_eq_right hn]
    exact h.2 i ⟨hl,hr⟩

theorem back_optimal (hd : ReportMarks.Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (ht : t₀ ≤ s) (ha : s ≤ layer a) (ho : Begins o (layer a)) :
    ∃ π, Connects o (back σ a s) a π ∧ Tight μ o z t₀ s (layer a) π := by
  obtain ⟨γ,hγ,_⟩ := Ancestors.back_path hs a s ha
  have ht' : t₀ ≤ layer (back σ a s) := by rwa [layer_back σ ha]
  have he : Tight μ none z t₀ (layer (back σ a s)) (layer a) (station γ) := by
    rw [tight_iff ht' (layer_mono γ.le) (Walk.station_valid γ),
      station_arrival hd (by simp [Past]) ht',hγ,station_first γ le_rfl,station_last γ le_rfl]
    rw [profile,profile,hd.row_eq hs ht',hd.row_eq hs (ht.trans ha)]
    have hf (x : Site) : H (layer x) σ x.1 = increment σ (-x) 0 := by
      rw [H,site_layer]
    dsimp only
    rw [hf,hf]
    unfold increment
    ring
  have hh := he.before ho
  refine ⟨station γ,⟨layer_mono γ.le,hh.1,station_first _ le_rfl,station_last _ le_rfl⟩,?_⟩
  rwa [layer_back σ ha] at hh

theorem back_position (hs : ∀ x, Update x σ) (hg : g.Valid) (hT : g.T = (2:ℤ)^r)
    (hu : Nearby g c a) (hn : 8*g.T ≤ n)
    (hx : Position g.v (B*(g.W:ℝ)) r σ (before σ a n) a (-1) (layer a) a.1) :
    |g.X c (back σ a (lower g c))| ≤ radius g B := by
  have h₁ := abs_le.mp hu.1
  unfold Grid.s at h₁
  have h₂ := hg.time
  have h₃ : layer a-n ≤ lower g c := by unfold lower; omega
  have h₄ : lower g c ≤ layer a := by unfold lower; omega
  obtain ⟨π,hπ,he⟩ := Ancestors.back_path hs a (layer a-n) (by omega)
  have hg' : π.IsGeodesic (halfTurn 0 (weights σ)) := by
    rw [Path.isGeodesic_iff_arrival]
    exact le_antisymm (π.arrival_le _)
      (by rw [hπ,arrival_halfTurn]; exact passage_le_increment hs _)
  have hv := visits_station π (by rw [layer_back σ (by omega)]; exact h₃) h₄
  have hw := he _ hv
  rw [layer_site] at hw
  rw [hw] at hv
  refine visited_position hg hT hu (by norm_num : |(-1:ℤ)| = 1) hx hg' hv
    (j := (layer a-lower g c).toNat) (by unfold lower; omega) ?_
  rw [layer_back σ h₄,neg_one_mul]
  omega

end LPP.BoundaryData
