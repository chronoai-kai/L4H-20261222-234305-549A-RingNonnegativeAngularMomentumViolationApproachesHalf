import Mathlib

/-- Quantum probability transfer `T_QM(φ, α)` through the angle `φ` during the symmetric time
window of rescaled length `α = ħT/(4MR²)` (arXiv 2612.00327v1, Eq. (17)), for a particle on a
ring whose state has the angular-momentum amplitudes `c m` for `m ∈ [-N, N]`. The quadratic form
is real, so each term contributes its real part. `Real.sinc x = sin x / x` with `Real.sinc 0 = 1`. -/
noncomputable def ringTransfer (N : ℕ) (c : ℤ → ℂ) (φ α : ℝ) : ℝ :=
  α / Real.pi * ∑ m ∈ Finset.Icc (-(N : ℤ)) N, ∑ n ∈ Finset.Icc (-(N : ℤ)) N,
    ((m + n : ℤ) : ℝ) * Real.sinc (α * ((m ^ 2 - n ^ 2 : ℤ) : ℝ)) *
      (starRingEnd ℂ (c m) * c n *
        Complex.exp (((-(((m - n : ℤ) : ℝ) * φ) : ℝ) : ℂ) * Complex.I)).re

/-- The classical upper bound `B₊ = ∑_{m ≥ 1} ⌈2mα/π⌉ |c_m|²` on the counterclockwise probability
transfer (arXiv 2612.00327v1, Eqs. (11) and (19)). -/
noncomputable def ringUpperBound (N : ℕ) (c : ℤ → ℂ) (α : ℝ) : ℝ :=
  ∑ m ∈ Finset.Icc (1 : ℤ) N, (⌈2 * (m : ℝ) * α / Real.pi⌉ : ℝ) * Complex.normSq (c m)

/-- The violation `Δ₊ = T_QM - B₊` of the classical upper bound (arXiv 2612.00327v1, Eq. (21)). -/
noncomputable def ringViolation (N : ℕ) (c : ℤ → ℂ) (φ α : ℝ) : ℝ :=
  ringTransfer N c φ α - ringUpperBound N c α

/-- The amplitudes `c m`, `m ∈ [-N, N]`, describe a normalized state. -/
def ringNormalized (N : ℕ) (c : ℤ → ℂ) : Prop :=
  ∑ m ∈ Finset.Icc (-(N : ℤ)) N, Complex.normSq (c m) = 1

/-- At `α = π/2`, states supported on nonnegative angular momenta violate the classical upper
bound by amounts arbitrarily close to `1/2`, through every point of the ring. -/
def wishpool_target_prop : Prop :=
  ∀ (φ ε : ℝ), 0 < ε → ∃ (N : ℕ) (c : ℤ → ℂ), ringNormalized N c ∧
    (∀ m : ℤ, m < 0 → c m = 0) ∧ 1 / 2 - ε < ringViolation N c φ (Real.pi / 2)
