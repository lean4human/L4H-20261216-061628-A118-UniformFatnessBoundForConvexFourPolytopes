import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs
import Mathlib.LinearAlgebra.Dimension.Finrank

abbrev Point316 := Fin 4 → ℝ

noncomputable def dim316 (S : Finset Point316) : ℕ :=
  Module.finrank ℝ (vectorSpan ℝ (S : Set Point316))

def exposed316 (S T : Finset Point316) : Prop :=
  T.Nonempty ∧ ∃ L : Point316 →ₗ[ℝ] ℝ, ∃ a : ℝ,
    (∀ x ∈ S, L x ≤ a) ∧ ∀ x ∈ S, (x ∈ T ↔ L x = a)

noncomputable def f316 (S : Finset Point316) (k : ℕ) : ℕ := by
  classical
  exact (S.powerset.filter fun T => exposed316 S T ∧ dim316 T = k).card

def wishpool_target_prop : Prop :=
  ∃ C : ℕ, ∀ S : Finset Point316, dim316 S = 4 →
    f316 S 1 + f316 S 2 ≤ C * (f316 S 0 + f316 S 3)