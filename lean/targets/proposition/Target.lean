import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let lowMultiplicityCount (A : Finset (EuclideanSpace ℝ (Fin 2))) : ℕ :=
    let multiplicity (d : ℝ) : ℕ :=
      -- A pair of distinct points at distance d appears in both orders.
      (A.offDiag.filter (fun p => dist p.1 p.2 = d)).card / 2
    ({d : ℝ | 1 ≤ multiplicity d ∧ multiplicity d ≤ A.card} : Set ℝ).ncard
  exact ∀ A : Finset (EuclideanSpace ℝ (Fin 2)), 5 ≤ A.card → 2 ≤ lowMultiplicityCount A
