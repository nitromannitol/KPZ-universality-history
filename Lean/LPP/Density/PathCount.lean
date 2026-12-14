module

public import LPP.Density.PathCountBasic
public import LPP.Density.PathCountSelect
public import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# The second excluded event on p. 61

The event is a union over a finite family of walks. For each simple
walk the chosen earlier neighbors are deterministic, so an estimate for
a fixed selection applies before the union bound.
-/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Density

variable {ι Ω : Type*} [MeasurableSpace Ω] {A : ι → ι → Prop} {M : Set ι} {R D : ℕ}
  {L : Ω → ι → ι → ℝ} {μ : Measure Ω}

theorem CutoffPath.measurableSet_light {v : ι} (p : CutoffPath A M v)
    (hL : ∀ ⦃x z⦄, A x z → MeasurableSet {ω | L ω x z < 1}) :
    MeasurableSet {ω | p.Light (L ω)} := by
  induction p with
  | mark => simp [Light]
  | step p e ih => exact ih.inter (hL e)

omit [MeasurableSpace Ω] in
theorem light_path_union (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (L : Ω → ι → ι → ℝ) :
    {ω | ¬NoLightPath A M R (L ω)} =
      ⋃ p : PathAtLength A M R, {ω | p.path.Simple ∧ p.path.Light (L ω)} := by
  ext ω
  simp only [mem_ofPred_eq,mem_iUnion]
  constructor
  · intro h
    by_contra he
    exact h fun v p hp hs hl => he ⟨⟨v,p,hp⟩,hs,hl⟩
  · rintro ⟨p,hs,hl⟩ hn
    exact hn p.path p.length_eq hs hl

variable [Finite ι]

theorem measurableSet_noLightPath (M : Set ι) (R : ℕ)
    (hL : ∀ ⦃x z⦄, A x z → MeasurableSet {ω | L ω x z < 1}) :
    MeasurableSet {ω | NoLightPath A M R (L ω)} := by
  apply MeasurableSet.of_compl
  rw [show {ω | NoLightPath A M R (L ω)}ᶜ = {ω | ¬NoLightPath A M R (L ω)} from rfl,
    light_path_union]
  apply MeasurableSet.iUnion
  intro p
  by_cases hp : p.path.Simple
  · simpa only [hp,true_and] using p.path.measurableSet_light hL
  · simp [hp]

variable [IsFiniteMeasure μ]

theorem measureReal_not_noLightPath_le (hM : Nat.card M ≤ 2)
    (hD : ∀ x, Nat.card {z // A x z} ≤ D) {t : ℝ} (ht : 0 ≤ t)
    (h : ∀ ⦃v⦄ (p : CutoffPath A M v), p.length = R → p.Simple →
      μ.real {ω | p.Light (L ω)} ≤ t) :
    μ.real {ω | ¬NoLightPath A M R (L ω)} ≤ 2*(D:ℝ)^R*t := by
  let E (p : PathAtLength A M R) := {ω | p.path.Simple ∧ p.path.Light (L ω)}
  rw [light_path_union]
  refine (measureReal_iUnion_fintype_le E).trans ?_
  have he (p : PathAtLength A M R) : μ.real (E p) ≤ t := by
    by_cases hp : p.path.Simple
    · refine le_trans (measureReal_mono ?_) (h p.path p.length_eq hp)
      exact fun _ hω => hω.2
    · simpa [E,hp] using ht
  refine (Finset.sum_le_sum (fun p _ => he p)).trans ?_
  rw [Finset.sum_const, Finset.card_univ,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast PathAtLength.card_le_two hM hD R) ht

/-- The fixed-selection estimate can be supplied by successive conditioning.
The cutoff probability per selected vertex is (1/(2D))². -/
theorem measureReal_bad_paths_le (index : ι → ℕ) (hi : Function.Injective index)
    (ha : ∀ ⦃x z⦄, A x z → A z x)
    (hs : ∀ ω, ∀ ⦃x z⦄, A x z → L ω x z = L ω z x)
    (hM : Nat.card M ≤ 2) (hD : ∀ x, Nat.card {z // A x z} ≤ D) (hd : 0 < D)
    (h : ∀ (S : Finset ι) (nbr : ι → ι), (∀ i ∈ S, A i (nbr i) ∧ index (nbr i) < index i) →
      μ.real {ω | ∀ i ∈ S, L ω i (nbr i) < 1} ≤ ((1/(2*(D:ℝ)))^2)^S.card) (R : ℕ) :
    μ.real {ω | ¬NoLightPath A M R (L ω)} ≤ 2*(1/2:ℝ)^R := by
  have hd' : (1:ℝ) ≤ D := by exact_mod_cast hd
  have hq : 1/(2*(D:ℝ)) ≤ 1 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [hd']
  refine (measureReal_not_noLightPath_le hM hD
    (show 0 ≤ (1/(2*(D:ℝ)))^R by positivity) ?_).trans_eq ?_
  · intro v p hp hsimple
    obtain ⟨S,nbr,hS,he,hl,_⟩ := p.select_earlier hsimple index hi ha
    rw [hp] at hS
    refine (measureReal_mono (fun ω hω => hl (L ω) (hs ω) hω)).trans ((h S nbr he).trans ?_)
    rw [← pow_mul]
    exact pow_le_pow_of_le_one (by positivity) hq hS
  · rw [mul_assoc,← mul_pow,show (D:ℝ)*(1/(2*D)) = 1/2 by field_simp]

end LPP.Density
