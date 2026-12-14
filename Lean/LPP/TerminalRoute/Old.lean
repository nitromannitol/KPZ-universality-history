module

public import LPP.TerminalRoute.Scalar
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # One old realization works for all options and all refills -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data} {e : Bool} {a' b' : Site}

variable {L : Bool → ℤ → ℝ}

variable {sel : Option Site} {z₀ ℓ L₀ : ℝ}

def refHeight (p : CommonPrefix.Plan) (μ : Measure ℝ) (sel : Option Site) (z : Data)
    (t₀ i : ℤ) := BoundaryData.Z μ sel z t₀ p.f.d p.f.b (site i 0)

structure Old (p : CommonPrefix.Plan) (r : Targets.Frame) (μ : Measure ℝ)
    (sel : Option Site) (z : Data) (t₀ : ℤ) (P₀ : ℝ) (k : ℕ) (z₀ ℓ : ℝ) : Prop where
  size : Sized p r
  past : top p < 0
  before : t₀ < p.bottom
  candidate : Candidate p.f.g p.f.c sel
  bounds : ∀ o, Candidate p.f.g p.f.c o → ∀ i : ℤ, i = 0 ∨ i = k →
    Bounds μ o z t₀ p.f.g p.f.c p.f.d p.f.b p.f.A P₀ (refHeight p μ sel z t₀ i)
      p.B₀ (site i 0)
  slack : ∃ a b : ℤ, |p.f.X (site a (top p))| ≤ r.p.z₂-1 ∧
    |p.f.X (site b (top p))| ≤ r.p.z₂-1 ∧ StrictCut.DataSlack (top p) k a b z₀ ℓ z

theorem exists_old (hs : Sized p r)
    (ho : BoundaryData.Good μ sel z t₀ k p.f.g p.f.c p.f.d p.f.b p.f.A L₀ p.B₀ z₀ ℓ)
    (hl : L₀+1 ≤ r.p.z₂) (ht : top p < 0) (hb : t₀ < p.bottom) :
    ∃ P₀, Old p r μ sel z t₀ P₀ k z₀ ℓ := by
  obtain ⟨x,_,h⟩ := ho.common
  refine ⟨BoundaryData.Z μ sel z t₀ p.f.d p.f.b x,hs,ht,hb,ho.candidate,h,
    future μ sel z t₀ 0 (top p),future μ sel z t₀ k (top p),?_,?_,ho.slack⟩
  · exact ho.first.trans (by linarith only [hl])
  exact ho.last.trans (by linarith only [hl])

namespace Old
variable (h : Old p r μ sel z t₀ P₀ k z₀ ℓ)
include h

theorem input (hc : Candidate p.f.g p.f.c o) (hr : Replacement p.f.g p.f.c z z') :
    p.Input μ o z' t₀ P₀ :=
  ⟨h.before,z,hr,(h.bounds o hc 0 (Or.inl rfl)).heights⟩

theorem two (hr : Replacement p.f.g p.f.c z z') (hp : p.Ready μ o z' t₀ P₀)
    (hw : z'.2 ∈ r.S) :
    Two p r μ o z z' t₀ P₀ (refHeight p μ sel z t₀ 0) (refHeight p μ sel z t₀ k) k z₀ ℓ :=
  ⟨⟨h.size,hp,hw,hr,h.past,h.bounds o hp.tested.candidate 0 (Or.inl rfl)⟩,
    ⟨h.size,hp,hw,hr,h.past,h.bounds o hp.tested.candidate k (Or.inr rfl)⟩,h.slack⟩

theorem bin_size (hb : response μ sel z t₀ k ∈ Ico z₀ (z₀+ℓ)) (hl : ℓ ≤ p.f.A) :
    |binStart p k (refHeight p μ sel z t₀ 0) (refHeight p μ sel z t₀ k) z₀| +
      2*p.B+2 ≤ 4*r.B := by
  rw [response_eq p μ z t₀ h.candidate h.size.early h.past.le k] at hb
  have hm : |binStart p k (refHeight p μ sel z t₀ 0) (refHeight p μ sel z t₀ k) z₀| ≤ 1 := by
    rw [binStart,refHeight,refHeight,abs_le,le_div_iff₀ h.size.early.cost,
      div_le_iff₀ h.size.early.cost]
    constructor <;> linarith only [hb.1,hb.2,hl,h.size.early.cost]
  linarith only [hm,h.size.cost,h.size.suffix.budget]

theorem upper_price (hi : i = 0 ∨ i = k) (hw : Window p.f.g p.f.c (site l (top p))) :
    |price p z P₀ (refHeight p μ sel z t₀ i) i l / p.f.A| ≤ p.B₀ := by
  have hb := h.bounds sel h.candidate i hi
  obtain ⟨π,hπ,h₁⟩ := hb.reaches _ hw
  obtain ⟨τ,hτ,he⟩ := attains_price h.size.early h.candidate h.past.le
    (leg_order h.size.early h.candidate hπ) z μ P₀ (refHeight p μ sel z t₀ i)
  have hh := hb.continuations _ hw τ hτ
  rw [layer_site,layer_site,he] at hh
  refine abs_le.mpr ⟨?_,hh⟩
  have hv := hπ.valid
  have hf := hπ.first
  have hl := hπ.last
  rw [layer_site,layer_site] at hv h₁
  rw [layer_site] at hf hl
  have h₂ := price_upper h.size.early h.candidate h.past.le hv z μ P₀ (refHeight p μ sel z t₀ i)
  simp only [site] at hf hl
  rw [hf,hl] at h₂
  exact h₁.trans h₂

theorem bounded (hl : ∀ e i, p.cut p.s₁ (p.side e) i → |L e i| ≤ 2*p.B) :
    r.Bounded (offsets p L)
      (lifts p z k P₀ (refHeight p μ sel z t₀ 0) (refHeight p μ sel z t₀ k)) := by
  have hs := h.size
  intro σ hσ
  obtain ⟨e,rfl⟩ := exists_sign hσ
  constructor
  · intro i hi
    have ha := hs.input (layer_site ..) hi
    have hh := hs.is_right (Nat.zero_le _) hi
    rw [hs.begin] at hh
    rw [offsets,hh,abs_mul,abs_of_pos hs.early.cost,hs.scale,mul_comm]
    apply mul_le_mul_of_nonneg_right _ hs.early.cost.le
    exact (hl e i ha).trans (by linarith only [hs.cost,hs.early.B_pos])
  intro i hi
  have ha := hs.output (layer_site ..) hi
  have he := (hs.prices (layer_site ..) hi z k P₀ (refHeight p μ sel z t₀ 0)
    (refHeight p μ sel z t₀ k)).1
  change lifts _ _ _ _ _ _ i = price _ _ _ _ _ i at he
  rw [he,hs.scale,← div_le_iff₀ hs.early.cost,← abs_of_pos hs.early.cost,← abs_div]
  have h₁ : p.B₀ ≤ r.B := by
    linarith only [hs.cost,hs.early.room.2,hs.early.constant,hs.early.B_pos]
  cases e
  · exact (h.upper_price (Or.inl rfl) ha).trans h₁
  exact (h.upper_price (Or.inr rfl) ha).trans h₁

end Old
end LPP.TerminalRoute
