import Mathlib

-- Adapted from Lean4Human 2A30 (Apache-2.0), revision 1e3b55aad32f12a702c80d96bdf3f588a3394807.
-- This revision fixes a finite integer search and the exact sixth value.
def wishpool_target_prop : Prop :=
  let isPartition := fun (n : ℕ) (x : Fin n → ℕ) =>
    Finset.univ.sum (fun s : Fin n => (s.val + 1) * x s) = n
  let represents := fun (n r : ℕ) (x : Fin n → ℕ)
      (y : Fin r → Fin n → ℕ) (weights : Fin r → ℝ) =>
    Function.Injective y ∧
    (∀ j, y j ≠ x) ∧
    (∀ j, isPartition n (y j)) ∧
    (∀ j, 0 < weights j) ∧
    Finset.univ.sum weights = 1 ∧
    (∀ s, (x s : ℝ) = Finset.univ.sum (fun j : Fin r => weights j * (y j s : ℝ)))
  let occurs := fun (k n : ℕ) =>
    0 < n ∧
    ∃ x : Fin n → ℕ,
      isPartition n x ∧
      (∃ (y : Fin k → Fin n → ℕ) (weights : Fin k → ℝ), represents n k x y weights) ∧
      ∀ (r : ℕ) (y : Fin r → Fin n → ℕ) (weights : Fin r → ℝ),
        represents n r x y weights → k ≤ r
  let boundedCombination := fun (n r : ℕ) (x : Fin n → ℕ) =>
    ∃ (y : Fin r → Fin n → ℕ) (b : Fin r → ℕ),
      Function.Injective y ∧ (∀ j, y j ≠ x ∧ isPartition n (y j)) ∧
      (∀ j, 0 < b j) ∧
      let den := Finset.univ.sum b
      0 < den ∧ den ≤ Nat.factorial r * n ^ r ∧
        ∀ s, den * x s = Finset.univ.sum (fun j : Fin r => b j * y j s)
  let initialTotal := fun (k : ℕ) =>
    sInf { n : ℕ | 0 < n ∧ n ≤ (3 * k) * (6 * k ^ 2 + 1) ^ (2 * k) ∧
      ∃ x : Fin n → ℕ, isPartition n x ∧ boundedCombination n k x ∧
        ∀ r : ℕ, 0 < r → r < k → ¬ boundedCombination n r x }
  initialTotal 6 = 168 ∧
    ∀ k : ℕ, 2 ≤ k →
      occurs k (initialTotal k) ∧ ∀ n : ℕ, n < initialTotal k → ¬ occurs k n
