module

public import LPP.Passing.Band
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Choice of parameters before the fine exponent, Lemma 10.1(i),(iii) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Passing
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open ReportAges Reports ReportLaw BoundaryData
open BoundaryTest (grid)
open Profile (Realization)
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b₀ γ₀ C B η ε L ℓ K : ℝ}
    {J l : ℕ → ℕ} {D : ℕ → ℝ} {i k n : ℕ} {g u : Grid} {c : Cell} {σ : State}

open InnerBox CommonPrefix RewardTrial BoxChecks

variable {G : ℕ → Grid} {S : Finset ℕ} {E : ℕ → Cell → Set ArrayEnv}
    {v ρ R C₀ C₁ α : ℝ} {o : Source} {w : Raw} {q : Plan} {ω : ArrayEnv}

open ReportRatio (Model)
open PrefixFrequency (readout Family)
open PrefixCells (goodReport typicalReport Geometry Coherent)

variable {x : Model μ} {P : ℕ → Plan} {V W : ℕ → Set Report}
    {F : ℕ → Cell → Set ArrayEnv} {M a m Δ γ ξ β B₀ C₂ : ℝ}

open PlanChoice (Anchor window gridFrame)
variable {z L₀ κ b₁ Cfull Bfull σ₀ : ℝ} {l₀ : ℕ}
    {y y' : Report} {x' : Model μ} {T : Model μ → ℕ → Set Report}

variable {p₀ p₁ V₀ b d d₀ d₁ θ ζ c₀ : ℝ} {I r : ℕ} {N : ℤ} {X Y : Finset ℕ}

/-- The radius and the lower bound on passing densities can be chosen before
the fine exponent. The lower cutoff on record heights depends on the band. -/
def Available (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ V₀ K α B γ₀ ε c₀ M η ξ : ℝ)
    (l₀ : ℕ) :=
  ∃ d₀ : ℝ, 1 ≤ d₀ ∧ ∀ d₁ ≥ d₀,
    ∃ (d : ℝ) (I : ℕ) (N : ℤ), 0 < d ∧ 0 < N ∧
      ∀ b : ℝ, 10+20*(K+5) < b*(ξ/(1+ξ)) →
      ∀ {ζ : ℝ}, ζ ∈ Ioo (0:ℝ) (γ₀/16) →
      ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {r : ℕ} {X Y : Finset ℕ},
        Bands μ p α γ₀ ζ (Nat.log 2 n) r X Y → ∀ S ⊆ X ∪ Y, c₀*Nat.log 2 n ≤ (S.card:ℝ) →
        ∀ (J l : ℕ → ℕ) (D : ℕ → ℝ),
        Scales μ p α B n b J l D S I N l₀ d₀ d₁ →
        Uniform μ p V₀ n K b (grid μ p J l D) S ε M η d

/-- The choices of η and the mesh are common to all applications. In
particular a later choice of the loss budget on the fine band does not
change the mesh or the admissible lower bound on the lag. -/
theorem choose (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V₀) (hK : 4 < K) :
    ∃ θ ξ M : ℝ, θ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < ξ ∧ 0 < M ∧
    ∀ {α B : ℝ}, α ∈ Ioo (0:ℝ) 1 → 1 ≤ B →
    ∃ (η : ℝ) (l₀ : ℕ), 0 < η ∧ 1 ≤ l₀ ∧
    ∀ {γ₀ ε c₀ : ℝ}, γ₀ ∈ Ioo (0:ℝ) θ → 0 < ε → 0 < c₀ →
      Available μ p₀ p₁ V₀ K α B γ₀ ε c₀ M η ξ l₀ := by
  obtain ⟨θ,ξ,M,hθ,hξ,hM,hbnd⟩ := BoxChecks.proposition hμ hp₀ hI hV hK
  have hK' : 1 ≤ K := by linarith
  refine ⟨θ,ξ,M+24,hθ,hξ,by positivity,?_⟩
  intro α B hα hB
  obtain ⟨κ,z,η,l₀,T₀,haux⟩ := PlanChoice.auxiliary_choice hμ hp₀ hI hα hB
  obtain ⟨b₀,hb₀,hc⟩ := CentralChecks.choice hμ hp₀ hI hα hV hK'
  obtain ⟨b₁,_,ho⟩ := hbnd hα
  refine ⟨η,l₀,haux.rate.1,haux.exponent,?_⟩
  intro γ₀ ε c₀ hγ₀ hε hcard
  have he : 0 < ε/3 := by positivity
  let γ := b₀/100
  have hγ : 0 < γ := div_pos hb₀.1 (by norm_num)
  obtain ⟨L₀,hL,h₁⟩ := ho hγ₀ he hcard
  obtain ⟨C₀,R,C₁,I,h₀,hR,hC,hcenter⟩ :=
    hc (half_pos haux.rate.1) hγ he hcard l₀
  obtain ⟨C,d₀,hframe⟩ :=
    PlanChoice.frame_bounds hb₀ ⟨hγ,le_rfl⟩ h₀ hR hC (PlanChoice.window l₀ L₀+1)
  refine ⟨d₀,hframe.large,?_⟩
  intro d₁ hd
  obtain ⟨Cfull,hfull,h₂⟩ := h₁ hγ (show 1 ≤ d₁+2 by linarith only [hd,hframe.large])
    (by norm_num : (0:ℝ) < 1/2)
  obtain ⟨ρ,hρ,hseparated⟩ := PrefixFrequency.separated_cost hμ hK' haux.rate.1 he hcard
    (by norm_num : (0:ℝ) < 10)
  obtain ⟨m,a,N,hm,ha,hN,hband⟩ := PlanChoice.band hμ hp₀ hI hα hB haux le_rfl hframe
    hL hfull.le hd zero_lt_one (pow_pos hρ.1 2)
  refine ⟨coefficient a m,I,N,coefficient_pos ha hm,hN,?_⟩
  intro b hb ζ hζ
  filter_upwards [h₂ b hb hζ,hseparated] with n hformer hsep
  intro p hp r X Y hband' S hs hcount J l D hsc
  obtain ⟨P,hP⟩ := hband p hp J l D S hsc.size hsc.record hsc.valid hsc.mesh hsc.radius
  have hsp : Separates μ n K η ρ ε c₀ := by
    intro U hU hu G Q L m' a' F hF
    exact hsep hU hu le_rfl hF
  exact uniform (b₁:=b₁) (M:=M) hp hband' hs hcount hsc hformer hcenter hsp hm hρ ha hP

end LPP.Passing
