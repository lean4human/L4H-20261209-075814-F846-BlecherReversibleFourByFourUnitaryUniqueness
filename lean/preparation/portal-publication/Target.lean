import Mathlib.Analysis.CStarAlgebra.Matrix

open scoped Matrix.Norms.L2Operator

/-- A complex matrix subspace is an algebra if it is closed under multiplication. -/
def blecherIsMatrixAlgebra (b : Submodule ℂ (Matrix (Fin 4) (Fin 4) ℂ)) : Prop :=
  ∀ x ∈ b, ∀ y ∈ b, x * y ∈ b

def blecherIsNoncommutative (b : Submodule ℂ (Matrix (Fin 4) (Fin 4) ℂ)) : Prop :=
  ∃ x ∈ b, ∃ y ∈ b, x * y ≠ y * x

/-- The reversed product has a finite matrix representation preserving every block operator norm. -/
def blecherIsReversible (b : Submodule ℂ (Matrix (Fin 4) (Fin 4) ℂ)) : Prop :=
  ∃ m : ℕ, 0 < m ∧
    ∃ ρ : Matrix (Fin 4) (Fin 4) ℂ →ₗ[ℂ] Matrix (Fin m) (Fin m) ℂ,
      (∀ x ∈ b, ∀ y ∈ b, ρ (y * x) = ρ x * ρ y) ∧
      ∀ n (x : Fin n → Fin n → Matrix (Fin 4) (Fin 4) ℂ),
        (∀ i j, x i j ∈ b) →
        ‖Matrix.comp _ _ _ _ ℂ (fun i j => ρ (x i j))‖ = ‖Matrix.comp _ _ _ _ ℂ x‖

/-- Blecher's Example 5.2 in zero-based matrix indices. -/
noncomputable def blecherCARAlgebra : Submodule ℂ (Matrix (Fin 4) (Fin 4) ℂ) :=
  let u : Matrix (Fin 4) (Fin 4) ℂ := Matrix.single 0 2 1 + Matrix.single 1 3 1
  let v : Matrix (Fin 4) (Fin 4) ℂ := Matrix.single 0 1 1 - Matrix.single 2 3 1
  Submodule.span ℂ {u, v, u * v}

def blecherUnitarilyEquivalent (b c : Submodule ℂ (Matrix (Fin 4) (Fin 4) ℂ)) : Prop :=
  ∃ q : Matrix.unitaryGroup (Fin 4) ℂ,
    ∀ x, x ∈ b ↔ star (q : Matrix (Fin 4) (Fin 4) ℂ) * x * q ∈ c

/-- The unitary uniqueness conjecture in Blecher's Example 5.2. -/
def wishpool_target_prop : Prop :=
  ∀ b : Submodule ℂ (Matrix (Fin 4) (Fin 4) ℂ),
    blecherIsMatrixAlgebra b → blecherIsNoncommutative b → blecherIsReversible b →
      blecherUnitarilyEquivalent b blecherCARAlgebra
