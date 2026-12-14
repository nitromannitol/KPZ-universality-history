module

public import LPP.Slab.LowStartHarris
public import LPP.LowerTail.FreeUnique
public import LPP.Slab.LowStartBasic
import Mathlib.Tactic.Linarith

/-! # A bounded cover by translates of a low-score block, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p γ τ Z A R δ : ℝ}
  {u h : ℤ} {N W w K : ℕ}

/-- The interval of starting columns is closed at both ends. -/
theorem mem_lowStarts_iff (p q : ℝ) (hh : 0 < h) (N : ℕ) (Z : ℝ) (d : Site) (ω : Site → ℝ) :
    ω ∈ lowStarts p q hh N Z d ↔ ∀ i ∈ Icc d.1 (d.1 + (N:ℤ)), ∀ j : ℕ,
      endpointValue (translate (i,d.2) ω) p q hh (Int.natCast_nonneg j) ≤ Z := by
  have he (i : ℕ) : translate (i,0) (translate d ω) = translate (d.1 + i,d.2) ω := by
    have he' : ((i,0) : Site) + d = (d.1 + i,d.2) := by ext <;> simp [add_comm]
    funext v
    simp only [translate,add_assoc,he']
  constructor
  · intro hf i hi j
    obtain ⟨hl,hu⟩ := hi
    have hk := hf (i-d.1).toNat (by omega) j
    rw [he,show d.1 + ((i-d.1).toNat : ℤ) = i by omega] at hk
    exact hk
  · intro hf i hi j
    rw [he]
    exact hf _ (mem_Icc.mpr ⟨by omega,by omega⟩) j

/-- A pathwise bound for every piece through the given slab. -/
theorem lowStarts_rowScore_le {q : ℝ} {hh : 0 < h} {d : Site} {ω : Site → ℝ}
    (hf : ω ∈ lowStarts p q hh N Z d) {x y : Site} (a : Path x y)
    (hx : x.1 ∈ Icc d.1 (d.1 + (N:ℤ))) (hr : x.2 = d.2) (hy : y.2 = x.2 + h - 1) :
    a.rowScore ω p q ≤ Z := by
  refine (a.rowScore_le ω p q).trans ?_
  rw [rowValue_translate ω p q hh a.le hy]
  have he := (mem_lowStarts_iff p q hh N Z d ω).mp hf x.1 hx (y.1-x.1).toNat
  simpa only [← hr,Prod.mk.eta,Int.toNat_of_nonneg (sub_nonneg.mpr a.le.1)] using he

/-- Cover N+1 sites by K blocks of w consecutive starts. These events
need not be independent, since they are all decreasing. -/
theorem low_start_blocks (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hh : 0 < h) (hw : 0 < w) (hτ : 0 ≤ τ)
    (hb : τ ≤ (iid μ).real {ω | freeStartMax p (price μ p) hh (w-1) ω ≤ Z})
    (hN : N < K * w) :
    τ^K ≤ (iid μ).real {ω | freeStartMax p (price μ p) hh N ω ≤ Z} := by
  let d (i : ℕ) : Site := (↑(i * w),0)
  let E (i : ℕ) := lowStarts p (price μ p) hh (w-1) Z (d i)
  have hE (i : ℕ) (_ : i < K) : MeasurableSet (E i) ∧ IsLowerSet (E i) ∧
      τ ≤ (iid μ).real (E i) :=
    ⟨measurableSet_lowStarts .., isLowerSet_lowStarts ..,
      hb.trans_eq (lowStarts_law hμ hp hh (w-1) Z (d i)).symm⟩
  rw [← lowStarts_law hμ hp hh N Z 0]
  refine (harris_lower_all μ E hτ K hE).trans (measureReal_mono ?_)
  intro ω hω i hi j
  let k := i / w
  have hk : k < K := (Nat.div_lt_iff_lt_mul hw).mpr (hi.trans_lt hN)
  have hr : i % w + k * w = i := by simpa only [k,Nat.mul_comm w] using Nat.mod_add_div i w
  have hmod := Nat.mod_lt i hw
  have hj := (mem_lowStarts_iff p (price μ p) hh (w-1) Z (d k) ω).mp (hω k hk) i
    (by simp only [d,mem_Icc]; omega) j
  have ht : translate 0 ω = ω := by funext v; simp [translate]
  rw [ht]
  exact hj

/-- R and δ alone determine the number of blocks. -/
theorem low_start_cover_index (hR : 0 < R) (hδ : 0 < δ)
    (hw : δ * (W:ℝ) ≤ w) (hN : (N:ℝ)+1 ≤ R * W) :
    N < ⌈R/δ⌉₊ * w := by
  have hK : R ≤ (⌈R/δ⌉₊:ℝ) * δ := (div_le_iff₀ hδ).mp (Nat.le_ceil _)
  have h : (N:ℝ)+1 ≤ (⌈R/δ⌉₊:ℝ) * w := by
    refine hN.trans ((mul_le_mul_of_nonneg_right hK (Nat.cast_nonneg _)).trans ?_)
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hw ((div_pos hR hδ).le.trans (Nat.le_ceil _))
  exact_mod_cast (show (N:ℝ) < (⌈R/δ⌉₊:ℝ) * w by linarith only [h])

/-- The general multi-block transfer of a one-point probability. -/
theorem low_start_cover (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hu : 0 < u) (hh : 0 < h) (hA : 0 < A) (hγ : 0 < γ) (hτ : 0 ≤ τ)
    (hsmall : 3 * costScale μ p hu ≤ γ * τ * A)
    (hlo : 2 * τ ≤ (iid μ).real {ω | freeScore p (price μ p) (add_pos hu hh) ω ≤ -2*γ*A})
    (hR : 0 < R) (hδ : 0 < δ)
    (hw : δ * (W:ℝ) ≤ width μ p hu) (hN : (N:ℝ)+1 ≤ R * W) :
    τ^⌈R/δ⌉₊ ≤ (iid μ).real {ω | freeStartMax p (price μ p) hh N ω ≤ -γ*A} := by
  have hw' : 0 < width μ p hu := widthAt_pos hμ hp le_rfl
  exact low_start_blocks hμ hp hh hw' hτ
    (low_start_connection hμ hp hu hh hA hγ hsmall hlo (by omega))
    (low_start_cover_index hR hδ hw hN)

end LPP.Slab
