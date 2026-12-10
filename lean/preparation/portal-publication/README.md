# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alofi–Dukes Question 6 on stochastic recurrence in complete bipartite graphs

## Original statement

    For all integers $m\ge 2$ and $n\ge 1$, let $K_{m,n}$ be the complete bipartite graph with the sink in the part of size $m$. Write $\operatorname{Sto}(K_{m,n})$ for the set of stochastically recurrent configurations. Determine the comparison asked for in Question 6 by showing that
    
    $$2\lvert\operatorname{Sto}(K_{m,n})\rvert \le n^{m-1}m^n,$$
    
    with equality if and only if $m=2$.

## Source or original work

    Amal Alofi and Mark Dukes, A note on the lacking polynomial of the complete bipartite graph, arXiv:2411.02667v1 (4 November 2024). Question 6 and preceding equation (1), printed p. 5 (PDF p. 5).

## Definitions and assumptions

    A stable configuration $c$ assigns an integer $0\le c(v)<d(v)$ to each vertex $v$ other than the sink, where $d(v)$ is the degree of $v$. There are $n^{m-1}m^n$ stable configurations. A stable configuration is stochastically recurrent if and only if there is an orientation $O$ of all edges such that $d(v)\le \operatorname{in}_O(v)+c(v)$ for every vertex $v$ other than the sink, where $\operatorname{in}_O(v)$ is its indegree. When $m=1$ and $n\ge 1$, both bounds in equation (1) equal $1$, so the unique stable configuration is stochastically recurrent.
