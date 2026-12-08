import Mathlib.Combinatorics.SimpleGraph.CycleGraph
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Algebra.Group.Fin.Basic

/-- The square of the cycle on `m + 6` vertices. -/
noncomputable def vasilevCycleSquare (m : ℕ) : SimpleGraph (Fin (m + 6)) where
  Adj x y := x ≠ y ∧ (SimpleGraph.cycleGraph (m + 6)).edist x y ≤ 2
  symm.symm x y h :=
    ⟨h.1.symm, by simpa only [SimpleGraph.edist_comm] using h.2⟩
  loopless.irrefl _ h := h.1 rfl

/-- The induced undirected edges are counted once each. -/
noncomputable def vasilevCycleSquareEdgeCount {m : ℕ}
    (U : Finset (Fin (m + 6))) : ℕ := by
  classical
  exact (((vasilevCycleSquare m).induce (U : Set (Fin (m + 6)))).edgeFinset).card

/-- The three shapes of maximizers in the range under consideration. -/
def vasilevCycleSquareMaximizerShape {m : ℕ} (U : Finset (Fin (m + 6))) : Prop :=
  (∃ a : Fin (m + 6), ∀ i : Fin (m + 6), a + i ∈ U ↔ i.val < U.card) ∨
  (U.card = m + 6 - 2 ∧
    ∃ x y : Fin (m + 6), Uᶜ = {x, y} ∧ (SimpleGraph.cycleGraph (m + 6)).edist x y = 2) ∨
  (m + 6 = 6 ∧ U.card = 3 ∧
    ∃ a : Fin (m + 6), U = {a, a + 2, a + 4})

/-- For every n = m + 6 and 3 ≤ k ≤ n - 2, the sharp bound and all equality cases. -/
def wishpool_target_prop : Prop :=
  ∀ m k : ℕ, 3 ≤ k → k ≤ m + 6 - 2 →
    (∃ U : Finset (Fin (m + 6)), U.card = k ∧ vasilevCycleSquareEdgeCount U = 2 * k - 3) ∧
    (∀ U : Finset (Fin (m + 6)), U.card = k →
      vasilevCycleSquareEdgeCount U ≤ 2 * k - 3 ∧
        (vasilevCycleSquareEdgeCount U = 2 * k - 3 ↔ vasilevCycleSquareMaximizerShape U))
