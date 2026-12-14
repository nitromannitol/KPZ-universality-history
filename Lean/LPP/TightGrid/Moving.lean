module

public import LPP.TightGrid.CutScore
public import LPP.TightGrid.Budget
public import LPP.TightConnections.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Simultaneous deterministic controls for the two time cuts -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

structure Moving (N : ℕ) (v α β d b R θ ψ c B Y δ r η : ℝ) (ω : Site → ℝ) : Prop where
  hn : 0 < N
  ha : 0 < α
  budgets : Budget R θ ψ c B Y δ r η
  rounding : 1 / space N β ≤ η
  fixed : Fixed N v α β d b (2*R) θ B ω
  short : Short N v α β d b (2*R) ψ c B ω
  link : Connect N v α β d b (2*R) Y ω

theorem Inside.enlarge (ha : Inside N v β R a) (hr : R ≤ r) : Inside N v β r a :=
  ⟨ha.1.trans (mul_le_mul_of_nonneg_right hr (Nat.cast_nonneg _)),ha.2.trans hr⟩

theorem Inside.move (ha : Inside N v β R a) (ht : |(layer k:ℝ)| ≤ R*N)
    (he : |pos N v β k-pos N v β a| ≤ r) (hr : R+r ≤ U) :
    Inside N v β U k := by
  have hh := (abs_nonneg _).trans he
  exact ⟨ht.trans (mul_le_mul_of_nonneg_right (by linarith) (Nat.cast_nonneg _)),
    by linarith only [ha.2,hr,he,abs_sub_abs_le_abs_sub (pos N v β k) (pos N v β a)]⟩

namespace Moving
variable (h : Moving N v α β d b R θ ψ c B Y δ r η ω)
include h

theorem Rpos : 0 < R := by linarith only [h.budgets.large]

theorem npos : 0 < (N:ℝ) := Nat.cast_pos.mpr h.hn

theorem inside (ha : Inside N v β (R+1) a) : Inside N v β (2*R) a :=
  ha.enlarge (by linarith only [h.budgets.large])

theorem positive_gap (hgap : (N:ℝ)/(2*R) ≤ (layer z:ℝ)-layer a) :
    layer a < layer z := by
  have ht := (div_pos h.npos (mul_pos (by norm_num) h.Rpos)).trans_le hgap
  exact_mod_cast sub_pos.mp ht

theorem nearby (ha : Inside N v β (R+1) a) (ht : |(layer k:ℝ)| ≤ R*N)
    (he : |pos N v β k-pos N v β a| ≤ r) : Inside N v β (2*R) k :=
  ha.move (ht.trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
    (Nat.cast_nonneg _))) he (by linarith only [h.budgets.large,h.budgets.radius.2])

theorem spatial (ha : Inside N v β (2*R) a) (hz : Inside N v β (2*R) z)
    (ha' : Inside N v β (2*R) a') (hz' : Inside N v β (2*R) z')
    (h₁ : layer a = layer a') (h₂ : layer z = layer z')
    (hgap : (N:ℝ)/(2*R) ≤ (layer z:ℝ)-layer a)
    (he : |pos N v β a - pos N v β a'| + |pos N v β z - pos N v β z'| ≤ 6*r) :
    |value N α d b ω a z - value N α d b ω a' z'| ≤ δ/10 :=
  (h.fixed.spatial ha hz ha' hz' h₁ h₂ hgap).trans
    ((mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (by positivity) he h.budgets.spatial_exp.le)
      h.budgets.fixed).trans h.budgets.space)

theorem removed (ha : |(layer a:ℝ)| ≤ 2*R*N) (hz : |(layer z:ℝ)| ≤ 2*R*N)
    (ht : layer a < layer z) (hp : |pos N v β a| ≤ 2*R ∨ |pos N v β z| ≤ 2*R) (haz : a ≤ z)
    (hH : (layer z:ℝ)-layer a ≤ η*N)
    (hl : -(B+B*(2*(2*R))^ψ) ≤ value N α d b ω a z) :
    value N α d b ω a z ≤ δ/10 ∧ |pos N v β a-pos N v β z| ≤ r := by
  have hH₀ : 0 < (layer z:ℝ)-layer a := sub_pos.mpr (by exact_mod_cast ht)
  have := h.budgets.fixed
  have := h.Rpos
  exact short_distance hH₀ h.npos h.budgets.penalty (by positivity) h.budgets.fixed
    h.budgets.short_exp hH h.budgets.small h.budgets.diameter hl
    (Short.endpoint h.short h.budgets.penalty ha hz ht hp haz) (abs_nonneg _)

theorem connection {L V : ℝ} (hL : 0 < L) (hs : L ≤ η*N)
    (hl : -Y*(L/N)^(1/4:ℝ) ≤ V) : -(δ/10) ≤ V := by
  have he := Real.rpow_le_rpow (div_pos hL h.npos).le ((div_le_iff₀ h.npos).mpr hs)
    (by norm_num : (0:ℝ) ≤ 1/4)
  have hu := (mul_le_mul_of_nonneg_left he h.budgets.lower).trans h.budgets.connect
  rw [neg_mul] at hl
  exact (neg_le_neg hu).trans hl

end Moving
end LPP.TightGrid
