import Mathlib

open Finset

/-- Log-concavity with interval support as in Karp and Zhang's Definition 1.1. -/
def KarpZhangGammaRatio.IsLogConcave (y : ℕ → ℝ) : Prop :=
  (∀ k, 0 ≤ y k) ∧
  (∃ k, y k ≠ 0) ∧
  (∀ k, 1 ≤ k → y (k - 1) * y (k + 1) ≤ y k ^ 2) ∧
  (∀ N, y N = 0 → (∀ i, y (N + i) = 0) ∨ (∀ i ≤ N, y (N - i) = 0))

/-- The weight of the coefficient of degree `k` in the Gamma-ratio series. -/
noncomputable def KarpZhangGammaRatio.coeff (t : ℝ) (k : ℕ) : ℝ :=
  Real.Gamma (t + k) / (Real.Gamma (2 * t + k) * (k.factorial : ℝ))

/-- The degree-`m` coefficient of the generalized Turánian in equation (2). -/
noncomputable def KarpZhangGammaRatio.turanianCoeff
    (y : ℕ → ℝ) (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ range (m + 1),
    (y k * KarpZhangGammaRatio.coeff (μ + α) k *
        (y (m - k) * KarpZhangGammaRatio.coeff (μ + β) (m - k)) -
      y k * KarpZhangGammaRatio.coeff μ k *
        (y (m - k) * KarpZhangGammaRatio.coeff (μ + α + β) (m - k)))

/-- The Gamma-ratio assertion of Karp and Zhang's Conjecture 5.2. -/
def wishpool_target_prop : Prop :=
  ∀ y : ℕ → ℝ, KarpZhangGammaRatio.IsLogConcave y →
    ∀ μ α β : ℝ, 0 < μ → 0 ≤ α → 0 ≤ β →
      ∀ m : ℕ, 0 ≤ KarpZhangGammaRatio.turanianCoeff y μ α β m
