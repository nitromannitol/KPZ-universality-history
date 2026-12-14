module

public import LPP.RouteScale.Exterior
public import LPP.Connection.Proposition
public import LPP.ConnectionScale.Range
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Applying the single-connection tests with a common window tolerance -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RouteScale
open Layer Routes Priced BlockDensity Shape LowerTail Contact Directional Connection ConnectionScale
open RewardTubes Slab

/-- Scale and window data sufficient for a single link. -/
def Checked (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (w : Plan)
    (A α B₀ ν : ℝ) (H₀ : ℤ) (C c B L : ℝ) (F u : ℕ → ℝ) (j : ℕ) : Prop :=
  ∃ h : 0 < w.length j, H₀ ≤ w.length j ∧ IsRecord μ p h α B₀ ∧
    F j = costScale μ p h ∧ u j = (width μ p h:ℝ) ∧
    L/w.N ≤ u j/w.W ∧ 2*w.α*w.W/u j ≤ min 1 ν ∧
    HalfTests μ (w.stop j) (w.start (j+1)) w.v w.c w.W
      (Shape.slope μ p) (price μ p) A (F j) (u j) w.N C c B L w.g

/-- The right tube is prescribed first. The left prescription can use
the outcome on the right at the last connection. -/
def LinkPass (μ : Measure ℝ) [IsProbabilityMeasure μ] (w : Plan) (U : Set Site)
    (d q A C c B L b : ℝ) (F u : ℕ → ℝ) (j : ℕ) (ω : ArrayEnv) : Prop :=
  ∃ G : Set ArrayEnv, Reads (layers (w.stop j) (w.start (j+1))) G ∧
    (∀ η ∈ G, Control η (w.stop j) (w.start (j+1)) w.v w.c w.W d q A (F j) (u j)
      w.N C c B L w.g) ∧
    Success μ (w.stop j) (w.start (j+1)) d q (F j) ((w.N:ℝ)^(-3:ℝ)) b
      (w.side 1 j) (w.side (-1) j) U G ω

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B₀ : ℝ}

def LinkTests (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ α B₀ D ν b r₀ : ℝ)
    (H₀ : ℤ) : Prop :=
  ∀ p ∈ Icc p₀ p₁, ∀ {w : Plan} {zmin L A C c B : ℝ}, 2 ≤ w.N → (w.N:ℝ) ≤ D →
    (w.N:ℝ)^(-8:ℝ) ≤ r₀ → w.Timed → w.Spatial zmin L → w.v = fraction (ρ μ p) →
    ∀ {F u : ℕ → ℝ}, (∀ j < w.N, Checked μ p w A α B₀ ν H₀ C c B L F u j) →
    ∀ {U : Set Site}, Fresh w U →
    ∃ V : Set ArrayEnv, Reads (layers w.t₀ (w.t₀+w.total) \ U) V ∧
      (iid μ).real Vᶜ ≤ w.N * (2*((w.N:ℝ)^(-8:ℝ))^2) ∧
      ∀ ω ∈ V, ∀ j < w.N,
        LinkPass μ w U (Shape.slope μ p) (price μ p) A C c B L b F u j ω

theorem link_tests (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B₀) :
    ∃ b r₀ : ℝ, 0 < b ∧ 0 < r₀ ∧
      ∀ D : ℝ, ∃ (ν : ℝ) (H₀ : ℤ), 0 < ν ∧ 0 < H₀ ∧
      LinkTests μ p₀ p₁ α B₀ D ν b r₀ H₀ := by
  obtain ⟨b,r₀,hb,hr,h⟩ := one_connection hμ hp₀ hI hα hB (le_refl (2:ℝ))
  refine ⟨b,r₀,hb,hr,?_⟩
  intro D
  obtain ⟨ν,H₀,hν,hH₀,huni⟩ := ConnectionScale.uniform_threshold h D
  refine ⟨ν,H₀,hν,hH₀,?_⟩
  intro p hp w zmin L A C c B hn hn' hr' ht hs hv F u hcheck U hf
  have hN : 0 < (w.N:ℝ) := Nat.cast_pos.mpr ht.count
  obtain ⟨ν',H',hν',_,hH',hlink⟩ := huni w.N hn hn'
  refine aggregate (P:=LinkPass μ w U (Shape.slope μ p) (price μ p) A C c B L b F u) ?_
  intro j hj
  obtain ⟨hh,h₀,hrec,hF,hu,hl,hsmall,G₀,G₁,hG₀,hG₁,hf₀,hf₁,hgood⟩ := hcheck j hj
  have hw : 0 < (width μ p hh:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hu' : 0 < u j := hu.symm ▸ hw
  have hfit (σ : ℝ) (hσ : |σ| = 1) :
      (w.side σ j).Fits (w.stop j) (w.start (j+1)) (fraction (ρ μ p)) (width μ p hh) 2 ν' := by
    rw [← hv,← hu]
    exact hs.fits hσ j hu' hl (hsmall.trans (min_le_min le_rfl hν')) le_rfl
  obtain ⟨V,hV,hprob,hsucc⟩ := hlink p hp hh (hH'.trans h₀) hrec (s:=w.stop j)
    (t:=w.start (j+1)) rfl (hfit 1 abs_one) (hfit (-1) (by simp))
    (hs.sites_disjoint abs_one j) (hf.2 j hj 1 abs_one) (hf.2 j hj (-1) (by simp))
    (by positivity : 0 < (w.N:ℝ)^(-8:ℝ)) hr' hG₀ hG₁ hf₀ hf₁ (by
      rw [← hF]
      intro η hη
      exact ⟨hs.control_escape abs_one hj (hgood η hη),
        hs.control_escape (by simp) hj (hgood η hη)⟩)
  have h₁ := (ht.reward_bounds hj.le).1.trans (ht.reward_lt j).le
  have h₂ := (ht.reward_lt (j+1)).le.trans (ht.reward_bounds (j:=j+1) hj).2
  refine ⟨V,hV.mono (exterior_subset h₁ h₂),hprob,?_⟩
  intro ω hω
  have hmid := midpoint_bounds (ht.link_lt j).le
  have hread : Reads (layers (w.stop j) (w.start (j+1))) (G₀ ∩ G₁) :=
    (hG₀.mono (S':=layers (w.stop j) (w.start (j+1))) (fun _ hz => ⟨hz.1,hz.2.trans hmid.2⟩)).inter
      (hG₁.mono (fun _ hz => ⟨hmid.1.trans_lt hz.1,hz.2⟩))
  exact ⟨_,hread,hgood,by rw [hF]; exact hsucc ω hω⟩

end LPP.RouteScale
