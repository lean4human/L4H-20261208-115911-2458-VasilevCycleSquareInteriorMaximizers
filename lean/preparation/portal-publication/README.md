# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilev’s classification question for induced-edge maximizers in the square of a cycle

## Original statement

    For a $k$-vertex subset $U$ of $C_n$, write $e(U)$ for the number of undirected edges in $C_n^2$ with both endpoints in $U$. Prove that the maximum of $e(U)$ over all such $U$ is $2k-3$ and that $e(U)=2k-3$ holds exactly in the following cases.
    
    1. The set $U$ consists of $k$ cyclically consecutive vertices.
    2. We have $k=n-2$ and the two vertices outside $U$ are at distance two in $C_n$.
    3. We have $n=6$ and $k=3$, and $U$ is one of the two alternating triples.

## Source or original work

    Kristiyan Vasilev. The edge-isoperimetric inequality for powers of cycles. arXiv:2601.06912v1 (11 January 2026). Section 1, p. 2, asks for the classification of maximizers for general powers and exhibits a nonconsecutive maximizer for the six-cycle square. This entry takes the square with at least three chosen vertices and at least two omitted vertices. Theorem 1 on p. 1 supplies interval optimality.

## Definitions and assumptions

    The integers $n,k$ satisfy $n\ge 6$ and $3\le k\le n-2$. The cycle $C_n$ has vertices $\mathbb{Z}/n\mathbb{Z}$ and edges between cyclically consecutive vertices. Distinct vertices are adjacent in $C_n^2$ when their shortest-path distance in $C_n$ is at most two. In the Lean statement, $n=m+6$ with $m\in\mathbb{N}$.
