module

public import LPP.Layer.SpatialControl
public import LPP.Slab.RecordBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Pairing the two signed comparisons, pp. 90–91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open LowerTail Slab

variable {ω : Site → ℝ} {d q v c₀ W R M θ α B p : ℝ} {s T : ℤ}

def OutputPair (ω : Site → ℝ) (d q v c₀ W R : ℝ) (s T : ℤ) (M θ : ℝ) : Prop :=
  OutputControl ω d q v c₀ W R s T 1 M θ ∧ OutputControl ω d q v c₀ W R s T (-1) M θ

theorem measurableSet_outputPair (d q v c₀ W R : ℝ) (s T : ℤ) (M θ : ℝ) :
    MeasurableSet {ω | OutputPair ω d q v c₀ W R s T M θ} :=
  (measurableSet_outputControl ..).inter (measurableSet_outputControl ..)

theorem OutputPair.common_input (h : OutputPair ω d q v c₀ W R s T M θ)
    {i a b : Site} (hi : inWindow v c₀ W R s T i) (ha : inWindow v c₀ W R s T a)
    (hb : inWindow v c₀ W R s T b) (hu : (T:ℝ)/R ≤ (layer b:ℝ)-layer i)
    (ht : layer a = layer b) (h₁ : i ≤ a) (h₂ : i ≤ b) :
    |K ω d q h₁ - K ω d q h₂| ≤ M * (|(a.1:ℝ)-b.1|/W)^θ := by
  rcases le_total a.1 b.1 with hj | hj
  · have hp := h.1 i a b hi ha hb hu ht hj h₁ h₂
    have hn := h.2 i a b hi ha hb hu ht hj h₁ h₂
    rw [one_mul] at hp
    rw [neg_one_mul,neg_le] at hn
    rw [abs_sub_comm (a.1:ℝ)]
    exact abs_le.mpr ⟨hn,hp⟩
  · rw [← ht] at hu
    have hp := h.1 i b a hi hb ha hu ht.symm hj h₂ h₁
    have hn := h.2 i b a hi hb ha hu ht.symm hj h₂ h₁
    rw [one_mul] at hp
    rw [neg_one_mul,neg_le] at hn
    rw [abs_sub_comm (K ω d q h₁)]
    exact abs_le.mpr ⟨hn,hp⟩

theorem OutputPair.common_output (h : OutputPair (halfTurn 0 ω) d q v (-c₀) W R (-(s+T)) T M θ)
    (hω : ∀ u, ω u ∈ Icc (0:ℝ) 1)
    {i j a : Site} (hi : inWindow v c₀ W R s T i) (hj : inWindow v c₀ W R s T j)
    (ha : inWindow v c₀ W R s T a) (hu : (T:ℝ)/R ≤ (layer a:ℝ)-layer i)
    (ht : layer i = layer j) (h₁ : i ≤ a) (h₂ : j ≤ a) :
    |K ω d q h₁ - K ω d q h₂| ≤ M * (|(i.1:ℝ)-j.1|/W)^θ + 1 := by
  refine (input_error ω d q hω h₁ h₂).trans (add_le_add ?_ le_rfl)
  have he : (T:ℝ)/R ≤ (layer (-j):ℝ)-layer (-a) := by
    rw [layer_neg,layer_neg,Int.cast_neg,Int.cast_neg,neg_sub_neg,← ht]
    exact hu
  have hh := h.common_input ha.turn hi.turn hj.turn he
    (by rw [layer_neg,layer_neg,ht]) (neg_le_neg h₁) (neg_le_neg h₂)
  rw [Prod.fst_neg,Prod.fst_neg,Int.cast_neg,Int.cast_neg,neg_sub_neg,abs_sub_comm (j.1:ℝ)] at hh
  exact hh

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {hT : 0 < T}

/-- At a record height a nonzero lattice displacement absorbs the unit
error of the half-turn, uniformly down to the mesh scale. -/
theorem spatial_unit (hμ : ConditionB μ) (hp : (∫ t,t ∂μ) < p)
    (hrec : IsRecord μ p hT α B) (hB : 1 ≤ B) (hθ : θ ∈ Ioc (0:ℝ) α)
    {u : ℝ} (hu : 1 ≤ u) :
    1 ≤ (B / weightSpread μ) * costScale μ p hT * (u/width μ p hT)^θ := by
  have hW : (1:ℝ) ≤ width μ p hT := by
    exact_mod_cast (show 1 ≤ width μ p hT from widthAt_pos hμ hp le_rfl)
  have hW' := zero_lt_one.trans_le hW
  have hA := costScale_pos hμ hp hT
  have hB' := zero_lt_one.trans_le hB
  have h₁ := (costScale_lower hμ hp (height_pos μ p 1)).2.trans (hrec 1 le_rfl hW)
  have h₂ : (1/(width μ p hT:ℝ))^α ≤ (u/width μ p hT)^θ :=
    (Real.rpow_le_rpow_of_exponent_ge (by positivity)
      (div_le_one_of_le₀ hW hW'.le) hθ.2).trans
      (Real.rpow_le_rpow (by positivity) (div_le_div_of_nonneg_right hu hW'.le) hθ.1.le)
  rw [div_mul_eq_mul_div,div_mul_eq_mul_div,le_div_iff₀ (weightSpread_pos hμ),one_mul]
  exact (h₁.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left h₂ hB'.le) hA.le)).trans_eq (by ring)

end LPP.Layer
