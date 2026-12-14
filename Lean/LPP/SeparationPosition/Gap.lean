module

public import LPP.Frequency.Index
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The deterministic exceptional records in Lemma 9.1, p. 112 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.SeparationPosition
open Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p a a₀ ξ : ℝ} {N r s u : ℕ}

/-- The failed deterministic gap test, expressed on the retained-candidate
record set rather than all indices. -/
def badGap (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a₀ a ξ : ℝ) (N : ℕ) : Finset ℕ :=
  (Finset.range (N+1)).filter fun r => r ∈ records μ p a₀ ∧
    ¬ (∀ u ≤ r, 2*a*gap μ p a u ≤ ξ*((r:ℝ)-u))

def nonrecords (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a : ℝ) (N : ℕ) : Finset ℕ :=
  (Finset.Ioc 0 N).filter fun i => lastIndex μ p a i < i

/-- Length of the run of nonrecords following s, truncated at N. -/
def run (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a : ℝ) (N s : ℕ) : ℕ :=
  ((nonrecords μ p a N).filter fun i => lastIndex μ p a i = s).card

theorem run_total (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a : ℝ) (N : ℕ) :
    ∑ s ∈ Finset.range (N+1), run μ p a N s ≤ N := by
  have hm (i) (hi : i ∈ nonrecords μ p a N) : lastIndex μ p a i ∈ Finset.range (N+1) :=
    Finset.mem_range.mpr (Nat.lt_succ_of_le ((lastIndex_le ..).trans
      (Finset.mem_Ioc.mp (Finset.mem_filter.mp hi).1).2))
  have hs := Finset.sum_fiberwise_of_maps_to hm (fun _ => (1:ℕ))
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one,Nat.cast_id] at hs
  unfold run
  rw [hs]
  have hu := Finset.card_le_card (Finset.filter_subset (fun i => lastIndex μ p a i < i)
    (Finset.Ioc 0 N))
  simpa only [nonrecords,Nat.card_Ioc,Nat.sub_zero] using hu

theorem gap_le_run (hu : u ≤ N) :
    gap μ p a u ≤ run μ p a N (lastIndex μ p a u) := by
  rw [gap,← Nat.card_Ioc]
  apply Finset.card_le_card
  intro i hi
  obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hi
  have h₃ := le_lastIndex μ p a h₁.le (lastIndex_mem μ p a u)
  have h₄ := le_lastIndex μ p a ((lastIndex_le μ p a i).trans h₂) (lastIndex_mem μ p a i)
  exact Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
    ⟨Finset.mem_Ioc.mpr ⟨(Nat.zero_le _).trans_lt h₁,h₂.trans hu⟩,h₄.trans_lt h₁⟩,
      le_antisymm h₄ h₃⟩

theorem run_before (hr : r ∈ records μ p a) (hs : s < r) :
    s + run μ p a N s < r := by
  have h : run μ p a N s ≤ (Finset.Ioo s r).card := by
    apply Finset.card_le_card
    intro i hi
    obtain ⟨hi,he⟩ := Finset.mem_filter.mp hi
    rw [← he,Finset.mem_Ioo]
    refine ⟨(Finset.mem_filter.mp hi).2,?_⟩
    exact lt_of_not_ge fun hri => hs.not_ge ((le_lastIndex μ p a hri hr).trans he.le)
  rw [Nat.card_Ioo] at h
  omega

def lost (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a ξ : ℝ) (N s : ℕ) : Finset ℕ :=
  let b := run μ p a N s
  Finset.Ioc (s+b) (s+b+⌊(2*a/ξ)*b⌋₊)

theorem badGap_subset (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (ha : 0 < a) (haa : a ≤ a₀) (hξ : 0 < ξ) (N : ℕ) :
    badGap μ p a₀ a ξ N ⊆ (Finset.range (N+1)).biUnion (lost μ p a ξ N) := by
  intro r hr
  obtain ⟨hrN,hr,hbad⟩ := Finset.mem_filter.mp hr
  have hr' := records_antitone hμ hp haa hr
  have hrN' := Nat.le_of_lt_succ (Finset.mem_range.mp hrN)
  push Not at hbad
  obtain ⟨u,hu,hg⟩ := hbad
  let s := lastIndex μ p a u
  let b := run μ p a N s
  have hgr : 0 < gap μ p a u := by
    by_contra! h
    rw [Nat.eq_zero_of_le_zero h,Nat.cast_zero,mul_zero] at hg
    exact hg.not_ge (mul_nonneg hξ.le (sub_nonneg.mpr (Nat.cast_le.mpr hu)))
  have hs : s < u := by change 0 < u-s at hgr; omega
  have hrb : s+b < r := run_before hr' (hs.trans_le hu)
  refine Finset.mem_biUnion.mpr ⟨s,Finset.mem_range.mpr
    ((hs.trans_le (hu.trans hrN')).trans (Nat.lt_succ_self _)),?_⟩
  have hb : gap μ p a u ≤ b := gap_le_run (hu.trans hrN')
  have hub : u ≤ s+b := by
    change u-s ≤ b at hb
    omega
  have hdiff : ((r:ℝ)-u) ≤ 2*a/ξ*b := by
    rw [div_mul_eq_mul_div,le_div_iff₀ hξ,mul_comm _ ξ]
    exact hg.le.trans (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hb) (by positivity))
  have hw : r-u ≤ ⌊2*a/ξ*b⌋₊ := Nat.le_floor (by rwa [Nat.cast_sub hu])
  exact Finset.mem_Ioc.mpr ⟨hrb,show r ≤ s+b+⌊2*a/ξ*b⌋₊ by omega⟩

/-- Runs are disjoint, and each run of b nonrecords endangers at most
⌊2ab/ξ⌋ later records. No additive term per run is necessary. -/
theorem gap_count (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (ha : 0 < a) (haa : a ≤ a₀) (hξ : 0 < ξ) (N : ℕ) :
    ((badGap μ p a₀ a ξ N).card : ℝ) ≤ 2*a/ξ*N := by
  have h := (Finset.card_le_card (badGap_subset hμ hp ha haa hξ N)).trans Finset.card_biUnion_le
  apply (Nat.cast_le (α := ℝ) |>.mpr h).trans
  rw [Nat.cast_sum]
  apply le_trans _ (mul_le_mul_of_nonneg_left
    (Nat.cast_le (α := ℝ) |>.mpr (run_total μ p a N)) (by positivity : 0 ≤ 2*a/ξ))
  rw [Nat.cast_sum,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro s _
  simp only [lost,Nat.card_Ioc,Nat.add_sub_cancel_left]
  exact Nat.floor_le (by positivity)


theorem choose_gap (hμ : ConditionB μ) (ha₀ : a₀ ∈ Ioo (0:ℝ) 1) (hξ : 0 < ξ)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ a ∈ Ioo (0:ℝ) a₀, ∀ p : ℝ, (∫ x, x ∂μ) < p → ∀ N : ℕ,
      ((badGap μ p a₀ a ξ N).card : ℝ) ≤ δ*N := by
  let a := min (a₀/2) (δ*ξ/2)
  have ha : a ∈ Ioo (0:ℝ) a₀ :=
    ⟨lt_min (half_pos ha₀.1) (half_pos (mul_pos hδ hξ)),
      (min_le_left ..).trans_lt (half_lt_self ha₀.1)⟩
  refine ⟨a,ha,?_⟩
  intro p hp N
  apply (gap_count hμ hp ha.1 ha.2.le hξ N).trans
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  rw [div_le_iff₀ hξ]
  linarith only [show a ≤ δ*ξ/2 from min_le_right ..]

theorem retained_gap {N r : ℕ} (hrN : r ≤ N) (hr : r ∈ records μ p a₀)
    (hg : r ∉ badGap μ p a₀ a ξ N) : ∀ u ≤ r, 2*a*gap μ p a u ≤ ξ*((r:ℝ)-u) :=
  Classical.byContradiction fun h => hg (Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hrN),hr,h⟩)

end LPP.SeparationPosition
