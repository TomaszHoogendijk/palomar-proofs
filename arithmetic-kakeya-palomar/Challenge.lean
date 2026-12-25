module

public import Mathlib

@[expose] public section

/-!
# The statement

The arithmetic Kakeya problem of Katz and Tao, with the exponent `1.6722837` (the real number
`16722837 / 10 ^ 7`).

* `real_theorem`: there is a finite set `R` of rational slopes, not containing `-1`, such that for
  every finite set `E` of pairs of reals, the number of differences `x - y` is at most the largest
  number of values `x + r y` (`r ∈ R`) to the power `1.6722837`.
* `integer_theorem`: the same for finite sets of integer pairs and a finite set `V` of integer
  directions, none of them parallel to `(1, -1)`: the differences are the values of `(1, -1)` and
  the projections are the values of `v ∈ V`.
-/

namespace AK

theorem real_theorem :
    ∃ R : Finset ℚ, (-1 : ℚ) ∉ R ∧ ∀ E : Finset (ℝ × ℝ),
      ((E.image fun p => p.1 - p.2).card : ℝ) ≤
        ((R.sup fun r => (E.image fun p => p.1 + (r : ℝ) * p.2).card : ℕ) : ℝ) ^ (1.6722837 : ℝ) := by
  sorry

theorem integer_theorem :
    ∃ V : Finset (ℤ × ℤ), (∀ v ∈ V, v.1 + v.2 ≠ 0) ∧ ∀ G : Finset (ℤ × ℤ),
      ((G.image fun g => g.1 - g.2).card : ℝ) ≤
        ((V.sup fun v => (G.image fun g => v.1 * g.1 + v.2 * g.2).card : ℕ) : ℝ) ^ (1.6722837 : ℝ) := by
  sorry

end AK
