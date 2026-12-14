module

public import LPP.Slab.DeficitBoundary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Counting displacements of small mean cost, p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {b D ε L : ℝ}

/-- A cone below all the endpoint costs bounds the size of the cost band.
The additional lattice point uses the lower bound on the scale. -/
theorem mean_cone_width (hμ : ConditionB μ) (hb : (∫ t, t ∂μ) < b)
    (hH : 0 < H) {y : ℕ} {V : ℝ} (hv : 0 ≤ V)
    (hδ : |p-b| ≤ weightSpread μ)
    (hcone : ∀ z : ℕ, V + |p-b| * |(z:ℝ)-y| ≤ endpointCost μ b hH z) :
    V ≤ costScale μ b hH ∧ |p-b| * width μ b hH ≤ 5*costScale μ b hH := by
  have hmin := hcone (firstMin μ b hH)
  rw [firstMin_spec hμ hb] at hmin
  refine ⟨(le_add_of_nonneg_right (by positivity)).trans
    (hmin.trans (minCost_le_scale hμ hb hH)),?_⟩
  obtain ⟨l,u,hlu,he,hw⟩ := costBand_interval hμ hb (hm := hH) le_rfl
  have he' (z : ℕ) (hz : z ∈ Icc l u) :
      |p-b| * |(z:ℝ)-y| ≤ 2*costScale μ b hH := by
    rw [← he] at hz
    exact (le_add_of_nonneg_left hv).trans ((hcone z).trans hz)
  have hl := (mul_le_mul_of_nonneg_left (neg_le_abs ((l:ℝ)-y)) (abs_nonneg (p-b))).trans
    (he' l ⟨le_rfl,hlu⟩)
  have hu := (mul_le_mul_of_nonneg_left (le_abs_self ((u:ℝ)-y)) (abs_nonneg (p-b))).trans
    (he' u ⟨hlu,le_rfl⟩)
  rw [width,hw,Nat.cast_sub (by omega),Nat.cast_add,Nat.cast_one]
  linarith only [hl,hu,hδ.trans (costScale_lower hμ hb hH).2]

/-- Two displacements in the same shape sublevel are at distance O(DW).
Use a common contact as the reference point. -/
theorem sublevel_diameter (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {D : ℝ}, 1 ≤ D →
      ∀ {H : ℤ} (hH : 0 < H), ∀ y z : ℝ, 0 ≤ y → 0 ≤ z →
      H * deficit μ p (y/H) ≤ D * costScale μ p hH →
      H * deficit μ p (z/H) ≤ D * costScale μ p hH →
        |y-z| ≤ C * D * width μ p hH := by
  obtain ⟨C,_,h⟩ := deficit_distance hμ hp₀ hI
  refine ⟨max 1 (2*C),le_max_left ..,?_⟩
  intro p hp D hD H hH y z hy hz h₁ h₂
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ (hp₀.trans_le hp.1)
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hi (t : ℝ) (ht : 0 ≤ t)
      (hd : H * deficit μ p (t/H) ≤ D * costScale μ p hH) :
      |t-H*ρ| ≤ C*D*width μ p hH := by
    have ht' := h p hp ρ hρ hD (div_nonneg ht hH'.le) hH hd
    rw [show t-H*ρ = H*(t/H-ρ) by rw [mul_sub,mul_div_cancel₀ _ hH'.ne'],
      abs_mul, abs_of_pos hH']
    exact ht'
  have hc := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_max_right 1 (2*C)) (zero_le_one.trans hD))
    (Nat.cast_nonneg (α := ℝ) (width μ p hH))
  refine (abs_sub_le y (H*ρ) z).trans ?_
  rw [abs_sub_comm _ z]
  linarith only [hc,hi y hy h₁,hi z hz h₂]

theorem sublevel_firstMin (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hD : 1 ≤ D) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), ∀ y : ℕ,
      H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
        |(y:ℝ)-firstMin μ p hH| ≤ C * width μ p hH := by
  obtain ⟨C,hC,h⟩ := sublevel_diameter hμ hp₀ hI
  refine ⟨C*D,one_le_mul_of_one_le_of_one_le hC hD,?_⟩
  intro p hp H hH y hy
  have hp' := hp₀.trans_le hp.1
  refine h p hp hD hH _ _ (Nat.cast_nonneg _) (Nat.cast_nonneg _) hy ?_
  have hh := (cost_deficit hμ hp' hH (Int.natCast_nonneg (firstMin μ p hH))).2
  rw [Int.cast_natCast] at hh
  refine hh.trans ((firstMin_spec hμ hp' hH).le.trans ((minCost_le_scale hμ hp' hH).trans ?_))
  exact le_mul_of_one_le_left (costScale_pos hμ hp' hH).le hD

end LPP.Slab
