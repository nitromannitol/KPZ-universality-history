module

public import LPP.Slab.RowsSigned
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Summing the jumps to higher classes, p. 73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab


variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsFiniteMeasure P]

/-- A jump from class j may land at any class strictly above j. The
geometric envelope loses only half its mass on summing over all targets. -/
theorem measure_later {j : ℕ} {M : ℝ} (hM : 0 ≤ M) (E : ℕ → Set Ω)
    (hE : ∀ k, P.real (E k) ≤ M / 3^(j+1+k)) :
    P.real (⋃ k, E k) ≤ (M / 2) / 3^j := by
  have hs := (hasSum_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1/3)
    (by norm_num : (1:ℝ)/3 < 1)).mul_left (M / 3^(j+1))
  have he : M/2/3^j = ∑' k : ℕ, (M/3^(j+1)) * ((1:ℝ)/3)^k := by
    rw [hs.tsum_eq,pow_succ]
    field_simp
    ring
  apply (ENNReal.ofReal_le_ofReal_iff (by positivity : 0 ≤ M/2/3^j)).mp
  rw [ofReal_measureReal,he,ENNReal.ofReal_tsum_of_nonneg (fun k => by positivity) hs.summable]
  refine (measure_iUnion_le _).trans (tsum_le_tsum fun k => ?_)
  rw [← ofReal_measureReal (μ := P) (s := E k)]
  apply ENNReal.ofReal_le_ofReal
  refine (hE k).trans_eq ?_
  rw [pow_add,div_pow,one_pow]
  ring

/-- Take the supremum of 3^j times the class probabilities. Its finiteness
follows from the coarse sixth-moment bound. This argument does not condition
on earlier steps and does not require independence of their failures. -/
theorem iterate_classes {E : ℕ → Set Ω} {a : ℝ}
    (hbound : BddAbove (range fun j : ℕ => (3:ℝ)^j * P.real (E j)))
    (hstep : ∀ j : ℕ, ∃ G : ℕ → Set Ω,
      P.real (E j \ ⋃ k, G k) ≤ a / 3^j ∧
      ∀ k, P.real (G k) ≤ P.real (E (j+1+k))) :
    P.real (E 0) ≤ 2*a := by
  let M := ⨆ j : ℕ, (3:ℝ)^j * P.real (E j)
  have h (j : ℕ) : (3:ℝ)^j * P.real (E j) ≤ M := le_ciSup hbound j
  have h₀ : P.real (E 0) ≤ M := by simpa using h 0
  have hM := measureReal_nonneg.trans h₀
  have hle : M ≤ a + M / 2 := by
    apply ciSup_le
    intro j
    obtain ⟨G,hg,he⟩ := hstep j
    have hh := measure_later (P := P) (j := j) hM G fun k =>
      (he k).trans ((le_div_iff₀' (by positivity)).mpr (h _))
    rw [← le_div_iff₀' (by positivity),add_div]
    have he' : E j ⊆ (E j \ ⋃ k, G k) ∪ (⋃ k, G k) := by
      intro x hx
      exact or_iff_not_imp_right.mpr fun h' => ⟨hx,h'⟩
    exact (measureReal_mono he').trans
      ((measureReal_union_le _ _).trans (add_le_add hg hh))
  linarith only [h₀,hle]

theorem class_exp_le {C : ℝ} (hC : 0 ≤ C) (v : ℝ) (j : ℕ) :
    C * Real.exp (-4*(v+j)) ≤ C * Real.exp (-4*v) / 3^j := by
  have h : (3:ℝ) ≤ Real.exp 4 := by linarith [Real.add_one_le_exp 4]
  rw [show -4 * (v+j) = -4*v - j*4 by ring, Real.exp_sub,Real.exp_nat_mul,
    ← mul_div_assoc]
  exact div_le_div_of_nonneg_left (by positivity) (by positivity)
    (pow_le_pow_left₀ (by norm_num) h j)

end LPP.Slab
