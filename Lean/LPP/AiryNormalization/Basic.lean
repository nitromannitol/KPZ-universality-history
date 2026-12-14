module

public import LPP.Landscape.Reference
public import LPP.TwoSided.Existence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Monotone subdivisions for Brownian last passage on n lines -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.AiryNormalization
open Landscape

variable {n : ℕ} {a b : ℝ}

abbrev Lines (n : ℕ) := Fin n → C(ℝ,ℝ)
abbrev Times (n : ℕ) := Fin (n+1) → ℝ

/-- All ordered times from a to b, allowing repeated points. -/
def subdivisions (n : ℕ) (a b : ℝ) : Set (Times n) :=
  {t | Monotone t ∧ t 0 = a ∧ t (Fin.last n) = b}

theorem bounds {t : Times n} (ht : t ∈ subdivisions n a b) (i : Fin (n+1)) :
    t i ∈ Icc a b :=
  ⟨ht.2.1.symm.le.trans (ht.1 (Fin.zero_le i)),(ht.1 (Fin.le_last i)).trans ht.2.2.le⟩

theorem compact_subdivisions (n : ℕ) (a b : ℝ) : IsCompact (subdivisions n a b) := by
  have hc : IsClosed (subdivisions n a b) :=
    isClosed_monotone.inter ((isClosed_eq (continuous_apply 0) continuous_const).inter
      (isClosed_eq (continuous_apply (Fin.last n)) continuous_const))
  refine (isCompact_univ_pi (fun _ : Fin (n+1) => (isCompact_Icc (a:=a) (b:=b)))).of_isClosed_subset hc ?_
  exact fun _ ht i _ => bounds ht i

theorem unit_nonempty (hn : 0 < n) : (subdivisions n 0 1).Nonempty := by
  have h : 0 < (n:ℝ) := by exact_mod_cast hn
  refine ⟨fun i => (i.val:ℝ) / n,?_,by simp,?_⟩
  · intro i j hij
    exact div_le_div_of_nonneg_right (Nat.cast_le.mpr hij) h.le
  simp [h.ne']

def stretch (a b : ℝ) (t : Times n) : Times n :=
  fun i => a + (b-a) * t i

theorem stretch_image (hn : 0 < n) (hab : a ≤ b) :
    stretch a b '' subdivisions n 0 1 = subdivisions n a b := by
  ext t
  constructor
  · rintro ⟨s,hs,rfl⟩
    exact ⟨fun i j hij => add_le_add le_rfl (mul_le_mul_of_nonneg_left
      (hs.1 hij) (sub_nonneg.mpr hab)),by simp [stretch,hs.2.1],by simp [stretch,hs.2.2]⟩
  intro ht
  rcases hab.eq_or_lt with rfl|hab'
  · obtain ⟨u,hu⟩ := unit_nonempty hn
    refine ⟨u,hu,?_⟩
    funext i
    have h := bounds ht i
    simpa [stretch] using le_antisymm h.1 h.2
  have hp := sub_pos.mpr hab'
  refine ⟨fun i => (t i - a) / (b-a),⟨?_,by simp [ht.2.1],by simp [ht.2.2,hp.ne']⟩,?_⟩
  · exact fun i j hij => div_le_div_of_nonneg_right (sub_le_sub (ht.1 hij) le_rfl) hp.le
  funext i
  simp only [stretch,mul_div_cancel₀ _ hp.ne']
  ring

/-- The i-th line contributes its Brownian increment between successive times. -/
def score (w : Lines n) (t : Times n) : ℝ :=
  ∑ i : Fin n, (w i (t i.succ) - w i (t i.castSucc))

@[fun_prop] theorem continuous_score (w : Lines n) : Continuous (score w) := by
  unfold score
  fun_prop

end LPP.AiryNormalization
