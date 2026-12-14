module

public import LPP.RewardTubes.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Half-open report cells and moving boxes, pp. 113–114 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid

/-- The time and transverse indices of a grid cell. -/
abbrev Cell := ℤ × ℤ

structure Grid where
  T : ℤ
  W : ℕ
  Λ : ℤ
  v : ℝ
  vn : ℝ
  D : ℝ

namespace Grid

variable (g : Grid)

def h : ℤ := g.T / 8
def a : ℤ := 2 ^ (Nat.log 2 g.W)
def span : ℤ := g.Λ*g.a

def locate (z : Site) : Cell :=
  (⌊(layer z:ℝ)/g.h⌋,⌊((z.1:ℝ)-g.vn*layer z)/g.span⌋)

def cell (c : Cell) : Set Site := {z | g.locate z = c}

def tc (c : Cell) : ℤ := c.1*g.h+g.h/2
def jc (c : Cell) : ℤ :=
  RewardTubes.nearest (g.vn*g.tc c+((c.2:ℝ)+1/2)*g.span)

def s (c : Cell) (z : Site) : ℤ := layer z-g.tc c
def X (c : Cell) (z : Site) : ℝ := ((z.1:ℝ) - g.jc c - g.v*g.s c z)/g.W
def bottom (c : Cell) : ℤ := g.tc c-2*g.T
def top (c : Cell) : ℤ := g.tc c+2*g.T

def box (c : Cell) : Set Site :=
  {z | g.bottom c < layer z ∧ layer z ≤ g.top c ∧ |g.X c z| ≤ g.D}

def closedBox (c : Cell) : Set Site :=
  {z | g.bottom c ≤ layer z ∧ layer z ≤ g.top c ∧ |g.X c z| ≤ g.D}

def center (c : Cell) := site (g.jc c) (g.tc c)

/-- Ancestor label of a fine cell in the coarser grid p. -/
def ancestor (p : Grid) (c : Cell) : Cell :=
  ((c.1*g.h)/p.h,(c.2*g.span)/p.span)

structure Valid : Prop where
  time : 0 < g.T
  div_time : 16 ∣ g.T
  width : 0 < g.W
  mesh : 2 ≤ g.Λ
  even : 2 ∣ g.Λ
  drift : |g.v-g.vn| * g.T ≤ g.W
  radius : 4*(g.Λ:ℝ)+10 ≤ g.D

def Principal : Prop := ∃ k : ℤ, g.vn*((g.h/2:ℤ):ℝ) = k

structure Refines (p : Grid) : Prop where
  velocity : g.v = p.v
  rounded : g.vn = p.vn
  time : g.h ∣ p.h
  space : g.span ∣ p.span

structure Nested (p : Grid) : Prop extends g.Refines p where
  short : 8*g.T ≤ p.T
  small : 4*(g.D*g.W) ≤ p.D*p.W

variable {c : Cell} {z : Site}

theorem mem_cell : z ∈ g.cell c ↔ g.locate z = c := Iff.rfl

theorem mem_locate (z : Site) : z ∈ g.cell (g.locate z) := rfl

theorem box_closed (c : Cell) : g.box c ⊆ g.closedBox c :=
  fun _ h => ⟨h.1.le,h.2⟩

theorem top_bottom (c : Cell) : g.top c-g.bottom c = 4*g.T := by
  unfold top bottom
  ring

theorem center_layer (c : Cell) : layer (g.center c) = g.tc c := layer_site ..

theorem center_fst (c : Cell) : (g.center c).1 = g.jc c := rfl

theorem a_pos : 0 < g.a := by unfold a; positivity

theorem error (c : Cell) :
    |(g.jc c:ℝ)-(g.vn*g.tc c+((c.2:ℝ)+1/2)*g.span)| ≤ 1/2 := by
  obtain ⟨h₁,h₂⟩ := RewardTubes.nearest_bounds (g.vn*g.tc c+((c.2:ℝ)+1/2)*g.span)
  rw [jc,abs_le]
  constructor <;> linarith only [h₁,h₂]

namespace Valid

variable {g}

theorem T_eq (hg : g.Valid) : g.T = 8*g.h := by
  have hd := hg.div_time
  unfold h
  omega

theorem h_even (hg : g.Valid) : g.h = 2*(g.h/2) := by
  have hd := hg.div_time
  unfold h
  omega

theorem h_pos (hg : g.Valid) : 0 < g.h := by
  have h := hg.time
  rw [hg.T_eq] at h
  omega

theorem span_pos (hg : g.Valid) : 0 < g.span :=
  mul_pos ((by decide : (0:ℤ)<2).trans_le hg.mesh) g.a_pos

theorem span_even (hg : g.Valid) : 2 ∣ g.span := dvd_mul_of_dvd_left hg.even _

theorem W_pos (hg : g.Valid) : 0 < (g.W:ℝ) := Nat.cast_pos.mpr hg.width

theorem W_one (hg : g.Valid) : 1 ≤ (g.W:ℝ) := by exact_mod_cast hg.width

theorem Λ_two (hg : g.Valid) : (2:ℝ) ≤ g.Λ := by exact_mod_cast hg.mesh

theorem a_bounds (hg : g.Valid) : g.a ≤ (g.W:ℤ) ∧ (g.W:ℤ) < 2*g.a := by
  have h₁ := Nat.pow_log_le_self 2 hg.width.ne'
  have h₂ := Nat.lt_pow_succ_log_self (show 1 < (2:ℕ) by decide) g.W
  rw [pow_succ',mul_comm] at h₂
  unfold a
  constructor
  · exact_mod_cast h₁
  · rw [mul_comm]
    exact_mod_cast h₂

theorem span_bounds (hg : g.Valid) :
    (g.Λ:ℝ)*g.W < 2*(g.span:ℝ) ∧ (g.span:ℝ) ≤ (g.Λ:ℝ)*g.W := by
  have h := (by norm_num : (0:ℝ)<2).trans_le hg.Λ_two
  have ha : (g.a:ℝ) ≤ g.W := by exact_mod_cast hg.a_bounds.1
  have hw : (g.W:ℝ) < 2*g.a := by exact_mod_cast hg.a_bounds.2
  unfold span
  push_cast
  exact ⟨by linarith only [mul_lt_mul_of_pos_left hw h],mul_le_mul_of_nonneg_left ha h.le⟩

end Valid
end Grid
end LPP.ReportGrid
