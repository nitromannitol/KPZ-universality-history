module

public import LPP.Reward.Trial
public import LPP.Reward.Rounded
public import LPP.Reward.Outside
public import LPP.RewardScale.Choice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Prescribing the two free maxima with common fresh weights, p. 105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes RewardTrial RewardScale

/-- A single exterior test works for every pair of passing exteriors.
Taking them equal gives the one-exterior assertion. -/
def Enforced (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ)
    (U : Set Site) (S : Set ArrayEnv) (ρ₀ m : ℝ) : Prop :=
  ∃ G : Set ArrayEnv, Reads (layers s t \ U) G ∧ (iid μ).real Gᶜ ≤ ρ₀ ∧
    ∀ ω ∈ G, ∀ ω' ∈ G, m ≤ (iid μ).real (both U S ω ω')

/-- The center parameters z and z' are in moving coordinates before
rounding. Use equal parameters in the one-tube version. -/
def Tested (μ : Measure ℝ) [IsProbabilityMeasure μ] (t : ℤ)
    (d q A v W r β γ R F₀ Y κ D ρ₀ m : ℝ) : Prop :=
  ∀ (s : ℤ) (c z z' : ℝ), |z| ≤ D → |z'| ≤ D → z = z' ∨ 4*r < |z-z'| →
    let y := intercept v c W s z
    let y' := intercept v c W s z'
    ∀ U : Set Site, region v W r {y,y'} ∩ layers s (s+t) ⊆ U →
    Enforced μ s (s+t) U (success s (s+t) d q A v c W y y' r β γ R F₀ Y κ) ρ₀ m

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {H : ℤ} {d q A F F₀ v W r β D Y E B δ γ R κ g ρ₀ m : ℝ}

theorem tested_of_bounds
    (hH : 0 < H) (hA : 0 < A) (hF : 0 < F) (h₀ : 0 < F₀)
    (hW : 0 < W) (hr : 0 < r) (hr' : r ≤ 1) (hb : β ≤ r/4) (hsmall : 1/(2*W) ≤ r)
    (hg : 0 < γ) (hR : 0 < R) (hY : 0 ≤ Y) (hk : 0 < κ)
    (hB : Budget (J F₀ A F:ℝ) E B δ (D+2) Y r R γ)
    (hg' : g ∈ Ioc (0:ℝ) 1) (hδ : 0 < δ)
    (hx : 2*((J F₀ A F:ℝ)+1)*δ/(g^2) ≤ binShare Y κ)
    (herr : ((J F₀ A F:ℝ)+1)*δ ≤ ρ₀)
    (hm : m ≤ binShare Y κ * (g^2)^(J F₀ A F))
    (hl : ∀ t z, g ≤ (iid μ).real (coreHit t (t+H) d q F v z W β))
    (hp : ∀ t c, (iid μ).real {ω | ¬ SliceBound ω t H v c W d q A E B δ} ≤ δ^2)
    (hq : ∀ s c V, (iid μ).real (limited s (s+τ F₀ A F H) d q A v c W γ R γ V)ᶜ ≤ δ^2) :
    Tested μ (τ F₀ A F H) d q A v W r β γ R F₀ Y κ D ρ₀ m := by
  intro s c z z' hz hz' hsep y y' U hU
  obtain ⟨hc,hZ⟩ := rounded_pair v c s hW hsmall hr' hz hz' hsep
  obtain ⟨G,hread,hfail,h⟩ := joint_reward (s:=s) (H:=H) (U:=U) hH hA hF h₀ hW hr hb hg hR
    hδ.le hY hk hZ hB rfl hc hU hg' hδ hx hl (fun t => hp t c) (hq s c)
  exact ⟨G,hread,hfail.trans herr,fun ω hw ω' hw' => hm.trans (h ω hw ω' hw')⟩

theorem uniform_chance (hg : g ∈ Ioc (0:ℝ) 1) (Y κ : ℝ) (L : ℝ) :
    ∃ m : ℝ, 0 < m ∧ ∀ j : ℕ, (j:ℝ) ≤ L → m ≤ binShare Y κ * (g^2)^j := by
  refine ⟨binShare Y κ * (g^2)^⌈L⌉₊,mul_pos (binShare_pos ..) (pow_pos (pow_pos hg.1 _) _),?_⟩
  exact fun j hj => mul_le_mul_of_nonneg_left
    (pow_le_pow_of_le_one (sq_nonneg _) (pow_le_one₀ hg.1.le hg.2) (Nat.cast_le.mp (hj.trans
      (Nat.le_ceil _)))) (binShare_pos ..).le

end LPP.Reward
