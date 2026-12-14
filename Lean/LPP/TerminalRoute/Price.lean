module

public import LPP.TerminalRoute.Barrier
public import LPP.CommonPrefix.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The ordinary continuation above the top cut -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data rows)
open Profile (routeWeight later routeWeight_eq_passage)
open Stationary (State weights)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data}

def top (p : CommonPrefix.Plan) := p.f.g.top p.f.c

def price (p : CommonPrefix.Plan) (z : Data) (P₀ ZY : ℝ) (i l : ℤ) :=
  routeWeight (rows (top p) z) (-(top p)).toNat i l -
    p.f.d*((i:ℝ)-l) - p.f.b*((0:ℝ)-top p) + (P₀-ZY)

def embed (z : Data) : State := fun a => (0,z.2 (-a))

theorem rows_eq (z : Data) (ht : t ≤ 0) : rows t z = later (-t).toNat (embed z) := by
  funext n l
  simp only [rows,later,Profile.W,weights,embed,neg_neg,show -((-t).toNat:ℤ) = t by omega]

theorem order_mem (h : site l t ≤ site i 0) : l ∈ Icc (i-((-t).toNat:ℤ)) i := by
  rw [site_le_site_iff,Communicate] at h
  rw [mem_Icc]
  omega

theorem route_eq_arrival (z : Data) (ht : t ≤ 0) (h : site l t ≤ site i 0) :
    routeWeight (rows t z) (-t).toNat i l = arrival z.2 h := by
  have he : LowerTail.halfTurn 0 (weights (embed z)) = z.2 := by
    funext a
    simp [LowerTail.halfTurn,weights,embed]
  rw [rows_eq z ht,routeWeight_eq_passage _ (order_mem h)]
  conv_rhs => rw [← he,arrival_halfTurn]
  have hx : -((-t).toNat:ℤ) = t := by omega
  simp only [hx]

theorem price_eq (z : Data) (ht : top p ≤ 0) (P₀ ZY : ℝ)
    (h : site l (top p) ≤ site i 0) :
    price p z P₀ ZY i l = K z.2 p.f.d p.f.b h + (P₀-ZY) := by
  simp only [price,route_eq_arrival z ht h,K,layer_site,Int.cast_zero]
  rfl

theorem clean_top (ht : p.Sized) (ho : Candidate p.f.g p.f.c o) :
    Walk.Clean o (top p) 0 := by
  have hh := ht.times
  unfold top
  exact clean ht.good ho (Or.inr (by omega))

theorem price_upper (ht : p.Sized) (ho : Candidate p.f.g p.f.c o)
    (hu : top p ≤ 0) (hπ : Valid o (top p) 0 π)
    (z : Data) (μ : Measure ℝ) (P₀ ZY : ℝ) :
    R μ o z p.f.d p.f.b p.f.A P₀ ZY (top p) 0 π ≤
      price p z P₀ ZY (π 0) (π (top p)) / p.f.A := by
  have hc := clean_top ht ho
  obtain ⟨τ,_,he⟩ := (hc.valid.mp hπ).ordinary hu μ z.2 p.f.d p.f.b p.f.A
  rw [R,hc.energy,he,price_eq z hu _ _ τ.le,add_div]
  exact add_le_add (div_le_div_of_nonneg_right
    (centeredArrival_le_K _ _ _ τ) ht.cost.le) le_rfl

theorem leg_order (ht : p.Sized) (ho : Candidate p.f.g p.f.c o)
    (h : Connects o (site l (top p)) (site i 0) π) :
    site l (top p) ≤ site i 0 := by
  have hc := clean_top ht ho
  have hs := h.time
  have hh := h.valid
  rw [layer_site,layer_site] at hs hh
  obtain ⟨τ,_⟩ := (hc.valid.mp hh).path hs
  have hv := τ.le
  have h₁ := h.vertex_first
  have h₂ := h.vertex_last
  rw [layer_site] at h₁ h₂
  rwa [h₁,h₂] at hv

theorem attains_price (ht : p.Sized) (ho : Candidate p.f.g p.f.c o)
    (hu : top p ≤ 0) (h : site l (top p) ≤ site i 0)
    (z : Data) (μ : Measure ℝ) (P₀ ZY : ℝ) :
    ∃ τ, Connects o (site l (top p)) (site i 0) τ ∧
      R μ o z p.f.d p.f.b p.f.A P₀ ZY (top p) 0 τ = price p z P₀ ZY i l / p.f.A := by
  obtain ⟨τ,hτ⟩ := exists_arrival_geodesic z.2 h
  have hk := K_eq_geodesic_score z.2 p.f.d p.f.b h ((τ.isGeodesic_iff_arrival _).mpr hτ)
  have hc := clean_top ht ho
  refine ⟨station τ,?_,?_⟩
  · constructor
    · simpa only [layer_site]
    · rw [layer_site,layer_site,hc.valid]
      simpa only [layer_site] using Walk.station_valid τ
    · exact station_first _ le_rfl
    · exact station_last _ le_rfl
  have he := Walk.energy_station μ z.2 p.f.d p.f.b p.f.A τ
  rw [layer_site,layer_site] at he
  rw [R,hc.energy,he,price_eq z hu _ _ h,hk,add_div]

end LPP.TerminalRoute
