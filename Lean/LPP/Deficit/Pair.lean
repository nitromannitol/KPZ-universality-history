module

public import LPP.Deficit.Compare
public import LPP.Deficit.Separate
public import LPP.Deficit.Attach
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A strict mean deficit for a prescribed pair, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open Layer Priced Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R : ℝ}

/-- The cost of four attachments is bounded uniformly. Taking enough
successive copies makes the gain from the better chain exceed this cost. -/
theorem pair_deficit (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) :
    ∃ (c:ℝ) (T₀:ℤ), 0<c ∧ 0<T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T:ℤ} (hT:0<T), T₀ ≤ T → IsRecord μ p hT α B →
    ∀ {a b:Site} (h:a≤b), layer b-layer a=T →
    |((b.1:ℝ)-a.1)-fraction (ρ μ p)*T| ≤ R*width μ p hT →
      (∫ ω, K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT ∂iid μ) ≤ -c := by
  obtain ⟨L,c,T₁,hL,hc,hT₁,hs⟩ := separate hμ hp₀ hI hα hB hR
  obtain ⟨C,T₂,hC,_,ha⟩ := attachments hμ hp₀ hI hα hB hR hL
  obtain ⟨m,hm⟩ := exists_nat_gt ((16*C+2)/c)
  have hm₀ : 0 < m := Nat.cast_pos.mp (lt_trans (by positivity) hm)
  have hm₁ := (div_lt_iff₀ hc).mp hm
  have hn : (0:ℝ) < 2*((m^2:ℕ):ℝ) := by positivity
  refine ⟨1 / (2*((m^2:ℕ):ℝ)),max T₁ T₂,by positivity,lt_max_of_lt_left hT₁,?_⟩
  intro p hr T hT ht hrec a b h he hx
  have hp := hp₀.trans_le hr.1
  have hi := ha p hr hT ((le_max_right ..).trans ht) hrec h he hx
  let z := site ⌈L*(width μ p hT:ℝ)⌉ 0
  have hm₂ := mean_comparison hμ hp (costScale_pos hμ hp hT) h
    (hi 0 (.inl rfl)) (hi z (.inr rfl)) (m^2)
  have hg := chains_gap (h:=h) (d:=Shape.slope μ p) (q:=price μ p) (A:=costScale μ p hT)
    hμ hc.le (show layer z = 0 from layer_site ..)
    (hs p hr hT ((le_max_left ..).trans ht) hrec h he hx) hm₀
  rw [← neg_div,le_div_iff₀ hn]
  dsimp only [score] at hm₂
  linarith only [hm₂,hg,hm₁]

end LPP.Deficit
