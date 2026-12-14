module

public import LPP.Alternation.Centers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Endpoint blocks with zero prices in Lemma 7.6, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


variable {R W X θ : ℝ} {N : ℕ}

def zeroPrices (I J : Finset ℤ) : Prices :=
  if h : I.Nonempty ∧ J.Nonempty then
    ⟨I,J,h.1,h.2,fun _ => 0,fun _ => 0⟩
  else ⟨{0},{0},by simp,by simp,fun _ => 0,fun _ => 0⟩

/-- A block of input and output stations contains the given pair. -/
structure Covers (v c W R e : ℝ) (T i j : ℤ) (D : Prices) : Prop where
  left : i ∈ D.input
  right : j ∈ D.output
  first : D.P = fun _ => 0
  last : D.Q = fun _ => 0
  lower : ∀ k ∈ D.input, |x v c W (site k 0)| ≤ R
  upper : ∀ l ∈ D.output, |x v c W (site l T)| ≤ R
  near : ∀ k ∈ D.input, ∀ l ∈ D.output,
    (|((site k 0).1:ℝ)-(site i 0).1| + |((site l T).1:ℝ)-(site j T).1|)/W ≤ 4*e

theorem endpoint_blocks (v c : ℝ) (T : ℤ) (hW : 0 < W) (hR : 0 < R) (hN : 0 < N) :
    ∃ Z : Finset Prices, Z.card ≤ 9*N^2 ∧ ∀ i j : ℤ,
      |x v c W (site i 0)| ≤ R → |x v c W (site j T)| ≤ R →
      ∃ D ∈ Z, Covers v c W R (R/N) T i j D := by
  obtain ⟨G,hG,hg⟩ := centers hR hN
  let f (z : ℝ × ℝ) :=
    zeroPrices (block v c W R z.1 (R/N) 0) (block v c W R z.2 (R/N) T)
  refine ⟨(G ×ˢ G).image f,Finset.card_image_le.trans ?_,?_⟩
  · rw [Finset.card_product]
    exact (Nat.mul_le_mul hG hG).trans_eq (by ring)
  intro i j hi hj
  obtain ⟨y,hy,he⟩ := hg _ hi
  obtain ⟨z,hz,hf⟩ := hg _ hj
  have hu := (mem_block hW).mpr ⟨hi,he⟩
  have hw := (mem_block hW).mpr ⟨hj,hf⟩
  refine ⟨f (y,z),Finset.mem_image_of_mem f (Finset.mem_product.mpr ⟨hy,hz⟩),?_⟩
  dsimp only [f,zeroPrices]
  rw [dite_eq_left ⟨⟨_,hu⟩,⟨_,hw⟩⟩]
  refine ⟨hu,hw,rfl,rfl,fun _ h => ((mem_block hW).mp h).1,
    fun _ h => ((mem_block hW).mp h).1,?_⟩
  intro k hk l hl
  rw [add_div]
  linarith only [Deficit.close_station hW ((mem_block hW).mp hk).2 he,
    Deficit.close_station hW ((mem_block hW).mp hl).2 hf]

end LPP.Alternation
