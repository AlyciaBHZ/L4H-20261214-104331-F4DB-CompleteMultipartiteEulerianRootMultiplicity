import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Fintype.Perm

open scoped BigOperators

open Classical in
/-- The Eulerian polynomial obtained by summing over all vertex labelings. -/
noncomputable def completeMultipartiteEulerianPolynomial {n : ℕ}
    (arcs : Finset (Fin n × Fin n)) : Polynomial ℤ :=
  ∑ label : Equiv.Perm (Fin n),
    Polynomial.X ^ (arcs.filter fun uv => label uv.2 < label uv.1).card

/-- Conjecture 6.4 of Celano, Sieger and Spiro. -/
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ) (part : Fin n → Fin m) (arcs : Finset (Fin n × Fin n)),
    Function.Surjective part →
    (∀ u v : Fin n, ((u, v) ∈ arcs ∨ (v, u) ∈ arcs) ↔ part u ≠ part v) →
    (∀ u v : Fin n, (u, v) ∈ arcs → (v, u) ∉ arcs) →
    let oddParts := (Finset.univ.filter fun i : Fin m =>
      (Finset.univ.filter fun u : Fin n => part u = i).card % 2 = 1).card
    Polynomial.rootMultiplicity (-1) (completeMultipartiteEulerianPolynomial arcs) =
      oddParts / 2
