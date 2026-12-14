module

public import LPP.TerminalRoute.Bin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The scalar half-open bin and strict assignment of the two sides -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data} {e : Bool} {a' b' : Site}

variable {L : Bool → ℤ → ℝ}

variable {ZF ZG z₀ ℓ : ℝ}

theorem bin_scalar {U V x y a b F G z δ q : ℝ}
    (hf : F = max (U+x) (V+y)) (hg : G = max (U+a) (V+b))
    (h₁ : z+δ < x-a) (h₂ : y-b < z) (hq : q = z-(x-b)) :
    (F-G ∈ Ico z (z+δ) ↔ U-V ∈ Ico q (q+δ)) ∧
      (F-G ∈ Ico z (z+δ) → V+y < F ∧ U+a < G) := by
  have hF : U+x ≤ F := (le_max_left ..).trans_eq hf.symm
  have hG : V+b ≤ G := (le_max_right ..).trans_eq hg.symm
  have he (h : F-G ∈ Ico z (z+δ)) : V+y < F ∧ U+a < G :=
    ⟨by linarith only [h.1,hG,h₂],by linarith only [h.2,hF,h₁]⟩
  refine ⟨⟨?_,?_⟩,he⟩
  · intro h
    have h₃ := (le_max_iff.mp hf.le).resolve_right (he h).1.not_ge
    have h₄ := (le_max_iff.mp hg.le).resolve_left (he h).2.not_ge
    exact ⟨by linarith only [h.1,hq,h₃,hG],by linarith only [h.2,hq,hF,h₄]⟩
  intro h
  rw [hf,hg,max_eq_left (by linarith only [h.1,hq,h₂] : V+y ≤ U+x),
    max_eq_right (by linarith only [h.2,hq,h₁] : U+a ≤ V+b)]
  exact ⟨by linarith only [h.1,hq],by linarith only [h.2,hq]⟩

theorem response_eq (p : CommonPrefix.Plan) (μ : Measure ℝ) (z : Data) (t₀ : ℤ)
    (ho : Candidate p.f.g p.f.c o) (hg : p.Sized) (ht : top p ≤ 0) (k : ℕ) :
    response μ o z t₀ k =
      Z μ o z t₀ p.f.d p.f.b (site 0 0) - Z μ o z t₀ p.f.d p.f.b (site k 0) -
        p.f.d*k := by
  simp only [BoundaryData.Z,layer_site]
  simp only [site,Int.cast_zero,Int.cast_natCast]
  have h₁ : response μ o z t₀ k = profile μ o z t₀ 0 0 - profile μ o z t₀ 0 k := by
    cases o with
    | none => rfl
    | some a =>
      have ha := ((hg.good.grid.cell_before_top (ho a rfl)).le.trans ht)
      simp only [response,profile,ite_eq_left ha,ReportMarks.markedDiff,ReportMarks.output,
        zero_sub]
  rw [h₁]
  ring

namespace Two
variable (h : Two p r μ o z z' t₀ P₀ ZF ZG k z₀ ℓ)
include h

theorem normalized_bin :
    response μ o z' t₀ k ∈ Ico z₀ (z₀+ℓ) ↔
      newHeight p μ o z' t₀ ZF 0 - newHeight p μ o z' t₀ ZG k ∈
        Ico (binStart p k ZF ZG z₀) (binStart p k ZF ZG z₀ + ℓ/p.f.A) := by
  have ha := h.left.size.early.cost
  rw [response_eq p μ z' t₀ h.left.ready.tested.candidate h.left.size.early h.left.past.le k,
    newHeight,newHeight,← sub_div,binStart,← add_div,mem_Ico,mem_Ico,
    div_le_div_iff_of_pos_right ha,div_lt_div_iff_of_pos_right ha]
  constructor <;> intro hh <;> constructor <;> linarith only [hh.1,hh.2]

theorem bin (hl : Lists p μ o z' t₀ P₀ L) :
    (response μ o z' t₀ k ∈ Ico z₀ (z₀+ℓ) ↔
      p.m μ o z' t₀ P₀ ∈ Ico (q p r z k z₀ L z'.2) (q p r z k z₀ L z'.2 + ℓ/p.f.A)) ∧
    (response μ o z' t₀ k ∈ Ico z₀ (z₀+ℓ) →
      p.U μ o z' t₀ P₀ true + V p r z z'.2 P₀ ZF 0 L true < newHeight p μ o z' t₀ ZF 0 ∧
      p.U μ o z' t₀ P₀ false + V p r z z'.2 P₀ ZG k L false < newHeight p μ o z' t₀ ZG k) := by
  have hs := h.left.size
  have hw := h.left.event
  rw [h.normalized_bin,CommonPrefix.Plan.m]
  exact bin_scalar (h.left.formula hl) (h.right.formula hl) (h.left_gap L) (h.right_gap L)
    (by rw [hs.q_eq hw z k z₀ P₀ ZF ZG L,hs.lift_eq hw])

theorem strict (hl : Lists p μ o z' t₀ P₀ L) (hb : response μ o z' t₀ k ∈ Ico z₀ (z₀+ℓ))
    {τ : Trace} (hπ : Tight μ o z' t₀ t₀ 0 π) (hf : π 0 = 0)
    (hτ : Tight μ o z' t₀ t₀ 0 τ) (hg : τ 0 = k) :
    Uses p r π (-1) ∧ Uses p r τ 1 := by
  obtain ⟨ha,hd⟩ := (h.bin hl).2 hb
  obtain ⟨e,he⟩ := h.left.route hπ hf
  obtain ⟨e',he'⟩ := h.right.route hτ hg
  constructor
  · cases e
    · exact he
    exact (ha.not_ge (h.left.upper_V hl hπ hf he)).elim
  cases e'
  · exact (hd.not_ge (h.right.upper_V hl hτ hg he')).elim
  exact he'

end Two
end LPP.TerminalRoute
