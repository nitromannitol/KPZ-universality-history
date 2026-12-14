module

public import LPP.Walk.Connect
public import LPP.Walk.Turn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Short intervals for arbitrary options, p. 117 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

variable {μ : Measure ℝ} {ω : ArrayEnv} {v c W d b A D B : ℝ}
    {s t u i : ℤ} {π τ : Trace} {o : Option Site} {X : Site → ℝ} {a : Site}

/-- The two ordinary calls use the same fixed environment. The second
can start at a random location chosen by the first one. -/
theorem small_option (o : Option Site) (hst : s ≤ t) (hD : 0 ≤ D)
    (ha : layer a = s ∨ layer a = t) (hx : |X a| ≤ B)
    (h : ∀ i j : ℤ, s ≤ i → i ≤ j → j ≤ t → ∀ p : Site, (layer p = i ∨ layer p = j) →
      |X p| ≤ B+(D+D) → Small μ none ω X d b A i j p D)
    (hu : ∀ u i : ℤ, s ≤ u → u+1 ≤ t → Connect μ o ω X d b A u (u+1) (fun _ => i) D) :
    Small μ o ω X d b A s t a (3*D) := by
  have hx' : |X a| ≤ B+(D+D) := by linarith
  rcases clean_or_split o s t with hc | ⟨r,hl,hr,h₁,h₂⟩
  · obtain ⟨π,hπ,hp⟩ := (h s t le_rfl hst le_rfl a ha hx').clean hc
    exact (hπ.small hp).mono (by linarith)
  rcases ha with ha|ha
  · obtain ⟨π,hπ,hp⟩ := (h s r le_rfl hl (by omega) a (Or.inl ha) hx').clean h₁
    let H := spliceAt r π (fun _ => π r)
    have hm : Connect μ o ω X d b A s (r+1) H (D+D) :=
      hπ.append (hu r (π r) hl hr) hl (by omega) rfl
    have hh : H (layer a) = a.1 := (left π _ (ha.trans_le hl)).trans hp
    have hy := hm.radius (i:=r+1) ⟨by omega,le_rfl⟩ ⟨by omega,by omega⟩ hh
    obtain ⟨τ,hτ,ht⟩ := (h (r+1) t (by omega) hr le_rfl (vertex H (r+1))
      (Or.inl (layer_vertex ..)) (hy.trans (by linarith))).clean h₂
    rw [layer_vertex,fst_vertex] at ht
    rw [show 3*D = D+D+D by ring]
    exact (hm.append hτ (by omega) hr ht.symm).small ((left H _ (by omega)).trans hh)
  obtain ⟨π,hπ,hp⟩ := (h (r+1) t (by omega) hr le_rfl a (Or.inr ha) hx').clean h₂
  let H := spliceAt (r+1) (fun _ => π (r+1)) π
  have hm : Connect μ o ω X d b A r t H (D+D) :=
    (hu r (π (r+1)) hl hr).append hπ (by omega) hr rfl
  have hh : H (layer a) = a.1 := by
    unfold H
    rw [right (π:=fun _ => π (r+1)) (τ:=π) rfl (hr.trans_eq ha.symm)]
    exact hp
  have hy := hm.radius (i:=r) ⟨le_rfl,by omega⟩ ⟨by omega,by omega⟩ hh
  obtain ⟨τ,hτ,ht⟩ := (h s r le_rfl hl (by omega) (vertex H r)
    (Or.inr (layer_vertex ..)) (hy.trans (by linarith))).clean h₁
  rw [layer_vertex,fst_vertex] at ht
  rw [show 3*D = D+(D+D) by ring]
  exact (hτ.append hm hl (by omega) ht).small ((right ht (by omega)).trans hh)

end LPP.Walk
