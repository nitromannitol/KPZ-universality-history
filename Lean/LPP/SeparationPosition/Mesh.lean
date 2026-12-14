module

public import LPP.SeparationPosition.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tilted geodesic tests and the secant implication (9.2) -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition

/-- Permitted successive scales in the secant comparison. -/
structure Span (h a b : ℕ) : Prop where
  left : h/2 ≤ a
  order : a < b
  right : b ≤ 2*h
  middle : h ≤ b
  gap : h ≤ 2*(b-a)

theorem Span.next {h a b : ℕ} (hs : Span h a b) : Span (2*h) b (4*h) := by
  obtain ⟨_,_,_,_,_⟩ := hs
  constructor <;> omega

/-- The deterministic conclusion of one annulus, including the stopping
condition on the moving station at the middle cut. -/
def Push (x : ℕ → ℝ) (h : ℕ) (σ q d R : ℝ) : Prop :=
  ∀ a b : ℕ, Span h a b → |x b| ≤ R →
    (q+d)*((b:ℝ)-a) ≤ σ*(x b-x a) →
    (q-d)*(4*(h:ℝ)-b) < σ*(x (4*h)-x b)

/-- A geodesic whose deviation, in the prescribed frame, shadows one tested
line. The two orientations use the same chronological geodesic predicate. -/
def Test (v : ℝ) (e t i : ℤ) (h : ℕ) (σ q z w : ℝ) (ω : Site → ℝ) : Prop :=
  ∃ a b : Site, ∃ π : Path a b, π.IsGeodesic ω ∧
    Covers π e t (h/2) (4*h) ∧
    (∀ r ∈ Icc (h/2) (4*h), |σ*X v e t i π r - (z + q*r)| ≤ w)

theorem mesh_exists {B w y : ℝ} (hw : 0 < w) (hy : |y| ≤ B) :
    ∃ k : ℤ, |k| ≤ ⌊(B+6*w)/w⌋ ∧ 5*w ≤ y-k*w ∧ y-k*w ≤ 6*w := by
  let k := ⌊y/w⌋ - 5
  have hl := (le_div_iff₀ hw).mp (Int.floor_le (y/w))
  have hr := (div_lt_iff₀ hw).mp (Int.lt_floor_add_one (y/w))
  have hk : (k:ℝ) = (⌊y/w⌋:ℝ)-5 := by simp [k]
  have h₁ : 5*w ≤ y-k*w := by rw [hk]; linarith only [hl]
  have h₂ : y-k*w ≤ 6*w := by rw [hk]; linarith only [hr]
  refine ⟨k,Int.le_floor.mpr ?_,h₁,h₂⟩
  rw [Int.cast_abs,le_div_iff₀ hw,← show |(k:ℝ)*w| = |(k:ℝ)| *w by rw [abs_mul,abs_of_pos hw]]
  exact abs_le.mpr ⟨by linarith only [h₂,(abs_le.mp hy).1],
    by linarith only [h₁,(abs_le.mp hy).2,hw]⟩

variable {ω : Site → ℝ} {x y : Site} {π : Path x y} {v σ q d R : ℝ}
  {e t i : ℤ} {h : ℕ}

/-- One finite family of tilted tests yields the implication (9.2) for
*every* geodesic passing through the annulus in either orientation. -/
theorem push_of_tests (hu : Unique ω) (he : |e| = 1) (hσ : |σ| = 1)
    (hd : 0 < d) (hh : 0 < h)
    (ht : let w := d*h/32
          ∀ k : ℤ, |k| ≤ ⌊(R+|q| *(2*h)+6*w)/w⌋ →
            Test v e t i h σ q (k*w) w ω)
    (hπ : π.IsGeodesic ω) (hc : Covers π e t (h/2) (4*h)) :
    Push (X v e t i π) h σ q d R := by
  intro a b hs hb ha
  by_contra! hn
  let w := d*h/32
  have hw : 0 < w := by unfold w; positivity
  have hb' : (b:ℝ) ≤ 2*h := by exact_mod_cast hs.right
  have hbound : |σ*X v e t i π b - q*b| ≤ R+|q| *(2*h) := by
    refine (abs_sub ..).trans ?_
    rw [abs_mul,hσ,one_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α := ℝ) b)]
    exact add_le_add hb (mul_le_mul_of_nonneg_left hb' (abs_nonneg _))
  obtain ⟨k,hk,hl,hr⟩ := mesh_exists hw hbound
  obtain ⟨a',b',τ,hτ,hc',hv⟩ := ht k hk
  have h₁ := hs.left
  have h₂ := hs.order
  have h₃ := hs.right
  have hgap : (h:ℝ) ≤ 2*((b:ℝ)-a) := by
    rw [mul_sub,le_sub_iff_add_le]
    exact_mod_cast (show h+2*a ≤ 2*b by have := hs.gap; omega)
  have ha' := (abs_le.mp (hv a ⟨h₁,by omega⟩)).1
  have hb'' := (abs_le.mp (hv b ⟨by omega,by omega⟩)).2
  have ht' := (abs_le.mp (hv (4*h) ⟨by omega,le_rfl⟩)).1
  rw [Nat.cast_mul,Nat.cast_ofNat] at ht'
  have left : σ*X v e t i π a ≤ σ*X v e t i τ a := by
    unfold w at *
    linarith only [ha,ha',hr,mul_le_mul_of_nonneg_left hgap hd.le,hw]
  have right : σ*X v e t i π (4*h) ≤ σ*X v e t i τ (4*h) := by
    unfold w at *
    linarith only [hn,ht',hr,mul_le_mul_of_nonneg_left hb' hd.le,hw]
  have mid := X_ordered hu hπ hτ he hc hc' h₁ h₂.le (by omega : b ≤ 4*h) le_rfl left right
  unfold w at *
  linarith only [hl,hb'',mid,hw]

end LPP.SeparationPosition
