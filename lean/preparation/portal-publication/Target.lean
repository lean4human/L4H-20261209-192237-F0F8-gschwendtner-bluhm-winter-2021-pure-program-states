import Mathlib

/-!
The matrix predicates and finite-group claim are adapted from TrureTuring (Apache-2.0).
Pinned source revision: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.
-/

open Matrix
open scoped BigOperators ComplexOrder

noncomputable def CovariantPurePrograms.krausMap {A B : Type} [Fintype A] [DecidableEq A]
    {r : ℕ} (K : Fin r → Matrix B A ℂ) : Matrix A A ℂ →ₗ[ℂ] Matrix B B ℂ :=
  ∑ i : Fin r, {
    toFun X := K i * X * (K i).conjTranspose
    map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
    map_smul' c X := by rw [RingHom.id_apply, Matrix.mul_smul, Matrix.smul_mul]
  }

/-- A channel is implemented by a finite trace-preserving Kraus family. -/
def CovariantPurePrograms.IsChannel {A B : Type} [Fintype A] [DecidableEq A]
    [Fintype B] [DecidableEq B] (T : Matrix A A ℂ → Matrix B B ℂ) : Prop :=
  ∃ r : ℕ, ∃ K : Fin r → Matrix B A ℂ,
    (∑ i, (K i)ᴴ * K i) = 1 ∧ ∀ ρ, T ρ = CovariantPurePrograms.krausMap K ρ

def CovariantPurePrograms.IsDensity {A : Type} [Fintype A] (ρ : Matrix A A ℂ) : Prop :=
  ρ.PosSemidef ∧ trace ρ = 1

noncomputable def CovariantPurePrograms.rankOneDensity {A : Type}
    (ψ : A → ℂ) : Matrix A A ℂ :=
  vecMulVec ψ (star ψ)

def CovariantPurePrograms.Irreducible {G : Type} {d : ℕ}
    (U : G → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ W : Submodule ℂ (EuclideanSpace ℂ (Fin d)),
    (∀ g, ∀ v ∈ W, Matrix.toEuclideanLin (U g) v ∈ W) → W = ⊥ ∨ W = ⊤

def CovariantPurePrograms.IsCovariant {G : Type} [Group G] {d₁ d₂ : ℕ}
    (U : G →* Matrix.unitaryGroup (Fin d₁) ℂ)
    (V : G →* Matrix.unitaryGroup (Fin d₂) ℂ)
    (T : Matrix (Fin d₁) (Fin d₁) ℂ → Matrix (Fin d₂) (Fin d₂) ℂ) : Prop :=
  ∀ g ρ, T ((U g : Matrix _ _ ℂ) * ρ * star (U g : Matrix _ _ ℂ)) =
    (V g : Matrix _ _ ℂ) * T ρ * star (V g : Matrix _ _ ℂ)

open CovariantPurePrograms

def CovariantPurePrograms.MixedProgrammable {G : Type} [Group G] {d₁ d₂ : ℕ}
    (U : G →* Matrix.unitaryGroup (Fin d₁) ℂ)
    (V : G →* Matrix.unitaryGroup (Fin d₂) ℂ) (dP : ℕ) : Prop :=
  ∃ P : Matrix (Fin d₁ × Fin dP) (Fin d₁ × Fin dP) ℂ → Matrix (Fin d₂) (Fin d₂) ℂ,
    IsChannel P ∧ ∀ T, IsChannel T ∧ IsCovariant U V T →
      ∃ π : Matrix (Fin dP) (Fin dP) ℂ, IsDensity π ∧
        ∀ ρ, P (Matrix.kronecker ρ π) = T ρ

def CovariantPurePrograms.PureProgrammable {G : Type} [Group G] {d₁ d₂ : ℕ}
    (U : G →* Matrix.unitaryGroup (Fin d₁) ℂ)
    (V : G →* Matrix.unitaryGroup (Fin d₂) ℂ) (dP : ℕ) : Prop :=
  ∃ P : Matrix (Fin d₁ × Fin dP) (Fin d₁ × Fin dP) ℂ → Matrix (Fin d₂) (Fin d₂) ℂ,
    IsChannel P ∧ ∀ T, IsChannel T ∧ IsCovariant U V T →
      ∃ ψ : Fin dP → ℂ, star ψ ⬝ᵥ ψ = 1 ∧
        ∀ ρ, P (Matrix.kronecker ρ (rankOneDensity ψ)) = T ρ

/-- An affirmative answer to the pure-program dimension question over finite groups. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Fintype G] (d₁ d₂ : ℕ)
    (U : G →* Matrix.unitaryGroup (Fin d₁) ℂ)
    (V : G →* Matrix.unitaryGroup (Fin d₂) ℂ),
    CovariantPurePrograms.Irreducible (fun g => (U g : Matrix (Fin d₁) (Fin d₁) ℂ)) →
      ∀ dP, MixedProgrammable U V dP → PureProgrammable U V dP
