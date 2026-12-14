module

public import LPP.Deficit.ClipGeometry
public import LPP.Alternation.Mark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Finite grids for the endpoints and the marked tubes, pp. 98–99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


variable {R W : ℝ} {N : ℕ}

theorem centers (hR : 0 < R) (hN : 0 < N) :
    ∃ G : Finset ℝ, G.card ≤ 3*N ∧ ∀ x : ℝ, |x| ≤ R → ∃ y ∈ G, |x-y| ≤ R/N := by
  let I := Finset.Icc (-(N:ℤ)) (N:ℤ)
  let e := R/N
  have hn : 0 < (N:ℝ) := by positivity
  have he : 0 < e := by unfold e; positivity
  have he' : N*e = R := by unfold e; field_simp
  refine ⟨I.image (fun j : ℤ => (j:ℝ)*e),Finset.card_image_le.trans ?_,?_⟩
  · unfold I
    rw [Int.card_Icc]
    omega
  intro x hx
  obtain ⟨hl,hu⟩ := abs_le.mp hx
  have hi : ⌊x/e⌋ ∈ I := by
    refine Finset.mem_Icc.mpr ⟨Int.le_floor.mpr ?_,
      (Int.floor_le_floor (show x/e ≤ ((N:ℤ):ℝ) from ?_)).trans (Int.floor_intCast _).le⟩
    · push_cast
      rwa [le_div_iff₀ he,neg_mul,he']
    · push_cast
      rwa [div_le_iff₀ he,he']
  refine ⟨_,Finset.mem_image_of_mem _ hi,?_⟩
  change |x-(⌊x/e⌋:ℝ)*e| ≤ e
  have h₁ := (le_div_iff₀ he).mp (Int.floor_le (x/e))
  have h₂ := (div_lt_iff₀ he).mp (Int.lt_floor_add_one (x/e))
  rw [abs_of_nonneg (sub_nonneg.mpr h₁)]
  linarith only [h₂]

theorem fixed_grid (hR : 0 < R) {δ : ℝ} (hd : 0 < δ) :
    ∃ G : Finset ℝ, ∀ x : ℝ, |x| ≤ R → ∃ y ∈ G, |x-y| ≤ δ := by
  obtain ⟨N,hN⟩ := exists_nat_gt (R/δ)
  obtain ⟨G,_,hg⟩ := centers hR (show 0 < N from Nat.cast_pos.mp (lt_trans (by positivity) hN))
  refine ⟨G,fun x hx => ?_⟩
  obtain ⟨y,hy,he⟩ := hg x hx
  exact ⟨y,hy,he.trans ((div_le_iff₀ (lt_trans (by positivity) hN)).mpr
    ((div_lt_iff₀ hd).mp hN |>.le.trans_eq (mul_comm ..)))⟩

def block (v c W R y e : ℝ) (s : ℤ) : Finset ℤ :=
  ((window v c W R s 0).image Prod.fst).filter fun i => |x v c W (site i s)-y| ≤ e

theorem mem_block {v c y e : ℝ} {i s : ℤ} (hW : 0 < W) :
    i ∈ block v c W R y e s ↔ |x v c W (site i s)| ≤ R ∧ |x v c W (site i s)-y| ≤ e := by
  rw [block,Finset.mem_filter,Finset.mem_image]
  refine and_congr_left' ⟨?_,?_⟩
  · rintro ⟨a,ha,rfl⟩
    obtain ⟨hl,hu,h⟩ := (mem_window hW).mp ha
    rwa [show s = layer a by omega,site_layer]
  intro hi
  exact ⟨site i s,(mem_window hW).mpr ⟨by simp,by simp,hi⟩,rfl⟩

end LPP.Alternation
