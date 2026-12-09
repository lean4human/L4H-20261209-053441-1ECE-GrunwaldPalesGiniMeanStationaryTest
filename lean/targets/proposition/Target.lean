import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open scoped BigOperators

noncomputable def giniStationaryMean {n : ℕ} (p q : ℝ) (x : Fin n → ℝ) : ℝ :=
  if p = q then
    Real.exp ((∑ i, x i ^ p * Real.log (x i)) / (∑ i, x i ^ p))
  else
    ((∑ i, x i ^ p) / (∑ i, x i ^ q)) ^ (1 / (p - q))

noncomputable def giniStationaryChi (p q t : ℝ) : ℝ :=
  if p = q then t ^ p * Real.log t else (t ^ p - t ^ q) / (p - q)

def giniStationaryComparison (n : ℕ) (I : Set ℝ) (r s p q : ℝ) : Prop :=
  ∀ x : Fin n → ℝ, (∀ i, x i ∈ I) →
    giniStationaryMean r s x ≤ giniStationaryMean p q x

def giniStationaryTest (n : ℕ) (r s p q : ℝ) : Prop :=
  ∀ u : Fin n → ℝ, (∀ i, 0 < u i) → giniStationaryMean r s u = 1 →
    (∃ ρ : ℝ, ∀ k,
      deriv (giniStationaryChi p q) (u k) + ρ * deriv (giniStationaryChi r s) (u k) = 0) →
    1 ≤ giniStationaryMean p q u

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 3 ≤ n →
    ∀ (I : Set ℝ), I ⊆ Set.Ioi 0 → IsOpen I → I.OrdConnected → I.Nonempty →
      sInf ((fun z : ℝ × ℝ => z.1 / z.2) '' (I ×ˢ I)) = 0 →
      ∀ r s p q : ℝ, giniStationaryComparison n I r s p q ↔ giniStationaryTest n r s p q
