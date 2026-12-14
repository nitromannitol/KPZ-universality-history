module

public import LPP.Slab.HighLimit
public import LPP.Slab.Mean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A uniform upper tail at the height of a record, p. 78 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D F : ℝ}

/-- A single fixed endpoint inherits the low-score estimate from (6.9). -/
theorem endpoint_low (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) (hB : 1 ≤ B) (hF : 0 < F) :
    ∃ (c : ℝ) (H₀ : ℤ), 0 < c ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ y : ℕ, c ≤ (iid μ).real {ω |
        endpointValue ω p (price μ p) hH (Int.natCast_nonneg y) / costScale μ p hH ≤ -F} := by
  obtain ⟨c,H₀,hc,hH₀,h⟩ := low_at_record hμ hp₀ hI hα hB zero_lt_one hF
  refine ⟨c,H₀,hc,hH₀,?_⟩
  intro p hp H hH hl hr y
  have hp' := hp₀.trans_le hp.1
  have hW : (1:ℝ) ≤ width μ p hH := by
    exact_mod_cast (show 1 ≤ width μ p hH from widthAt_pos hμ hp' le_rfl)
  refine (h p hp hH hl hr 0 (by simpa using hW) 0).trans (measureReal_mono ?_)
  intro ω hω
  have hz := hω 0 le_rfl y
  have hid : translate 0 ω = ω := by funext v; simp [translate]
  have hid' : translate (0,0) ω = ω := hid
  simp only [Nat.cast_zero,hid,hid'] at hz
  exact (div_le_iff₀ (costScale_pos hμ hp' hH)).mpr hz

/-- First obtain (6.14) at the record itself. If the infimum of the
tail probabilities were zero along large records, a sequence of
normalized endpoints would violate the two support estimates. -/
theorem high_at_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (F : ℝ) :
    ∃ (c : ℝ) (H₀ : ℤ), 0 < c ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ y : ℕ, H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
      c ≤ (iid μ).real {ω | F * costScale μ p hH <
        endpointValue ω p (price μ p) hH (Int.natCast_nonneg y)} := by
  obtain ⟨C,H₁,hC,hH₁,hmean⟩ := mean_at_record hμ hp₀ hI hα hB hD
  obtain ⟨l,u,hl,hlu,hreg⟩ := deficit_regular hμ hp₀ hI
  obtain ⟨H₂,_,hu⟩ := hreg D hD 1 zero_lt_one
  by_contra! hn
  choose p hp m hm hlarge hr y hd hv using fun n : ℕ =>
    hn (1/((n:ℝ)+1)) (max (max H₁ H₂) (n:ℤ)) (by positivity)
      (hH₁.trans_le ((le_max_left ..).trans (le_max_left ..)))
  have ht : Tendsto m atTop atTop := tendsto_atTop_mono
    (fun n => (le_max_right ..).trans (hlarge n)) (tendsto_natCast_atTop_atTop (R := ℤ))
  have hy (n) : (y n:ℝ) ≤ u*m n := by
    have h := (hu _ (hp n) (hm n) (((le_max_right ..).trans (le_max_left ..)).trans
      (hlarge n)) _ (by have := hm n; positivity) (hd n)).1.2
    exact (div_le_iff₀ (Int.cast_pos.mpr (hm n))).mp h
  let X (n : ℕ) (ω : Site → ℝ) := endpointValue ω (p n) (price μ (p n)) (hm n)
    (Int.natCast_nonneg (y n)) / costScale μ (p n) (hm n)
  have hA (n) := costScale_pos hμ (hp₀.trans_le (hp n).1) (hm n)
  have hX (n) : Measurable (X n) := by
    apply Measurable.div_const
    exact measurable_rowValue_of_rows (W := id) _ _ _ (fun v _ _ ↦ measurable_pi_apply v)
  have hi (n) : Integrable (X n) (iid μ) := (integrable_endpoint hμ _ _ _ _).div_const _
  have hb (n) : (∫ ω, |X n ω| ∂iid μ) ≤ C+2 := by
    have hm' := hmean _ (hp n) (hm n) (((le_max_left ..).trans (le_max_left ..)).trans
      (hlarge n)) (hr n) _ (hd n)
    have hp' := hp₀.trans_le (hp n).1
    simp only [X, abs_div, abs_of_pos (hA n), integral_div]
    refine (div_le_iff₀ (hA n)).mpr ((endpoint_absMean_le hμ hp' (hm n) (y n)).trans ?_)
    linarith only [hm',freeAbsMean_le_scale hμ hp' (hm n)]
  refine nonvanishing_tail (F := F) hX hi (by linarith) hb ?_ ?_ ?_
  · intro T hT
    obtain ⟨a,H₀,ha,_,h⟩ := endpoint_low hμ hp₀ hI hα.1 hB hT
    refine ⟨a,ha,?_⟩
    filter_upwards [ht.eventually (eventually_ge_atTop H₀)] with n hn'
    exact h _ (hp n) (hm n) hn' (hr n) (y n)
  · intro φ hφ ν Q hν hlim hQ
    exact endpoint_support hμ hp₀ hI (fun n => hp (φ n)) (fun n => hm (φ n))
      (ht.comp hφ.tendsto_atTop) (hl.trans_le hlu) (y := fun n => y (φ n))
      (fun n => hy (φ n)) hν hlim hQ F
  · refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) (fun _ => measureReal_nonneg) ?_
    intro n
    exact (measureReal_mono fun ω hω => (lt_div_iff₀ (hA n)).mp hω).trans (hv n).le

end LPP.Slab
