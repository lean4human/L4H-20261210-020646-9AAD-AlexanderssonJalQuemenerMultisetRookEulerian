import Mathlib

open Polynomial
open scoped BigOperators

/-- The distinct words of content `α` whose letters fit the row bounds `lam`. -/
def MultisetRookEulerian.W {n k : ℕ} (lam : Fin n → ℕ) (α : Fin k → ℕ) :
    Finset (List ℕ) :=
  (((List.finRange k).flatMap
    (fun c => List.replicate (α c) (c.val + 1))).permutations'.toFinset).filter
    (fun w => ∀ i : Fin n, 0 < w.getD i.val 0 ∧ w.getD i.val 0 ≤ lam i)

/-- The number of strict ascents between consecutive letters. -/
def MultisetRookEulerian.asc (w : List ℕ) : ℕ :=
  ((Finset.range (w.length - 1)).filter (fun i => w.getD i 0 < w.getD (i + 1) 0)).card

/-- The full ascent-generating polynomial, equation (10). -/
noncomputable def MultisetRookEulerian.R {n k : ℕ} (lam : Fin n → ℕ)
    (α : Fin k → ℕ) : ℝ[X] :=
  ∑ w ∈ MultisetRookEulerian.W lam α, X ^ MultisetRookEulerian.asc w

/-- The first-letter refinement, equation (11). -/
noncomputable def MultisetRookEulerian.Rj {n k : ℕ} (lam : Fin n → ℕ)
    (α : Fin k → ℕ) (j : ℕ) : ℝ[X] :=
  ∑ w ∈ (MultisetRookEulerian.W lam α).filter (fun w => w.getD 0 0 = j),
    X ^ MultisetRookEulerian.asc w

/-- Definition 8, with the roots listed in decreasing order and with multiplicity. -/
noncomputable def MultisetRookEulerian.Interlaces (f g : ℝ[X]) : Prop :=
  0 < f.leadingCoeff ∧ 0 < g.leadingCoeff ∧ f.Splits ∧ g.Splits ∧
    (∀ x ∈ f.roots, x ≤ 0) ∧ (∀ x ∈ g.roots, x ≤ 0) ∧
    (g.natDegree = f.natDegree ∨ g.natDegree = f.natDegree + 1) ∧
    ∀ i : ℕ, i < f.roots.card →
      (f.roots.sort (· ≥ ·)).getD i 0 ≤ (g.roots.sort (· ≥ ·)).getD i 0 ∧
      (i + 1 < g.roots.card →
        (g.roots.sort (· ≥ ·)).getD (i + 1) 0 ≤ (f.roots.sort (· ≥ ·)).getD i 0)

/-- Both assertions of Conjecture 28 for straight Ferrers boards. -/
def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) (lam : Fin n → ℕ) (α : Fin k → ℕ) (hn : 0 < n),
    (∀ i, 0 < lam i) → Monotone lam → (∑ c, α c) = n →
      (MultisetRookEulerian.R lam α).Splits ∧
      ∀ p q : ℕ, 1 ≤ q → q < p → p ≤ lam ⟨0, hn⟩ →
        MultisetRookEulerian.Rj lam α p ≠ 0 → MultisetRookEulerian.Rj lam α q ≠ 0 →
        MultisetRookEulerian.Interlaces
          (MultisetRookEulerian.Rj lam α p) (MultisetRookEulerian.Rj lam α q)
