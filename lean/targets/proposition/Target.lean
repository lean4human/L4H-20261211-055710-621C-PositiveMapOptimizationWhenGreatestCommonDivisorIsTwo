import Mathlib

open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 1 ≤ k → k < n → Nat.gcd n k = 2 →
    let diagonalPart : Matrix (Fin n) (Fin n) ℂ → Matrix (Fin n) (Fin n) ℂ :=
      fun X => Matrix.diagonal (Matrix.diag X)
    let shift : Matrix (Fin n) (Fin n) ℂ :=
      Matrix.of fun a b : Fin n => if a.val = (b.val + 1) % n then 1 else 0
    let v : Fin n → ℂ := fun j => (-1 : ℂ) ^ j.val / (Real.sqrt (n : ℝ) : ℂ)
    let coefficient : ℂ := (n : ℂ) - (k : ℂ)
    ∀ (X : Matrix (Fin n) (Fin n) ℂ), X.PosSemidef →
      (coefficient • diagonalPart X
        + (∑ i ∈ Finset.Icc 1 k,
          diagonalPart (shift ^ i * X * Matrix.conjTranspose (shift ^ i))) - X
        - coefficient • Matrix.hadamard (Matrix.vecMulVec v (star v)) X).PosSemidef
