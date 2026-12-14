module

public import LPP.ReportMarks.Realize

/-! # First ordinary meeting on the sampled layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportMarks
open Profile BlockDensity Layer Stationary
open SeparationLaw (Source point layer_point)

variable {t₀ : ℤ} {σ : State} {z : Data}

theorem Represents.meeting_iff (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (k : ℕ) (o : Source) (ho : t₀ ≤ -(o.1:ℤ)) :
    meeting t₀ k (point o) z ↔ SeparationLaw.meeting k o σ := by
  have ht : -(o.1:ℤ) ≤ 0 := by omega
  constructor
  · intro hm
    unfold meeting at hm
    rw [layer_point] at hm
    obtain ⟨_,_,hl,hr,he⟩ := hm
    have h₁ : back σ (site 0 0) (-(o.1:ℤ)) = point o := by
      rw [hz.back_eq hs ho ht,hl]
      rfl
    have h₂ : back σ (site k 0) (-(o.1:ℤ)) = point o := by
      rw [hz.back_eq hs ho ht,hr]
      rfl
    have hle : Ancestors.τ 0 0 k σ ≤ (o.1:ℕ∞) := by
      rw [← not_lt,Ancestors.gt_iff,zero_add,zero_sub,h₁,h₂]
      exact not_not.mpr rfl
    obtain ⟨o',h',hle'⟩ := SeparationLaw.exists_meeting hle
    have heq : o'.1 = o.1 := by
      by_contra hh
      have ha : -(o'.1:ℤ) ∈ Ioc (-(o.1:ℤ)) 0 := ⟨by omega,by omega⟩
      have hb : t₀ ≤ -(o'.1:ℤ) := by omega
      have hboth := h'.2.trans h'.right.symm
      rw [hz.back_eq hs hb ha.2,hz.back_eq hs hb ha.2] at hboth
      exact he _ ha (congrArg Prod.fst hboth)
    exact ⟨by rw [h'.1,heq],h₁⟩

  · intro hm
    rw [meeting,layer_point]
    have h₁ := hm.2
    have h₂ := hm.right
    rw [hz.back_eq hs ho ht] at h₁ h₂
    refine ⟨ho,ht,congrArg Prod.fst h₁,congrArg Prod.fst h₂,?_⟩
    intro t ha he
    have h₃ := hm.earlier (show (-t).toNat < o.1 from by
      have := ha.1
      have := ha.2
      omega)
    have h₄ := ho.trans ha.1.le
    have h₅ := ha.2
    rw [show -(↑(-t).toNat:ℤ) = t by omega,hz.back_eq hs h₄ h₅,hz.back_eq hs h₄ h₅,he] at h₃
    exact h₃ rfl

end LPP.ReportMarks

