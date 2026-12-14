module

public import LPP.Growth.FlatShort
public import LPP.Growth.OutsideTube
public import LPP.Growth.TransferTube
public import LPP.Growth.FreeLimit
public import LPP.Growth.Incompatible
public import LPP.Growth.Iteration
import Mathlib.Tactic.Linarith

/-! # The growth threshold for the normalized width, p. 70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

namespace FlatSeq
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem free_upper {l : ℕ → ℤ} (hl : ∀ n, 0 < l n)
    (hml : ∀ᶠ n in atTop, f.m n ≤ l n ∧ l n ≤ 2*f.m n) (u : ℝ) (hu : 0 < u) :
    Tendsto (fun n => iid μ {ω | u * f.A n <
      freeScore (f.p n) (price μ (f.p n)) (hl n) ω}) atTop (𝓝 0) :=
  f.free_of_tube hμ hp₀ hl hml hu fun _ hM => f.original_tube hμ hp₀ hl hml hu hM

include f in
/-- Take only one subsequence. All connecting heights are chosen on the
original sequence, and their eventual estimates persist on that subsequence. -/
theorem contradiction : False := by
  have hml : ∀ᶠ n in atTop, f.m n ≤ f.m n ∧ f.m n ≤ 2*f.m n :=
    Eventually.of_forall fun n => ⟨le_rfl, by have := f.mpos n; omega⟩
  obtain ⟨φ,hφ,b,hb,hlim⟩ := free_limit hμ hp₀ f.hI f.hp f.mpos (f.m_top hμ hp₀)
    (f.free_upper hμ hp₀ f.mpos hml)
  apply incompatible hμ hp₀ f.hI hb (fun n => f.hp (φ n)) (fun n => f.mpos (φ n)) hlim
  intro ε hε
  obtain ⟨i,hhalf,hcost⟩ := f.earlier_short hμ hp₀ hε
  obtain ⟨c,hc,hw⟩ := f.earlier_width hμ hp₀ i
  let j := -(i:ℤ)
  have ht := hφ.tendsto_atTop
  refine ⟨f.height j ∘ φ, fun n => f.hpos j (φ n), c, hc,
    ht.eventually hhalf,ht.eventually hcost,ht.eventually hw,?_⟩
  have hml' : ∀ᶠ n in atTop,
      f.m n ≤ f.m n + f.height j n ∧ f.m n + f.height j n ≤ 2*f.m n := by
    filter_upwards [f.earlier hμ hp₀ i] with n hn
    have h₁ : f.height j n ≤ f.m n := hn.1
    have h₂ := f.hpos j n
    omega
  exact (f.free_upper hμ hp₀ (fun n => add_pos (f.mpos n) (f.hpos j n)) hml' ε hε).comp ht

end FlatSeq

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

theorem ratio_doubling (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) : RatioDoubling μ p₀ p₁ := by
  by_contra h
  obtain ⟨f⟩ := flat_seq hμ hp₀ hI h
  exact f.contradiction hμ hp₀

theorem width_power (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C β : ℝ, 0 < C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {a N : ℤ} (ha : 0 < a) (hN : 0 < N), a ≤ N →
        costScale μ p hN ≤ C * ((width μ p hN : ℝ) / width μ p ha)^β * costScale μ p ha :=
  width_power_of_doubling hμ hp₀ hI (ratio_doubling hμ hp₀ hI)

end LPP.Growth
