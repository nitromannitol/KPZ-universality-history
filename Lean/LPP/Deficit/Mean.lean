module

public import LPP.Priced.StripValue
public import LPP.Layer.Prescribed
public import LPP.Shape.EntropyPath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Translated scores and their supporting plane, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open Layer Priced Shape LowerTail Directional Contact Slab
open scoped Classical



variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {a b e : Site}

/-- One normalized centered kernel entry. -/
def score (d q A : ℝ) (h : a ≤ b) (ω : Site → ℝ) := K ω d q h / A

variable (d q A : ℝ)

theorem measurable_score (h : a ≤ b) : Measurable (score d q A h) :=
  (measurable_K ..).div_const _

theorem integrable_score (hμ : ConditionB μ) (h : a ≤ b) :
    Integrable (score d q A h) (iid μ) := by
  unfold score K
  simp_rw [arrival_eq_passage]
  exact (((((hμ.integrable_passage h).fun_add (hμ.integrable_weight b)).sub
    (hμ.integrable_weight a)).sub (integrable_const _)).sub (integrable_const _)).div_const _

theorem translate_score (h : a ≤ b) (z : Site) (ω : Site → ℝ) :
    score d q A (add_le_add h (le_refl z)) ω = score d q A h (translate z ω) := by
  simp only [score,K,arrival_eq_passage,passage_translate,translate,layer,Prod.fst_add,Prod.snd_add,Int.cast_add]
  ring

theorem score_super (h : a ≤ b) (k : b ≤ e) (hA : 0 < A) (ω : Site → ℝ) :
    score d q A h ω + score d q A k ω ≤ score d q A (h.trans k) ω := by
  unfold score
  rw [← add_div]
  exact div_le_div_of_nonneg_right (K_superadditive ..) hA.le

theorem mean_translate (h : a ≤ b) (z : Site) :
    (∫ ω, score d q A (add_le_add h (le_refl z)) ω ∂iid μ) =
      ∫ ω, score d q A h ω ∂iid μ := by
  have ht := integral_map_of_stronglyMeasurable (μ:=iid μ) (iid_translate μ z).measurable
    (measurable_score d q A h).stronglyMeasurable
  rw [(iid_translate μ z).map_eq] at ht
  refine Eq.trans ?_ ht.symm
  exact integral_congr_ae (ae_of_all _ fun ω => translate_score d q A h z ω)

theorem expected_le_plane (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p) (h : a ≤ b) :
    meanPassage μ h ≤ p*((b.1:ℝ)-a.1) + price μ p*((b.2:ℝ)-a.2) := by
  have hu := sub_nonneg.mpr h
  have hf := (expected_div_le_shape hμ hu (show (1:ℕ) ≠ 0 by decide)).trans
    (price_lattice hμ hp hu)
  have he := meanPassage_translate μ a hu
  simp only [zero_add,sub_add_cancel] at he
  simpa only [expected,one_smul,Nat.cast_one,div_one,← he,Prod.fst_sub,Prod.snd_sub,
    Int.cast_sub] using hf

/-- The supporting plane at p bounds the mean of every concatenation,
including those with prescribed attachments. -/
theorem mean_score_nonpos (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p) (h : a ≤ b)
    (hA : 0 < A) :
    (∫ ω, score (Shape.slope μ p) (price μ p) A h ω ∂iid μ) ≤ 0 := by
  simp only [score,K,arrival_eq_passage,Shape.slope,layer,Int.cast_add]
  have hi := (hμ.integrable_passage h).fun_add (hμ.integrable_weight b)
  have hj : Integrable (fun ω => passage ω h + ω b - ω a) (iid μ) :=
    hi.sub (hμ.integrable_weight a)
  have hk (t : ℝ) : Integrable (fun ω => passage ω h + ω b - ω a - t) (iid μ) :=
    hj.sub (integrable_const t)
  rw [integral_div,integral_sub (hk _) (integrable_const _),
    integral_sub hj (integrable_const _),integral_sub hi (hμ.integrable_weight a),
    integral_add (hμ.integrable_passage h) (hμ.integrable_weight b),
    iid_mean_weight,iid_mean_weight,integral_const,integral_const,probReal_univ,one_smul,one_smul]
  refine div_nonpos_of_nonpos_of_nonneg ?_ hA.le
  have hl := expected_le_plane hμ hp h
  unfold meanPassage at hl
  linarith only [hl]

end LPP.Deficit
