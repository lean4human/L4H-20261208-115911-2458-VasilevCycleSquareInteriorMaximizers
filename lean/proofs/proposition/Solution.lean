-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Combinatorics.Graph.PowerGraphs.CycleSquareIsoperimetry

open D5.S3.Combinatorics.Graph.PowerGraphs.CycleSquareIsoperimetry

private theorem vasilevCycleSquareEdgeCount_eq {m : ℕ} (U : Finset (Fin (m + 6))) :
    vasilevCycleSquareEdgeCount U = edgeCount U := by
  unfold vasilevCycleSquareEdgeCount edgeCount
  congr 1
  apply Finset.ext
  intro e
  simp only [SimpleGraph.mem_edgeFinset]
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro m k hk hkn
  constructor
  · obtain ⟨U, hU, hE⟩ := attains_bound m k hk hkn
    exact ⟨U, hU, (vasilevCycleSquareEdgeCount_eq U).trans hE⟩
  · intro U hU
    have hc := classification U (hU.symm ▸ hk) (hU.symm ▸ hkn)
    rw [vasilevCycleSquareEdgeCount_eq]
    simpa only [hU, vasilevCycleSquareMaximizerShape, IsInterval, IsOmittedPair,
      IsAlternatingTriple] using hc
