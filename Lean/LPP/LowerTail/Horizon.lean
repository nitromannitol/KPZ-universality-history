module

public import LPP.LowerTail.Continue
import Mathlib.Tactic.Linarith

/-!
# Deterministic horizon for testing bounded stopping times, p. 37

The expected free score at a fixed horizon is nonpositive. Subtracting
a small linear drift forces its running minimum to occur beyond any
prescribed bound. At a minimizing horizon the extension cost of every
admissible stop is at most the drift times its duration.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowerTail
open Shape

theorem exists_horizon (F : ℕ → ℝ) (hf : ∀ n, 0 < n → F n ≤ 0)
    (M : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, M < n ∧ ∀ i ≤ M, F n ≤ F (n-i) + ε * M := by
  let G (n : ℕ) := F n - ε*n
  obtain ⟨a,_,ha⟩ := Finset.exists_min_image (Finset.range (M+1)) G
    (Finset.nonempty_range_iff.mpr (by omega))
  obtain ⟨N,hN⟩ := exists_nat_gt (max 0 (-G a / ε))
  have hn : 0 < N := Nat.cast_pos.mp ((le_max_left ..).trans_lt hN)
  have hb := (div_lt_iff₀ hε).mp ((le_max_right ..).trans_lt hN)
  have hN' : G N < G a := by
    change F N - ε*N < G a
    linarith only [hf N hn,hb]
  obtain ⟨n,hn',h⟩ := Finset.exists_min_image (Finset.range (N+1)) G
    (Finset.nonempty_range_iff.mpr (by omega))
  have hl : M < n := by
    by_contra! hm
    exact hN'.not_ge ((ha n (Finset.mem_range.mpr (by omega))).trans
      (h N (Finset.mem_range.mpr (by omega))))
  refine ⟨n,hl,?_⟩
  intro i hi
  have hu := h (n-i) (Finset.mem_range.mpr
    ((Nat.sub_le n i).trans_lt (Finset.mem_range.mp hn')))
  unfold G at hu
  rw [Nat.cast_sub (by omega : i ≤ n)] at hu
  linarith only [hu, mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hi) hε.le]

def atHeight (p q : ℝ) (n : ℕ) (ω : Site → ℝ) :=
  if h : 0 < (n:ℤ) then freeScore p q h ω else 0

theorem atHeight_pos (p q : ℝ) {n : ℕ} (hn : 0 < n) :
    atHeight p q n = freeScore p q (Int.natCast_pos.mpr hn) := by
  funext
  exact dite_eq_left (Int.natCast_pos.mpr hn)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}

/-- On each possible stopping event the additional score has mean at least
the expected free score of the remaining deterministic height. -/
theorem stopped_component (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    {i n : ℕ} (hi : 0 < i) (hin : i < n)
    {E : Set (Site → ℝ)} (he : MeasurableSet E)
    (hr : ∀ ω η, (∀ v : Site, v.2 < i → ω v = η v) → (ω ∈ E ↔ η ∈ E))
    {X : (Site → ℝ) → ℝ} (hx : Integrable X (iid μ))
    (hb : ∀ᵐ ω ∂iid μ, ω ∈ E → X ω ≤ atHeight p (price μ p) i ω)
    {r : ℝ} (hg : (∫ ω, atHeight p (price μ p) n ω ∂iid μ) ≤
      (∫ ω, atHeight p (price μ p) (n-i) ω ∂iid μ) + r) :
    (∫ ω, E.indicator (fun x => X x + ((∫ y, atHeight p (price μ p) n y ∂iid μ) - r))
      ω ∂iid μ) ≤ ∫ ω, E.indicator (atHeight p (price μ p) n) ω ∂iid μ := by
  have h₁ := Int.natCast_pos.mpr hi
  have h₂ := Int.natCast_pos.mpr (Nat.sub_pos_of_lt hin)
  have ht := freeScore_continue hμ hp h₁ h₂ he hr
  have hsame {a b : ℤ} (ha : 0 < a) (hb : 0 < b) (h : a = b) :
      freeScore p (price μ p) ha = freeScore p (price μ p) hb := by
    subst b
    rfl
  rw [hsame (add_pos h₁ h₂) (Int.natCast_pos.mpr (hi.trans hin)) (by omega)] at ht
  rw [atHeight_pos _ _ (hi.trans hin)] at hg ⊢
  rw [atHeight_pos _ _ (Nat.sub_pos_of_lt hin)] at hg
  rw [atHeight_pos _ _ hi] at hb
  refine le_trans ?_ ht
  refine integral_mono_ae ((hx.add (integrable_const _)).indicator he)
    (((freeScore_spec hμ hp h₁).2.1.add (integrable_const _)).indicator he) ?_
  filter_upwards [hb] with ω hω
  by_cases hw : ω ∈ E
  · rw [indicator_of_mem hw, indicator_of_mem hw]
    exact add_le_add (hω hw) (by linarith only [hg])
  · rw [indicator_of_notMem hw, indicator_of_notMem hw]

end LPP.LowerTail
