module

public import LPP.LocalKernel.ScheduleSum
import Mathlib.Tactic.Linarith

/-! # A dyadic schedule with a uniformly bounded total cost, pp. 94–95 -/

@[expose] public section
noncomputable section

namespace LPP.LocalKernel
open Schedule

variable {K R : ℝ}

/-- Consecutive blocks with lengths ⌊2^(-i-1)(t-s)⌋. The first-success
sum and the exceptional term for no successful block are bounded together.
Both enlarged radii and block sizes are deterministic. -/
theorem schedule (hK : 1 ≤ K) (k : ℕ) (hR : 2 ≤ R) :
    ∃ (ℓ L : ℝ) (T₀ : ℤ), 0 < ℓ ∧ 0 < L ∧ 0 < T₀ ∧
      ∀ {T : ℤ}, 0 < T → T₀ ≤ T → ∀ {s t : ℤ},
      (T:ℝ)/R ≤ (t:ℝ)-s → t-s ≤ T →
      ∃ (J : ℕ) (u h : ℕ → ℤ) (Q : ℕ → ℝ), 2 ≤ J ∧
        (∀ i < J, s ≤ u i ∧ 0 < h i ∧ (k:ℤ) ≤ h i ∧ u i + h i ≤ t ∧
          R ≤ Q i ∧ (T:ℝ)/Q i ≤ h i) ∧
        (∀ i, i+1 < J → u i+h i ≤ u (i+1)) ∧ s+k ≤ u (J-1) ∧
        (∑ i ∈ Finset.range J, (Q i)^K * (if i=0 then 1 else ((h (i-1):ℝ)/T)^ℓ)) +
          (T:ℝ)^2 * ((h (J-1):ℝ)/T)^ℓ ≤ L := by
  have hr : 0 < R := by linarith only [hR]
  obtain ⟨T₀,hT₀,hs⟩ := Schedule.size hR k
  refine ⟨K+10,(4*R)^K*2+16,T₀,by linarith only [hK],by positivity,hT₀,?_⟩
  intro T hT hlarge s t hg ht
  have hst := Int.cast_le (R := ℝ) |>.mp (sub_nonneg.mp
    ((div_pos (Int.cast_pos.mpr hT) hr).le.trans hg))
  obtain ⟨J,hJ,hk,hlo,hhi⟩ := hs hlarge
  have hh := fun i (hi : i < J) => length_bounds hR hk hlo hg hi
  refine ⟨J,start s t,Schedule.length s t,radius R,hJ,?_,?_,?_,?_⟩
  · intro i hi
    obtain ⟨h₁,h₂⟩ := start_bounds hst i
    obtain ⟨h₃,h₄,h₅,h₆⟩ := hh i hi
    exact ⟨h₁,h₃,h₄,h₂,h₅,h₆⟩
  · exact fun i _ => (start_succ s t i).ge
  · have he := start_succ s t (J-2)
    rw [show J-2+1 = J-1 by omega] at he
    rw [he]
    exact add_le_add (start_bounds hst _).1 (hh (J-2) (by omega)).2.1
  · exact add_le_add (first_sum hK hR hT hst ht J) (last_bound hK hT hst ht hJ hhi)

end LPP.LocalKernel
