import Mathlib

open scoped BigOperators ComplexOrder
open Matrix

noncomputable def AlvarezTensorBound.decreasingRearrangement {n : ℕ}
    (x : Fin n → ℝ) : Fin n → ℝ :=
  x ∘ Tuple.sort (α := ℝᵒᵈ) x

def AlvarezTensorBound.IsDecomposition {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) (m : ℕ)
    (p : Fin m → ℝ) (ψ : Fin m → Fin d → ℂ) : Prop :=
  (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
    (∀ j, ∑ i, Complex.normSq (ψ j i) = 1) ∧
    ρ = ∑ j, (p j : ℂ) • Matrix.vecMulVec (ψ j) (star (ψ j))

def AlvarezTensorBound.coherenceSet {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) : Set (Fin d → ℝ) :=
  {u | ∃ m p ψ, AlvarezTensorBound.IsDecomposition ρ m p ψ ∧
    u = fun i => ∑ j, p j *
      AlvarezTensorBound.decreasingRearrangement (fun k => Complex.normSq (ψ j k)) i}

def AlvarezTensorBound.IsSortedProbability {n : ℕ} (x : Fin n → ℝ) : Prop :=
  Antitone x ∧ (∀ i, 0 ≤ x i) ∧ (∑ i, x i) = 1

/-- The inputs are in decreasing order, and x majorizes y in the direction of Eq. (8). -/
def AlvarezTensorBound.Majorizes {n : ℕ} (x y : Fin n → ℝ) : Prop :=
  (∀ k : ℕ, 1 ≤ k → k ≤ n →
    ((List.ofFn y).take k).sum ≤ ((List.ofFn x).take k).sum) ∧
  (List.ofFn x).sum = (List.ofFn y).sum

def AlvarezTensorBound.IsMajorizationUpperBound {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) (ν : Fin d → ℝ) : Prop :=
  AlvarezTensorBound.IsSortedProbability ν ∧
    ∀ u ∈ AlvarezTensorBound.coherenceSet ρ,
      AlvarezTensorBound.Majorizes ν (AlvarezTensorBound.decreasingRearrangement u)

/-- The least majorization upper bound in Eq. (12). -/
def AlvarezTensorBound.IsCoherenceVector {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) (ν : Fin d → ℝ) : Prop :=
  AlvarezTensorBound.IsMajorizationUpperBound ρ ν ∧
    ∀ v : Fin d → ℝ, AlvarezTensorBound.IsMajorizationUpperBound ρ v →
      AlvarezTensorBound.Majorizes v ν

noncomputable def AlvarezTensorBound.sortedSpectrum {d : ℕ}
    {ρ : Matrix (Fin d) (Fin d) ℂ} (hρ : ρ.IsHermitian) : Fin d → ℝ :=
  AlvarezTensorBound.decreasingRearrangement hρ.eigenvalues

/-- The products of all pairs of coordinates, decreasingly rearranged for majorization. -/
noncomputable def AlvarezTensorBound.sortedTensor {d : ℕ}
    (x y : Fin d → ℝ) : Fin (d * d) → ℝ :=
  AlvarezTensorBound.decreasingRearrangement fun k =>
    let ij := (finProdFinEquiv : Fin d × Fin d ≃ Fin (d * d)).symm k
    x ij.1 * y ij.2

noncomputable def AlvarezTensorBound.uniform (n : ℕ) : Fin n → ℝ :=
  fun _ => 1 / (n : ℝ)

/-- The existence question preceding Proposition 3 in Section 3.2. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 2 ≤ d →
    ∃ b : Fin (d * d) → ℝ,
      AlvarezTensorBound.IsSortedProbability b ∧
      AlvarezTensorBound.Majorizes b (AlvarezTensorBound.uniform (d * d)) ∧
      b ≠ AlvarezTensorBound.uniform (d * d) ∧
      ∀ (ρ : Matrix (Fin d) (Fin d) ℂ) (hρ : ρ.PosSemidef),
        ρ.trace = 1 →
        ∀ ν : Fin d → ℝ, AlvarezTensorBound.IsCoherenceVector ρ ν →
          AlvarezTensorBound.Majorizes
            (AlvarezTensorBound.sortedTensor ν (AlvarezTensorBound.sortedSpectrum hρ.isHermitian)) b
