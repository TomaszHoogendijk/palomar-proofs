module

public import ArithmeticKakeya.Main

@[expose] public section

/-!
# The proved statement

The two theorems of `Challenge.lean`, proved from `real_bound` and `integer_bound` in `ArithmeticKakeya/Main.lean`.
-/

namespace AK

theorem real_theorem :
    ∃ R : Finset ℚ, (-1 : ℚ) ∉ R ∧ ∀ E : Finset (ℝ × ℝ),
      ((E.image fun p => p.1 - p.2).card : ℝ) ≤
        ((R.sup fun r => (E.image fun p => p.1 + (r : ℝ) * p.2).card : ℕ) : ℝ) ^ (1.6722837 : ℝ) := by
  exact ⟨slopes, neg_one_notMem_slopes, real_bound⟩

theorem integer_theorem :
    ∃ V : Finset (ℤ × ℤ), (∀ v ∈ V, v.1 + v.2 ≠ 0) ∧ ∀ G : Finset (ℤ × ℤ),
      ((G.image fun g => g.1 - g.2).card : ℝ) ≤
        ((V.sup fun v => (G.image fun g => v.1 * g.1 + v.2 * g.2).card : ℕ) : ℝ) ^ (1.6722837 : ℝ) := by
  exact ⟨directions, directions_sum_ne_zero, integer_bound⟩

end AK
