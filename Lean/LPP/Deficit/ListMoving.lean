module

public import LPP.Deficit.List
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Testing a list of target positions in moving coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape LowerTail Slab

def movingListHit (s T H : ℤ) (M : ℕ) (d q Z v c₀ W δ : ℝ) (f : Fin (M+1) → ℝ) :
    Set (Site → ℝ) :=
  {ω | ∃ a b : Site, ∃ π : Path a b, layer a = s ∧ layer b = s+T ∧
    (∀ n : Fin (M+1), |x v c₀ W (site (station π (cutTime s H n.val))
      (cutTime s H n.val)) - f n| ≤ δ) ∧ -Z ≤ π.centeredArrival ω d q}

theorem measurableSet_movingListHit (s T H : ℤ) (M : ℕ) (d q Z v c₀ W δ : ℝ)
    (f : Fin (M+1) → ℝ) :
    MeasurableSet (movingListHit s T H M d q Z v c₀ W δ f) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} :=
    measurableSet_setOfPred.mpr measurable_const
  simp only [movingListHit,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun π =>
    (hc _).inter ((hc _).inter ((hc _).inter ?_))
  exact measurableSet_le measurable_const
    ((π.measurable_arrival.sub measurable_const).sub measurable_const)

theorem moving_list_bound {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (ε t c C : ℝ) (H₀ : ℤ), ε ∈ Ioc (0:ℝ) 1 ∧ 0 < t ∧ 0 < c ∧ 0 < C ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ (s T : ℤ) (M : ℕ), (M:ℤ)*H ≤ T → T ≤ (M:ℤ)*H+H →
      ∀ (Z v c₀ W δ : ℝ), 0 < W → δ*W ≤ ε*width μ p hH → ∀ f : Fin (M+1) → ℝ,
      (iid μ).real (movingListHit s T H M (Shape.slope μ p) (price μ p) Z v c₀ W δ f) ≤
        C*Real.exp (t*(Z/costScale μ p hH)-c*M) := by
  obtain ⟨ε,t,c,C,H₀,hε,ht,hc,hC,hH₀,h⟩ := list_bound hμ hp₀ hI hα hB
  refine ⟨ε,t,c,C,H₀,hε,ht,hc,hC,hH₀,?_⟩
  intro p hp H hH hh hr s T M h₁ h₂ Z v c₀ W δ hW hδ f
  let y (n : ℕ) := v*cutTime s H n + c₀ + W*f ⟨min n M,Nat.lt_succ_of_le (min_le_right ..)⟩
  let I (n : ℕ) := Finset.Icc ⌈y n-δ*W⌉ ⌊y n+δ*W⌋
  have he (n : ℕ) (i : ℤ) : i ∈ I n ↔ |(i:ℝ)-y n| ≤ δ*W := by
    unfold I
    rw [Finset.mem_Icc,Int.ceil_le,Int.le_floor,abs_le]
    constructor <;> intro hh' <;> constructor <;> linarith only [hh'.1,hh'.2]

  have hwin (n : ℕ) (_ : n ≤ M) : ∃ z : ℝ, ∀ i ∈ I n, |(i:ℝ)-z| ≤ ε*width μ p hH :=
    ⟨y n,fun i hi => ((he n i).mp hi).trans hδ⟩
  refine (measureReal_mono ?_).trans (h p hp hH hh hr s T M h₁ h₂ Z I hwin)
  rintro ω ⟨a,b,π,ha,hb,hπ,hZ⟩
  refine ⟨a,b,π,ha,hb,?_,hZ⟩
  intro n hn
  let r := cutTime s H n
  let i := station π r
  let k : Fin (M+1) := ⟨n,Nat.lt_succ_of_le hn⟩
  have heq : x v c₀ W (site i r)-f k = ((i:ℝ)-y n)/W := by
    have he' : (⟨min n M,Nat.lt_succ_of_le (min_le_right ..)⟩ : Fin (M+1)) = k :=
      Fin.ext (min_eq_left hn)
    rw [x,layer_site]
    simp only [y,he']
    change ((i:ℝ)-v*r-c₀)/W-f k = ((i:ℝ)-(v*r+c₀+W*f k))/W
    field_simp
    ring
  have hx : |x v c₀ W (site i r)-f k| ≤ δ := hπ k
  rw [heq,abs_div,abs_of_pos hW,div_le_iff₀ hW] at hx
  exact (he n i).mpr hx

end LPP.Deficit
