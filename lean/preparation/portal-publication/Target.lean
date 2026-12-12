import Mathlib

open scoped ComplexOrder

def wishpool_target_prop : Prop :=
  let arithmeticQuadraticForm := fun {n : Type} [Fintype n] (marginal X : Matrix n n ℂ) =>
    (Matrix.conjTranspose X * ((1 / 2 : ℂ) • (marginal * X + X * marginal))).trace
  let muAM := fun (a b : Type) [Fintype a] [Fintype b]
      (state : Matrix (a × b) (a × b) ℂ) =>
    let marginalA : Matrix a a ℂ := Matrix.of fun i j =>
      Finset.univ.sum (fun k : b => state (i, k) (j, k))
    let marginalB : Matrix b b ℂ := Matrix.of fun k l =>
      Finset.univ.sum (fun i : a => state (i, k) (i, l))
    sSup {r : ℝ | ∃ (X : Matrix a a ℂ) (Y : Matrix b b ℂ),
      X.IsHermitian ∧ Y.IsHermitian ∧
      (marginalA * X).trace = 0 ∧ (marginalB * Y).trace = 0 ∧
      arithmeticQuadraticForm marginalA X = 1 ∧ arithmeticQuadraticForm marginalB Y = 1 ∧
      r = ‖(Matrix.kroneckerMap (· * ·) X (Matrix.conjTranspose Y) * state).trace‖}
  ∃ (dA dB dA2 dB2 : ℕ)
    (ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ)
    (σ : Matrix (Fin dA2 × Fin dB2) (Fin dA2 × Fin dB2) ℂ),
    let joint : Matrix ((Fin dA × Fin dA2) × (Fin dB × Fin dB2))
        ((Fin dA × Fin dA2) × (Fin dB × Fin dB2)) ℂ :=
      Matrix.of fun i j =>
        ρ (i.1.1, i.2.1) (j.1.1, j.2.1) * σ (i.1.2, i.2.2) (j.1.2, j.2.2)
    ρ.PosSemidef ∧ ρ.trace = 1 ∧ σ.PosSemidef ∧ σ.trace = 1 ∧
      muAM (Fin dA × Fin dA2) (Fin dB × Fin dB2) joint ≠
        max (muAM (Fin dA) (Fin dB) ρ) (muAM (Fin dA2) (Fin dB2) σ)
