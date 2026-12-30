import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace CliqueLines
open Finset

section Contact

variable {α : Type}

theorem commonDecision (x y : Finset α) (h : x ⊆ y)
    (a : α) (ha : a ∈ x) : a ∈ y := h ha

theorem fiberBound (V : Finset α) (p q : α → Prop)
    [DecidablePred p] [DecidablePred q] (h : ∀ i ∈ V, p i → q i) :
    (V.filter p).card ≤ (V.filter q).card := by
  apply card_le_card
  intro i hi
  obtain ⟨hV,hp⟩ := mem_filter.mp hi
  exact mem_filter.mpr ⟨hV,h i hV hp⟩

theorem adjacentCounts (a b : ℕ) (V : Finset α) (p q : α → Prop)
    [DecidablePred p] [DecidablePred q] (h : ∀ i ∈ V, p i → q i) :
    a + b + (V.filter p).card ≤ a + b + (V.filter q).card := by
  have := fiberBound V p q h
  omega

theorem segmentSaturation (f : ℕ → ℕ) (v u : ℕ) (h : v ≤ u)
    (hd : ∀ i j, i ≤ j → f j ≤ f i) (hinc : f v ≤ f u) :
    f u = f v := Nat.le_antisymm (hd v u h) hinc

theorem segmentLength (r L U c : ℕ) (hc : c ≤ L+r) (hU : L+r ≤ U) :
    U-L-r+1 ≤ U-c+1 := by omega

theorem addedWeight (v u d : ℕ) (hd : d ≤ v) (hv : v ≤ u) :
    (u-d) = (v-d) + (u-v) := by omega

theorem contactUpper (Y : Finset α) (d : α → ℕ) (B : ℕ)
    (h : ∀ i ∈ Y, d i ≤ B) :
    ∑ i ∈ Y, d i ≤ Y.card * B := by
  calc
    _ ≤ ∑ _i ∈ Y, B := Finset.sum_le_sum h
    _ = _ := by simp

theorem contactExact (Y : Finset α) (d : α → ℕ) (B : ℕ)
    (h : ∀ i ∈ Y, d i = B) :
    ∑ i ∈ Y, d i = Y.card * B := by
  calc
    _ = ∑ _i ∈ Y, B := Finset.sum_congr rfl h
    _ = _ := by simp

end Contact

noncomputable def pair (x : ℝ) : ℝ := x*(x-1)/2

theorem addComparison (h y D B : ℝ) :
    (y-h)*B + pair (y-h) - (-h*D + pair h + y*B + pair y) =
      h*(D-B-y+1) := by unfold pair; ring

theorem delComparison (h y D B : ℝ) :
    -(h-y)*D + pair (h-y) - (-h*D + pair h + y*B + pair y) =
      y*(D-B-h+1) := by unfold pair; ring

theorem addStrict (h y D B : ℝ) (hh : 0 < h) (hy : y < D-B+1) :
    -h*D + pair h + y*B + pair y < (y-h)*B + pair (y-h) := by
  apply sub_pos.mp
  rw [addComparison]
  exact mul_pos hh (by linarith)

theorem delStrict (h y D B : ℝ) (hy : 0 < y) (hh : h < D-B+1) :
    -h*D + pair h + y*B + pair y < -(h-y)*D + pair (h-y) := by
  apply sub_pos.mp
  rw [delComparison]
  exact mul_pos hy (by linarith)

def loss (x : ℝ) : ℝ := x*(1-x)

theorem exteriorLine (v : ℝ) : 3*v-v^2-2*v = loss v := by
  unfold loss; ring

theorem sumBelow (p q : ℝ) :
    loss p + loss q - loss (p+q) = 2*p*q := by unfold loss; ring

theorem sumAbove (p q : ℝ) :
    loss p + loss q - loss (p+q-1) = 2*(1-p)*(1-q) := by unfold loss; ring

theorem strictTail (p : ℝ) (hp : 0 < p) : loss p < p := by
  unfold loss
  nlinarith [mul_pos hp hp]

theorem gap (r a b k : ℝ) (ha : a+b+1 ≤ r) (hk : 0 ≤ k) :
    k ≤ (r-a)*k-b*k := by nlinarith

theorem suffixRoom (d a b r h : ℕ) (ht : a+b < r)
    (hh : h ≤ b) (he : d+h = r) : a < d := by omega

end CliqueLines

#print axioms CliqueLines.commonDecision
#print axioms CliqueLines.fiberBound
#print axioms CliqueLines.adjacentCounts
#print axioms CliqueLines.segmentSaturation
#print axioms CliqueLines.segmentLength
#print axioms CliqueLines.addedWeight
#print axioms CliqueLines.contactUpper
#print axioms CliqueLines.contactExact
#print axioms CliqueLines.addComparison
#print axioms CliqueLines.delComparison
#print axioms CliqueLines.addStrict
#print axioms CliqueLines.delStrict
#print axioms CliqueLines.exteriorLine
#print axioms CliqueLines.sumBelow
#print axioms CliqueLines.sumAbove
#print axioms CliqueLines.strictTail
#print axioms CliqueLines.gap
#print axioms CliqueLines.suffixRoom
