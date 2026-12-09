import Mathlib.Combinatorics.SimpleGraph.Cayley
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.SetTheory.Cardinal.Finite

open SimpleGraph

/-- The grid admits an induced embedding into a Cayley graph of `A`. -/
def squareGridHasCayleyEmbedding (r : ℕ) (A : Type) [AddCommGroup A] : Prop :=
  ∃ S : Set A, 0 ∉ S ∧ (∀ s ∈ S, -s ∈ S) ∧
    Nonempty ((pathGraph r).boxProd (pathGraph r) ↪g addCayley S)

/-- Problem 6 asks whether `r * (r + 2)` is the least possible host order. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 3 ≤ r →
    (∃ (A : Type) (group : AddCommGroup A) (_ : Finite A),
      @squareGridHasCayleyEmbedding r A group ∧ Nat.card A = r * (r + 2)) ∧
    (∀ (A : Type) [AddCommGroup A] [Finite A],
      squareGridHasCayleyEmbedding r A → r * (r + 2) ≤ Nat.card A)
