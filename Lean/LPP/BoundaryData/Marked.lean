module

public import LPP.BoundaryData.Backward
import Mathlib.Tactic.Linarith

/-! # Attainment through the common marked parent, pp. 119–120 -/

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

variable {σ : State} {O : Source}

theorem shared_parent (hd : ReportMarks.Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (ht : t₀ < layer (point O)) (μ : Measure ℝ) :
    let h := profile μ (some (point O)) z t₀ (layer (point O)-1)
    h (parentStation O σ) = base h (O.2+1) := by
  have ho : Begins (some (point O)) (layer (point O)-1) := by
    rintro b he
    rw [← Option.some.inj he]
    omega
  dsimp only
  rw [profile_before ho,hd.row_eq hs (by omega),base,layer_point]
  have he := parent_base O σ
  simp only [base,pinned,pin,max_sub_sub_right,sub_left_inj] at he
  dsimp only
  rw [max_sub_sub_right,he]

theorem mark_step (hd : ReportMarks.Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (ht : t₀ < layer (point O)) (hπ : π (layer (point O)-1) = parentStation O σ)
    (hi : π (layer (point O)) = O.2 ∨ π (layer (point O)) = O.2+1) :
    Tight μ (some (point O)) z t₀ (layer (point O)-1) (layer (point O)) π := by
  have hp : Walk.parent (some (point O)) (layer (point O)) (π (layer (point O))) =
      O.2+1 := by
    rw [Walk.parent,show (point O).1 = O.2 from rfl]
    split <;> omega
  constructor <;> intro t hu <;> rw [mem_Ioc] at hu <;>
    have he : t = layer (point O) := by omega
  · rw [he,Walk.Allowed,hp,hπ,add_sub_cancel_right]
    exact parent_cases O σ
  rw [he,vertex,optimal μ (some (point O)) z ht,hp,hπ,shared_parent hd hs ht]

theorem to_child (hd : ReportMarks.Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (hl : t₀ ≤ s) (hu : s ≤ layer (parent O σ)) (ha : a = point O ∨ a = child O) :
    ∃ π, Connects (some (point O)) (back σ (parent O σ) s) a π ∧
      Tight μ (some (point O)) z t₀ s (layer a) π := by
  have he : layer a = layer (point O) := by rcases ha with rfl|rfl <;> simp
  have ht : layer (parent O σ) = layer (point O)-1 := by simp
  have h₀ : Begins (some (point O)) (layer (parent O σ)) := by
    intro b h
    rw [← Option.some.inj h,ht]
    omega
  obtain ⟨π,hπ,h⟩ := back_optimal (μ := μ) hd hs hl hu h₀
  let τ : Trace := fun t => if t ≤ layer (parent O σ) then parentStation O σ else a.1
  have h₁ : π (layer (parent O σ)) = τ (layer (parent O σ)) := by
    rw [hπ.last]
    simp [τ,parent,site]
  have h₂ : τ (layer (point O)) = a.1 := by
    exact ite_eq_right (by omega)
  have ht' : Tight μ (some (point O)) z t₀ (layer (parent O σ)) (layer a) τ := by
    rw [ht,he]
    apply mark_step hd hs (by omega)
    · rw [← ht,← h₁,hπ.last]
      rfl
    rw [h₂]
    rcases ha with rfl|rfl
    · exact .inl rfl
    exact .inr rfl
  have hj := h.splice ht' h₁
  refine ⟨_,⟨hπ.time.trans (by omega),?_,?_,?_⟩,hj⟩
  · rw [layer_back σ hu]
    exact hj.1
  · rw [Walk.left π τ hπ.time,hπ.first]
  rw [Walk.right h₁ (by omega : layer (parent O σ) ≤ layer a),he,h₂]

end LPP.BoundaryData
