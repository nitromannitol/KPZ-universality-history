module

public import LPP.Reward.Close
public import LPP.Reward.Success
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Deterministic bounds under the local tests, pp. 104–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes RewardTrial RewardScale

/-- Deterministic inequalities needed to add the estimates. The slice
error and the coefficient of the starting coordinate may be chosen equal. -/
structure Budget (n E B ε D Y r R γ : ℝ) : Prop where
  nonneg : 0 ≤ E
  coeff : 0 ≤ B
  upper : n*E + D*(n*ε) ≤ Y
  bounded : γ*(1+D) ≤ Y
  slope : R ≤ B-n*ε
  exit : Y+R ≤ (B-n*ε-R)*(r/2)

def passed (U : Set Site) (s H : ℤ) (n : ℕ) (d q A v c W y y' β γ R E B ε : ℝ)
    (ω : ArrayEnv) : Set ArrayEnv :=
  accepts U (pieceTest s H d q A v c W E B ε n)
    (limited s (cutTime s H n) d q A v c W γ R γ (region v W β {y,y'})ᶜ) ω

variable {s H : ℤ} {d q A F F₀ v y y' c W r β D Y E B ε γ R : ℝ} {U : Set Site}
    {ω η : ArrayEnv} {n : ℕ}

theorem tests_outcome (hH : 0 < H) (hA : 0 < A) (hF : 0 < F) (h₀ : 0 < F₀)
    (hW : 0 < W) (hr : 0 < r) (hb : β ≤ r/4) (hg : 0 < γ) (hR : 0 < R)
    (he : 0 ≤ ε) (hY : 0 ≤ Y)
    (hZ : Bounded v c W r D {y,y'}) (hB : Budget (n:ℝ) E B ε D Y r R γ)
    (hn : n = J F₀ A F)
    (hcore : splice U (ω,η) ∈ ⋂ i, twice s H d q F v y y' W β n i)
    (hpass : η ∈ passed U s H n d q A v c W y y' β γ R E B ε ω) :
    let w := splice U (ω,η)
    Safe s (cutTime s H n) d q A v c W r β γ R {y,y'} w ∧
      ∀ z ∈ ({y,y'} : Finset ℝ), freeMax s (cutTime s H n) d q A v z W r w ∈ Icc F₀ Y := by
  intro w
  obtain ⟨hs,hu⟩ := upper_reward hH hB.nonneg hB.coeff he hW hr hb hg hR hY
    hZ hB.upper hB.bounded hB.slope hB.exit (accepted_slices hpass.2) hpass.1
  refine ⟨hs,fun z hz => ⟨?_,hu z hz⟩⟩
  subst n
  refine free_lower hW hF hA h₀ (show β ≤ r by linarith only [hr,hb]) ?_
  intro i
  rcases Finset.mem_insert.mp hz with rfl|hh
  · exact (mem_iInter.mp hcore i).1
  obtain rfl := Finset.mem_singleton.mp hh
  exact (mem_iInter.mp hcore i).2

end LPP.Reward
