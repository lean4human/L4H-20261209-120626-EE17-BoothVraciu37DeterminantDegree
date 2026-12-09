import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Polynomial.Pochhammer

open Polynomial

/-- The generalized binomial polynomial, with value zero for a negative lower index. -/
private noncomputable def boothVraciuBinomial (p : ℚ[X]) (k : ℤ) : ℚ[X] :=
  if k < 0 then 0
  else (descPochhammer ℚ k.toNat).comp p * C ((k.toNat.factorial : ℚ)⁻¹)

/-- Equations (10) and (11), with one-based row and column coordinates. -/
noncomputable def BoothVraciu37.matrix (K L a₃ ε : ℕ) :
    Matrix (Fin (2 * L)) (Fin (2 * L)) ℚ[X] :=
  fun row col =>
    let i : ℤ := (row.val : ℤ) + 1
    let j : ℤ := (col.val : ℤ) + 1
    let ell := j - (2 * (L : ℤ) - a₃ + 1)
    if j ≤ 2 * (L : ℤ) - a₃ then
      if i ≤ L then boothVraciuBinomial X (i - j + K)
      else boothVraciuBinomial X (j - i + L - K)
    else if i ≤ L then
      (if ((L : ℤ) - K + i - ell) % 2 = 0 then 1 else -1) *
        boothVraciuBinomial (X + C (((L : ℤ) - i + ell) : ℚ)) ((a₃ : ℤ) - 1)
    else
      (if (i - K - ell + ε) % 2 = 0 then 1 else -1) *
        boothVraciuBinomial (C ((2 * (L : ℤ) - i + ell) : ℚ)) ((a₃ : ℤ) - 1)

/-- The predicted degree is positive on the domain of equation (12). -/
def BoothVraciu37.predictedDegree (K L a₃ : ℕ) : ℕ :=
  let δ : ℤ := (L : ℤ) - K
  ((L : ℤ) ^ 2 - (a₃ : ℤ) * δ + max 0 (δ - K + 2 * a₃ - 3)).toNat

/-- Booth and Vraciu, arXiv:2612.00554v1, Conjecture 3.7. -/
def wishpool_target_prop : Prop :=
  ∀ K L a₃ ε : ℕ, 1 ≤ K → 1 ≤ a₃ → K + a₃ ≤ L → L ≤ 2 * K → ε ≤ 1 →
    (BoothVraciu37.matrix K L a₃ ε).det.natDegree = BoothVraciu37.predictedDegree K L a₃
