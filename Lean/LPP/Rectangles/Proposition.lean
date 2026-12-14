module

public import LPP.Rectangles.Probability
import Mathlib.Tactic.Positivity

/-! # Lemma 7.4 (i), (ii) and (7.12) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Layer Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B R : ℝ}
    {s T : ℤ} {hT : 0 < T} {c : ℝ}

/-- The same random integer bounds either prescribed kind of family,
and even mixed families. -/
theorem family_le_count (hμ : ConditionB μ) (hp : (∫ t,t ∂μ) < p) (hR : 1 ≤ R)
    {k : ℕ} {ω : Site → ℝ} {a b : Fin k → Site} (π : ∀ i, Path (a i) (b i))
    (ha : ∀ i, layer (a i) = s) (hb : ∀ i, layer (b i) = s+T)
    (hx : ∀ i, |x (fraction (ρ μ p)) c (width μ p hT) (a i)| ≤ R)
    (hy : ∀ i, |x (fraction (ρ μ p)) c (width μ p hT) (b i)| ≤ R)
    (hs : ∀ i, (π i).IsGeodesic ω ∨ -R ≤
      (π i).centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT)
    (hd : ∀ i j, i ≠ j → ∀ z, (π i).Visits z → ¬ (π j).Visits z) :
    k ≤ recordCount μ p hT R s c ω :=
  (le_count_iff (Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)) (zero_le_one.trans hR)).mpr
    ⟨a,b,π,fun i => ⟨ha i,hb i,hx i,hy i,(hs i).imp_right
      (le_div_iff₀ (costScale_pos hμ hp hT)).mp⟩,hd⟩

theorem count_variable (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ C c χ : ℝ, 0 < C ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (s : ℤ) (c₀ : ℝ),
      Measurable (recordCount μ p hT R s c₀) ∧ ∀ z : ℝ, 0 ≤ z →
        (iid μ).real {ω | z < (recordCount μ p hT R s c₀ ω:ℝ)} ≤ C*Real.exp (-c*z^χ) := by
  obtain ⟨C,c,χ,hC,hc,hχ,h⟩ := count_tail hμ hp₀ hI hα hB hR
  refine ⟨max C (Real.exp c),c,χ,by positivity,hc,hχ,?_⟩
  intro p hp T hT hr s c₀
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  refine ⟨measurable_count hW (zero_le_one.trans hR) _ _ _ _ _ _ _,?_⟩
  intro z hz
  have hx := rescale_stretched_tail (D:=C) zero_lt_one hc hχ
    (fun y => (iid μ).real {ω | y < (recordCount μ p hT R s c₀ ω:ℝ)})
    (fun _ => measureReal_le_one) (fun y hy => by
      rw [one_mul]
      exact tail_of_stretched hC hc hχ (iid μ) (h p hp hT hr s c₀) y hy) z hz
  simpa only [Real.one_rpow,div_one] using hx

end LPP.Rectangles
