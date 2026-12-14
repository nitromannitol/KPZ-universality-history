module

public import LPP.Density.Cutoff
public import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Support and truncation of the height perturbation, pp. 61–62

The height correction is unchanged by truncation at every vertex. On
a light path its size before multiplying by the cutoff grows by at most
7/4 per edge. The affected vertices lie in a square of side 4R+3 in the
integer coordinates, counting both endpoints.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Density

variable {ι : Type*} {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len : ι → ι → ℝ} {v z₀ : ι} {y anchor : ι → ℝ}

/-- The estimate along any path made of edges shorter than one. -/
theorem CutoffPath.anchor_bound (p : CutoffPath A M v) (hp : p.Light len)
    (hM : ∀ x ∈ M, |y z₀ + anchor x - y x| ≤ 2)
    (hy : ∀ ⦃x z⦄, A x z → len x z < 1 → |y x - y z| ≤ 3/2)
    (ha : ∀ ⦃x z⦄, A x z → len x z < 1 → |anchor z - anchor x| ≤ 1/4) :
    |y z₀ + anchor v - y v| ≤ 2 + (7/4)*(p.length:ℝ) := by
  induction p with
  | mark hv => simpa only [length,Nat.cast_zero,mul_zero,add_zero] using hM _ hv
  | @step x z p e ih =>
    rw [Light] at hp
    rw [length,Nat.cast_add,Nat.cast_one,
      show y z₀ + anchor z - y z = y z₀ + anchor x - y x +
        (anchor z - anchor x) + (y x - y z) by ring]
    refine (abs_add_le ..).trans ((add_le_add (abs_add_le ..) le_rfl).trans ?_)
    linarith only [ih hp.1,hy e hp.2,ha e hp.2]

theorem anchor_bound_of_χ_pos [Finite ι] (hR : 0 < R)
    (hn : ∀ ⦃x z⦄, A x z → 0 ≤ len x z)
    (hM : ∀ x ∈ M, |y z₀ + anchor x - y x| ≤ 2)
    (hy : ∀ ⦃x z⦄, A x z → len x z < 1 → |y x - y z| ≤ 3/2)
    (ha : ∀ ⦃x z⦄, A x z → len x z < 1 → |anchor z - anchor x| ≤ 1/4)
    (hχ : 0 < χ A M R len v) :
    |y z₀ + anchor v - y v| ≤ 4*(R:ℝ) := by
  obtain ⟨p,_,hl,hp,_,_⟩ := exists_simple_of_χ_pos hn hχ
  have hl' : (p.length:ℝ) ≤ R := by exact_mod_cast hl
  have hR' : (1:ℝ) ≤ R := by exact_mod_cast hR
  linarith only [p.anchor_bound hp hM hy ha,hl',hR']

/-- The untruncated height difference gives the same perturbation, also
at vertices where the cutoff vanishes. -/
theorem χ_mul_truncated_eq [Finite ι] (hR : 0 < R)
    (hn : ∀ ⦃x z⦄, A x z → 0 ≤ len x z)
    (hM : ∀ x ∈ M, |y z₀ + anchor x - y x| ≤ 2)
    (hy : ∀ ⦃x z⦄, A x z → len x z < 1 → |y x - y z| ≤ 3/2)
    (ha : ∀ ⦃x z⦄, A x z → len x z < 1 → |anchor z - anchor x| ≤ 1/4)
    (v : ι) :
    χ A M R len v * max (-(4*(R:ℝ))) (min (y z₀ + anchor v - y v) (4*(R:ℝ))) =
      χ A M R len v * (y z₀ + anchor v - y v) := by
  rcases (χ_nonneg A M R len v).eq_or_lt with h|h
  · rw [← h,zero_mul,zero_mul]
  · obtain ⟨hl,hu⟩ := abs_le.mp (anchor_bound_of_χ_pos hR hn hM hy ha h)
    rw [min_eq_left hu,max_eq_right hl]

theorem InCutoffBall.coordinate_bound (h : InCutoffBall A M R v)
    (f : ι → ℤ) (c : ℤ)
    (hM : ∀ x ∈ M, |f x-c| ≤ 1) (he : ∀ ⦃x z⦄, A x z → |f x-f z| ≤ 2) :
    |f v-c| ≤ 1+2*(R:ℤ) := by
  obtain ⟨p,hp⟩ := h
  have hs : |f v-c| ≤ 1+2*(p.length:ℤ) := by
    clear hp
    induction p with
    | mark hv => simpa only [CutoffPath.length,Nat.cast_zero,mul_zero,add_zero] using hM _ hv
    | @step x z p e ih =>
      rw [CutoffPath.length,Nat.cast_add,Nat.cast_one]
      refine (abs_sub_le (f z) (f x) c).trans ?_
      rw [abs_sub_comm (f z)]
      linarith only [ih,he e]
  omega

private def coordIndex {R : ℕ} (u : ℤ) (hu : |u| ≤ 1+2*(R:ℤ)) : Fin (4*R+3) :=
  ⟨(u + (1+2*(R:ℤ))).toNat,by rw [abs_le] at hu; omega⟩

private theorem coordIndex_injective {x z : ℤ}
    {hx : |x| ≤ 1+2*(R:ℤ)} {hz : |z| ≤ 1+2*(R:ℤ)}
    (h : coordIndex x hx = coordIndex z hz) : x = z := by
  have he := congrArg Fin.val h
  simp only [coordIndex] at he
  rw [abs_le] at hx hz
  omega

/-- Bound the number of moving coordinates for any subset of the ball. -/
theorem card_le_of_subset_cutoffBall (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos)
    (c : ℤ × ℤ)
    (hM : ∀ x ∈ M, |(pos x).1-c.1| ≤ 1 ∧ |(pos x).2-c.2| ≤ 1)
    (he : ∀ ⦃x z⦄, A x z → |(pos x).1-(pos z).1| ≤ 2 ∧ |(pos x).2-(pos z).2| ≤ 2)
    {S : ι → Prop} [Fintype {x // S x}] (hS : ∀ x, S x → InCutoffBall A M R x) :
    Fintype.card {x // S x} ≤ (4*R+3)^2 := by
  have h₁ (x : {x // S x}) := (hS x x.property).coordinate_bound (fun v => (pos v).1) c.1
    (fun v hv => (hM v hv).1) (fun _ _ e => (he e).1)
  have h₂ (x : {x // S x}) := (hS x x.property).coordinate_bound (fun v => (pos v).2) c.2
    (fun v hv => (hM v hv).2) (fun _ _ e => (he e).2)
  let f : {x // S x} → Fin (4*R+3) × Fin (4*R+3) :=
    fun x => (coordIndex _ (h₁ x),coordIndex _ (h₂ x))
  have hf : Function.Injective f := by
    intro x z h
    apply Subtype.ext
    apply hinj
    apply Prod.ext
    · exact sub_left_inj.mp (coordIndex_injective (hx := h₁ x) (hz := h₁ z)
        (congrArg Prod.fst h))
    · exact sub_left_inj.mp (coordIndex_injective (hx := h₂ x) (hz := h₂ z)
        (congrArg Prod.snd h))
  simpa only [Fintype.card_prod,Fintype.card_fin,sq] using Fintype.card_le_of_injective f hf

theorem card_cutoffBall (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos)
    (c : ℤ × ℤ)
    (hM : ∀ x ∈ M, |(pos x).1-c.1| ≤ 1 ∧ |(pos x).2-c.2| ≤ 1)
    (he : ∀ ⦃x z⦄, A x z → |(pos x).1-(pos z).1| ≤ 2 ∧ |(pos x).2-(pos z).2| ≤ 2)
    (R : ℕ) [Fintype {x // InCutoffBall A M R x}] :
    Fintype.card {x // InCutoffBall A M R x} ≤ (4*R+3)^2 :=
  card_le_of_subset_cutoffBall pos hinj c hM he fun _ hx => hx

end LPP.Density
