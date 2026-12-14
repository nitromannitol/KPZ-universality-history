module
public import LPP.Growth.BlockBasic
public import LPP.LowerTail.MedianCrossing
public import LPP.LowerTail.FreeUnique
import Mathlib.Tactic.FieldSimp

/-! Comparing a single block with the maximum over its initial interval. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {m : ℤ}

variable {ξ θ A : ℝ}

/-- Allow every possible terminal column, enlarging the half-open initial
interval to the closed interval in the free-start maximum. -/
theorem ae_block_le_freeStartMax (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (w : ℕ) (j l : ℤ) (hξ : 0 ≤ ξ) :
    ∀ᵐ ω ∂iid μ, block hm w j p (price μ p) ξ l ω ≤
      ENNReal.ofReal (Real.exp (ξ * freeStartMax p (price μ p) hm w ω)) := by
  filter_upwards [ae_all_iff.mpr fun x : ℤ =>
    (iid_translate μ (x,0)).quasiMeasurePreserving.ae (freeScore_spec hμ hp hm).1] with ω hω
  refine iSup_le fun x => iSup_le fun hx => iSup_le fun y =>
    iSup_le fun _ => iSup_le fun hxy => ?_
  apply ENNReal.ofReal_le_ofReal
  apply Real.exp_le_exp.mpr
  apply mul_le_mul_of_nonneg_left _ hξ
  have hx' : x.toNat ≤ w := by rw [mem_Ico] at hx; omega
  have hu := freeScore_le_freeStartMax p (price μ p) hm hx' ω
  rw [Int.toNat_of_nonneg hx.1] at hu
  refine le_trans ?_ hu
  have he : ((x,0) : Site) ≤ (y,m-1) := ⟨hxy, by dsimp; omega⟩
  change rowValue ω _ _ he ≤ _
  rw [rowValue_translate ω _ _ hm he (by simp)]
  have ht := (free_le_iff (hω x) _).mp le_rfl (y - x).toNat
  simpa only [Int.toNat_of_nonneg (sub_nonneg.mpr hxy)] using ht

theorem block_tail_le (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (w : ℕ) (j l : ℤ) (hA : 0 < A) (hθ : 0 ≤ θ) (b : ℝ) (d : Site) :
    iid μ {ω | ENNReal.ofReal (Real.exp (-θ * b)) <
      block hm w j p (price μ p) (θ / A) l (translate d ω)} ≤
    iid μ {ω | -b * A < freeStartMax p (price μ p) hm w ω} := by
  have ht := iid_translate μ d
  have hs : MeasurableSet {ω | -b * A < freeStartMax p (price μ p) hm w ω} :=
    measurableSet_lt measurable_const (measurable_freeStartMax ..)
  rw [← ht.measure_preimage hs.nullMeasurableSet]
  apply measure_mono_ae
  have hξ := div_nonneg hθ hA.le
  filter_upwards [ht.quasiMeasurePreserving.ae
    (ae_block_le_freeStartMax hμ hp hm w j l hξ)] with ω hω
  intro h
  change -b * A < freeStartMax p (price μ p) hm w (translate d ω)
  by_contra! hbad
  refine (not_le.mpr h) (hω.trans (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr ?_)))
  exact (mul_le_mul_of_nonneg_left hbad hξ).trans_eq (by field_simp)

/-- The comparison is uniform in the block index, its center and the translation. -/
theorem block_tail_tendsto (hμ : ConditionB μ) {p : ℕ → ℝ} {m : ℕ → ℤ} {b : ℝ}
    (hp : ∀ n, (∫ t, t ∂μ) < p n) (hm : ∀ n, 0 < m n) (hθ : 0 ≤ θ)
    (hmax : Tendsto (fun n => iid μ {ω | -b * costScale μ (p n) (hm n) <
      freeStartMax (p n) (price μ (p n)) (hm n) (width μ (p n) (hm n)) ω}) atTop (𝓝 0))
    (j l : ℕ → ℤ) (d : ℕ → Site) :
    Tendsto (fun n => iid μ {ω | ENNReal.ofReal (Real.exp (-θ * b)) <
      block (hm n) (width μ (p n) (hm n)) (j n) (p n) (price μ (p n))
        (θ / costScale μ (p n) (hm n)) (l n) (translate (d n) ω)}) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hmax
    (fun _ => bot_le) fun n => ?_
  exact block_tail_le hμ (hp n) (hm n) _ _ _ (costScale_pos hμ (hp n) (hm n)) hθ b (d n)

end LPP.Growth

