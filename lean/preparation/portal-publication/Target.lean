import Mathlib

open scoped BigOperators

structure StabilizerCommutationRank.PauliWord (N d : ℕ) where
  phase : ZMod d
  x : Fin N → ZMod d
  z : Fin N → ZMod d

noncomputable def StabilizerCommutationRank.root (d : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / d)

def StabilizerCommutationRank.shift (d : ℕ) [NeZero d] :
    Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.circulant (fun i => if i = 1 then 1 else 0)

noncomputable def StabilizerCommutationRank.clock (d : ℕ) :
    Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.diagonal (fun i => StabilizerCommutationRank.root d ^ i.val)

noncomputable def StabilizerCommutationRank.displacement (d : ℕ) [NeZero d]
    (a b : ZMod d) : Matrix (ZMod d) (ZMod d) ℂ :=
  StabilizerCommutationRank.shift d ^ a.val * StabilizerCommutationRank.clock d ^ b.val

noncomputable def StabilizerCommutationRank.operator {N d : ℕ} [NeZero d]
    (w : StabilizerCommutationRank.PauliWord N d) :
    Matrix (Fin N → ZMod d) (Fin N → ZMod d) ℂ :=
  (StabilizerCommutationRank.root d ^ w.phase.val) • Matrix.of (fun u v =>
    ∏ j, StabilizerCommutationRank.displacement d (w.x j) (w.z j) (u j) (v j))

def StabilizerCommutationRank.commutationVector {N d : ℕ}
    (a b : StabilizerCommutationRank.PauliWord N d) : Fin N → ZMod d :=
  fun j => a.z j * b.x j - a.x j * b.z j

noncomputable def StabilizerCommutationRank.fixedSpace {N d k : ℕ} [NeZero d]
    (G : Fin k → StabilizerCommutationRank.PauliWord N d) :
    Submodule ℂ ((Fin N → ZMod d) → ℂ) :=
  ⨅ i, LinearMap.fixedSubmodule (StabilizerCommutationRank.operator (G i)).mulVecLin

def StabilizerCommutationRank.productAcross {N d : ℕ} (Q : Set (Fin N))
    (ψ : (Fin N → ZMod d) → ℂ) : Prop :=
  ∃ u : (Q → ZMod d) → ℂ, ∃ v : ((Qᶜ : Set (Fin N)) → ZMod d) → ℂ,
    ∀ x, ψ x = u (fun q => x q.1) * v (fun q => x q.1)

def StabilizerCommutationRank.genuinelyEntangled {N d k : ℕ} [NeZero d]
    (G : Fin k → StabilizerCommutationRank.PauliWord N d) : Prop :=
  ∀ ψ, ψ ∈ StabilizerCommutationRank.fixedSpace G → ψ ≠ 0 →
    ∀ Q : Set (Fin N), Q.Nonempty → Qᶜ.Nonempty →
      ¬ StabilizerCommutationRank.productAcross Q ψ

noncomputable def StabilizerCommutationRank.commutationSpace {N d k : ℕ} [Fact d.Prime]
    (G : Fin k → StabilizerCommutationRank.PauliWord N d) :
    Submodule (ZMod d) (Fin N → ZMod d) :=
  Submodule.span (ZMod d) (Set.range (fun ij : Fin k × Fin k =>
    StabilizerCommutationRank.commutationVector (G ij.1) (G ij.2)))

noncomputable def StabilizerCommutationRank.generatedOperators {N d k : ℕ} [NeZero d]
    (G : Fin k → StabilizerCommutationRank.PauliWord N d) :
    Submonoid (Matrix (Fin N → ZMod d) (Fin N → ZMod d) ℂ) :=
  Submonoid.closure (Set.range (fun i => StabilizerCommutationRank.operator (G i)))

def StabilizerCommutationRank.IsStabilizer {N d k : ℕ} [NeZero d]
    (G : Fin k → StabilizerCommutationRank.PauliWord N d) : Prop :=
  (∀ i j, Commute (StabilizerCommutationRank.operator (G i))
    (StabilizerCommutationRank.operator (G j))) ∧
  (∀ A ∈ StabilizerCommutationRank.generatedOperators G, ∀ c : ℂ,
    A = Matrix.scalar (Fin N → ZMod d) c → c = 1)

/-- Makuta–Kuzaka–Augusiak, arXiv:2203.16902v2, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (N d k : ℕ), 1 ≤ N → ∀ hd : Nat.Prime d,
    ∀ G : Fin k → StabilizerCommutationRank.PauliWord N d,
      @StabilizerCommutationRank.IsStabilizer N d k ⟨hd.ne_zero⟩ G →
      @StabilizerCommutationRank.genuinelyEntangled N d k ⟨hd.ne_zero⟩ G →
      (N - 1 + (d - 2)) / (d - 1) ≤
        Module.finrank (ZMod d) (@StabilizerCommutationRank.commutationSpace N d k ⟨hd⟩ G)
