module

public import LPP.HighPaths.Family
public import LPP.LowScore.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A uniform gap below probability one for a single output interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Layer LowerTail Shape Directional Slab Contact LowScore

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ α B d X θ : ℝ}
  {s T y : ℤ} {hT : 0 < T} {ω : Site → ℝ}

private theorem out_coord {b : Site} {w : ℕ} (v : ℝ) (hw : 0 < w)
    (hb : layer b = s+T) (hy : b.1 ∈ Icc y (y+w)) :
    |x v (y-v*((s+T:ℤ):ℝ)) w b| ≤ 1 := by
  rw [x,hb,abs_le,le_div_iff₀ (Nat.cast_pos.mpr hw),div_le_iff₀ (Nat.cast_pos.mpr hw)]
  have hl : (y:ℝ) ≤ b.1 := by exact_mod_cast hy.1
  have hu : (b.1:ℝ) ≤ y+w := by exact_mod_cast hy.2
  constructor <;> linarith only [hl,hu]

private theorem exclude (hd : 0 < d) (hX : 0 < X) (hθ : 0 < θ)
    (hA : 0 < costScale μ p hT) (hw : 0 < width μ p hT) :
    let c := (y:ℝ)-fraction (ρ μ p)*((s+T:ℤ):ℝ)
    let R := 2+(2*X+1)/d
    {ω | Upper μ p hT s c θ d X ω} ∩ event μ p hT s c R s (s+T) ⊆
    (family (Shape.slope μ p) (price μ p) (costScale μ p hT) s T y (width μ p hT)).eventᶜ := by
  intro c R ω h hf
  obtain ⟨a,b,π,ha,hb,hy,he⟩ := mem_family.mp hf
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  have h₁ : |x v c W b| ≤ 1 := out_coord v hw hb hy
  have hu : Upper μ p hT s c θ d X ω := h.1
  have hl : -1 ≤ π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT :=
    (le_div_iff₀ hA).mpr (by simpa using he)
  have hh := hl.trans (hu.coarse hθ hd hX.le π ha.ge hb.le b (.inr rfl))
  have hlen : diam v W π ≤ (2*X+1)/d :=
    (le_div_iff₀' hd).mpr (by linarith only [hh,mul_le_mul_of_nonneg_left h₁ hX.le])
  have hR : 1 < R := by
    unfold R
    linarith only [show 0 < (2*X+1)/d by positivity]
  have ha' : |x v c W a| ≤ R := by
    have h₂ := ((abs_sub_abs_le_abs_sub _ _).trans
      (abs_sub_le_diam v c W π π.visits_start π.visits_end)).trans hlen
    unfold R
    linarith only [h₂,h₁]
  have hu' := h.2 a b ⟨ha.ge,by omega,ha'⟩ ⟨by omega,hb.le,h₁.trans hR.le⟩ ha hb π.le
  have hl' := (he.trans (centeredArrival_le_K ω _ _ π)).trans hu'
  linarith only [hl',mul_lt_mul_of_pos_right hR hA]

/-- No restriction is placed on the input station. The bound applies
to all n paths simultaneously, with all their vertices disjoint. -/
theorem short_tail (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (b : ℝ) (T₀ : ℤ), 0 < b ∧ 0 < T₀ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ (s y : ℤ) (n : ℕ), (iid μ).real (pack (Shape.slope μ p) (price μ p)
        (costScale μ p hT) s T y (width μ p hT) n) ≤ (1-b)^n := by
  obtain ⟨θ,d,X,hθ,hd,hX,hu⟩ := upper_half hμ hp₀ hI hα hB
  obtain ⟨C,P,_,_,hl⟩ := low_score hμ hp₀ hI hα hB
  let R := 2+(2*X+1)/d
  have hR : 2 ≤ R := le_add_of_nonneg_right (by positivity)
  refine ⟨1/2 * Real.exp (-C*R^P),max 1 ⌈C*R^P⌉,by positivity,
    zero_lt_one.trans_le (le_max_left ..),?_⟩
  intro p hp T hT ht hr s y n
  have hp' := hp₀.trans_le hp.1
  let c := (y:ℝ) - fraction (ρ μ p) * ((s+T:ℤ):ℝ)
  have hgap : (T:ℝ)/R ≤ ((s+T:ℤ):ℝ)-s := by
    push_cast
    rw [add_sub_cancel_left]
    exact div_le_self (Int.cast_pos.mpr hT).le (one_le_two.trans hR)
  have he := hl p hp hT hr R hR (Int.ceil_le.mp ((le_max_right ..).trans ht))
    s c s (s+T) hgap le_rfl le_rfl
  have hA := costScale_pos hμ hp' hT
  have hw : 0 < width μ p hT := widthAt_pos hμ hp' le_rfl
  have hf := (mul_le_mul (hu p hp hT hr s c) he (Real.exp_pos _).le measureReal_nonneg).trans
    (harris_lower μ (measurableSet_upper ..) (LowScore.measurableSet_event ..)
      (isLowerSet_upper hA ..) (isLowerSet_event ..))
  have hh := hf.trans (measureReal_mono (exclude hd hX hθ hA hw (y := y) (s := s))
    (measure_ne_top _ _))
  rw [measureReal_compl (LPP.Disjoint.PathFamily.measurable_event _),probReal_univ] at hh
  exact (pack_le μ n).trans (pow_le_pow_left₀ measureReal_nonneg (by linarith only [hh]) n)

end LPP.HighPaths
