module

public import LPP.Alternation.Schedules
public import LPP.Alternation.Swap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Choosing a common length for all marked intervals, p. 98 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


variable {b M r θ R : ℝ} {T n : ℤ} {cuts : ℕ → ℤ} {P : ℕ} {U : Finset ℤ}
    {G : Finset ℝ} {m : Fin P → Mark}

theorem mark_length (hb : 0 < b) (hM : 1 ≤ M) (hr : 0 < r) (hθ : 0 < θ) :
    ∃ (R : ℝ) (T₀ : ℤ), 2 ≤ R ∧ 0 < T₀ ∧ ∀ T : ℤ, T₀ ≤ T →
      ∃ n : ℤ, 0 ≤ n ∧ (T:ℝ)/R ≤ n ∧ (n:ℝ) < b*T ∧ M*((n:ℝ)/T)^θ ≤ r/100 := by
  have hm := zero_lt_one.trans_le hM
  let a := min (b/2) ((r/(100*M))^(1/θ))
  have ha : 0 < a := by unfold a; positivity
  let R := max 2 (2/a)
  have hR : 0 < R := by unfold R; positivity
  refine ⟨R,⌈2/a⌉,le_max_left ..,Int.ceil_pos.mpr (by positivity),?_⟩
  intro T ht
  have h₂ := (div_le_iff₀ ha).mp (Int.ceil_le.mp ht)
  have ht' : 0 < (T:ℝ) := (lt_of_lt_of_le (by positivity) (Int.ceil_le.mp ht))
  let n := ⌊a*T⌋
  have hl : (n:ℝ) ≤ a*T := Int.floor_le _
  have hu : a*T < (n:ℝ)+1 := Int.lt_floor_add_one _
  have hn : 0 ≤ n := Int.floor_nonneg.mpr (by positivity)
  refine ⟨n,hn,?_,?_,?_⟩
  · refine (div_le_div_of_nonneg_left ht'.le (by positivity : 0 < 2/a) (le_max_right ..)).trans ?_
    rw [div_div_eq_mul_div]
    linarith only [h₂,hu]
  · exact hl.trans_lt (mul_lt_mul_of_pos_right
      ((show a ≤ b/2 from min_le_left ..).trans_lt (by linarith only [hb])) ht')
  · have hd : (n:ℝ)/T ≤ (r/(100*M))^(1/θ) :=
      ((div_le_iff₀ ht').mpr hl).trans (min_le_right ..)
    have hp := Real.rpow_le_rpow (by positivity) hd hθ.le
    rw [← Real.rpow_mul (by positivity),one_div,inv_mul_cancel₀ hθ.ne',Real.rpow_one] at hp
    have h₁ := (le_div_iff₀ (by positivity : 0 < 100*M)).mp hp
    linarith only [h₁]

def Eligible (T : ℤ) (R r : ℝ) (m : Fin P → Mark) : Prop :=
  (∀ i, 0 ≤ (m i).start ∧ (m i).stop ≤ T ∧
    (T:ℝ)/R ≤ ((m i).stop:ℝ)-(m i).start ∧ r/2 < |(m i).first-(m i).second|) ∧
  ∀ i j, i ≠ j → Disjoint (Icc (m i).start (m i).stop) (Icc (m j).start (m j).stop)

theorem Marks.eligible (hm : Marks cuts n G r m)
    (hU : Spaced U T b) (hc : ∀ j, j ≤ P+1 → cuts j ∈ U)
    (hn : 0 ≤ n) (hl : (T:ℝ)/R ≤ n)
    (hg : ∀ j, j ≤ P → cuts j+n < cuts (j+1)) :
    m ∈ schedules U G n P ∧ Eligible T R r m := by
  have sep (i j : Fin P) (hij : i < j) : (m i).stop < (m j).start := by
    rw [(hm i).2.1,(hm j).1]
    exact (hg (i.val+1) (by omega)).trans_le (cuts_mono hn hg (by omega) (by omega))
  refine ⟨schedules_mem (fun i => ?_),fun i => ?_,fun i j hij => ?_⟩
  · obtain ⟨hs,he,hf,hu,_⟩ := hm i
    rw [hs]
    exact ⟨hc _ (by omega),he,hf,hu⟩
  · obtain ⟨hs,he,_,_,hr⟩ := hm i
    rw [hs,he,Int.cast_add,add_sub_cancel_left]
    exact ⟨(hU.inside _ (hc _ (by omega))).1,(hg _ (by omega)).le.trans
      (hU.inside _ (hc _ (by omega))).2,hl,hr⟩
  · refine Set.disjoint_left.mpr fun x hx hy => ?_
    rcases lt_or_gt_of_ne hij with h|h
    · exact (sep i j h).not_ge (hy.1.trans hx.2)
    · exact (sep j i h).not_ge (hx.1.trans hy.2)

end LPP.Alternation
