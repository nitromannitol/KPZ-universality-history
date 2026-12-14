module

public import LPP.PieceTest.Clip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Regularity before selection and under interior resampling, (10.1) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open Profile (Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α V K : ℝ}

/-- The line, grid and radii are deterministic. The exceptional set concerns
the selected vertex, and counts failures of the original and conditional
tests together. The bound is uniform in the translation of the line. -/
theorem regularity (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hV : 0 < V) :
    ∃ b₀ ∈ Ioc (0:ℝ) 1, ∀ {K ρ γ B η ε a D : ℝ}, 1 ≤ K → 0 < ρ → 0 < γ →
      1 ≤ B → 0 < η → 0 < ε → 0 < a → 0 < D →
    ∃ R : ℝ, 0 < R ∧ ∃ I : ℕ, ∀ {n : ℕ}, 2 ≤ n → ∀ {v : ℝ} (r : Realization μ v),
      r.p ∈ Icc p₀ p₁ → r.C ≤ V →
      ∀ {S : Finset ℕ}, (∀ i ∈ S, I ≤ i ∧ i ≤ Nat.log 2 n ∧ i ∈ records μ r.p α) →
      a*Nat.log 2 n ≤ (S.card:ℝ) → ∀ (G : ℕ → Grid), (∀ i ∈ S, (G i).Valid ∧ (G i).T = 2^i) →
      ∀ (line : ℕ → Cell → ℝ) {g : Grid}, g.Valid → 16*g.T ≤ n → ∀ k : ℕ,
      Rare μ r.ν g n k K D
        (levelFailure μ G S η ε (miss μ r.p b₀ γ R B ρ G line)) := by
  obtain ⟨b₀,ξ,P,e,χ,hb,hξ,hP,he,hχ,hh⟩ := piece_tail hμ hp₀ hI hα hV
  refine ⟨b₀,hb,?_⟩
  intro K ρ γ B η ε a D hK hρ hγ hB hη hε ha hD
  obtain ⟨j₀,h₁,h₂,h₃⟩ := ((hh B hB).and ((regular hρ hγ hb.1 hξ).and
    (central_rare (μ:=μ) hμ hK hχ he hP hη hε ha hD))).exists
  obtain ⟨δ,hδ,hsel⟩ := h₃
  obtain ⟨Z,C,hZ,hC,hp⟩ := h₁ δ hδ
  obtain ⟨R,hR,hr⟩ := h₂ hZ hC
  obtain ⟨I,hI'⟩ := eventually_atTop.mp hp
  refine ⟨R,hR,I,?_⟩
  intro n hn v r hp' hV' S hS hs G hg line g hu ht k
  have hi (i : ℕ) (h : i ∈ S) := hI' i (hS i h).1 r.p hp' (hS i h).2.2 r.ν r.law
    (ReportAges.directed hμ r) (r.maximal.mono hV')
  have hw (i : ℕ) : 0 < W μ r.p i := W_pos hμ r.label_gt i
  refine hsel hn (fun i h => (hS i h).2.1) hs G _ ?_ hu ht r k
  intro z
  refine ⟨clipped μ r.p b₀ B ξ Z C G line z j₀,?_,fun _ _ _ _ _ => reads_clipped ..,?_⟩
  · intro i h ω hm
    by_contra hx
    apply hm
    intro o
    apply hr (rounding_x (hw i) (hi i h).1 _ _) (cell_cover (hg i h).1 (hg i h).2 z)
    intro m hₘ f
    by_contra hbad
    exact hx (mem_iUnion₂.mpr ⟨m,hₘ,mem_iUnion.mpr ⟨f,fun hgood => hbad (hgood o)⟩⟩)
  intro i h m _ f
  let c := (G i).locate z
  have he : (G i).tc c+8*(G i).T = (G i).tc c-8*(G i).T+2^(i+4) := by
    rw [(hg i h).2,pow_add]
    ring
  have hlen := bounds_length (layer z) m f
  unfold clipped
  exact (hi i h).2 ((G i).tc c-8*(G i).T) _ _ _ m (le_max_left ..)
    ((min_le_left ..).trans_eq he) ((sub_le_sub (min_le_right ..) (le_max_right ..)).trans hlen)

end LPP.PieceTest
