-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S0.Certificates.Polynomials.BoothVraciuDeterminant.Refutation

/-- The certified 83rd forward difference rules out degree 82 at (5, 10, 5, 0). -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S0.Certificates.Polynomials.BoothVraciuDeterminant.Refutation.claim
  exact D5.S0.Certificates.Polynomials.BoothVraciuDeterminant.Refutation.result
