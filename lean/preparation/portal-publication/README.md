# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Czartowski–de Oliveira Junior–Korzekwa, Conjecture 1 (improved convergence) for reduced neighbour transpositions

## Original statement

    At infinite temperature ($\beta=0$), let a $d$-level system have population vector $p=(p_1,\ldots,p_d)$ and let its memory have $N$ levels, initially in the uniform distribution $\eta_M=(1/N,\ldots,1/N)$. Use a strictly decreasing initial population vector, and let $w=((i_1,j_1),\ldots,(i_m,j_m))$ be any reduced neighbour-transposition word as specified below. Write $\Pi p$ for the result of performing the ideal swaps in $w$, in their listed order.
    
    On joint populations $v_{i,k}$, define a block for a swap $(i,j)$ by performing the following $N^2$ two-level thermalisations: for $k=1,\ldots,N$ in order, and within each round for $l=1,\ldots,N$ in order, replace both $v_{i,k}$ and $v_{j,l}$ by their current arithmetic mean. All other entries stay unchanged. Write $B_{ij}$ for this block. The initial joint populations are $v_{i,k}=p_i/N$. The memory reset $T$ replaces a joint vector $v$ by the vector with entries $(\sum_{k=1}^N v_{i,k})/N$ at every memory index of level $i$.
    
    Let $\widetilde q$ be the system marginal after applying the blocks $B_{i_1j_1},\ldots,B_{i_mj_m}$ successively, with only a final reset, and let $q$ be the system marginal when a reset $T$ is performed after each block. Is it always true, for every such $d,N,p,w$, that
    $$
    \delta(\Pi p,\widetilde q)\leq \delta(\Pi p,q),\qquad
    \delta(a,b)=\tfrac12\sum_{i=1}^d |a_i-b_i|?
    $$
    This is the finite, reduced-neighbour-word reading of Conjecture 1, with the two protocols compared using the same word and the nesting order in the text of Eqs. (15)–(19).

## Source or original work

    Jakub Czartowski, A. de Oliveira Junior and Kamil Korzekwa, “Thermal recall: Memory-assisted Markovian thermal processes,” PRX Quantum 4, 040304 (2023), arXiv:2303.12840v2, DOI: 10.1103/PRXQuantum.4.040304. Section III.D, printed/PDF p. 8, Conjecture 1 (Improved convergence), Eqs. (32)–(33).

## Definitions and assumptions

    Take integers $d,N\ge1$, a probability vector $p$ with $p_i\ge0$, $\sum_{i=1}^d p_i=1$, and $p_1>p_2>\cdots>p_d$. Here each index is in $\{1,\ldots,d\}$. For every position $s$ of the finite word $w$, let $r$ be the result of the ideal swaps at positions $1,\ldots,s-1$. Require $i_s<j_s$, $r_{j_s}<r_{i_s}$, and that no level $c$ satisfies $r_{j_s}<r_c<r_{i_s}$. Thus each transposition swaps neighbouring populations in the current ideal order and increases the inversion count. The memory has a uniform thermal distribution, as at $\beta=0$. The Lean indices are zero-based.
