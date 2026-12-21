-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S0.Certificates.Polynomials.BoothVraciuDeterminant.Refutation

open Polynomial

/-- Moves the casts of a top-right shift back onto the integer expression. -/
theorem BoothVraciu37.cast_shift (x y z : ℤ) :
    ((x : ℚ) - y + z) = ((x - y + z : ℤ) : ℚ) := by
  simp only [Int.cast_add, Int.cast_sub]

/-- Moves the casts of a bottom-right shift back onto the integer expression. -/
theorem BoothVraciu37.cast_shift_two (x y z : ℤ) :
    (2 * (x : ℚ) - y + z) = ((2 * x - y + z : ℤ) : ℚ) := by
  simp only [Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat]

/-- The target matrix is the upstream `paperMatrix`; only the placement of the integer casts differs. -/
theorem BoothVraciu37.matrix_eq (K L a ε : ℕ) :
    BoothVraciu37.matrix K L a ε =
      D5.S0.Certificates.Polynomials.BoothVraciuDeterminant.Refutation.paperMatrix K L a ε := by
  funext r c
  simp only [BoothVraciu37.matrix, BoothVraciu37.cast_shift, BoothVraciu37.cast_shift_two]
  rfl

/-- The certified 83rd forward difference rules out degree 82 at (5, 10, 5, 0). -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S0.Certificates.Polynomials.BoothVraciuDeterminant.Refutation.result
  intro K L a ε hK ha hKL hL hε
  have hdeg := h K L a ε hK ha hKL hL hε
  rw [BoothVraciu37.matrix_eq] at hdeg
  exact hdeg
